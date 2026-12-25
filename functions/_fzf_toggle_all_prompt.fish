# helper function for _fzf_search_directory
function _fzf_toggle_all_prompt --description "Print fzf's current prompt with the [all] prefix removed if it has one and added if not."
    # fzf stores its current prompt in FZF_PROMPT, which it exports to the commands it executes
    if string match --quiet '[all] *' -- $FZF_PROMPT
        # without --all, only the first match, which is the prefix, is removed
        string replace '[all] ' '' -- $FZF_PROMPT
    else
        echo "[all] $FZF_PROMPT"
    end
end
