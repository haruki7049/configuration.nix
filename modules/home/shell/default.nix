{
  lib,
  pkgs,
  ...
}:

{
  programs = {
    bash.enable = true;
    fish.enable = true;
    zsh = {
      enable = true;
      initContent = lib.mkIf pkgs.stdenv.hostPlatform.isLinux ''
        ${pkgs.any-nix-shell}/bin/any-nix-shell zsh --info-right | source /dev/stdin
      '';
    };
  };
}
