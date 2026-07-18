{ inputs, config, ... }: {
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

          clipboard_confirm_clear_history = false;

          panel = {
            transparency_mode = "glass";
            session_placement = "centered";
          };
        };

        osd = {
          background_opacity = 0.5;
        };

        keybinds = {
          cancel = ["escape" "Ctrl+W" "Ctrl+Comma"];
          left = ["left" "Ctrl+H"];
          right = ["right" "Ctrl+L"];
          up = ["up" "Ctrl+K"];
          down = ["down" "Ctrl+J"];
        };

        wallpaper = {
          directory = "/home/baunaa/wallpapers/good";

          automation = {
            enabled = true;
            interval_seconds = 300;
          };
        };

        lockscreen = {
          blur_intensity = 0.0;
          tint_intensity = 0.0;

          wallpaper = "/home/baunaa/wallpapers/25/00121.png";
        };

        widget.workspaces = {
          hide_when_empty = true;
        };

        widget.clock = {
          format = "{:%H:%M}";
          tooltip_format = "{:%H:%M:%S, %Z}";
        };

        widget.date = {
          type = "clock";
          format = "{:%y.%m.%d, %u}";
          tooltip_format = "{:%Y.%m.%d, %A}";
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
          margin_ends = 0;
          margin_edge = 0;

          background_opacity = 0;

          capsule = true;

          start = [ "clock" "date" "cpu" "cpu_temp" "ram" "disk_usage" ];
          center = [ "workspaces" ];
          end = [ "media" "tray" "notifications" "caffeine" "bluetooth" "volume" "battery" "control-center" ];
        };

        battery.warning_threshold = 30;
        battery.device."/org/freedesktop/UPower/devices/headset_dev_80_C3_BA_96_88_35".warning_threshold = 30;

        location = {
          custom_schedule = true;
          sunset = "03:00";
          sunrise = "08:00";
        };

        nightlight = {
          enabled = true;
          temperature_day = 6500;
          temperature_night = 4000;
        };

        weather.enabled = false;
        
      };
    };
  };
}
