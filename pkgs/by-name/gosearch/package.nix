{ buildGoModule, inputs }:
buildGoModule {
  pname = "gosearch";
  version = "latest";
  src = inputs.go-search;
  vendorHash = "sha256-HbPPGSL2qfGDYAoyoaPaFK4Urngtc8AAWEuHPGtqqYU=";
  preBuild = ''export GOCACHE="/var/cache/gocache"'';
  doCheck = false;
  ldflags = [
    "-s"
    "-w"
  ];
  flags = [ "-trimpath" ];
}
