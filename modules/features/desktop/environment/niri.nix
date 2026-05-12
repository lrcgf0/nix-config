{ inputs, config, pkgs, ... }: {

  flake.modules.homeManager.desktop = {
    imports = [
      inputs.niri.homeModules.niri
    ];

    programs.niri = {
      enable = true;

      settings = {
        prefer-no-csd = true;

	spawn-at-startup = [
	  {
	    command = [
	      "noctalia-shell"
	    ];
	  }
	];

        input = {
	  keyboard.xkb = {
	    layout = "us";
	    variant = "dvorak";
	    options = "caps:backspace";
	  };

	  mod-key = "Alt";
	  mod-key-nested = "Super";

	  touchpad = {
	    tap = true;
	    natural-scroll = true;
	    dwt = true;
	  };
	};

	binds = {
	  #Missing: set-volume, brightnessctl, focus/move to first/last monitor, wheelscroll, workspace index, switch-layout, toggle-keyboard-shortcuts-inhibit
	  #TODO: make columns outside the monitor be visible without changing focus

	  "Mod+Shift+slash".action.show-hotkey-overlay = {};
	  "Mod+O".action.toggle-overview = {};
	  #"Mod+Return".spawn-sh = lib.getExe pkgs.kitty;
	  "Mod+Return".action.spawn = "alacritty";
	  "Mod+apostrophe".action.close-window = {};
	  "Mod+Shift+E".action.quit = {};

	  #Column
	  "Mod+H".action.focus-column-left = {};
	  "Mod+S".action.focus-column-right = {};
	  "Mod+T".action.focus-window-down = {};
	  "Mod+N".action.focus-window-up = {};

	  "Mod+Ctrl+H".action.move-column-left = {};
	  "Mod+Ctrl+S".action.move-column-right = {};
	  "Mod+Ctrl+T".action.move-window-down = {};
	  "Mod+Ctrl+N".action.move-window-up = {};

	  "Mod+P".action.switch-preset-column-width = {};
	  "Mod+F".action.maximize-column = {};
	  "Mod+Ctrl+F".action.expand-column-to-available-width = {};
	  "Mod+Shift+F".action.fullscreen-window = {};

	  "Mod+BracketLeft".action.set-column-width = "-10%";
	  "Mod+BracketRight".action.set-column-width = "+10%";

	  "Mod+J".action.center-column = {};
	  "Mod+Ctrl+J".action.center-visible-columns = {};

	  "Mod+Comma".action.toggle-column-tabbed-display = {};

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

	  #Window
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

	  #Screenshot
	  "Print".action.screenshot = {};
	  "Ctrl+Print".action.screenshot-screen = {};
	  "Super+Print".action.screenshot-window = {};

	  #Hardware
	  "Mod+Shift+F5".action.power-off-monitors = {};
	  "Mod+Shift+B".action.spawn-sh = "bluetoothctl connect 44:EA:30:CA:82:69";

	};
      };
    };
  };
}
