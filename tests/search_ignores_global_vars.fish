source (status dirname)/_resources/mock.fish

mock commandline \* ""
mock commandline "--current-token --replace" "echo \$argv"
mock commandline "--current-token --replace --" "echo \$argv"
function fzf
    tail -n 1 # select the last line
end

# same names as variables that the functions append to
set --global commit_hashes leaked
set --global pids_selected leaked

@test "Search Git Log outputs only the selected commit" -z (_fzf_search_git_log | string match --entire leaked)
@test "Search Processes outputs only the selected process" -z (_fzf_search_processes | string match --entire leaked)
