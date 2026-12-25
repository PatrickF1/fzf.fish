# helper function for _fzf_search_directory and _fzf_search_git_status
function _fzf_preview_file --argument-names file_path --description "Print a preview for the given file based on its file type."
    # prevent preview commands from mistaking the path for an option
    if string match --quiet -- '-*' $file_path
        set file_path ./$file_path
    end

    if test -L "$file_path" # symlink
        # notify user and recurse on the target of the symlink, which can be any of these file types
        set -l target_path (realpath "$file_path")

        set_color yellow
        echo "'$file_path' is a symlink to '$target_path'."
        set_color normal

        _fzf_preview_file "$target_path"
    else if test -f "$file_path" # regular file
        if set --query fzf_preview_file_cmd
            # escape file_path so that eval treats it as a single arg and doesn't execute any of it
            eval "$fzf_preview_file_cmd $(string escape -- $file_path)"
        else
            # Debian-based distros install bat as batcat, so check for batcat first.
            # Fall back to "bat" for a clear error message.
            set -f bat_cmd (command -v batcat || command -v bat || echo "bat")
            $bat_cmd --style=numbers --color=always --decorations=always "$file_path"
        end
    else if test -d "$file_path" # directory
        if set --query fzf_preview_dir_cmd
            # see above
            eval "$fzf_preview_dir_cmd $(string escape -- $file_path)"
        else
            # -A list hidden files as well, except for . and ..
            # -F helps classify files by appending symbols after the file name
            command ls -A -F "$file_path"
        end
    else if test -c "$file_path"
        _fzf_report_file_type "$file_path" "character device file"
    else if test -b "$file_path"
        _fzf_report_file_type "$file_path" "block device file"
    else if test -S "$file_path"
        _fzf_report_file_type "$file_path" socket
    else if test -p "$file_path"
        _fzf_report_file_type "$file_path" "named pipe"
    else
        echo "$file_path doesn't exist." >&2
    end
end
