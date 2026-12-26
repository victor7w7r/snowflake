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
  cargoHash = "sha256-fkFLL/XsHj9umeNEDKQpqlmkT1fXTP6U9oK33U6a33s=";
})
