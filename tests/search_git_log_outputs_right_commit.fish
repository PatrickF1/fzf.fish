# print each argument on its own line so that the test fails if the hashes aren't joined into one argument
function commandline
    if contains -- --replace $argv
        printf '%s\n' $argv[3..]
    else
        echo # the current token is empty
    end
end

# Simulate selecting every commit by giving fzf one at a time to automatically select.
# --filter would select all of them at once, but fzf ignores --accept-nth in filter mode before 0.68.0.
function fzf
    while read --local commit
        echo $commit | command fzf --select-1 --exit-0 $argv
    end
end

# CI only pulls the latest commit, so create a repository with multiple commits to select
cd (mktemp -d)
git init --quiet
for message in first second
    git -c user.name=test -c user.email=test@example.com -c commit.gpgsign=false \
        commit --quiet --allow-empty --message=$message
end

set expected (git log --format=%H | string join ' ')
@test "outputs the full hashes of all selected commits, separated by spaces" "$(_fzf_search_git_log)" = "$expected"
