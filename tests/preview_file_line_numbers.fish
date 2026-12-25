set file (mktemp)
echo a-very-unique-line >$file

# piped because fzf reads the output of preview commands through a pipe rather than a terminal
set actual (_fzf_preview_file $file | string replace --all --regex '\e\[[\d;]*m' '' | string trim)
@test "shows line numbers when previewing files" "$actual" = "1 a-very-unique-line"

rm $file
