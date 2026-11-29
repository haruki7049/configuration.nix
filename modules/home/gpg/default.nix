{ ... }:

{
  # GPG: CLI tool to manage OpenPGP encryption
  programs.gpg.enable = true;

  # gpg-agent: Deamon program to manage secret keys and passphrases
  programs.gpg-agent.enable = true;
}
