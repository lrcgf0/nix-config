{
  flake.modules.nixos.base = 
  { pkgs, ... }: {
  services.printing.enable = true;
  
  /*
  services.auto-cpufreq.enable = true;
  services.auto-cpufreq.settings = {
    battery = {
      governor = "powersave";
      turbo = "never";
    };
    charger = {
      turbo = "auto";
    };
  };
  */

  powerManagement.powertop.enable = true;

  services.upower.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  #  extraPackages = with pkgs; [
  #    intel-media-driver
   # ];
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

  users.users.baunaa = {
    isNormalUser = true;
    description = "baunaa";
    extraGroups = [ "networkmanager" "wheel" ];
#    packages = with pkgs; [
 #     networkmanagerapplet
  #  ];
  };

  programs.firefox.enable = true;

  nixpkgs.config.allowUnfree = true;
  
  environment.systemPackages = with pkgs; [
   # vim
    git
    wev
    python313Packages.pkgutil-resolve-name
  ];

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc
    zlib
    glib
    libGL
    libX11
    libXi
    libXrender
    fontconfig
    freetype
  ];

};
}
