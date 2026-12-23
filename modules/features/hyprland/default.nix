{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.hyprland = moduleWithSystem ({
    self',
    pkgs,
    ...
  }: {
    imports = with self.nixosModules; [
      hyprpaper
    ];

    environment.systemPackages = with pkgs; [
      self'.packages.hyprland
      rose-pine-hyprcursor
      hyprcursor
    ];

    xdg.portal.enable = true;
    xdg.portal.extraPortals = [
      pkgs.xdg-desktop-portal-hyprland
    ];
  });

  perSystem = {inputs', ...}: {
    packages.hyprland = inputs'.hyprland.packages.default;
  };
}
