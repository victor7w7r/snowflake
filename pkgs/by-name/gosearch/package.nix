{ buildGoModule, inputs }:
buildGoModule {
  pname = "gosearch";
  version = "latest";
  src = inputs.go-search;
  vendorHash = "sha256-D+W6WJBwm8CMRkpt13n1o3mxEaBrIYLF68G+waG4Jm4=";
  preBuild = ''export GOCACHE="/var/cache/gocache"'';
  doCheck = false;
  ldflags = [
    "-s"
    "-w"
  ];
  flags = [ "-trimpath" ];
  subPackages = [ "." ];
}
