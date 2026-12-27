{
  pkgs,
  ...
}:

{
  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    hyprcursor.enable = true;
    gtk.enable = true;
    x11.enable = true;
  };

  xresources = {
    properties = {
      # Dracula palette
      "*.foreground" = "#F8F8F2";
      "*.background" = "#282A36";
      "*.color0" = "#000000";
      "*.color8" = "#4D4D4D";
      "*.color1" = "#FF5555";
      "*.color9" = "#FF6E67";
      "*.color2" = "#50FA7B";
      "*.color10" = "#5AF78E";
      "*.color3" = "#F1FA8C";
      "*.color11" = "#F4F99D";
      "*.color4" = "#BD93F9";
      "*.color12" = "#CAA9FA";
      "*.color5" = "#FF79C6";
      "*.color13" = "#FF92D0";
      "*.color6" = "#8BE9FD";
      "*.color14" = "#9AEDFE";
      "*.color7" = "#BFBFBF";
      "*.color15" = "#E6E6E6";
    };
    extraConfig = "";
  };

  # GTK theme
  gtk.enable = true;
  gtk.colorScheme = "dark";
  gtk.theme.name = "Adwaita";
  gtk.theme.package = pkgs.gnome-themes-extra;
  gtk.iconTheme.name = "Adwaita";
  gtk.iconTheme.package = pkgs.adwaita-icon-theme;

  # QT theme
  qt.enable = true;
  qt.platformTheme.name = "adwaita";
  qt.platformTheme.package = [
    pkgs.adwaita-qt
    pkgs.adwaita-qt6
  ];
  qt.style.name = "adwaita-dark";
  qt.style.package = [
    pkgs.adwaita-qt
    pkgs.adwaita-qt6
  ];
}
