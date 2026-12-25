source (status dirname)/_resources/mock.fish

mock fzf \* "" # do nothing if we reach fzf so we don't get stuck
mock commandline \* ""
mock commandline --line "echo 1"

function fish_prompt
    printf '%s\n' "line 1" "line 2" "line 3"
end

# repainting moves the cursor up to the first line of the prompt, so the error
# must be followed by an empty line for each additional line in the prompt
cd (mktemp -d) # not a git repository
for cmd in _fzf_search_git_log _fzf_search_git_status _fzf_search_variables
    set output ($cmd 2>&1)
    @test "$cmd outputs an error" (string match --quiet "*$cmd*" -- $output[1]) $status -eq 0
    @test "$cmd leaves room for the prompt after the error" (count $output) -eq 3
end
