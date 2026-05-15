{
  flake.modules.nixos.base = {
    systemd.tmpfiles.rules = [
      "w /sys/class/power_supply/BAT0/charge_control_end_threshold - - - - 80"
    ];

    services.thermald.enable = true;
    powerManagement.powertop.enable = true;
    services.upower.enable = true;
  };
}
