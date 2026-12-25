# like fzf, export the current prompt, and export FZF_RAW only while raw mode is on
set --export FZF_PROMPT "History> "
set --export FZF_RAW 0
set raw_prompt (_fzf_raw_mode_prompt)
@test "adds a prefix to the prompt when raw mode is turned on" "$raw_prompt" = "[raw] History> "

set FZF_PROMPT $raw_prompt
set --erase FZF_RAW
@test "restores the prompt when raw mode is turned off" (_fzf_raw_mode_prompt) = "History> "
