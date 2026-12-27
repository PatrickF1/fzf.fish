# print each argument on its own line so that the test fails if the pids aren't joined into one argument
function commandline
    contains -- --replace $argv && printf '%s\n' $argv[4..]
end
set --export --append FZF_DEFAULT_OPTS "--filter=''" # automatically select all input lines sent to fzf

string match --regex --quiet '^\d+( \d+)+$' "$(_fzf_search_processes)"
@test "outputs only the pids of all selected processes, separated by spaces" $status -eq 0
