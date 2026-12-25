function _fzf_search_directory --description "Search the current directory. Replace the current token with the selected file paths."
    # Directly use fd binary to avoid output buffering delay caused by a fd alias, if any.
    # Debian-based distros install fd as fdfind and the fd package is something else, so
    # check for fdfind first. Fall back to "fd" for a clear error message.
    set -f fd_cmd (command -v fdfind || command -v fd  || echo "fd")
    set -f --append fd_cmd --color=always $fzf_fd_opts

    set -f fzf_arguments --multi --ansi $fzf_directory_opts
    # --tokens-expanded expands variables and ~ and removes quotes. Unlike eval, it doesn't execute command
    # substitutions or fail on incomplete syntax. A wildcard can expand to multiple tokens, hence the string join.
    set -f token (commandline --current-token --tokens-expanded | string join ' ')

    # If the current token is a directory and has a trailing slash,
    # then use it as fd's base directory.
    if string match --quiet -- "*/" "$token" && test -d "$token"
        set --append fd_cmd --base-directory=$token
        # use the directory name as fzf's prompt to indicate the search is limited to that directory
        set --prepend fzf_arguments --prompt="Directory $token> " --preview="_fzf_preview_file $(string escape -- $token){}"
        # fd outputs paths relative to its base directory
        set -f path_prefix $token
    else
        set --prepend fzf_arguments --prompt="Directory> " --query="$token" --preview='_fzf_preview_file {}'
        set -f path_prefix ""
    end

    # Bind a key that toggles whether hidden and ignored files are listed. fzf can't store variables, so an
    # "[all] " prefix in the prompt records that they are. The key executes two commands in order, and fzf passes
    # each of them the current prompt as FZF_PROMPT:
    # 1. toggle_prompt_cmd outputs the new prompt, removing the prefix if it's there and adding it if not
    # 2. reload_cmd outputs the new list of files, including hidden and ignored files only if the new prompt
    #    has the prefix
    set -f toggle_prompt_cmd 'string replace --regex --filter "^\[all\] " "" -- $FZF_PROMPT; or echo "[all] $FZF_PROMPT"'
    set -f list_cmd (string escape -- $fd_cmd | string join ' ')
    set -f reload_cmd "if string match --quiet '[all] *' -- \$FZF_PROMPT; $list_cmd --hidden --no-ignore --exclude=.git; else; $list_cmd; end 2>/dev/null"
    # reload must be last and use a colon because reload_cmd can contain parentheses
    set --prepend fzf_arguments \
        --header="Ctrl+Alt+A to toggle hidden and ignored files" \
        --bind="ctrl-alt-a:transform-prompt($toggle_prompt_cmd)+reload:$reload_cmd"

    set -f file_paths_selected $path_prefix($fd_cmd 2>/dev/null | _fzf_wrapper $fzf_arguments)

    if test $status -eq 0
        commandline --current-token --replace -- (string escape -- $file_paths_selected | string join ' ')
    end

    commandline --function repaint
end
