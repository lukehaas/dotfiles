// Overrides the settings page on every startup

// Don't save passwords, cards or addresses
user_pref("signon.rememberSignons", false);
user_pref("extensions.formautofill.creditCards.enabled", false);
user_pref("extensions.formautofill.addresses.capture.enabled", false);

// No default browser prompt
user_pref("browser.shell.checkDefaultBrowser", false);

// New tab: no shortcuts or sports
user_pref("browser.newtabpage.activity-stream.feeds.topsites", false);
user_pref("browser.newtabpage.activity-stream.widgets.sportsWidget.enabled", false);

// Highlight all find matches
user_pref("findbar.highlightAll", true);
