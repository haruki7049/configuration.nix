{ flake, ... }:

{
  imports = [
    flake.homeModules.claude-code
    flake.homeModules.obsidian
    flake.homeModules.himalaya
    flake.homeModules.helix-editor
    flake.homeModules.bat
    flake.homeModules.darwin-packages
    flake.homeModules.direnv
    flake.homeModules.fd
    flake.homeModules.fzf
    flake.homeModules.nix
    flake.homeModules.ripgrep
    flake.homeModules.shell
    flake.homeModules.zellij
    flake.homeModules.zoxide
  ];
}
