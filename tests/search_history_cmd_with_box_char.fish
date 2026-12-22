source (status dirname)/_resources/mock.fish

set fish_history test
set history_file_path $XDG_DATA_HOME/fish/test_history
mkdir -p (path dirname $history_file_path)
printf "%s" "- cmd: echo 'lots of │ chars
  when: 1612201487" >$history_file_path

mock commandline "--replace --" "echo \$argv"
mock commandline \* ""
set --export --append FZF_DEFAULT_OPTS --select-1

set actual (_fzf_search_history)
set expected "echo 'lots of │ chars"
@test "doesn't erase commands containing box drawing char delineator" "$actual" = "$expected"

rm $history_file_path
