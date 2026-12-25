fzf_configure_bindings --directory=ctrl-a --history=
# Fisher sources conf.d files in the current shell when updating a plugin
source conf.d/fzf.fish

@test "keeps custom bindings when conf.d is sourced again" (bind ctrl-a | string match --quiet --entire _fzf_search_directory) $status -eq 0
@test "doesn't reinstall default bindings when conf.d is sourced again" (bind --user | string match --quiet --entire --regex 'ctrl-alt-f|_fzf_search_history') $status -ne 0
