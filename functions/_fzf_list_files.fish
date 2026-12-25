# helper function for _fzf_search_directory
# args should be an fd command, e.g. fd --color=always
function _fzf_list_files --description "Execute the given fd command, including hidden and ignored files if fzf's current prompt has the [all] prefix."
    set -f fd_cmd $argv
    # fzf stores its current prompt in FZF_PROMPT, which it exports to the commands it executes
    if string match --quiet '[all] *' -- $FZF_PROMPT
        set --append fd_cmd --hidden --no-ignore --exclude=.git
    end
    $fd_cmd 2>/dev/null
end
