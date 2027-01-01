#############################
### Pi-hole Server Config ###
#############################

{ ... }:

{
  
    # Free up port 53 so pihole-FTL can bind to it
    services.resolved = {
	settings.Resolve = {
	    DNSStubListener = false;
	};
    };

    services.pihole-ftl = {
	enable = true;
	openFirewallDNS = false; # Managed via firewalld below (or set true if not using firewalld)

	settings = {
	    dns = {
	    upstreams = [ "127.0.0.1#5335" ];
	    # Adjust to match your LAN interface / listening mode
	    listeningMode = "LOCAL";
	    };
	};
    };

    services.pihole-web = {
	enable = true;
	ports = [ "8080o" ];
    };

    # Open DNS ports in firewalld (leave 8080 closed externally if accessed via Caddy)
    services.firewalld.zones.home.ports = [
	{ port = 53; protocol = "tcp"; }
	{ port = 53; protocol = "udp"; }
    ];

}

