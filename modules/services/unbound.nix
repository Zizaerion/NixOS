##############################
### Unbound Recursive DNS  ###
##############################

{ ... }:

{
  services.unbound = {
    enable = true;
    # Keeps root.key / DNSSEC trust anchor updated automatically
    enableRootTrustAnchor = true;

    settings = {
      server = {
        interface = [ "127.0.0.1" ];
        port = 5335;

        do-ip4 = true;
        do-udp = true;
        do-tcp = true;
        do-ip6 = true; # Set true if you use IPv6 locally

        # Only allow queries from the local machine (Pi-hole)
        access-control = [ "127.0.0.1/32 allow" ];

        # Security / hardening defaults from the Pi-hole Unbound guide
        harden-glue = true;
        harden-dnssec-stripped = true;
        use-caps-for-id = false;
        edns-buffer-size = 1232;
        prefetch = true;
        num-threads = 1;

        # Prevent DNS rebinding for RFC 1918 private ranges
        private-address = [
          "192.168.0.0/16"
          "169.254.0.0/16"
          "172.16.0.0/12"
          "10.0.0.0/8"
          "fd00::/8"
          "fe80::/10"
        ];
      };
    };
  };
}

