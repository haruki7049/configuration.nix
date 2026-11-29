{
  config,
  pkgs,
  ...
}:

let
  cfg = {
    pinentry-package = config.services.gpg-agent.pinentry.package;
  };
in

{
  # GPG: CLI tool to manage OpenPGP encryption
  programs.gpg.enable = true;

  # gpg-agent: Deamon program to manage secret keys and passphrases
  services.gpg-agent.enable = true;
  services.gpg-agent.pinentry.package = pkgs.pinentry-all;
  services.gpg-agent.pinentry.program = cfg.pinentry-package.meta.mainProgram;
}
