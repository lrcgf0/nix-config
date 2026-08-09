{
  flake.modules.nixos.shell = 
  { pkgs, ... }: {
    services.dictd = {
      enable = true;
      DBs = with pkgs.dictdDBs; [
        wordnet
        #wiktionary
        fra2eng
      ];
    };
  };
}
