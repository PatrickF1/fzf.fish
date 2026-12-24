source (status dirname)/_resources/mock.fish

set file tests/_resources/user_config.txt
touch $file
mock commandline \* ""
mock commandline "--current-token --replace --" "echo \$argv"

set --export GIT_CONFIG_COUNT 2
set --export GIT_CONFIG_KEY_0 status.branch
set --export GIT_CONFIG_VALUE_0 true
set --export GIT_CONFIG_KEY_1 status.relativePaths
set --export GIT_CONFIG_VALUE_1 false

# the branch line starts with ##
set fzf_git_status_opts --nth=1 "--filter=##"
@test "excludes the branch line when status.branch is true" -z (_fzf_search_git_status | string collect --allow-empty)

set fzf_git_status_opts --filter=user_config.txt
cd tests/_resources
@test "outputs relative paths when status.relativePaths is false" (_fzf_search_git_status) = user_config.txt

rm user_config.txt
