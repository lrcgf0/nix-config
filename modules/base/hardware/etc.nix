{
  flake.modules.nixos.base = {
    services.printing.enable = true;

    powerManagement.powertop.enable = true;

    services.upower.enable = true;

    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };
    environment.sessionVariables = { LIBVA_DRIVER_NAME = "iHD"; };

    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    hardware.bluetooth.enable = true;
    hardware.bluetooth.powerOnBoot = true;
    services.blueman.enable = true;

    services.udisks2.enable = true;
  };
}
