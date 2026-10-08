{
  self,
  inputs,
  ...
}: {
  perSystem = {pkgs, ...}: {
    packages.tealdeer = inputs.wrapper-modules.wrappers.tealdeer.wrap {
      inherit pkgs;
      settings = {
        display = {
          use_pager = false;
          compact = true;
        };
        style = {
          description = {
            foreground = {
              rgb = {
                r = 224;
                g = 222;
                b = 244;
              };
            };
          };
          command_name = {
            foreground = {
              rgb = {
                r = 235;
                g = 188;
                b = 186;
              };
            };
            bold = true;
          };
          example_text = {
            foreground = {
              rgb = {
                r = 49;
                g = 116;
                b = 143;
              };
            };
            bold = true;
          };
          example_code = {
            foreground = {
              rgb = {
                r = 235;
                g = 188;
                b = 186;
              };
            };
          };
          example_variable = {
            foreground = {
              rgb = {
                r = 235;
                g = 188;
                b = 186;
              };
            };
            underline = true;
          };
        };
        search = {
          languages = ["en"];
          platforms = ["linux" "common" "windows" "all"];
        };
      };
    };
  };
}
