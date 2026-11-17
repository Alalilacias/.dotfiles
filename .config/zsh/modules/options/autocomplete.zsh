# Only run the live completion after 2 chars and a short pause, instead of on every keystroke.
zstyle ':autocomplete:*' min-input 2
zstyle ':autocomplete:*' delay 0.15

# Enter on a menu entry (e.g. history) executes it instead of only inserting it.
(( $+widgets[menu-select] )) && bindkey -M menuselect '\r' .accept-line
