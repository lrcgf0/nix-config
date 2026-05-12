{ config, pkgs, ... }:

  {
/*
  services.greetd = {
    enable = true;
    settings = { 
      default_session = {
        command = "${pkgs.greetd}/bin/agreety --cmd Hyprland";
	user = "baunaa";
      };
    };
  };
*/

  # Enable CUPS to print documents.
  services.printing.enable = true;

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
  
  #services.tlp.enable = true;
  powerManagement.powertop.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
    ];
  };
  environment.sessionVariables = { LIBVA_DRIVER_NAME = "iHD"; }; 

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;
  
  services.udisks2.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.baunaa = {
    isNormalUser = true;
    description = "baunaa";
    extraGroups = ["networkmanager" "wheel"];
    packages = with pkgs; [
      networkmanagerapplet
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
     vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
     git
     #openvpn
     #networkmanager-openvpn
  #  wget
    # inputs.zen-browser.packages."${system}".beta
  ];

  system.stateVersion = "24.11"; # Did you read the comment?

}
