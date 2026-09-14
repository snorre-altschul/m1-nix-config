{
  lib,
  config,
  ...
}: {
  services.openthread-border-router = {
    enable = true;
    rest.listenPort = 14209; # Port conflict
    radio = {
      url = "spinel+hdlc+uart:///dev/ttyACM0";
    };
    backboneInterfaces = lib.mkForce [
      "wlan0"
    ];
  };

  boot.kernel.sysctl = {
    # Makes UDP connections last longer before timing out.
    # Fixes sleepy devices connection issues
    "net.netfilter.nf_conntrack_udp_timeout_stream" = 3600;
    # Fixes outages having up to 30min outages
    "net.ipv6.conf.all.forwarding" = lib.mkForce 2;
  };

  # Required for OTBR and Matter
  networking.enableIPv6 = true;
  services.avahi = {
    enable = true;
    allowInterfaces = ["wlan0"];
  };
}
