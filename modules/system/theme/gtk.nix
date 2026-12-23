{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.RosePineGtk = {
    pkgs,
    lib,
    ...
  }: {
    environment.systemPackages = with pkgs; [
      rose-pine-gtk-theme
      rose-pine-icon-theme
      (catppuccin-papirus-folders.override {
        flavor = "mocha";
        accent = "mauve";
      })
    ];

    programs.xfconf.enable = true;
    programs.dconf.enable = true;
    programs.dconf.profiles.user.databases = [
      {
        lockAll = false;
        settings."org/gnome/desktop/interface" = {
          gtk-theme = "rose-pine";
          icon-theme = "Papirus";
          color-scheme = "prefer-dark";
        };
      }
    ];
  };
}
