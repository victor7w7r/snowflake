{
  rustBuild,
  inputs,
  pkgs,
}:
(rustBuild {
  inherit pkgs;
  pname = "fubar";
  cargoHash = "sha256-umV9aCkzK3DTk2HIlfNwbzzazRHDxU+/O+B3tcrrKfg=";
  src = pkgs.runCommand "fubar-src-with-lock" { } ''
    mkdir -p $out
    cp -r --no-target-directory ${inputs.fubar} $out
    chmod -R +w $out
    cp ${./Cargo.lock} $out/Cargo.lock
  '';
})
