{ inputs, ... }: {
  den.default = {
    nixos =
      {
        isPersistent,
        lib,
        self',
        ...
      }:
      {
        programs.nixvim = {
          filetype.extension.winget = "yaml";
          lsp.servers = lib.optionalAttrs isPersistent {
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
          };
        };
      };

    os =
      {
        isPersistent,
        lib,
        pkgs,
        ...
      }:
      {
        programs.nixvim = {
          extraPackages = with pkgs; [
            glab
            luajitPackages.tree-sitter-cli
          ];

          extraPlugins = [ pkgs.vimPlugins.vim-dotenv ];

          lsp.servers = {
            bashls.enable = true;
            cssls.enable = true;
            html.enable = true;
            jsonls.enable = true;
            nixd = {
              enable = true;
              package = pkgs.nixd;
              config = {
                cmd = [ (lib.getExe pkgs.nixd) ];
                filetypes = [ "nix" ];
                root_markers = [ ".git" ];
              };
            };
            #ts_ls.enable = true;
            #vue_ls.enable = true;
          }
          // (lib.optionalAttrs isPersistent {
            astro.enable = true;
            docker_compose_language_service.enable = true;
            dockerls.enable = true;
            emmet_ls.enable = true;
            marksman.enable = true;
            oxfmt.enable = true;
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
            stylelint_lsp.enable = true;
            svelte.enable = true;
            yamlls.enable = true;
          });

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
              grammarPackages =
                with pkgs.vimPlugins.nvim-treesitter.builtGrammars;
                [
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
                  html
                  ini
                  javascript
                  json
                  kotlin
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
                ]
                ++ (lib.optional isPersistent markdown);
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
                  bash = [ "shfmt" ];
                  nix = [ "nixfmt" ];
                  sh = [ "shfmt" ];
                  sql = [ "pg_format" ];
                }
                // (lib.optionalAttrs isPersistent {
                  astro = [ "biome" ];
                  css = [ "oxfmt" ];
                  html = [ "oxfmt" ];
                  javascript = [ "oxfmt" ];
                  json = [ "oxfmt" ];
                  kotlin = [ "ktlint" ];
                  rust = [ "rustfmt" ];
                  python = [
                    "isort"
                    "black"
                  ];
                  svelte = [ "oxfmt" ];
                  typescript = [ "oxfmt" ];
                  typescriptreact = [ "oxfmt" ];
                  vue = [ "oxfmt" ];
                  dockerfile = [ "dockerfmt" ];
                  yaml = [ "yamlfmt" ];
                });

                formatters = {
                  nixfmt = {
                    command = lib.getExe pkgs.nixfmt;
                    prepend_args = [
                      "--width"
                      "160"
                      "-s"
                    ];
                  };
                  shfmt.command = lib.getExe pkgs.shfmt;
                }
                // (lib.optionalAttrs isPersistent {
                  biome.command = lib.getExe pkgs.biome;

                  black.command = lib.getExe pkgs.black;
                  isort.command = lib.getExe pkgs.isort;
                  ktlint.command = lib.getExe pkgs.ktlint;
                  rustfmt.command = lib.getExe pkgs.rustfmt;
                  dockerfmt.command = lib.getExe pkgs.dockerfmt;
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

                });
              };
            };

            lint = {
              enable = true;
              autoLoad = true;
              autoCmd = {
                event = [
                  "BufReadPost"
                  "BufWritePost"
                  "InsertLeave"
                ];
                callback.__raw = ''
                  function()
                    require("lint").try_lint()
                  end
                '';
              };
              lintersByFt = {
                astro = [ "oxlint" ];
                bash = [ "shellcheck" ];
                css = [ "oxlint" ];
                #dockerfile = [ "hadolint" ];
                #gitcommit = [ "gitlint" ];
                javascript = [ "oxlint" ];
                json = [ "oxlint" ];
                nix = [
                  "statix"
                  "deadnix"
                ];
                sh = [ "shellcheck" ];
                svelte = [ "oxlint" ];
                typescript = [ "oxlint" ];
                typescriptreact = [ "oxlint" ];
                vue = [ "oxlint" ];
              }
              // (lib.optionalAttrs isPersistent {
                kotlin = [ "ktlint" ];
                python = [ "pylint" ];
                sqlfluff = [ "sqlfluff" ];
                text = [ "vale" ];
                yaml = [ "yamllint" ];
              });

              linters = {
                #gitlint.cmd = lib.getExe pkgs.gitlint;
                #hadolint.cmd = lib.getExe pkgs.hadolint;
                shellcheck.cmd = lib.getExe pkgs.shellcheck;
                statix.cmd = lib.getExe pkgs.statix;
                deadnix.cmd = lib.getExe pkgs.deadnix;
              }
              // (lib.optionalAttrs isPersistent {
                pylint.cmd = lib.getExe pkgs.pylint;
                sqlfluff.cmd = lib.getExe pkgs.sqlfluff;
                vale.cmd = lib.getExe pkgs.vale;
                yamllint.cmd = lib.getExe pkgs.yamllint;
              });
            };
          };
        };
      };
  };
}
