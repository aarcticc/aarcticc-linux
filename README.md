This is some documentation for how to setup GNU/Linux Fedora how I use at the moment

## Neovim:

### 1. Ensure Prerequisites
  Install Neovim (≥0.5) and Git.
  
  
#### Create the required directory structure:
  ```zsh
  mkdir -p ~/.config/nvim/lua
  ```

### 2. Create plugins.lua
   
#### Open the file with Neovim:
  ```zsh
  nvim ~/.config/nvim/lua/plugins.lua
  ```

#### Paste the following configuration:
  ```lua
    -- Automatically install packer
    local fn = vim.fn
    local install_path = fn.stdpath("data") .. "/site/pack/packer/start/packer.nvim"

    if fn.empty(fn.glob(install_path)) > 0 then
      fn.system({ "git", "clone", "--depth", "1", "https://github.com/wbthomason/packer.nvim", install_path })
      print("Installing packer. Close and reopen Neovim...")
      vim.cmd([[packadd packer.nvim]])
    end

    -- Auto-reload on changes
    vim.cmd([[
      augroup packer_user_config
        autocmd!
        autocmd BufWritePost plugins.lua source <afile> | PackerSync
      augroup end
    ]])

    -- Initialize packer
    local status_ok, packer = pcall(require, "packer")
    if not status_ok then
      return
    end

    packer.init({
      display = {
        open_fn = function()
          return require("packer.util").float({ border = "rounded" })
        end,
      },
    })

    -- Start plugin setup
    return packer.startup(function(use)
      use("wbthomason/packer.nvim") -- Manage packer itself

      -- Add your plugins here
      -- use("nvim-tree/nvim-web-devicons")
      -- use("nvim-lualine/lualine.nvim")

      -- Auto-sync after install
      if packer_bootstrap then
        require("packer").sync()
      end
    end)
```

### 3. Update init.lua
   
#### Ensure your ```~/.config/nvim/init.lua``` includes:

```zsh
require("plugins")
```

### 4. Install Plugins
Save ```plugins.lua``` (:wq). <br>

Open Neovim and run:
  ```:PackerInstall```