source (status dirname)/_resources/mock.fish

# the current token is empty so the current directory is searched
mock commandline --current-token ""
mock commandline "--current-token --replace --" "echo \$argv"
mock commandline \* ""
set --export --append FZF_DEFAULT_OPTS "--filter=''" # automatically select all input lines sent to fzf

cd "tests/_resources/multi word dir"
set actual (_fzf_search_directory)
@test "inserts paths relative to the current directory if there is no base directory" "$actual" = "'file 1.txt' 'file 2.txt'"
