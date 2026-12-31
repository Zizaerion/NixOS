##############################
### Jellyfin Server Config ###
##############################

{ ... }:

{

    services.jellyfin = {
	enable = true;
    };

    # Ensure that the jellyfin user has access to the render and video groups to access the gpu for 
    # encoding and transcoding
    users.users.jellyfin.extraGroups = [ "render" "video"];

    # 8096 (http) and 7359 (client discovery)
    services.firewalld.zones.home.ports = [
	{ port = 8096; protocol = "tcp"; }
	{ port = 7359; protocol = "udp"; }
    ];

}
