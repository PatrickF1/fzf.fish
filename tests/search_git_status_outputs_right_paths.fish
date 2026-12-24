source (status dirname)/_resources/mock.fish

set files "filename_with_*.txt" "filename with space.csv" 'filename_with_$HOME.txt' "filename_with_'quote.txt" 'filename with "quotes" and \.txt' tests/_resources/nestedfilename
touch $files
mock commandline \* ""
# print one path per line, parsed the way fish would parse the command line
mock commandline "--current-token --replace --" "eval printf '%s\\\\n' \$argv"
set --export --append FZF_DEFAULT_OPTS "--exact --filter='filename'"

set actual (_fzf_search_git_status)
@test "outputs paths that fish parses as the selected files" "$(string join \n $actual | sort | string collect)" = "$(string join \n $files | sort | string collect)"

rm $files
