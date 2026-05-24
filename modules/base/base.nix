{
  flake.modules.nixos.base =
  { pkgs, ... }: {
    programs.firefox.enable = true;

    nixpkgs.config.allowUnfree = true;

    environment.systemPackages = with pkgs; [
      vim
      git
      wev
    ];
  };
}
