set orig_dir $PWD
cd (mktemp -d)
echo a-very-unique-line >-n.txt
mkdir -- -dir
touch -- -dir/nested_file

string match --quiet --entire a-very-unique-line (_fzf_preview_file -n.txt)
@test "previews file whose name begins with a dash" $status -eq 0
@test "previews directory whose name begins with a dash" (_fzf_preview_file -dir) = nested_file

set fzf_preview_file_cmd cat
@test "passes custom preview command a path that isn't mistaken for an option" (_fzf_preview_file -n.txt) = a-very-unique-line

set temp_dir $PWD
cd $orig_dir
rm -r $temp_dir
