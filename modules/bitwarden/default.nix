# Bitwarden shared by NixOS and nix-darwin.
{
  lib,
  pkgs,
  ...
}:

{
  environment.systemPackages = [
    pkgs.bitwarden-desktop
    pkgs.bitwarden-cli
  ];

  # polkitd only reads policies from /etc and /run/current-system/sw, so the policy shipped by
  # bitwarden-desktop must be placed there for "unlock with system authentication" to work.
  environment.etc = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    "polkit-1/actions/com.bitwarden.Bitwarden.policy".source =
      "${pkgs.bitwarden-desktop}/share/polkit-1/actions/com.bitwarden.Bitwarden.policy";
  };
}
