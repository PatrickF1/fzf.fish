source (status dirname)/_resources/mock.fish

set file café_non_ascii.txt
echo a-very-unique-line >$file
git add --intent-to-add $file
mock commandline \* ""
mock commandline "--current-token --replace --" "echo \$argv"
set --export --append FZF_DEFAULT_OPTS "--filter='non_ascii'"

set actual (_fzf_search_git_status)
@test "outputs non-ASCII paths verbatim" "$actual" = $file

git rm --quiet --cached $file
rm $file
