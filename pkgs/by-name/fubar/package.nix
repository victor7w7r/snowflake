{
  rustBuild,
  inputs,
  pkgs,
}:
(rustBuild {
  inherit pkgs;
  pname = "fubar";
  src = inputs.fubar;
  cargoHash = "sha256-dktJEcX4IbhwDyfptFFPZaADDF6RRC+jWTspnHaof4s=";
})
