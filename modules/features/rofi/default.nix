{
  self,
  inputs,
  ...
}: {
  perSystem = {pkgs, ...}: {
    packages.rofi = inputs.wrapper-modules.wrappers.rofi.wrap {
      inherit pkgs;
      "config.rasi".path = ./config.rasi;
    };
  };
}
