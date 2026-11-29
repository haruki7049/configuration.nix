{
  pkgs,
  ...
}:

{
  # password-store: Password manager via GPG & Git
  programs.password-store.enable = true;
  progrmas.password-store.package = pkgs.pass;
}
