{
  networking.extraHosts = "194.242.2.2 dns.mullvad.net";

  services.dnsproxy = {
    enable = true;
    settings = {
      listen-addrs = ["127.0.0.1"];
      listen-ports = [53];

      upstream = ["https://dns.mullvad.net/dns-query"];

      cache = true;
      cache-size = 4194304;
      edns = true;
      timeout = "10s";
    };
  };

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNS = ["127.0.0.1"];
      FallbackDNS = [];
      Domains = ["~."];
      DNSSEC = "false";
    };
  };
}
