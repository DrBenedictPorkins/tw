# tw — Terminal Window switcher
#
# Fuzzy-pick a Terminal.app window from a list and raise it to the front.
# Requires: fzf, and Accessibility permission for the terminal running this.
#
# Usage: source this file from your ~/.zshrc, then run `tw`.

tw () {
	local selected
	selected=$(osascript -e '
    tell application "System Events"
      tell process "Terminal"
        set output to ""
        repeat with i from 1 to (count of windows)
          set w to window i
          set tabCount to 1
          try
            set tabCount to count of radio buttons of tab group 1 of w
          end try
          set output to output & i & "\t" & tabCount & " tab(s)\t" & name of w & linefeed
        end repeat
        return output
      end tell
    end tell
  ' | fzf --exact --height=80% --reverse --header="Terminal Windows" \
         --with-nth=2.. --delimiter='\t' \
         --preview-window=hidden)
	[[ -z "$selected" ]] && return
	local win_index=$(echo "$selected" | cut -f1)
	osascript -e "
    tell application \"System Events\"
      tell process \"Terminal\"
        set frontmost to true
        tell window ${win_index}
          perform action \"AXRaise\"
        end tell
      end tell
    end tell
  "
}
