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
  cargoHash = "sha256-0TKRYExwpuW5QIj3MB8tsx9WhSAPeQ2zAu4xLtjtb/Y=";
})
