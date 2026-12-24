set expected (_fzf_configure_bindings_help | string collect)

for option in -h --help
    set actual (fzf_configure_bindings $option | string collect)
    @test "fzf_configure_bindings $option prints help" "$actual" = "$expected"
end
