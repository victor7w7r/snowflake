{ inputs, ... }:
{
  flake-file.inputs.nixvim.url = "github:nix-community/nixvim";

  den.default = {
    nixos.imports = [ inputs.nixvim.nixosModules.nixvim ];
    darwin.imports = [ inputs.nixvim.nixDarwinModules.nixvim ];

    os = { pkgs, ... }: {
      nixos.imports = [ inputs.nixvim.nixosModules.nixvim ];
      darwin.imports = [ inputs.nixvim.nixDarwinModules.nixvim ];

      programs.nixvim = {
        enable = true;
        package = pkgs.neovim-unwrapped;
        nixpkgs = {
          config.allowUnfree = true;
          source = inputs.nixpkgs;
        };

        defaultEditor = true;
        editorconfig.enable = true;
        viAlias = true;
        vimAlias = true;
        withPython3 = false;
        withRuby = false;
        withNodeJs = false;

        clipboard = {
          providers = {
            wl-copy.enable = true;
            xsel.enable = true;
          };
          register = "unnamedplus";
        };

        globals = {
          autoformat = true;
          mapleader = " ";
          maplocalleader = " ";
          markdown_recommended_style = 0;
        };

        diagnostic.settings = {
          virtual_text = true;
          severity_sort = true;
          float.border = "rounded";
        };

        plugins = {
          lz-n.enable = true;
          lzn-auto-require.enable = true;
          sqlite-lua.enable = true;
        };

        performance.byteCompileLua = {
          enable = true;
          nvimRuntime = true;
          configs = true;
          plugins = true;
        };

        opts = {
          autoindent = true;
          autowrite = true;
          autoread = true;
          backup = false;
          background = "dark";
          breakindent = true;
          completeopt = [
            "menuone"
            "noselect"
            "noinsert"
          ];
          conceallevel = 2;
          confirm = true;
          cursorline = true;
          encoding = "utf-8";
          errorbells = false;
          expandtab = true;
          fileencoding = "utf-8";
          fillchars = "eob: ,fold: ,foldopen:,foldsep: ,foldinner: ,foldclose:";
          foldcolumn = "1";
          foldenable = true;
          foldlevel = 99;
          foldlevelstart = 99;
          foldmethod = "indent";
          grepformat = "%f:%l:%c:%m";
          grepprg = "rg --vimgrep";
          guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20";
          hidden = true;
          hlsearch = true;
          ignorecase = true;
          incsearch = true;
          linebreak = true;
          linespace = 0;
          list = false;
          listchars = "tab:» ,lead:•,trail:•";
          mouse = "a";
          number = true;
          pumblend = 10;
          pumheight = 10;
          relativenumber = true;
          ruler = false;
          sessionoptions = "buffers,curdir,tabpages,winsize,help,globals,skiprtp,folds";
          shiftwidth = 2;
          showmode = false;
          showtabline = 0;
          sidescrolloff = 36;
          signcolumn = "yes";
          smartcase = true;
          smartindent = true;
          smoothscroll = false;
          splitbelow = true;
          splitkeep = "screen";
          splitright = true;
          swapfile = false;
          tabstop = 2;
          termguicolors = true;
          timeoutlen = 300;
          undofile = true;
          undolevels = 10000;
          updatetime = 250;
          visualbell = false;
          wildmenu = true;
          wildmode = "longest,list,full";
          winborder = "rounded";
          winminwidth = 5;
          wrap = false;
        };
      };
    };
  };
}
