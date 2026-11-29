{
  config,
  pkgs,
  ...
}:

{
  # password-store: Password manager via GPG & Git
  programs.password-store.enable = true;
  programs.password-store.package = pkgs.pass;
  programs.password-store.settings = {
    PASSWORD_STORE_DIR = "${config.xdg.dataHome}/password-store";
  };

  # browserpass: password-store client for between browsers and CLI
  programs.browserpass.enable = true;
}
