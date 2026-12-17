{
  rustBuild,
  inputs,
  pkgs,
}:
(rustBuild {
  inherit pkgs;
  pname = "angryoxide";
  src = inputs.angryoxide;
  cargoHash = "sha256-Pkrg6EGGsrmz/zq27o9/plul5IAA8SuJVU8guoJHGzo=";
})
