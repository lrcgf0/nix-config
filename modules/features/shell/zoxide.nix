{
  flake.modules.nixos.shell = {
    programs.zoxide = {
      enable = true;
      enableBashIntegration = true;
      enableZshIntegration = true;
      flags = [
      "--cmd cd" # This replaces the cd command with zoxide
      ];
    };
  };
}
