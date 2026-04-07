# Completion function
_mixo_completion() {
    # This function will handle tab completion for mixopen command
    local cur
    cur="${COMP_WORDS[COMP_CWORD]}"

    # Check if we need to complete a file/directory path
    if [[ "$cur" == /* ]]; then
        # If starting with '/', complete the absolute paths
        COMPREPLY=( $(compgen -f -- "$cur") )
    elif [[ "$cur" == ~* ]]; then
        # If starting with '~', complete paths inside the home directory
        COMPREPLY=( $(compgen -f -- "$cur") )
    else
        # Otherwise complete relative paths
        COMPREPLY=( $(compgen -f -- "$cur") )
    fi
}

# Bind the completion function to mixopen
complete -F _mixo_completion mixopen
