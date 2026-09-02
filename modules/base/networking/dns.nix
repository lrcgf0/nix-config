{
  flake.modules.nixos.base = {
    services.resolved = {
      #enable = true;

      settings.Resolve = {
        DNS = [
          "94.140.14.14#dns.adguard-dns.com"
          "94.140.15.15#dns.adguard-dns.com"
        ];

        DNSOverTLS = "true";

        # Route all DNS domains through these servers.
        Domains = [ "~." ];
      };
    };
  };
}
