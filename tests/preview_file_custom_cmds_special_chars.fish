set dir (mktemp -d)
echo a-very-unique-line >"$dir/it's.txt"
mkdir "$dir/it's a dir"
touch "$dir/it's a dir/nested_file"

set fzf_preview_file_cmd cat
@test "custom file preview command receives path with special characters" (_fzf_preview_file "$dir/it's.txt") = a-very-unique-line

set fzf_preview_dir_cmd ls
@test "custom directory preview command receives path with special characters" (_fzf_preview_file "$dir/it's a dir") = nested_file

# file names can't contain slashes, so the injected command creates a file in the current directory
set orig_dir $PWD
cd $dir
set malicious_file "x'; touch executed; '.txt"
touch $malicious_file
_fzf_preview_file $malicious_file
@test "does not execute code in file names" ! -e executed

cd $orig_dir
rm -r $dir
