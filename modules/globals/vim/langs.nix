{ inputs, ... }:
{
  den.default = {
    nixos = { pkgs, ... }: {
      programs.nixvim.extraPackages = with pkgs; [ self'.packages.dbee ];
    };

    os =
      {
        lib,
        pkgs,
        self',
        ...
      }:
      {
        programs.nixvim = {

          extraPackages = with pkgs; [
            glab
            luajitPackages.tree-sitter-cli
            golangci-lint
            sqlite
          ];

          extraPlugins = [
            pkgs.vimPlugins.vim-dotenv
          ];

          lsp.servers = {
            astro.enable = true;
            bashls.enable = true;
            cssls.enable = true;
            docker_compose_language_service.enable = true;
            dockerls.enable = true;
            emmet_ls.enable = true;

            kmp_lsp = {
              enable = true;
              package = self'.packages.kmp-lsp;
              config = {
                cmd = [ "kmp-lsp" ];
                /*
                  capabilities = inputs.nixvim.lib.nixvim.mkRaw ''
                    require("blink-cmp").get_lsp_capabilities(vim.lsp.protocol.make_client_capabilities())
                  '';
                */
                filetypes = [
                  #"kotlin"
                  "java"
                ];
                root_markers = [
                  "build.gradle"
                  "build.gradle.kts"
                  "settings.gradle"
                  "settings.gradle.kts"
                  "pom.xml"
                  ".git"
                ];
              };
            };
            kotlin_lsp = {
              enable = true;
              package = self'.packages.kotlin-lsp;
              config = {
                cmd = inputs.nixvim.lib.nixvim.mkRaw ''
                  { "intellij-server", "--stdio", "--system-path", vim.fn.stdpath("cache") .. "/kotlin-lsp" }
                '';
                /*
                  capabilities = inputs.nixvim.lib.nixvim.mkRaw ''
                    require("blink-cmp").get_lsp_capabilities(vim.lsp.protocol.make_client_capabilities())
                  '';
                */
              };
            };
            html.enable = true;
            gopls.enable = true;
            golangci_lint_ls.enable = true;
            jsonls.enable = true;
            marksman.enable = true;
            oxfmt.enable = true;
            nixd = {
              enable = true;
              package = pkgs.nixd;
              config = {
                cmd = [ (lib.getExe pkgs.nixd) ];
                filetypes = [ "nix" ];
                root_markers = [ ".git" ];
              };
            };
            pylsp.enable = true;
            rust_analyzer = {
              enable = true;
              config.settings = {
                cargo = {
                  loadOutDirsFromCheck = true;
                  buildScripts.enable = false;
                };

                procMacro.enable = true;

                diagnostics = {
                  enable = true;
                  disabled = [ "inactive-code" ];
                  styleLints.enable = true;
                };

                checkOnSave = true;
                check.command = "clippy";

                files.excludeDirs = [
                  ".direnv"
                  "target"
                  ".git"
                ];
              };
            };
            statix = {
              enable = true;
              config.cmd = [
                "statix"
                "check"
                "-s"
              ];
            };
            stylelint_lsp.enable = true;
            svelte.enable = true;
            #ts_ls.enable = true;
            #vue_ls.enable = true;
            yamlls.enable = true;
          };

          plugins = {
            bullets = {
              enable = true;
              lazyLoad.settings.settings.ft = [
                "markdown"
                "txt"
                "gitcommit"
              ];
            };

            crates = {
              enable = true;
              lazyLoad.settings.ft = "BufRead Cargo.toml";
            };
            lspconfig.enable = true;

            markdown-preview = {
              enable = false;
              lazyLoad.settings.ft = "markdown";
              settings = {
                auto_close = 0;
                auto_start = 0;
                browser = "zen";
                echo_preview_url = 0;
                open_to_the_world = 0;
                refresh_slow = 0;
                theme = "dark";
                preview_options = {
                  disable_sync_scroll = 0;
                  sync_scroll_type = "relative";
                };
              };
            };

            package-info = {
              enable = true;
              lazyLoad.settings.event = "BufRead package.json";
              settings = {
                hide_up_to_date = true;
                hide_unstable_versions = true;
                package_manager = "bun";
              };
            };

            treesitter = {
              enable = true;
              lazyLoad.settings.event = [
                "BufReadPost"
                "BufNewFile"
              ];
              nixvimInjections = true;
              nixGrammars = true;
              settings = {
                auto_install = true;
                highlight.enable = true;
                indent.enable = true;
                folding.enable = true;
              };
              grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
                astro
                bash
                css
                dart
                diff
                dockerfile
                git_config
                git_rebase
                gitattributes
                gitcommit
                gitignore
                go
                html
                ini
                javascript
                json
                kotlin
                markdown
                nix
                python
                query
                regex
                rust
                sql
                ssh_config
                svelte
                tsx
                typescript
                vue
                xml
                yaml
                zsh
              ];
            };

            conform-nvim = {
              enable = true;
              autoInstall = {
                enable = true;
                enableWarnings = false;
              };
              lazyLoad.settings.event = [
                "BufReadPost"
                "BufNewFile"
              ];
              settings = {
                notify_on_error = true;
                notify_no_formatters = true;
                log_level = "info";
                default_format_opts.lsp_format = "fallback";

                format_on_save.__raw = ''
                  function(bufnr)
                    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
                      return
                    end
                    return { timeout_ms = 3000, lsp_fallback = true }
                  end
                '';

                formatters_by_ft = {
                  "_" = [
                    "trim_newlines"
                    "trim_whitespace"
                  ];
                  astro = [ "biome" ];
                  bash = [ "shfmt" ];
                  css = [ "oxfmt" ];
                  dockerfile = [ "dockerfmt" ];
                  html = [ "oxfmt" ];
                  go = [ "gofmt" ];
                  javascript = [ "oxfmt" ];
                  json = [ "oxfmt" ];
                  kotlin = [ "ktlint" ];
                  nix = [ "nixfmt" ];
                  python = [
                    "isort"
                    "black"
                  ];
                  rust = [ "rustfmt" ];
                  sh = [ "shfmt" ];
                  sql = [ "pg_format" ];
                  svelte = [ "oxfmt" ];
                  typescript = [ "oxfmt" ];
                  typescriptreact = [ "oxfmt" ];
                  vue = [ "oxfmt" ];
                  yaml = [ "yamlfmt" ];
                };

                formatters = {
                  biome.command = lib.getExe pkgs.biome;
                  black.command = lib.getExe pkgs.black;
                  dockerfmt.command = lib.getExe pkgs.dockerfmt;
                  go.command = "${pkgs.go}/bin/gofmt";
                  isort.command = lib.getExe pkgs.isort;
                  ktlint.command = lib.getExe pkgs.ktlint;
                  nixfmt.command = lib.getExe pkgs.nixfmt;
                  rustfmt.command = lib.getExe pkgs.rustfmt;
                  shfmt.command = lib.getExe pkgs.shfmt;
                  yamlfmt = {
                    command = lib.getExe pkgs.yamlfmt;
                    args = [ "-" ];
                  };
                  oxfmt.command.__raw = ''
                    function(self, ctx)
                      local root = require("conform.util").root_file({ "package.json", ".git" })(self, ctx)
                      local local_cmd = root and root .. "/node_modules/.bin/oxfmt"
                      if local_cmd and vim.fn.executable(local_cmd) == 1 then
                        return local_cmd
                      end
                      return "oxfmt"
                    end
                  '';
                };
              };
            };

            lint = {
              enable = true;
              autoLoad = true;
              lintersByFt = {
                astro = [ "oxlint" ];
                bash = [ "shellcheck" ];
                css = [ "oxlint" ];
                #dockerfile = [ "hadolint" ];
                gitcommit = [ "gitlint" ];
                go = [ "golangcilint" ];
                javascript = [ "oxlint" ];
                json = [ "oxlint" ];
                kotlin = [ "ktlint" ];
                nix = [ "deadnix" ];
                python = [ "pylint" ];
                sh = [ "shellcheck" ];
                sqlfluff = [ "sqlfluff" ];
                svelte = [ "oxlint" ];
                text = [ "vale" ];
                typescript = [ "oxlint" ];
                typescriptreact = [ "oxlint" ];
                vue = [ "oxlint" ];
                yaml = [ "yamllint" ];
              };
              linters = {
                deadnix.cmd = lib.getExe pkgs.deadnix;
                gitlint.cmd = lib.getExe pkgs.gitlint;
                #hadolint.cmd = lib.getExe pkgs.hadolint;
                pylint.cmd = lib.getExe pkgs.pylint;
                vale.cmd = lib.getExe pkgs.vale;
                shellcheck.cmd = lib.getExe pkgs.shellcheck;
                sqlfluff.cmd = lib.getExe pkgs.sqlfluff;
                yamllint.cmd = lib.getExe pkgs.yamllint;
              };
            };
          };
        };
      };
  };
}
