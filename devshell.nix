# `nix develop`
{ pkgs, inputs, ... }:

pkgs.mkShell {
  nativeBuildInputs = [
    pkgs.nil # Nix LSP
  ];
  inputsFrom = [ (inputs.treefmt-nix.lib.evalModule pkgs ./treefmt.nix).config.build.devShell ];
}
