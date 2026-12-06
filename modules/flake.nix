{ flake-config, ... }:
{
  flake-file.nixConfig = flake-config // {
    lazy-trees = true;
    submodules = true;
  };

  _module.args = {
    stateVersion = "27.05";
    stateVersionDarwin = "26.05";

    flake-config = {
      always-allow-substitutes = true;
      allow-import-from-derivation = true;
      accept-flake-config = true;
      auto-optimise-store = true;
      use-xdg-base-directories = true;

      experimental-features = [
        "blake3-hashes"
        "ca-derivations"
        "fetch-closure"
        "flakes"
        "git-hashing"
        "nix-command"
        "parse-toml-timestamps"
        "pipe-operators"
        "verified-fetches"
      ];

      substituters = [
        "https://nix-community.cachix.org"
        "https://cache.nixos.org"
        "https://cache.xinux.uz"
        #"https://nix-gaming.cachix.org"
      ];

      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "cache.xinux.uz:BXCrtqejFjWzWEB9YuGB7X2MV4ttBur1N8BkwQRdH+0="
        #"nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
      ];

      trusted-substituters = [
        "https://cache.nixos.org"
        "https://nix-community.cachix.org"
        "https://install.determinate.systems"
      ];

      extra-substituters = [ ];
      extra-trusted-public-keys = [ ];
    };

    nix-config = {
      connect-timeout = 5;
      builders-use-substitutes = true;
      download-buffer-size = 524288000;
      fallback = true;
      http-connections = 128;
      keep-build-log = false;
      keep-derivations = false;
      keep-going = true;
      max-silent-time = 3600;
      max-substitution-jobs = 128;
      narinfo-cache-negative-ttl = 0;
      warn-dirty = false;
      max-jobs = "auto";
      cores = 0;

      trusted-users = [
        "root"
        "@admin"
        "@wheel"
      ];
    };
  };
}
