{ moduleWithSystem, ... }: {
	flake.nixosModules.hyprland = moduleWithSystem ({ self', ... }: {
		programs.hyprland = {
			enable = true;
			package = self'.packages.hyprland;
			withUWSM = true;
		};
	});

	perSystem = { inputs', ... }: {
		packages.hyprland = inputs'.hyprland.packages.default;
	};
}
