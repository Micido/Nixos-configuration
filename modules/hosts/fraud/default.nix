{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.fraud = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      fraudConfiguration
    ];
  };
}
