source (status dirname)/_resources/mock.fish

mock commandline \* ""

# instead of opening fzf, record the binding it would use for the toggle key, which is the last one passed to it
function fzf
    set --global binding (string match -- "--bind=ctrl-alt-a:*" $argv)[-1]
end

set fzf_directory_opts --bind=ctrl-alt-a:select-all
_fzf_search_directory
@test "fzf_directory_opts can override the toggle key" "$binding" = --bind=ctrl-alt-a:select-all
