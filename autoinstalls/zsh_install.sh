#! /usr/bin/env bash

if [[ $EUID -ne 0 ]]; then
    echo "This script must be run as root. Use sudo."
    exit 1
fi

# -- Install Zsh --------------------------------------------
# install it for the current user
# 'dnf install zsh'


# when installation is finished
# 'chsh $USER'

