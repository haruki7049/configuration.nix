{
  pkgs,
  ...
}:

{
  # password-store: Password manager via GPG & Git
  programs.password-store.enable = true;
  progrmas.password-store.package = pkgs.pass;

  # browserpass: password-store client for between browsers and CLI
  programs.browserpass.enable = true;
}
