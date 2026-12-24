set bin_dir (mktemp -d)
printf '%s\n' '#!/bin/sh' 'echo executed batcat' >$bin_dir/batcat
chmod +x $bin_dir/batcat
set --prepend PATH $bin_dir

@test "previews files with batcat if installed" (_fzf_preview_file README.md) = "executed batcat"

rm -r $bin_dir
