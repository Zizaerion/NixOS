##################################
### Common Networking Settings ###
##################################

{ lib, ... }:

{

    networking = {
	useNetworkd = true;
	networkmanager.enable = false;
	wireless.iwd.enable = lib.mkDefault false;
	firewall.enable = false;
	nftables.enable = true;
    };

    # Systemd-Resolved enable
    services.resolved.enable = true;

    # Firewalld Config
    services.firewalld = {
	enable = true;
	settings = {
	DefaultZone = "home";
    };

	zones = {
	    home = {
		services = [
		    "dhcpv6-client" 
		    "mdns"
		];
		protocols = [
		    "ipv6-icmp"
		];
	    };
	};
    };

}
