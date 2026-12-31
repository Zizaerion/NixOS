#########################
### SSH Server Config ###
#########################

{ ... }:

{

    # Setup Openssh server config
    services.openssh = {
	enable = true;
	settings = {
	    PasswordAuthentication = false;
	    PermitRootLogin = "no";
	};
    };

    # Open firewall ports in firewalld to allow ssh connections
    services.firewalld.zones.home.services = [ "ssh" ];
}
