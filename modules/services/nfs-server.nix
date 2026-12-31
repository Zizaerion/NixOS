#########################
### NFS Server Config ###
#########################

{ ... }:

{

    # Enable NFS service
    services.nfs.server.enable = true;

    # Set up NFS service options
    services.nfs.settings.nfsd = {
	upd = false;
	vers3 = false;
	vers4 = true;
    };

    # Enable firewalld rules to allow nfs connections
    services.firewalld.zones.home.services = [ "nfs" ];	

}
