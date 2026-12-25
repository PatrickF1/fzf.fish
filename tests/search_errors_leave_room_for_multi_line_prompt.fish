source (status dirname)/_resources/mock.fish

mock fzf \* "" # do nothing if we reach fzf so we don't get stuck
mock commandline \* ""
mock commandline --line "echo 1"

# simulate a multi-line prompt, which __fish_echo measures by calling fish_prompt
function fish_prompt
    printf '%s\n' "line 1" "line 2" "line 3"
end

# Repainting moves the cursor up to the first line of the prompt, so an error is overwritten unless it is
# followed by an empty line for each additional line in the prompt. The search functions rely on __fish_echo to
# print the error, then those empty lines, and then repaint. __fish_echo is private to fish, so if this test
# fails on a new version of fish, check whether __fish_echo was changed or removed.
cd (mktemp -d) # not a git repository
for cmd in _fzf_search_git_log _fzf_search_git_status _fzf_search_variables
    set output ($cmd 2>&1)
    @test "$cmd outputs an error" (string match --quiet "*$cmd*" -- $output[1]) $status -eq 0
    @test "$cmd leaves room for the prompt after the error" (count $output) -eq 3
end
