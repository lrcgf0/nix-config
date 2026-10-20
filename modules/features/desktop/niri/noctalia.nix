{ inputs, config, ... }: {
  flake.modules.homeManager.desktop = 
    { pkgs, ... }: {
    # Home Manager now ships this option too; keep the flake module.
    disabledModules = [ "programs/noctalia.nix" ];

    imports = [
      inputs.noctalia.homeModules.default
    ];

    home.sessionVariables = {
      QT_QPA_PLATFORMTHEME  = "qt6ct";
    };

    programs.noctalia = {
      enable = true;

      settings = {
        theme = {
          mode = "dark";
        };

        audio = {
          enable_power_sounds = false;
        };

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
          stat = "disk_free";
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

        idle.behavior.lock = {
          timeout = 900;
          action = "lock";
          enabled = true;
        };
        idle.behavior.screen-off = {
          timeout = 960;
          action = "screen_off";
          enabled = true;
        };
        idle.behavior.suspend = {
          timeout = 1200;
          action = "suspend";
          enabled = true;
        };

        location = {
          custom_schedule = true;
          sunset = "22:00";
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
