#!/usr/bin/env fish

# If you come from bash you might have to change your $PATH.
fish_add_path $HOME/bin $HOME/.local/bin /usr/local/bin $HOME/.nix-profile/bin

# MANPATH 处理（若 MANPATH 未定义，则设为空）
if not set -q MANPATH
    set MANPATH ""
end
set -gx MANPATH "/usr/local/man:$MANPATH"

set -gx LANG en_US.UTF-8
set -gx LANGUAGE en_US.UTF-8

# Preferred editor for local and remote sessions
if set -q SSH_CONNECTION
    set -gx VISUAL vim
    set -gx EDITOR vim
else
    set -gx VISUAL nvim
    set -gx EDITOR nvim
end

# enable mouse control for less
# set -gx LESS '--mouse'

# chezetc env
fish_add_path $HOME/.chezetc

# dotnet env
fish_add_path $HOME/.dotnet/tools

# go env
set -gx GOPATH "$HOME/.local/share/go"
# set -gx GOBIN $HOME/.local/share/go/bin   # 若需启用
fish_add_path $GOPATH/bin

# cargo 
fish_add_path --prepend $HOME/.cargo/bin   # --prepend 确保在最前面

# electron mirror
set -gx ELECTRON_MIRROR "https://npmmirror.com/mirrors/electron/"

# nvm (commented)
# source /usr/share/nvm/init-nvm.sh

# fvm and flutter
set -gx FVM_FLUTTER_URL "https://mirrors.cernet.edu.cn/flutter-sdk.git"
set -gx FLUTTER_STORAGE_BASE_URL "https://mirrors.cernet.edu.cn/flutter"
fish_add_path $HOME/fvm/default/bin
fish_add_path $HOME/.pub-cache/bin

# py env (commented)
# set -gx PYENV_ROOT "$HOME/.pyenv"
# pyenv init - | source   # Fish 中替代 eval

# gpg as ssh-agent (commented)
# set -gx GPG_TTY (tty)
# set -gx SSH_AUTH_SOCK (gpgconf --list-dirs agent-ssh-socket)
# echo UPDATESTARTUPTTY | gpg-connect-agent 1> /dev/null

# bitwarden as ssh-agent 
# set -gx SSH_AUTH_SOCK $HOME/.bitwarden-ssh-agent.sock

# rbw as ssh-agent
set -gx SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket"


set -gx LIBVIRT_DEFAULT_URI "qemu:///system"

set -gx QML_IMPORT_PATH "/usr/lib/qt6/qml"


# Nvidia hardware acceleration (commented)
# set -gx VDPAU_DRIVER nvidia

set -x RUSTUP_DIST_SERVER https://rsproxy.cn
set -x RUSTUP_UPDATE_ROOT https://rsproxy.cn/rustup



