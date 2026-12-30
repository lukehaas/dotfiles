-- Match the terminal theme to the screen the focused WezTerm window is on:
-- E-Ink on the Bigme B13, dark elsewhere. Switches with ~/.config/bin/theme.

local M = {}

-- List names: hs -c 'for _, s in ipairs(hs.screen.allScreens()) do print(s:name()) end'
local EINK_SCREEN = "RTK FHD"

local HOME = os.getenv("HOME")
local THEME_CMD = HOME .. "/.config/bin/theme"
local STATE_FILE = (os.getenv("XDG_STATE_HOME") or (HOME .. "/.local/state")) .. "/theme"

local log = hs.logger.new("theme", "info")

-- Kept here so they aren't garbage collected
local filter
local screenWatcher

-- One switch at a time; changes during a switch are checked afterwards
local running
local pending = false

function M.themeFor(screenName)
  return screenName == EINK_SCREEN and "eink" or "dark"
end

-- Not cached, as the shell can change it too
local function currentTheme()
  local f = io.open(STATE_FILE, "r")
  if not f then return "dark" end
  local theme = f:read("l") or "dark"
  f:close()
  return theme
end

local function isWezTerm(win)
  local app = win and win:application()
  return app ~= nil and app:bundleID() == "com.github.wez.wezterm"
end

local function update()
  if running then
    pending = true
    return
  end

  local win = hs.window.focusedWindow()
  if not isWezTerm(win) then return end
  local screen = win:screen()
  if not screen then return end

  local wanted = M.themeFor(screen:name())
  if wanted == currentTheme() then return end

  log.i("WezTerm on " .. screen:name() .. " - switching to " .. wanted)
  running = hs.task.new(THEME_CMD, function(code, _, stderr)
    running = nil
    if code ~= 0 then log.e("theme " .. wanted .. " failed: " .. stderr) end
    -- Only if something changed, so failures don't loop
    if pending then
      pending = false
      update()
    end
  end, {wanted})
  if not running:start() then
    running = nil
    log.e("theme " .. wanted .. " could not start")
  end
end

function M.start()
  filter = hs.window.filter.new("WezTerm")
  filter:subscribe({
    hs.window.filter.windowFocused,
    hs.window.filter.windowMoved,
  }, update)

  -- Catches screens being connected or removed
  screenWatcher = hs.screen.watcher.new(update)
  screenWatcher:start()

  update()
end

return M
