source (status dirname)/_resources/mock.fish

# Set up a directory with one file of each kind: visible, hidden, ignored by fd, and inside .git.
# The special characters in its name test that it's escaped in the command that reloads the list.
set temp_dir (mktemp -d)
set base_dir "$temp_dir/it's \$HOME (2024)/"
mkdir -p $base_dir/.git
touch $base_dir/{visible,ignored,.hidden,.git/config}
echo ignored >$base_dir/.ignore

# each search below sets token to choose the directory that is searched
mock commandline --current-token "echo \$token"
mock commandline \* ""

# Instead of opening fzf, simulate hitting the toggle key twice: first to toggle on, then to toggle off.
# After each hit, append the resulting prompt to $prompts and the resulting list of files to $lists.
function fzf
    set --global prompts
    set --global lists

    # extract the two commands that the key executes: cmds[1] outputs the new prompt and cmds[2] the new list
    set bind_regex '^--bind=ctrl-alt-a:transform-prompt\(([^)]*)\)\+reload:(.*)'
    set cmds (string match --regex --groups-only -- $bind_regex $argv)

    # like fzf, export the current prompt to the commands
    set --local --export FZF_PROMPT (string match --regex --groups-only -- '^--prompt=(.*)' $argv)
    set --global original_prompt $FZF_PROMPT

    for i in 1 2
        # the prompt must be updated first because the command that reloads the list depends on it
        set FZF_PROMPT (eval $cmds[1])
        set --append prompts $FZF_PROMPT
        # remove the ANSI escape codes added by fd
        set --append lists (eval $cmds[2] | string replace --all --regex '\e\[[\d;]*m' '' | sort | string join ' ')
    end
end

# search a base directory
set token $base_dir
_fzf_search_directory
@test "toggling on lists hidden and ignored files but not the contents of .git" "$lists[1]" = ".hidden .ignore ignored visible"
@test "toggling on is reflected in the prompt" "$prompts[1]" = "[all] $original_prompt"
@test "toggling off lists only visible files" "$lists[2]" = visible
@test "toggling off restores the prompt" "$prompts[2]" = "$original_prompt"

# Search the same base directory with custom fd options. The first two are also added by toggling on, so this
# tests that fd accepts them twice. The last one should still exclude the visible file.
set fzf_fd_opts --hidden --no-ignore --exclude=visible
_fzf_search_directory
@test "toggling respects fzf_fd_opts" "$lists[1]" = ".hidden .ignore ignored"
set --erase fzf_fd_opts

# search the current directory, which is what happens when the current token isn't a directory
set token ""
cd $base_dir
_fzf_search_directory
@test "toggling on works without a base directory" "$lists[1]" = ".hidden .ignore ignored visible"
@test "toggling off works without a base directory" "$lists[2]" = visible
cd -

rm -r $temp_dir
