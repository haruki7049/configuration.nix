{
  flake,
  ...
}:

{
  imports = [
    flake.homeModules.nyxt
    flake.homeModules.fluidsynth
    flake.homeModules.ashell
    flake.homeModules.alacritty
    flake.homeModules.direnv
    flake.homeModules.easyeffects
    flake.homeModules.fuzzel
    flake.homeModules.hypridle
    flake.homeModules.hyprland
    flake.homeModules.hyprpaper
    flake.homeModules.i3wm
    flake.homeModules.input-method
    flake.homeModules.linux-packages
    flake.homeModules.mako
    flake.homeModules.mpd
    flake.homeModules.nix
    flake.homeModules.polkit-gnome
    flake.homeModules.shell
    flake.homeModules.spotifyd
    flake.homeModules.theme
    flake.homeModules.xdg
    flake.homeModules.zellij
    flake.homeModules.bat
    flake.homeModules.fd
    flake.homeModules.fzf
    flake.homeModules.ripgrep
    flake.homeModules.zoxide
  ];

  xdg = {
    enable = true;
    mime.enable = true;
    mimeApps =
      let
        BROWSER_DESKTOP = "firefox.desktop";
      in
      {
        enable = true;
        defaultApplications = {
          "x-scheme-handler/http" = BROWSER_DESKTOP;
          "x-scheme-handler/https" = BROWSER_DESKTOP;
          "x-scheme-handler/about" = BROWSER_DESKTOP;
          "x-scheme-handler/unknown" = BROWSER_DESKTOP;
          "text/html" = BROWSER_DESKTOP;
          "application/x-extension-htm" = BROWSER_DESKTOP;
          "application/x-extension-html" = BROWSER_DESKTOP;
          "application/x-extension-shtml" = BROWSER_DESKTOP;
          "application/xhtml+xml" = BROWSER_DESKTOP;
          "application/x-extension-xhtml" = BROWSER_DESKTOP;
          "application/x-extension-xht" = BROWSER_DESKTOP;
        };

        associations = {
          added = {
            "x-scheme-handler/http" = BROWSER_DESKTOP;
            "x-scheme-handler/https" = BROWSER_DESKTOP;
            "x-scheme-handler/about" = BROWSER_DESKTOP;
            "x-scheme-handler/unknown" = BROWSER_DESKTOP;
            "text/html" = BROWSER_DESKTOP;
            "application/x-extension-htm" = BROWSER_DESKTOP;
            "application/x-extension-html" = BROWSER_DESKTOP;
            "application/x-extension-shtml" = BROWSER_DESKTOP;
            "application/xhtml+xml" = BROWSER_DESKTOP;
            "application/x-extension-xhtml" = BROWSER_DESKTOP;
            "application/x-extension-xht" = BROWSER_DESKTOP;
          };

          removed = { };
        };
      };
  };

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";
}
