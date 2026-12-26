{
  rustBuild,
  inputs,
  pkgs,
}:
(rustBuild {
  inherit pkgs;
  pname = "loc";
  cargoHash = "sha256-3MtXTo3qvBfIFBWVVMUMqYBwCBq4jp78Qe2ZGk2KnGM=";
  src = inputs.loc;
})
