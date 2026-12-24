# complete -C evaluates the completion below with its argument as the command line, so that
# _fzf_search_directory reads a real command line without needing an interactive session
complete --command probe --no-files --arguments "(_fzf_search_directory)"

set --global fzf_args_file (mktemp)
function fzf
    printf '%s\n' $argv >$fzf_args_file
    return 1
end

# prints errors and the arguments passed to fzf when Search Directory is executed on the command line
function search_from --argument-names command_line
    echo -n >$fzf_args_file
    complete -C "$command_line" 2>&1 >/dev/null
    string match --regex -- '^--(?:query|prompt)=.*' <$fzf_args_file
end

set --global target tests
@test "expands variables in base directory" (search_from 'probe $target/') = "--prompt=Directory tests/> "
@test "expands ~ in base directory" (search_from "probe ~/") = "--prompt=Directory $HOME/> "
@test "removes quotes" "$(search_from 'probe "file 1.txt"')" = "--prompt=Directory> "\n"--query=file 1.txt"
@test "tolerates unclosed quotes" "$(search_from 'probe "file 1')" = "--prompt=Directory> "\n"--query=file 1"
@test "tolerates wildcards without matches" "$(search_from 'probe *.nonexistent')" = "--prompt=Directory> "\n"--query=*.nonexistent"
@test "has an empty query if there is no token" "$(search_from 'probe ')" = "--prompt=Directory> "\n"--query="

set executed_file (mktemp -u)
search_from "probe \$(touch $executed_file)" >/dev/null
@test "does not execute command substitutions" ! -e $executed_file

rm $fzf_args_file
