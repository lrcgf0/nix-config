{ inputs, config, ... }: {

  flake.modules.nixos.caches = {
    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
    };
  };
      
  flake.modules.homeManager.desktop = 
    { pkgs, ... }: {
    imports = [
      inputs.noctalia.homeModules.default
    ];

    home.sessionVariables = {
      QT_QPA_PLATFORMTHEME  = "qt6ct";
    };

    programs.noctalia = {
      enable = true;

      settings = {
        shell = {
          date_format = "%y.%m.%d, %u";

          panel = {
            transparency_mode = "soft";
            session_placement = "centered";
          };
        };

        osd = {
          background_opacity = 0.5;
        };

        lockscreen = {
          blur_intensity = 0.0;
        };

        keybinds = {
          cancel = ["escape" "Ctrl+W" "Ctrl+Comma"];
          left = ["left" "Ctrl+H"];
          right = ["right" "Ctrl+L"];
          up = ["up" "Ctrl+K"];
          down = ["down" "Ctrl+J"];
        };

        widget.clock = {
          tooltip_format = "{:%H:%M:%S}\n{:%y.%m.%d, %u}";
        };

        widget.cpu_temp = {
          type = "sysmon";
          stat = "cpu_temp";
        };

        widget.disk_usage = {
          type = "sysmon";
          stat = "disk_pct";
        };

        widget.media = {
          hide_when_no_media = false;
        };

        widget.tray = {
          hidden = [ "fcitx5" "blueman" "warp-taskbar" ];
        };

        widget.notifications = {
          hide_when_no_unread = true;
        };

        widget.volume = {
          show_label = false;
        };

        bar.default = {
          margin_ends = 30;

          capsule = true;

          start = [ "clock" "cpu" "cpu_temp" "ram" "disk_usage" ];
          center = [ "workspaces" ];
          end = [ "media" "tray" "notifications" "caffeine" "bluetooth" "volume" "battery" "control-center" ];
        };
        
      };
    };
  };
}
