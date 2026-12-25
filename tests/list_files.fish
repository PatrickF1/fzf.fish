# instead of listing files, output each argument on its own line
function fake_fd
    printf '%s\n' $argv
end

set --export FZF_PROMPT "Directory> "
set actual (_fzf_list_files fake_fd --color=always "--base-directory=it's \$HOME (2024)/")
@test "executes the command as is if the prompt doesn't have the prefix" "$actual" = "--color=always --base-directory=it's \$HOME (2024)/"
@test "preserves arguments containing special characters" (count $actual) -eq 2

set FZF_PROMPT "[all] Directory> "
@test "includes hidden and ignored files but not .git if the prompt has the prefix" "$(_fzf_list_files fake_fd --color=always | string join ' ')" = "--color=always --hidden --no-ignore --exclude=.git"

set FZF_PROMPT "Directory [all] files/> "
@test "ignores [all] elsewhere in the prompt" "$(_fzf_list_files fake_fd --color=always)" = --color=always
