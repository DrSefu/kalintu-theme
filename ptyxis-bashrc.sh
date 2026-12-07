#!/usr/bin/env bash
# Keep the user's Bash setup and use Ubuntu's single-line prompt in Ptyxis.
if [[ -r "$HOME/.bashrc" ]]; then
    source "$HOME/.bashrc"
fi

# shellcheck disable=SC2154 # Debian defines this optional prompt variable.
PS1='${debian_chroot:+($debian_chroot)}\[\e[01;32m\]\u@\h\[\e[00m\]:\[\e[01;34m\]\w\[\e[00m\]\$ '
