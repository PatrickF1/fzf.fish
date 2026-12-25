function _fzf_toggle_all_prompt --description "Output fzf's current prompt, removing the [all] prefix if it's there and adding it if not. Meant to be executed by fzf."
    if string match --quiet '[all] *' -- $FZF_PROMPT
        # without --all, only the first match, which is the prefix, is removed
        string replace '[all] ' '' -- $FZF_PROMPT
    else
        echo "[all] $FZF_PROMPT"
    end
end
