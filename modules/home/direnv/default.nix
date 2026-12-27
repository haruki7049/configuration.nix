{
  ...
}:

{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;

    # Shell integrations
    enableBashIntegration = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
  };
}
