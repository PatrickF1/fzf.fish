# fzf can't see unexported variables, so the wrapper should treat them as if they were not set
set --erase FZF_DEFAULT_OPTS
set --erase FZF_DEFAULT_OPTS_FILE
set --global --unexport FZF_DEFAULT_OPTS --no-mouse
function fzf
    env | string match "FZF_DEFAULT_OPTS=*"
end

set actual (_fzf_wrapper)
@test "sets defaults if FZF_DEFAULT_OPTS isn't exported" (string match --quiet -- "*--cycle*" "$actual") $status -eq 0
@test "doesn't clobber unexported FZF_DEFAULT_OPTS" "$FZF_DEFAULT_OPTS" = --no-mouse
@test "doesn't export unexported FZF_DEFAULT_OPTS" (set --query --export FZF_DEFAULT_OPTS) $status -eq 1
