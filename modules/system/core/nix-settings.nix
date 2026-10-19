{
  ...
}: {
  flake.nixosModules.nix = {
    ...
  }: {
    nix = {
      settings = {
        cores = 2;
        trusted-users = ["root"];
        experimental-features = [
          "nix-command"
          "flakes"
        ];
				substituters = ["https://hyprland.cachix.org"];
				trusted-substituters = ["https://hyprland.cachix.org"];
				trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
      };
      optimise.automatic = true;
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 5d";
      };
    };

    nixpkgs.config.allowUnfree = true;
  };
}
