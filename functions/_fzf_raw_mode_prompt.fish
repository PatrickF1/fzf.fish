function _fzf_raw_mode_prompt --description "Output fzf's current prompt, with a [raw] prefix if raw mode is on. Meant to be executed by fzf after toggling raw mode."
    # fzf sets FZF_RAW only while raw mode is on: to 1 if the highlighted item matches the query and 0 if not.
    # So check whether it's set, ignoring the value.
    if set --query FZF_RAW
        echo "[raw] $FZF_PROMPT"
    else
        string replace --regex '^\[raw\] ' '' -- $FZF_PROMPT
    end
end
