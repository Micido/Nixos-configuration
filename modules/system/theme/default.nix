{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.systemTheme = {
    config,
    pkgs,
    lib,
    ...
  }: {
    imports = with self.nixosModules; [
      RosePineGtk
    ];
  };
}
