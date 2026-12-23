{
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules.hyprpaper = moduleWithSystem ({self', ...}: {
    environment.systemPackages = with self'.packages; [
      hyprpaper
    ];
  });

  perSystem = {pkgs, ...}: {
    packages.hyprpaper = let
      config-file = pkgs.writeText "hyprpaper.conf" ''
        wallpaper {
        	monitor =
        	path = ${./wallpapers}
        	fit_mode = cover
        }

        wallpaper {
        	monitor = eDP-1
        	path = ${./wallpapers/gruv-abstract-maze.png}
        	fit_mode = cover
        }

        splash = false
      '';
    in
      inputs.wrapper-modules.lib.wrapPackage ({...}: {
        inherit pkgs;
        package = pkgs.hyprpaper;
        flags = {
          "--config" = config-file;
        };
      });
  };
}
