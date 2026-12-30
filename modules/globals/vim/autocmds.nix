{
  den.default.os = { lib, pkgs, ... }: {
    programs.nixvim = {
      autoGroups = {
        nixvim_auto_create_dir.clear = true;
        nixvim_checktime.clear = true;
        nixvim_close_with_q.clear = true;
        nixvim_highlight_yank.clear = true;
        nixvim_json_conceal.clear = true;
        nixvim_last_loc.clear = true;
        nixvim_lint.clear = true;
        nixvim_snacks_rename.clear = true;
        nixvim_man_unlisted.clear = true;
        #nixvim_openui.clear = true;
        nixvim_project_ui.clear = true;
        nixvim_resize_splits.clear = true;
      };

      autoCmd =
        (lib.optional pkgs.stdenv.hostPlatform.isLinux {
          event = "TextYankPost";
          group = "nixvim_highlight_yank";
          callback.__raw = ''
            function()
              (vim.hl or vim.highlight).hl_op()
            end
          '';
        })
        ++ [
          {
            event = [
              "FocusGained"
              "TermClose"
              "TermLeave"
            ];
            group = "nixvim_checktime";
            callback.__raw = ''
              function()
                if vim.o.buftype ~= "nofile" then
                  vim.cmd("checktime")
                end
              end
            '';
          }
          /*
            {
            event = "BufReadPost";
            group = "nixvim_openui";
            once = true;
            callback.__raw = ''
              function()
                vim.defer_fn(function()
                  vim.cmd("Neotree toggle")
                  vim.cmd("wincmd p")
                  vim.cmd("Neominimap Toggle")
                end, 100)
              end
            '';
            }
          */
          {
            event = "VimResized";
            group = "nixvim_resize_splits";
            callback.__raw = ''
              function()
                local current_tab = vim.fn.tabpagenr()
                vim.cmd("tabdo wincmd =")
                vim.cmd("tabnext " .. current_tab)
              end
            '';
          }
          {
            event = "User";
            pattern = "NeoTreeSetup";
            group = "nixvim_snacks_rename";
            callback.__raw = ''
              function()
                local events = require("neo-tree.events")
                local handler = function(data)
                  Snacks.rename.on_rename_file(data.source, data.destination)
                end

                require("neo-tree").config.event_handlers = require("neo-tree").config.event_handlers or {}
                vim.list_extend(require("neo-tree").config.event_handlers, {
                  { event = events.FILE_MOVED, handler = handler },
                  { event = events.FILE_RENAMED, handler = handler },
                })
              end
            '';
          }
          {
            event = "BufReadPost";
            group = "nixvim_last_loc";
            callback.__raw = ''
              function(event)
                local exclude = { "gitcommit" }
                local buf = event.buf
                if vim.tbl_contains(exclude, vim.bo[buf].filetype) or vim.b[buf].nixvim_last_loc then
                  return
                end
                vim.b[buf].nixvim_last_loc = true
                local mark = vim.api.nvim_buf_get_mark(buf, '"')
                local lcount = vim.api.nvim_buf_line_count(buf)
                if mark[1] > 0 and mark[1] <= lcount then
                  pcall(vim.api.nvim_win_set_cursor, 0, mark)
                end
              end
            '';
          }
          {
            event = "FileType";
            group = "nixvim_close_with_q";
            pattern = [
              "PlenaryTestPopup"
              "checkhealth"
              "dap-float"
              "dbout"
              "gitsigns-blame"
              "grug-far"
              "help"
              "lspinfo"
              "neotest-output"
              "neotest-output-panel"
              "neotest-summary"
              "notify"
              "qf"
              "spectre_panel"
              "startuptime"
              "tsplayground"
            ];
            callback.__raw = ''
              function(event)
                vim.bo[event.buf].buflisted = false
                vim.schedule(function()
                  vim.keymap.set("n", "q", function()
                    vim.cmd("close")
                    pcall(vim.api.nvim_buf_delete, event.buf, { force = true })
                  end, {
                    buffer = event.buf,
                    silent = true,
                    desc = "Quit buffer",
                  })
                end)
              end
            '';
          }
          {
            event = "FileType";
            group = "nixvim_man_unlisted";
            pattern = [ "man" ];
            callback.__raw = ''
              function(event)
                vim.bo[event.buf].buflisted = false
              end
            '';
          }
          {
            event = "FileType";
            group = "nixvim_json_conceal";
            pattern = [
              "json"
              "jsonc"
              "json5"
            ];
            callback.__raw = ''
              function()
                vim.opt_local.conceallevel = 0
              end
            '';
          }
          {
            event = "BufWritePre";
            group = "nixvim_auto_create_dir";
            callback.__raw = ''
              function(event)
                if event.match:match("^%w%w+:[\\/][\\/]") then
                  return
                end
                local file = vim.uv.fs_realpath(event.match) or event.match
                vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
              end
            '';
          }
        ];
    };
  };
}
