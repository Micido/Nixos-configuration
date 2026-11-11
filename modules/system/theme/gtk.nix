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
    ];

    programs = {
      xconf.enable = true;
      dconf = {
        enable = true;
        profiles.user.databases = [
          {
            lockAll = false;
            settings = {
              "org/gnome/desktop/interface" = {
                gtk-theme = "rose-pine-gtk";
                icon-theme = "rose-pine-icons";
                color-scheme = "prefer-dark";
              };
            };
          }
        ];
      };
    };
  };
}
