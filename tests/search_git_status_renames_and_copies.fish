source (status dirname)/_resources/mock.fish

mock commandline \* ""
mock commandline "--current-token --replace --" "echo \$argv"
mock git -c "echo \$status_line" # git status is called with -c options before the subcommand
set fzf_git_status_opts --select-1

for status_line in "R  old.txt -> new.txt" " R old.txt -> new.txt" "C  old.txt -> new.txt"
    set --global status_line $status_line
    @test "outputs only the new path for '$status_line'" (_fzf_search_git_status) = new.txt
end
