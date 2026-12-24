set executed_file (mktemp -u)
set dir (mktemp -d)
# if not escaped, executes touch when previewed
set file "$dir/it's'; touch $(path basename $executed_file); '.txt"
echo a-very-unique-line >$file
mkdir "$dir/it's a dir"
touch "$dir/it's a dir/nested_file"

set fzf_preview_file_cmd cat
@test "custom file preview command receives path with special characters" (_fzf_preview_file $file) = a-very-unique-line
@test "does not execute code in file names" ! -e (path basename $executed_file)

set fzf_preview_dir_cmd ls
@test "custom directory preview command receives path with special characters" (_fzf_preview_file "$dir/it's a dir") = nested_file

rm -r $dir
