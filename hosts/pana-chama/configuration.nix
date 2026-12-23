{
  flake,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    flake.nixosModules.common
  ];

  # Systemd-boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Host name
  networking.hostName = "pana-chama";

  services = {
    # systemd-logind
    logind.settings.Login = {
      HandleLidSwitch = "ignore";
    };
  };

  environment.systemPackages = [
    pkgs.acpi # CLI Battery checker
  ];
}
