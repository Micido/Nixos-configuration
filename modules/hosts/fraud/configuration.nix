{
  self,
  ...
}: {
  flake.nixosModules.fraudConfiguration = {
    pkgs,
    ...
  }: {
    imports = with self.nixosModules; [
      fraudHardware
      zsh
      nvim
      kitty
      niri
      sddm
      base
    ];

    fonts.packages = with pkgs; [
      nerd-fonts.fira-code
      nerd-fonts.fira-mono
    ];

    networking.hostName = "fraud";
    networking.networkmanager.enable = true;

    hardware.bluetooth.enable = true;
    services.blueman.enable = true;

    services.upower.enable = true;

    services.udisks2.enable = true;

		services.dbus.enable = true;

    environment.systemPackages = with pkgs;
		let
      sys = pkgs.stdenv.hostPlatform.system;
    in [
      firefox
      vim
      git
      fzf
      grc
      obsidian
      bluetui
      pstree
      zip
      unzip
      killall
      jq
      lsd
      lazygit
      fd
      pv
      ripgrep
      hwinfo
      udiskie
      fetch
      github-cli
      btop
      htop
      ffmpeg
      tuxedo
      bat
      lolcat
      nnn
      aria2
      self.packages.${sys}.zen
      self.packages.${sys}.zathura
			xdotool
      self.packages.${sys}.rofi
      self.packages.${sys}.tealdeer
    ];
  };
}
