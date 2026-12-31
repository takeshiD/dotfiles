if command -v dircolors > /dev/null 2>&1; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

if command -v lsd > /dev/null 2>&1; then
    alias ls='lsd -a'
    alias ll='lsd -la'
    alias la='lsd -la --tree --depth 2'
else
    # alias ls='ls'
    alias ll='ls -alF'
fi

if command -v bat > /dev/null 2>&1; then
    alias cat='bat'
fi

if command -v man > /dev/null 2>&1; then
    alias man='batman'
fi

if command -v taskwarrior-tui > /dev/null 2>&1; then
    alias tt='taskwarrior-tui'
fi

alias cdr='cd $(git rev-parse --show-toplevel)'

if command -v lazygit > /dev/null 2>&1; then
    alias lg='lazygit'
fi
