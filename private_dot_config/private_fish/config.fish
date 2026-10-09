if status is-interactive
    # Commands to run in interactive sessions can go here
end



# ${UserConfigDir}/fish/config.fish
set -Ux CARAPACE_BRIDGES 'zsh,fish,bash,inshellisense' # optional
carapace _carapace | source
zoxide init fish --cmd cd | source
direnv hook fish | source
