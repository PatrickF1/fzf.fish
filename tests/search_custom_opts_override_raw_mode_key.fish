source (status dirname)/_resources/mock.fish

mock commandline \* ""

# instead of opening fzf, record the binding it would use for the raw mode key, which is the last one passed to it
function fzf
    set --global binding (string match -- "--bind=ctrl-alt-a:*" $argv)[-1]
end

set fzf_git_log_opts --bind=ctrl-alt-a:select-all
_fzf_search_git_log
@test "fzf_git_log_opts can override the raw mode key" "$binding" = --bind=ctrl-alt-a:select-all

set --erase binding
set fzf_history_opts --bind=ctrl-alt-a:select-all
_fzf_search_history
@test "fzf_history_opts can override the raw mode key" "$binding" = --bind=ctrl-alt-a:select-all
