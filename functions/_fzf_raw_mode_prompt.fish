function _fzf_raw_mode_prompt --description "Output fzf's current prompt, with a [raw] prefix if raw mode is on. Meant to be executed by fzf after toggling raw mode."
    # fzf exports FZF_RAW only while raw mode is on. Its value is about the current item so isn't relevant here.
    if set --query FZF_RAW
        echo "[raw] $FZF_PROMPT"
    else
        string replace --regex '^\[raw\] ' '' -- $FZF_PROMPT
    end
end
