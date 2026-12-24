# helper for _fzf_search_git_status and _fzf_preview_changed_file
# arg should be a line from git status --short
function _fzf_extract_git_status_paths --argument-names path_status --description "Print the unquoted paths in a line of git status --short, one per line. Renames and copies have two: the original path, then the new one."
    # git quotes any path containing a space, so an unquoted path ends at the next space
    set -f quoted_paths (
        string sub --start 4 -- $path_status |
        string match --all --regex '"(?:[^"\\\\]|\\\\.)*"|[^ ]+' |
        string match --invert -- '->'
    )

    for path in $quoted_paths
        if string match --quiet -- '"*' $path
            # git escapes quoted paths the way C does, which is what %b decodes and string unescape does not
            printf '%b\n' (string sub --start 2 --end -1 -- $path)
        else
            echo -- $path
        end
    end
end
