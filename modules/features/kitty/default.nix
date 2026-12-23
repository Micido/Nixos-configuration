{
  self,
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.kitty = moduleWithSystem (
    {self'}: {
      environment.systemPackages = with self'.packages; [kitty];
    }
  );

  perSystem = {pkgs, ...}: {
    packages.kitty = inputs.wrapper-modules.wrappers.kitty.wrap {
      inherit pkgs;

      # Env
      environment = let
        fontsConf = pkgs.makeFontsConf {
          fontDirectories = with pkgs.nerd-fonts; [fira-mono fira-code];
        };
      in {
        "FONTCONFIG_FILE" = "${fontsConf}";
      };

      # Font
      font = {
        name = "FiraMono Nerd Font Mono";
        size = 11;
      };

      # Settings
      settings = {
        tab_bar_style = "separator";
        tab_separator = "ㅤ";
        tab_title_template = "{index} {''.join([s[:2]+'/' if s[0]=='.' else s[:1]+'/' for s in tab.active_wd.replace('/home/micido','~').split('/')[:-1]]) + tab.active_wd.replace('/home/micido','~').split('/')[-1]} ";
        font_size = 11;
        scrollbar = "never";
        pixel_scroll = false;
        window_padding_width = 9;
        background_opacity = 0.8;
        confirm_os_window_close = 0;
        enable_audio_bell = false;
        cursor_trail = 1;
        cursor_trail_start_threshold = 1;
        cursor_trail_color = "#9ccfd8";
        cursor_shape = "beam";
        allow_remote_control = true;
        remember_window_size = false;
      };

      # Theme
      themeFile = "rose-pine";
    };
  };
}
