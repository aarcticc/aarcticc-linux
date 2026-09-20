# aarcticc's dotfiles & configs

This is a collection of dotfiles and configs I personally use(d) and view as usefull. If you want to know, on which operating system or distribution the dotfile/config is proven to work, look at the top of the associated install chapter.

### This repository contails dotfiles/configs for:

- [Zsh](#zsh)
- [neovim](#neovim)
- (XFCE in the Future)

## Installation

Most themes are included in this repository aswell, to have them in one place.

>[!NOTE]
>Below are the corresponding install guides, before just blindly pasting commands, make shure to always update your system and at least have some understanding of what you are doing or paste into your terminal.

>[!CAUTION]
>**I do not** advise to enter commands you don't roughly understand or are uncertain if it damages your system! 

## Dependencies

- fun and nerves
- A nerd font, from [nerfonts.com](https://www.nerdfonts.com/font-downloads)
  - Personally recommend [JetBrainsMono Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/JetBrainsMono.zip) 
- [Wget](https://www.gnu.org/software/wget/) or [curl](https://curl.se/) if you prefer
- [git](https://git-scm.com/)
- [Vim](https://www.vim.org/)/[neoVim](https://neovim.io/) or any other editor
- a [brain](https://en.wikipedia.org/wiki/Brain) to think and understand what you do


## Zsh

### Kali-Like Theme

Kali-Like is a [oh-my-zhs](https://ohmyz.sh/) theme, resembling the PS1 promt of the Kali Linux terminal. 
The full documentaion is on [clamy45's repo](https://github.com/clamy54/kali-like-zsh-theme) or in the [kali-like-zsh-theme folder](kali-like-zsh-theme/README.md). 

#### When installing you can use two variants:

- #### Download it from clamy45: 

  - ```wget -O ~/.oh-my-zsh/themes/kali-like.zsh-theme https://raw.githubusercontent.com/clamy54/kali-like-zsh-theme/master/kali-like.zsh-theme```

- #### Download it from this repository:

  - ```wget -O ~/.oh-my-zsh/themes/kali-like.zsh-theme https://raw.githubusercontent.com/aarcticc/configs/master/kali-like-zsh-theme/kali-like.zsh-theme``` 

#### To apply the theme for Zsh:

1. ``` vim ~/.zshrc```

2. Set ```ZSH_THEME="current_theme"``` to ```ZSH_THEME="kali-like"```
   - usually at the beginning of the ```.zshrc``` file 

3. Exit vim by typing ```:wq``` on your keyboard and press return or enter

Aside from the [FiraCode Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/FiraCode.zip), shown in the documention the theme also works with the [JetBrainsMono Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/JetBrainsMono.zip).

## neovim

### soon