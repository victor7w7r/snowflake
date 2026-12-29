{
  den.default = {
    os =
      {
        isPersistent,
        lib,
        pkgs,
        ...
      }:
      {
        environment.systemPackages =
          with pkgs;
          [
            delta
            git
          ]
          ++ lib.optionals isPersistent [
            gh
            git-extras
          ];
      };

    homeManager =
      {
        isPersistent,
        lib,
        pkgs,
        ...
      }:
      {
        home.packages = lib.optional isPersistent pkgs.lazygit;
        programs = {
          git = {
            enable = true;
            package = pkgs.gitFull;
            ignores = [
              "*~"
              "*.swp"
              ".DS_Store"
              ".devenv"
            ];
            attributes = [ "*.pdf diff=pdf" ];
            lfs.enable = true;
            settings = {
              alias = {
                unstash = "stash pop";
                s = "status";
                tags = "tag -l";
                t = "tag -s -m ''";
                commit-reuse-message = ''!git commit --edit --file "$(git rev-parse --git-dir)"/COMMIT_EDITMSG'';
                br = "branch";
                co = "checkout";
                st = "status";
                ls = "log --pretty=format:\"%C(yellow)%h%Cred%d\\\\ %Creset%s%Cblue\\\\ [%cn]\" --decorate";
                ll = "log --pretty=format:\"%C(yellow)%h%Cred%d\\\\ %Creset%s%Cblue\\\\ [%cn]\" --decorate --numstat";
                cm = "commit -m";
                ca = "commit -am";
                dc = "diff --cached";
                amend = "commit --amend -m";
              };
              core.pager = "${pkgs.delta}/bin/delta";
              init.defaultBranch = "main";
              user = {
                name = "victor7w7r";
                email = "arkano036@gmail.com";
              };
              credential = {
                helper = "${pkgs.git-credential-manager}/bin/git-credential-manager";
                credentialStore = "secretservice";
              };
              delta = {
                hyperlinks = true;
                keep-plus-minus-markers = true;
                line-numbers = true;
                navigate = true;
                side-by-side = true;
                syntax-theme = "TwoDark";
                tabs = 4;
              };
              merge.conflictstyle = "diff3";
              rebase.autostash = true;
              pull.rebase = true;
              push.autoSetupRemote = true;
            };
          };
          difftastic = {
            enable = isPersistent;
            git.enable = true;
            options.background = "dark";
          };
        };
      };
  };
}
