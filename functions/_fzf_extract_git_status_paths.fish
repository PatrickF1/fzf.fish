# helper for _fzf_search_git_status and _fzf_preview_changed_file
# arg should be a line from git status --short
function _fzf_extract_git_status_paths --argument-names path_status --description "Print the paths in a line of git status --short, one per line. Renames and copies have two: the original path, then the new one."
    # git quotes any path containing a space, so an unquoted path ends at the next space
    string sub --start 4 -- $path_status |
        string match --all --regex '"(?:[^"\\\\]|\\\\.)*"|[^ ]+' |
        string match --invert -- '->'
end
