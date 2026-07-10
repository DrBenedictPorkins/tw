# CLAUDE.md

Guidance for Claude Code (and other agents) working in this repo.

## What this is

`tw` is a single zsh function that fuzzy-picks an open **macOS Terminal.app**
window with `fzf` and raises it to the front. macOS-only; it drives Terminal.app
through AppleScript (`osascript` + System Events).

## Files

- `tw.zsh` — the `tw` function. The entire tool. Sourced from `~/.zshrc`.
- `install.sh` — appends `source ~/dev/tw/tw.zsh` to `~/.zshrc` (idempotent) and
  warns if `fzf` is missing.
- `README.md` — user-facing docs.

## How it works

1. AppleScript enumerates Terminal.app windows, emitting one tab-separated line
   per window: `index ⭾ tabCount ⭾ name`.
2. `fzf` shows only the tab-count and name columns (`--with-nth=2..`) for
   selection; column 1 (the index) is preserved but hidden.
3. On selection, a second AppleScript call raises the chosen window with
   `set frontmost to true` + `perform action "AXRaise"`.

## Constraints & gotchas

- **Windows are targeted by z-order index**, captured when the list is built. If
  focus changes between listing and raising, indices shift and the wrong window
  is raised. Acceptable for interactive use; do not build scripted/automated
  targeting on top of this — resolve by a stable property (e.g. tty) instead.
- Requires **Accessibility permission** for the invoking terminal
  (System Settings → Privacy & Security → Accessibility). Without it, AppleScript
  System Events calls fail silently or error.
- Requires `fzf` on `PATH`.
- The tab-separated output relies on literal `\t`/`linefeed` from AppleScript and
  `fzf`'s `--delimiter='\t'`. Keep these in sync if you touch the format.

## Working here

- Keep it a single self-contained zsh function with no external state or config.
- Don't add dependencies beyond `fzf` and the macOS system tools already used.
- Test manually: open a few Terminal.app windows, `source tw.zsh`, run `tw`.
  There is no automated test suite.
- This repo has global instructions that gate git operations: **do not commit,
  push, or tag unless explicitly asked.**
