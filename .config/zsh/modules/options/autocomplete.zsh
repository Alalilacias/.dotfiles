# Standard completion: Tab opens a navigable menu, matching is case-insensitive.
zmodload zsh/complist
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

bindkey '^[[Z' reverse-menu-complete

# Right arrow / End accept the suggestion by default; Ctrl-Space does too.
(( $+widgets[autosuggest-accept] )) && bindkey '^ ' autosuggest-accept
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=40
