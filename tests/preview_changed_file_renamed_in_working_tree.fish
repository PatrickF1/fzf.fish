set orig_path "tests/_resources/alphabet 26 lines.txt"
set renamed_path tests/_resources/alphabet.txt
set added_line a-very-unique-line
mv $orig_path $renamed_path
echo $added_line >>$renamed_path
git add --intent-to-add $renamed_path

set output (_fzf_preview_changed_file " R \"$orig_path\" -> $renamed_path")

# "aaaaaaaaaa" is the first line in the file
string match --entire --quiet $added_line $output &&
    not string match --entire aaaaaaaaaa $output
@test "shows only the modifications made to a file renamed in the working tree" $status -eq 0

git rm --quiet --cached $renamed_path
mv $renamed_path $orig_path
git restore $orig_path
