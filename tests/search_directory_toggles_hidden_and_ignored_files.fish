source (status dirname)/_resources/mock.fish

# the special characters test that the base directory is escaped in the command that reloads the list
set temp_dir (mktemp -d)
set base_dir "$temp_dir/it's \$HOME (2024)/"
mkdir -p $base_dir/.git
touch $base_dir/{visible,ignored,.hidden,.git/config}
echo ignored >$base_dir/.ignore

mock commandline --current-token "echo \$base_dir"
mock commandline \* ""

# hits the toggle key twice the way fzf does, recording the prompt and list of files after each time
function fzf
    set bind_regex '^--bind=ctrl-alt-a:transform-prompt\(([^)]*)\)\+reload:(.*)'
    set cmds (string match --regex --groups-only -- $bind_regex $argv)
    set --local --export FZF_PROMPT (string match --regex --groups-only -- '^--prompt=(.*)' $argv)
    set --global original_prompt $FZF_PROMPT
    for i in 1 2
        set FZF_PROMPT (eval $cmds[1])
        set --global --append prompts $FZF_PROMPT
        # remove the ANSI escape codes added by fd
        set --global --append lists (eval $cmds[2] | string replace --all --regex '\e\[[\d;]*m' '' | sort | string join ' ')
    end
end

_fzf_search_directory
@test "toggling on lists hidden and ignored files but not the contents of .git" "$lists[1]" = ".hidden .ignore ignored visible"
@test "toggling on is reflected in the prompt" "$prompts[1]" = "[all] $original_prompt"
@test "toggling off lists only visible files" "$lists[2]" = visible
@test "toggling off restores the prompt" "$prompts[2]" = "$original_prompt"

set --erase --global prompts lists
set --global fzf_fd_opts --hidden --no-ignore --exclude=visible
_fzf_search_directory
@test "toggling respects fzf_fd_opts" "$lists[1]" = ".hidden .ignore ignored"

rm -r $temp_dir
