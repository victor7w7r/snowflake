{
  rustBuild,
  inputs,
  pkgs,
}:
(rustBuild {
  inherit pkgs;
  pname = "vmkatz";
  src = inputs.vmkatz;
  cargoHash = "sha256-cbJ3SSoxMTfEtjcqeFL8c76p8bMMf3lbcdGU3cGvRA=";
  #nativeBuildInputs = with pkgs; [ pkg-config ];
})
