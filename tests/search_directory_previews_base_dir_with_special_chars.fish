source (status dirname)/_resources/mock.fish

set base_dir (mktemp -d)/"it's \$HOME (2024)/"
mkdir $base_dir
echo a-very-unique-line >$base_dir/file.txt

mock commandline --current-token "echo \$base_dir"
mock commandline \* ""
function fzf
    # execute the preview command the way fzf does, with {} replaced by a quoted path
    set preview_cmd (string match --regex --groups-only -- '^--preview=(.*)' $argv)
    set --global preview_output (eval (string replace -- '{}' "'file.txt'" $preview_cmd))
end

_fzf_search_directory
string match --quiet --entire a-very-unique-line $preview_output
@test "previews files in a base directory with special characters" $status -eq 0

rm -r (path dirname $base_dir)
