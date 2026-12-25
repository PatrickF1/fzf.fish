function _fzf_list_files --description "Execute the fd command passed in, including hidden and ignored files if fzf's current prompt has an [all] prefix. Meant to be executed by fzf."
    set -f fd_cmd $argv
    if string match --quiet '[all] *' -- $FZF_PROMPT
        set --append fd_cmd --hidden --no-ignore --exclude=.git
    end
    $fd_cmd 2>/dev/null
end
