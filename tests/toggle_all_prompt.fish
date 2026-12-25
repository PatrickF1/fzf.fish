set --export FZF_PROMPT "Directory> "
@test "adds the prefix if it's missing" "$(_fzf_toggle_all_prompt)" = "[all] Directory> "

set FZF_PROMPT "[all] Directory> "
@test "removes the prefix if it's there" "$(_fzf_toggle_all_prompt)" = "Directory> "

# a directory name in the prompt can look like the prefix
set FZF_PROMPT "Directory [all] files/> "
@test "adds the prefix if [all] is only elsewhere in the prompt" "$(_fzf_toggle_all_prompt)" = "[all] Directory [all] files/> "

set FZF_PROMPT "[all] Directory [all] files/> "
@test "removes only the prefix if [all] is also elsewhere in the prompt" "$(_fzf_toggle_all_prompt)" = "Directory [all] files/> "
