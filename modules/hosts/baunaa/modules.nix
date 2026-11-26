{ self, config, ... }: {

  flake.modules.nixos."hosts/baunaa" = {
    imports = with config.flake.modules.nixos;
    [
      base
      shell
      desktop
      games
      dev
      ai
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
        ai
	  ];
      }
    ];
  };
}     
