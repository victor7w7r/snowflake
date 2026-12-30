{
  den.aspects.programs.idea = { user, ... }: {
    nixos =
      {
        lib,
        pkgs,
        self',
        ...
      }:
      {
        environment = {
          sessionVariables = {
            LIBCLANG_PATH = "${pkgs.libclang.lib}/lib";
            PROTOC = "${pkgs.protobuf}/bin/protoc";
            PROTOC_INCLUDE = "${pkgs.protobuf}/include";
          };
          systemPackages = with pkgs; [
            binutils
            clang
            gcc
            llvm
            nodejs_24
            pkg-config
            pnpm
            protobuf
            sqlite
            self'.packages.x86sim
            self'.packages.openidea
          ];

          persistence."/nix/persist".users."${user.name}".directories = lib.mkAfter [
            "/var/tmp"
            ".cache/copilot"
            ".cache/JetBrains"
            ".cache/omarchy-apple-dev"
            ".cache/org.swift.swiftpm"
            ".cache/pkg"
            ".cache/x86sim"
            ".cache/x86sim-appimage"
            ".config/bruno"
            ".config/JetBrains"
            ".config/x86sim"
            ".config/xtool"
            ".config/ai.l0ng.openidea"
            ".java"
            ".jb_run"
            ".local/lib/omarchy-apple-dev"
            ".local/share/JetBrains"
            ".local/share/omarchy-apple-dev"
            ".local/share/x86sim"
            ".local/share/x86sim-dev"
            ".local/share/ai.l0ng.openidea"
            ".swiftpm"
            "pymobile3-venv"
          ];
        };

        networking.firewall.allowedTCPPorts = [
          4004
          7380
        ];

        systemd.tmpfiles.rules = [
          "d /opt 0755 root root -"
          "d /home/${user.name}/.cache/omarchy-apple-dev/konan 0755 ${user.name} users -"
          "L /home/${user.name}/.konan - - - - /home/${user.name}/.cache/omarchy-apple-dev/konan"
        ];
      };

    homeManager = { pkgs, ... }: {
      home = {
        packages = with pkgs; [
          bruno
          intellij-idea
        ];

        file.".ideavimrc".text = ''
          nmap <space> <nop>
          let mapleader = " "

          set highlightedyank
          set multiple-cursors
          set surround
          set textobj-indent
          set which-key
          set yankring

          set autoindent
          set clipboard^=ideaput
          set clipboard+=unnamedplus
          set history=1000
          set hlsearch
          set ideajoin
          set ideamarks
          set ignorecase
          set incsearch
          set notimeout
          set timeoutlen=5000
          set number relativenumber
          set scrolloff=5
          set showmode
          set sidescrolloff=5
          set smartcase
          set visualbell

          nnoremap U :action $Redo<cr>

          call whichKey("<leader>qq", "Quit")
          map <leader>qq <Action>(Quit)

          call whichKey("<leader>fd", "Find content")
          call whichKey("<leader>ff", "Find file")
          call whichKey("<leader>fg", "Find grep")
          call whichKey("<leader>fh", "Find recent files")

          map <leader>fd <Action>(Find)
          map <leader>ff <Action>(GotoFile)
          map <leader>fg <Action>(FindInPath)
          map <leader>fh <Action>(RecentFiles)

          call whichKey("<leader>t", "Toggle")
          call whichKey("<leader>ta", "Toggle copilot")
          call whichKey("<leader>tb", "Toggle build")
          call whichKey("<leader>tg", "Toggle commit")
          call whichKey("<leader>tt", "Toggle terminal")

          map<leader>ta <Action>(ActivateGitHubCopilotChatToolWindow)
          map<leader>tb <Action>(ActivateBuildToolWindow)
          map<leader>tg <Action>(ActivateCommitToolWindow)
          map<leader>tt <Action>(ActivateTerminalToolWindow)

          call whichKey("<leader>b", "Buffers")
          call whichKey("<leader>bd", "Delete current buffer")
          call whichKey("<leader>bD", "Delete all buffers")

          map<leader>bd <Action>(CloseEditor)
          map<leader>bD <Action>(CloseAllEditors)

          call whichKey("<leader>c", "Code")
          call whichKey("<leader>cd", "Go to declaration")

          map<leader>cd <Action>(GotoDeclaration)

          nnoremap <tab> :action NextTab<cr>
          nnoremap <s-tab> :action PreviousTab<cr>
        '';
      };
    };
  };
}
