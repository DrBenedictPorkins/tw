# tw

**T**erminal **W**indow switcher for macOS Terminal.app.

Fuzzy-pick an open Terminal.app window from a list and bring it to the front.

![tw window picker](assets/screenshot.png)

Type to filter — matching is **exact/substring** (`fzf --exact`), so typing
`helios` narrows straight to the `helios` windows instead of matching scattered
letters across every line.

## How it works

1. AppleScript enumerates all Terminal.app windows, emitting `index ⭾ tabCount ⭾ name` per line.
2. `fzf` shows the tab-count + name columns for interactive selection.
3. On selection, AppleScript raises the chosen window (`set frontmost` + `AXRaise`).

## Requirements

- macOS with Terminal.app
- [`fzf`](https://github.com/junegunn/fzf) — `brew install fzf`
- Accessibility permission for the terminal you invoke it from
  (System Settings → Privacy & Security → Accessibility)

## Install

```sh
git clone https://github.com/DrBenedictPorkins/tw.git ~/dev/tw
~/dev/tw/install.sh
source ~/.zshrc
```

Or manually add to `~/.zshrc`:

```sh
source ~/dev/tw/tw.zsh
```

## Usage

```sh
tw
```

A fuzzy picker opens listing your Terminal windows (tab count + title). Pick one
and it's raised to the front.

## Caveat

Windows are targeted by their **z-order index** captured at list time. If window
focus changes between listing and raising, indices can shift. Fine for
interactive use; not reliable for scripted targeting.

## License

MIT
