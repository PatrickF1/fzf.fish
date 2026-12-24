source (status dirname)/_resources/mock.fish

mock git diff "echo \$argv"

string match --quiet --entire -- "-- it's.txt" (_fzf_preview_changed_file " M it's.txt")
@test "previews path containing a single quote" $status -eq 0

string match --quiet --entire -- '-- a "b" \c.txt' (_fzf_preview_changed_file ' M "a \"b\" \\\\c.txt"')
@test "previews path containing characters that git escapes" $status -eq 0
