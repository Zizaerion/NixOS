#############################
### Pi-hole Server Config ###
#############################

{ lib, ... }:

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
	    hosts = [
		"192.168.2.161 pihole.internal"
		"192.168.2.161 cert.internal"
		"192.168.2.161 jellyfin.internal"
		"192.168.2.161 jellyfin-media.internal"
		"192.168.2.161 router-openwrt.internal"
		"192.168.2.161 switch-openwrt.internal"
		"192.168.2.161 proxmox.internal"
		"192.168.2.161 zabbix.internal"
	    ];
	    # Adjust to match your LAN interface / listening mode
	    listeningMode = "LOCAL";
	    };

	    webserver = {
		domain = lib.mkForce "pihole.internal";	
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

