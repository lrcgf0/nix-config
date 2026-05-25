{ self, config, ... }: {

  flake.modules.nixos."hosts/baunaa" = {
    imports = with config.flake.modules.nixos;
    [
      base
      shell
      editors
      desktop
      games
      dev
    ]

    ++ [
      {
	home-manager.users.baunaa.imports =
	  with config.flake.modules.homeManager;
	  [
	    base
	    shell
	    editors
	    desktop
	    sofia
        dev
	  ];
      }
    ];
  };
}     
