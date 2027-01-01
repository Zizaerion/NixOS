####################
### Caddy Config ###
####################

{ ... }:

{

    services.caddy = {
	enable = true;

    # Adjust the hostname to match your local DNS record in Pi-hole
    virtualHosts = {
	#################
	### CA Config ###
	#################

	"acme.internal".extraConfig = ''
	    tls internal
	    acme_server
	'';

	"http://cert.internal".extraConfig = ''
	    root * /var/www/cert
	    file_server
	'';

	############################
	### Reverse Proxy Config ###
	############################

	"jellyfin.internal".extraConfig = ''
	    tls internal
	    reverse_proxy ross-media-server.internal:8096 {
	    header_up X-Real-IP {remote_host}
	    header_up X-Forwarded-For {remote_host}
	    header_up X-Forwarded-Proto {scheme}
	    }
	'';

	"http://jellyfin-media.internal".extraConfig = ''
	    reverse_proxy ross-media-server.internal:8096 {
	    header_up X-Real-IP {remote_host}
	    header_up X-Forwarded-For {remote_host}
	    header_up X-Forwarded-Proto {scheme}
	    }
	'';

	"pihole.internal".extraConfig = ''
	    tls internal
	    redir / /admin 308
	    reverse_proxy localhost:8080
	'';

	"router-openwrt.internal".extraConfig = ''
	    tls internal
	    reverse_proxy openwrt.internal:80
	    header Location http:// https://
	'';

	"switch-openwrt.internal".extraConfig = ''
	    tls internal
	    reverse_proxy zyxel-openwrt.internal:80
	    header Location http:// https://
	'';

	"proxmox.internal".extraConfig = ''
	    tls internal
	    reverse_proxy https://ross-proxmox.internal:8006 {
		transport http {
		tls_insecure_skip_verify
		    }
		}
	'';

	"zabbix.internal".extraConfig = ''
	    tls internal
	    reverse_proxy http://zabbix-server.internal:8080
	'';
	};
    };
    

    # Open HTTP/HTTPS for Caddy (keep 8080 closed externally)
    services.firewalld.zones.home.ports = [
	{ port = 80; protocol = "tcp"; }
	{ port = 443; protocol = "tcp"; }
	{ port = 443; protocol = "udp"; }
    ];

}
