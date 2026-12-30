## Setup

Run stow

```
stow .
```

Point zsh at its config. Stow only links into `~/.config`, but zsh looks in
`~` first, so `~/.zshenv` has to be created by hand:

```
cat > ~/.zshenv <<'EOF'
export ZDOTDIR="$HOME/.config/zsh"
[[ -f "$ZDOTDIR/.zshenv" ]] && source "$ZDOTDIR/.zshenv"
EOF
```

Both lines are needed. Setting `ZDOTDIR` makes zsh find `.zshrc` in
`~/.config/zsh`, but zsh has already read `.zshenv` by then, so the one in
`~/.config/zsh` (and the `.zshenv.local` it loads) has to be sourced
explicitly.

Open Firefox once, then apply the macOS settings and link the Firefox config:

```
./macos/defaults.sh
```

Edit Firefox shortcuts in `firefox/customKeys.json`, not in Firefox, which can
break the link. Run the script again to fix it.

## Good dotfile resources and examples:

https://github.com/kunchenguid/dotfiles-mac-nix
https://github.com/typecraft-dev/dotfiles
https://github.com/omerxx/dotfiles
https://github.com/dreamsofautonomy/zensh
https://github.com/dreamsofcode-io/tmux
https://wicksipedia.com/blog/modern-zsh-setup
