{
  rustBuild,
  inputs,
  pkgs,
}:
(rustBuild {
  inherit pkgs;
  pname = "tablet-map";
  src = inputs.tablet-map;
  cargoHash = "sha256-N44KyWxfSp1yzxHz6YiR9+3Hfv/lzb+gXZbvAWabGBA=";
  installPhase = ''
    mkdir -p $out/bin
    install -m755 -D target/x86_64-unknown-linux-gnu/release/tablet_map $out/bin/tablet_map
  '';
})
