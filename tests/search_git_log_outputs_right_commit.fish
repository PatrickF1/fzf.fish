# print each argument on its own line so that the test fails if the hashes aren't joined into one argument
function commandline
    contains -- --replace $argv && printf '%s\n' $argv[3..]
end
set --export --append FZF_DEFAULT_OPTS "--filter=''" # automatically select all input lines sent to fzf

# CI only pulls the latest commit, so create a repository with multiple commits to select
cd (mktemp -d)
git init --quiet
for message in first second
    git -c user.name=test -c user.email=test@example.com -c commit.gpgsign=false \
        commit --quiet --allow-empty --message=$message
end

set expected (git log --format=%H | string join ' ')
@test "outputs the full hashes of all selected commits, separated by spaces" "$(_fzf_search_git_log)" = "$expected"
