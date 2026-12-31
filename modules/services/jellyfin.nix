##############################
### Jellyfin Server Config ###
##############################

{ ... }:

{

    services.jellyfin = {
	enable = true;
    };

    # 8096 (http) and 7359 (client discovery)
    services.firewalld.zones.home.ports = [
	{ port = 8096; protocol = "tcp"; }
	{ port = 7359; protocol = "udp"; }
    ];

}
