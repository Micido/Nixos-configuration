{
  inputs,
  self,
  ...
}: {
  flake.nixosModules.fraudConfiguration = {pkgs, ...}: let
    pkgsUnstable = import inputs.nixpkgs-unstable {
      system = pkgs.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };
  in {
    imports = with self.nixosModules; [
      fraudHardware
      zsh
      nvim
      kitty
      niri
      dunst
      hyprland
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

    boot.initrd.systemd.dbus.enable = true;

    services.dbus.enable = true;

    environment.systemPackages = with pkgs; let
      sys = pkgs.stdenv.hostPlatform.system;
    in [
      cinny-desktop
      dbus
      devenv
      quickshell
      firefox
      vim
      alejandra
      git
      fzf
      grc
      obsidian
      libnotify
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
      github-cli
      btop
      htop
      ffmpeg
      pkgsUnstable.tuxedo
      pkgsUnstable.fetch
      fastfetch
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
