{
  rustBuild,
  inputs,
  pkgs,
}:
(rustBuild {
  inherit pkgs;
  pname = "vmkatz";
  src = inputs.vmkatz;
  cargoHash = "sha256-Pkrg6EGGsrmz/zq27o9/plul5Ij88SuJVU8guoJHGzo=";
})
