source (status dirname)/_resources/mock.fish

set fish_history test
set history_file_path $XDG_DATA_HOME/fish/test_history
mkdir -p (path dirname $history_file_path)
printf "%s" "- cmd: echo 'name\nkey │ value'
  when: 1612201487" >$history_file_path

mock commandline "--replace --" "echo \$argv"
mock commandline \* ""
set --export --append FZF_DEFAULT_OPTS --select-1

set actual (_fzf_search_history)
# newlines don't appear in what is passed to the mock of commandline --replace --
set expected "echo 'name key │ value'"
@test "doesn't erase text before box drawing char in later lines of a command" "$actual" = "$expected"

rm $history_file_path
