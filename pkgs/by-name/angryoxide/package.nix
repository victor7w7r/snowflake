{
  rustBuild,
  inputs,
  pkgs,
}:
(rustBuild {
  inherit pkgs;
  pname = "angryoxide";
  src = inputs.angryoxide;
  cargoHash = "sha256-dktJEcX4IbhwDyfptA6PZaAcvF6RRC+jWTspnHaof4s=";
  nativeBuildInputs = with pkgs; [ sqlite ];
})
