{ inputs, ... }: {

	perSystem = { pkgs, ... }: {
		packages.dunst = inputs.wrapper-modules.lib.wrapPackage ({ config, wlib, lib, ... }: {
			inherit pkgs;
			package = pkgs.dunst;
			flags = {
				"-config" = ./dunstrc ;
			}
		})
	}
}
