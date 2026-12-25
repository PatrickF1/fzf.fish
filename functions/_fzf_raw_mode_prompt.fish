# helper function for _fzf_search_git_log and _fzf_search_history
function _fzf_raw_mode_prompt --description "Print fzf's current prompt with the [raw] prefix if raw mode is on and without it if not."
    # fzf stores its current prompt in FZF_PROMPT, which it exports to the commands it executes

    # fzf sets FZF_RAW only while raw mode is on: to 1 if the highlighted item matches the query and 0 if not.
    # So check whether it's set, ignoring the value.
    if set --query FZF_RAW
        echo "[raw] $FZF_PROMPT"
    else
        string replace --regex '^\[raw\] ' '' -- $FZF_PROMPT
    end
end
