function _fzf_search_git_status --description "Search the output of git status. Replace the current token with the selected file paths."
    if not git rev-parse --git-dir >/dev/null 2>&1
        # __fish_echo also repaints, leaving room for multi-line prompts so that they don't overwrite the message
        __fish_echo echo '_fzf_search_git_status: Not in a git repository.'
    else
        set -f preview_cmd '_fzf_preview_changed_file {}'
        if set --query fzf_diff_highlighter
            set preview_cmd "$preview_cmd | $fzf_diff_highlighter"
        end

        set -f selected_lines (
            # color.status=always: use colors even though output is sent to a pipe
            # core.quotePath=false: fish does not decode the octal escapes git otherwise uses for non-ASCII paths
            # status.branch=false: every line must be a changed file, not the branch name
            # status.relativePaths=true: paths must resolve from the current directory
            git -c color.status=always \
                -c core.quotePath=false \
                -c status.branch=false \
                -c status.relativePaths=true \
                status --short |
            _fzf_wrapper --ansi \
                --multi \
                --prompt="Git Status> " \
                --query=(commandline --current-token) \
                --preview=$preview_cmd \
                --nth="2.." \
                $fzf_git_status_opts
        )
        if test $status -eq 0
            set -f selected_paths

            for line in $selected_lines
                # for renames and copies, use the new path
                set --append selected_paths (_fzf_extract_git_status_paths $line)[-1]
            end

            commandline --current-token --replace -- (string escape -- $selected_paths | string join ' ')
        end

        commandline --function repaint
    end
end
