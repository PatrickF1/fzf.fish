source (status dirname)/_resources/mock.fish

set fish_history test
set history_file_path $XDG_DATA_HOME/fish/test_history
mkdir -p (path dirname $history_file_path)
printf "%s" "- cmd: z fzf
  when: 1612201432
- cmd: git log
  when: 1612201440
- cmd: git status
  when: 1612201444
- cmd: function select_me\necho I'm just testing\nend
  when: 1612201475
- cmd: git pull
  when: 1612201479
- cmd: cd ~/.local/share/fish/
  when: 1612201487" >$history_file_path
mock commandline "--replace --" "printf %s\n \$argv"
mock commandline \* ""
set --export --append FZF_DEFAULT_OPTS "--filter=git"

set actual (_fzf_search_history)
# for some reason, \n don't appear in what is passed to commandline --replace --, and it's in reverse order
set expected "git pull git status git log"
@test "outputs selected commands without timestamps" "$actual" = "$expected"

rm $history_file_path
