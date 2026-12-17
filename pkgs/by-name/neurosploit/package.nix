{
  rustBuild,
  inputs,
  pkgs,
}:
(rustBuild {
  inherit pkgs;
  pname = "neurosploit";
  src = inputs.neurosploit;
  sourceRoot = "source/neurosploit-rs";
  cargoHash = "sha256-dktJEFF4gghwDyfptA6PZaAcvF6RRC+jWTspnHaof4s=";
})
