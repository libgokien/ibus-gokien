{ pkgs ? import <nixpkgs> {} }:

let
  cross = pkgs.pkgsCross.mingwW64;
in

cross.mkShell {
  strictDeps = true;

  nativeBuildInputs = [
    pkgs.pkg-config
  ];

  buildInputs = [
    cross.glib
  ];

  PKG_CONFIG_ALLOW_CROSS = "1";
}
