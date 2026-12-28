# DO-NOT-EDIT. This file was auto-generated using github:denful/flake-file.
# Use `nix run .#write-flake` to regenerate it.
{
  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);

  nixConfig = {
    accept-flake-config = true;
    allow-import-from-derivation = true;
    always-allow-substitutes = true;
    auto-optimise-store = true;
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
    extra-substituters = [ ];
    extra-trusted-public-keys = [ ];
    lazy-trees = true;
    submodules = true;
    substituters = [
      "https://nix-community.cachix.org"
      "https://cache.nixos.org"
      "https://cache.lantian.pub/lantian"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
    ];
    trusted-substituters = [
      "https://cache.nixos.org"
      "https://nix-community.cachix.org"
      "https://install.determinate.systems"
    ];
    use-xdg-base-directories = true;
  };

  inputs = {
    agenix.url = "github:ryantm/agenix";
    armbian = {
      url = "github:armbian/build";
      flake = false;
    };
    artcraft = {
      url = "github:devitek/artcraft-nixos";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    asus = {
      url = "gitlab:asus-linux/linux-g14/c95c77b20d794c1c962fcccc9735348bdb7d4e76";
      flake = false;
    };
    bunker-patches = {
      url = "github:amaanq/bunker-patches";
      flake = false;
    };
    cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    cachyos-patches = {
      url = "github:CachyOS/kernel-patches";
      flake = false;
    };
    cachyos-patches-unsync = {
      url = "github:CachyOS/kernel-patches/c1ba300617a12d257b5721572b9bbe28efae182f";
      flake = false;
    };
    catppuccin-refind = {
      url = "github:catppuccin/refind";
      flake = false;
    };
    copyparty.url = "github:9001/copyparty";
    darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };
    den.url = "github:denful/den";
    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/*";
    disko.url = "github:nix-community/disko";
    disko-mobile = {
      url = "github:JuneStepp/disko/mobile";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-file.url = "github:vic/flake-file";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    gestures.url = "github:ferstar/gestures";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hyprdvd = {
      url = "github:nevimmu/hyprdvd";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    impermanence.url = "github:nix-community/impermanence";
    import-tree.url = "github:denful/import-tree";
    kwin-effects-better-blur-dx = {
      url = "github:xarblu/kwin-effects-better-blur-dx";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    linux-config = {
      url = "github:CachyOS/linux-cachyos";
      flake = false;
    };
    linux-latest = {
      url = "github:CachyOS/linux/cachyos-7.3.10-1";
      flake = false;
    };
    linux-lts = {
      url = "github:CachyOS/linux/cachyos-6.18.70-1";
      flake = false;
    };
    macos-kvm = {
      url = "github:Coopydood/ultimate-macOS-KVM";
      flake = false;
    };
    microvm = {
      url = "github:microvm-nix/microvm.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mobile-nixos = {
      url = "github:mobile-nixos/mobile-nixos";
      flake = false;
    };
    nix-gaming.url = "github:fufexan/nix-gaming";
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-search-tv.url = "github:3timeslazy/nix-search-tv";
    nix-zed-extensions.url = "github:SwornSystems/nix-zed-extensions";
    nixos-wsl = {
      url = "github:nix-community/nixos-wsl";
      inputs = {
        flake-compat.follows = "";
        nixpkgs.follows = "nixpkgs";
      };
    };
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1";
    nixpkgs-darwin.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
    nixpkgs-gtk2.url = "github:NixOS/nixpkgs/48199e04590301db3a47603919037df65c828797";
    nixpkgs-qemu9.url = "github:NixOS/nixpkgs/fcb54ddcc974cff59bdfb7c1ac9e080299763d2d";
    nixpkgs-refind.url = "github:NixOS/nixpkgs/698fd43e541a6b8685ed408aaf7a63561018f9f8";
    nixvim.url = "github:nix-community/nixvim";
    nixvirt = {
      url = "https://flakehub.com/f/AshleyYakeley/NixVirt/*.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    osx-kvm = {
      url = "github:kholia/OSX-KVM";
      flake = false;
    };
    pkgs-by-name-for-flake-parts.url = "github:drupol/pkgs-by-name-for-flake-parts";
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs = {
        home-manager.follows = "home-manager";
        nixpkgs.follows = "nixpkgs";
      };
    };
    ponysay.url = "github:CrystalSplitter/ponysay-modern";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    rustyard.url = "github:rustyardorg/rustyard";
    siyuan-nix.url = "github:mtul0729/siyuan-nix";
    tachyon-patches-latest = {
      url = "https://git.staropensource.de/StarOpenSource/Linux-Tachyon/archive/25bfa5ba12783e5e1b0a15cfac570b532f711329.tar.gz";
      flake = false;
    };
    tachyon-patches-lts = {
      url = "https://git.staropensource.de/StarOpenSource/Linux-Tachyon/archive/bab8787a6987ad7b38e39c4d6bbc75315a44329a.tar.gz";
      flake = false;
    };
    tmux-cowboy = {
      url = "github:tmux-plugins/tmux-cowboy/75702b6d0a866769dd14f3896e9d19f7e0acd4f2";
      flake = false;
    };
    tmux-menus = {
      url = "github:jaclu/tmux-menus/764ac9cd6bbad199e042419b8074eda18e9d8b2d";
      flake = false;
    };
    tmux-named-snapshot = {
      url = "github:spywhere/tmux-named-snapshot/872fedef62c1b732a56ca643f2354346912e06c3";
      flake = false;
    };
    tmux-notify = {
      url = "github:rickstaa/tmux-notify/75702b6d0a866769dd14f3896e9d19f7e0acd4f2";
      flake = false;
    };
    tmux-power-zoom = {
      url = "github:jaclu/tmux-power-zoom/6d618af224229ae653ffcc6d12c2146d536af79b";
      flake = false;
    };
    tmux-suspend = {
      url = "github:MunifTanjim/tmux-suspend/1a2f806666e0bfed37535372279fa00d27d50d14";
      flake = false;
    };
    uwe5622 = {
      url = "github:armbian/uwe5622";
      flake = false;
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
