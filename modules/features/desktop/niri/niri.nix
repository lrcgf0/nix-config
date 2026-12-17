{ inputs, config, pkgs, ... }: {
  flake.modules.nixos.desktop = 
  { pkgs, ... }: {
    nixpkgs.overlays = [ inputs.niri.overlays.niri ];

    services.greetd = {
      enable = true;
      settings = { 
        default_session = {
          command = "${pkgs.greetd}/bin/agreety --cmd niri-session";
	  user = "baunaa";
        };
      };
    };

    environment.systemPackages = with pkgs; [
      xwayland-satellite
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
      nautilus
    ];

    programs.dconf.enable = true;
  };

  flake.modules.homeManager.desktop = 
    { pkgs, ... }: {
    home.packages = with pkgs; [
      wireplumber
    ];

    home.pointerCursor = {
      enable = true;
      gtk.enable = true;
      x11.enable = true;

      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 28;
    };

    imports = [
      inputs.niri.homeModules.niri
    ];

    programs.niri = {
      package = pkgs.niri-unstable;

      enable = true;

      settings = {
	    outputs.eDP-1 = {
	      scale = 1.1;
          position.x = -1745;
          position.y = 0;
	    };

        outputs.DP-2 = {
          mode = {
            width = 2560;
            height = 1600;
            refresh = 144.001;
          };
          
          position.x = 0;
          position.y = 0;

          focus-at-startup = true;
        };

        prefer-no-csd = true;

	    spawn-at-startup = [
	      {
	    command = [
	      "noctalia"
          # "fcitx5-remote -s keyboard-us" does not work
	    ];
	      }
	    ];

        hotkey-overlay = {
          skip-at-startup = true;
        };

	  window-rules  = [
      {
	    # Rounded corners for a modern look
	    geometry-corner-radius = 
	      let
	        r = 20.0;
	      in
	      {
	        top-left = r;
	        top-right = r;
	        bottom-left = r;
	        bottom-right = r;
	      };

	    # Clips window contents to the rounded corner boundaries
	    clip-to-geometry = true;
	  } 

      {
        matches = [ { app-id = "dev.noctalia.Noctalia.Settings"; } ];
        open-floating = true;
        default-column-width.fixed = 1080;
        default-window-height.fixed = 920;
      }

      {
        matches = [ 
          { title = "Zen Twilight"; }
          #{ title = "btop"; } dose not work
          { title = "Cursor Agents"; }
          { app-id = "org.kde.okular"; }
          { app-id = "joplin-app-desktop"; }
          { title = "Portfolio Performance"; }
        ];
        open-maximized = true;
      }

      {
        matches = [ 
          { title = "viewer.py"; } 
          { title = ".viewer-wrapped"; }
        ];
        open-maximized = true;
      }

      {
        matches = [ 
          { app-id = "waydroid.com.neowizgames.game.browndust2.ones"; } 
          { app-id = "readest"; }
        ];
        open-fullscreen = true;
      }

      {
        matches = [ { title = "Charting Workstation"; } ];
        open-maximized = true;
      }
    ];

	layer-rules = [
      {
        matches = [ { namespace="^noctalia-wallpaper"; } ];
        place-within-backdrop = true;
      }

      { 
        matches = [ { namespace="^noctalia-(bar-[^\"]+|notification|dock|panel|osd)$"; } ];
        background-effect = {
          xray = true;
          blur = false;
        };
      }

      {
        matches = [ { namespace="^noctalia-attached-panel"; } ];
        background-effect = {
          xray = true;
          blur = false;
        };
      }
	];

	layout = {
	  default-column-width = { proportion = 0.5; };

	  preset-column-widths = [
	    { proportion = 0.33333; }
	    { proportion = 0.5; }
	    { proportion = 0.66666; }
	  ];

	  preset-window-heights = [
	    { proportion = 0.33333; }
	    { proportion = 0.5; }
	    { proportion = 0.66666; }
	  ];
		
	  background-color = "transparent";

      focus-ring.active = {
        gradient = {
          from = "#ffd166";
          to = "#ef476f";
          angle = 90;
        };
      };

      tab-indicator.active.color = "#ef476f";
	};

	overview = {
	  workspace-shadow.enable = false;
	};

	cursor = {
	  theme = "Bibata-Modern-Ice";
	  size = 28;

      hide-after-inactive-ms = 10000;
	};

	debug = {
	  # Allows notification actions and window activation from Noctalia
	  honor-xdg-activation-with-invalid-serial = {};
	};

    input = {
	  keyboard.xkb = {
	    layout = "us,us";
	    variant = "dvorak,";
	    options = "caps:backspace,lv3:switch";#compose:rctrl";
	  };

	  mod-key = "Alt";
	  mod-key-nested = "Super";

	  touchpad = {
	    tap = true;
	    natural-scroll = true;
	    dwt = true;
	  };

      mouse = {
        accel-speed = -0.5;
      };
	};

	binds = {
	  #Missing: moving to workspace by index, switch-layout, toggle-keyboard-shortcuts-inhibit, center-column
	  #TODO: make columns outside the monitor be visible without changing focus, move column with respect to a monitor
      #TODO: headset interaction

	  "Mod+Shift+slash".action.show-hotkey-overlay = {};
	  "Mod+O".action.toggle-overview = {};
	  "Mod+X".action.close-window = {};
	  "Mod+Shift+E".action.quit = {};
      
      "Mod+Return".action.spawn = "kitty";
      "Mod+Ctrl+Return".action.spawn-sh = "kitty -o background_opacity=1.0";
	  "Mod+Shift+Return".action.spawn = "zen-twilight";
     
      "Mod+K".action.spawn-sh = "fcitx5-remote -g 2 && fcitx5-remote -s hangul && niri msg action switch-layout 'next'";
      "Mod+Shift+K".action.spawn-sh = "fcitx5-remote -g Default && fcitx5-remote -s keyboard-us && niri msg action switch-layout 'next'";
      "Mod+U".action.spawn-sh = "wl-kbptr";
      "Mod+Shift+U".action.spawn-sh = "wl-kbptr -o modes=floating,click -o mode_floating.source=detect";

	  #Noctalia: core functions
	  "Mod+A".action.spawn-sh = "noctalia msg panel-toggle launcher";
	  "Mod+Ctrl+V".action.spawn-sh = "noctalia msg panel-toggle clipboard";
	  "Mod+F1".action.spawn-sh = "noctalia msg panel-toggle session";
	  "Mod+F11".action.spawn-sh = "noctalia msg session lock-and-suspend";
	  "Mod+F12".action.spawn-sh = "noctalia msg session lock";

	  #Noctalia: system controls
	  "Mod+F7".action.spawn-sh = "noctalia msg volume-down 3";
	  "Mod+F8".action.spawn-sh = "noctalia msg volume-up 3";
	  "Mod+F6".action.spawn-sh = "noctalia msg volume-mute";
	  "Mod+F2".action.spawn-sh = "noctalia msg brightness-down";
	  "Mod+F3".action.spawn-sh = "noctalia msg brightness-up";

	  #Noctalia: plugins
	  "Mod+Ctrl+slash".action.spawn-sh = "noctalia ipc call plugin:keybind-cheatsheet toggle";
	  "Mod+M".action.spawn-sh = "noctalia msg caffeine-enable; noctalia ipc call plugin:pomodoro start";
	  "Mod+Ctrl+M".action.spawn-sh = "noctalia ipc call plugin:pomodoro pause";
	  "Mod+Shift+M".action.spawn-sh = "noctalia msg caffeine-disable; noctalia ipc call plugin:pomodoro resetAll";
	  "Mod+Ctrl+E".action.spawn-sh = "noctalia ipc call plugin:timer toggle";

	  #Column
      "Mod+semicolon".action.focus-column-left-or-last = {};
      "Mod+Q".action.focus-column-right-or-first = {};
	  "Mod+H".action.focus-column-left = {};
	  "Mod+S".action.focus-column-right = {};
	  "Mod+T".action.focus-window-down = {};
	  "Mod+N".action.focus-window-up = {};

	  "Mod+Ctrl+H".action.move-column-left = {};
	  "Mod+Ctrl+S".action.move-column-right = {};
	  "Mod+Ctrl+T".action.move-window-down = {};
	  "Mod+Ctrl+N".action.move-window-up = {};

	  "Mod+D".action.focus-column-first = {};
	  "Mod+Minus".action.focus-column-last = {};
	  "Mod+Ctrl+D".action.move-column-to-first = {};
	  "Mod+Ctrl+Minus".action.move-column-to-last = {};

	  "Mod+P".action.switch-preset-column-width = {};
	  "Mod+F".action.maximize-column = {};
	  "Mod+Ctrl+F".action.expand-column-to-available-width = {};
	  "Mod+Shift+F".action.fullscreen-window = {};

	  "Mod+BracketLeft".action.set-column-width = "-10%";
	  "Mod+BracketRight".action.set-column-width = "+10%";

	  "Mod+Comma".action.toggle-column-tabbed-display = {};

      "Mod+Shift+1".action.focus-column = 1;
      "Mod+Shift+2".action.focus-column = 2;
      "Mod+Shift+3".action.focus-column = 3;
      "Mod+Shift+4".action.focus-column = 4;
      "Mod+Shift+5".action.focus-column = 5;

	  #Monitor
	  "Mod+Shift+H".action.focus-monitor-left = {};
	  "Mod+Shift+S".action.focus-monitor-right = {};
	  "Mod+Shift+T".action.focus-monitor-down = {};
	  "Mod+Shift+N".action.focus-monitor-up = {};

	  "Mod+Ctrl+Shift+H".action.move-column-to-monitor-left = {};
	  "Mod+Ctrl+Shift+S".action.move-column-to-monitor-right = {};
	  "Mod+Ctrl+Shift+T".action.move-column-to-monitor-down = {};
	  "Mod+Ctrl+Shift+N".action.move-column-to-monitor-up = {};

	  #Workspace
	  "Mod+C".action.focus-workspace-down = {};
	  "Mod+R".action.focus-workspace-up = {};

	  "Super+Tab".action.focus-workspace-previous = {};

	  "Mod+Ctrl+C".action.move-column-to-workspace-down = {};
	  "Mod+Ctrl+R".action.move-column-to-workspace-up = {};

	  "Mod+Shift+C".action.move-workspace-down = {};
	  "Mod+Shift+R".action.move-workspace-up = {};

	  "Mod+grave".action.focus-workspace = 9;
	  "Mod+1".action.focus-workspace = 1;
	  "Mod+2".action.focus-workspace = 2;
	  "Mod+3".action.focus-workspace = 3;
	  "Mod+4".action.focus-workspace = 4;
	  "Mod+5".action.focus-workspace = 5;
	  "Mod+6".action.focus-workspace = 6;
	  "Mod+7".action.focus-workspace = 7;
	  "Mod+8".action.focus-workspace = 8;
	  "Mod+9".action.focus-workspace = 9;

	  #Window
      "Mod+Tab".action.focus-window-previous = {};
	  "Mod+Slash".action.consume-or-expel-window-left = {};
	  "Mod+Equal".action.consume-or-expel-window-right = {};

	  "Mod+W".action.consume-window-into-column = {};
	  "Mod+V".action.expel-window-from-column = {};

	  "Mod+Shift+BracketLeft".action.set-window-height = "-10%";
	  "Mod+Shift+BracketRight".action.set-window-height = "+10%";

	  "Mod+Shift+P".action.switch-preset-window-height = {};
	  "Mod+Ctrl+P".action.reset-window-height = {};

	  "Mod+Z".action.toggle-window-floating = {};
	  "Mod+Shift+Z".action.switch-focus-between-floating-and-tiling = {};

      #wheelscroll
      "Mod+WheelScrollDown".action.focus-workspace-down = {};
      "Mod+WheelScrollDown".cooldown-ms = 150;
      "Mod+WheelScrollUp".action.focus-workspace-up = {};
      "Mod+WheelScrollUp".cooldown-ms = 150;
      "Mod+Ctrl+WheelScrollDown".action.move-column-to-workspace-down = {};
      "Mod+Ctrl+WheelScrollDown".cooldown-ms = 150;
      "Mod+Ctrl+WheelScrollUp".action.move-column-to-workspace-up = {};
      "Mod+Ctrl+WheelScrollUp".cooldown-ms = 150;

      "Mod+Shift+WheelScrollDown".action.focus-column-right = {};
      "Mod+Shift+WheelScrollUp".action.focus-column-left = {};
      "Mod+Ctrl+Shift+WheelScrollDown".action.move-column-right = {};
      "Mod+Ctrl+Shift+WheelScrollUp".action.move-column-left = {};

	  #Screenshot
	  "Print".action.screenshot = {};
	  "Ctrl+Print".action.screenshot-screen = {};
	  "Super+Print".action.screenshot-window = {};

	  #Hardware
	  "Mod+J".action.power-off-monitors = {};
	  "Mod+Shift+B".action.spawn-sh = "bluetoothctl connect 44:EA:30:CA:82:69";

      #"XF86AudioPause".action.spawn-sh = "noctalia msg media stop";
      #"XF86AudioPlay".action.spawn-sh = "noctalia msg media toggle";
	};
      };
    };
  };
}
