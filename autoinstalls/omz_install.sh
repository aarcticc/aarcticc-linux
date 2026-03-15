#! /usr/bin/env bash

if [[ $EUID -ne 0]]; then
    echo "This script must be run as root. Use sudo."
    exit 1
fi

# -- Install Oh My Zsh --------------------------------------

# check if git is installed
# 'if(git version > v2.4.11 || wget is installed)
#     sh -c "$(wget -O- https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
# else
#     install/update wget or git whatevers not correct'

