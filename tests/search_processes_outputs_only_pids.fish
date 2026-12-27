# print each argument on its own line so that the test fails if the pids aren't joined into one argument
function commandline
    if contains -- --replace $argv
        printf '%s\n' $argv[4..]
    else
        echo # the current token is empty
    end
end

# Simulate selecting the first two processes by giving fzf one at a time to automatically select.
# --filter would select all of them at once, but fzf ignores --accept-nth in filter mode before 0.68.0.
function fzf
    read --local header
    for i in 1 2
        read --local process
        printf '%s\n' $header $process | command fzf --select-1 --exit-0 $argv
    end
end

string match --regex --quiet '^\d+ \d+$' "$(_fzf_search_processes)"
@test "outputs only the pids of all selected processes, separated by spaces" $status -eq 0
