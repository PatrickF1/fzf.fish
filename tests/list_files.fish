# pass echo instead of an fd command to see which arguments it's executed with

set --export FZF_PROMPT "Directory> "
@test "executes the command as is if the prompt doesn't have the prefix" "$(_fzf_list_files echo --color=always)" = --color=always

set FZF_PROMPT "[all] Directory> "
@test "includes hidden and ignored files but not .git if the prompt has the prefix" "$(_fzf_list_files echo --color=always)" = "--color=always --hidden --no-ignore --exclude=.git"

set FZF_PROMPT "Directory [all] files/> "
@test "ignores [all] elsewhere in the prompt" "$(_fzf_list_files echo --color=always)" = --color=always
