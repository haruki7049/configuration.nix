{
  flake,
  lib,
  pkgs,
  ...
}:

let
  username = "haruki";
  homeDirectory = lib.mkForce (mkHomeDirectory username);
  mkHomeDirectory =
    usrName:
    if pkgs.stdenv.hostPlatform.isDarwin then
      lib.strings.concatStringsSep "/" [
        "/Users"
        usrName
      ]
    else
      lib.strings.concatStringsSep "/" [
        "/home"
        usrName
      ];

  # Public key of the signing key kept in Bitwarden
  signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG7Rjpnf4kB6UIILl8fohRn0Gz1aBYM59OHlEjdPd/gS";

  bitwarden = [
    pkgs.bitwarden-desktop
    pkgs.bitwarden-cli
  ];
in

{
  imports = [
    flake.homeModules.eza
    flake.homeModules.claude-code
    flake.homeModules.obsidian
    flake.homeModules.himalaya
    flake.homeModules.helix-editor
    flake.homeModules.jujutsu
    flake.homeModules.emacs
    flake.homeModules.vscode
    flake.homeModules.firefox
    flake.homeModules.password-store
  ];

  home = {
    inherit username homeDirectory;

    packages = bitwarden;

    # Bitwarden SSH agent socket (enable "SSH agent" in the Bitwarden desktop app)
    sessionVariables.SSH_AUTH_SOCK = "${mkHomeDirectory username}/.bitwarden-ssh-agent.sock";

    # Trusted signers for verifying SSH signatures locally (gpg.ssh.allowedSignersFile)
    file.".ssh/allowed_signers".text = ''
      haruki7049@mail.haruki7049.dev ${signingKey}
    '';
  };

  # SSH keys are served by Bitwarden, not by gpg-agent
  services.gpg-agent.enableSshSupport = lib.mkForce false;

  programs = {
    # Git
    git.settings = {
      # User's settings
      user.name = "haruki7049";
      user.email = "haruki7049@mail.haruki7049.dev";
      user.signingkey = "key::${signingKey}";

      # Signing with the SSH key served by the Bitwarden SSH agent
      gpg.format = "ssh";
      commit.gpgsign = true;
      tag.gpgsign = true;
      gpg.ssh.allowedSignersFile = "~/.ssh/allowed_signers"; # This file contains public keys

      credential."https://github.com" = {
        helper = "${pkgs.gh}/bin/gh auth git-credential";
      };

      credential."https://gist.github.com" = {
        helper = "${pkgs.gh}/bin/gh auth git-credential";
      };
    };

    # Jujutsu
    jujutsu.settings = {
      # User's settings
      user.name = "haruki7049";
      user.email = "haruki7049@mail.haruki7049.dev";

      # Sign my own commits with the same SSH key as Git
      signing = {
        behavior = "own";
        backend = "ssh";
        key = signingKey;
      };
    };

    # SSH
    ssh.enableDefaultConfig = false;
    ssh.settings = {
      "github.com" = {
        User = "git";
      };
      "gitlab.com" = {
        User = "git";
      };
    };
  };
}
