############################
### Host Specific Config ###
############################

{ ... }:

{

    imports = [
	./hardware-configuration.nix
	../../modules/profiles/server.nix
	../../modules/hardware/intel.nix
	../../modules/services/jellyfin.nix
	../../modules/services/nfs-server.nix
	../../modules/desktop-applications/git.nix
    ];

    # Set the hostname
    networking.hostName = "ross-media-server";
    
    # NFS exports for moving media over the network to the server
    services.nfs.server.exports = ''
	/mnt/Jellyfin-Media/Jellyfin-Media	192.168.2.0/24(rw,sync,no_subtree_check,no_root_squash)
	/mnt/Jellyfin-Media-cont/Jellyfin-Media	192.168.2.0/24(rw,sync,no_subtree_check,no_root_squash)
	/mnt/Jellyfin-Staging			192.168.2.0/24(rw,sync,no_subtree_check,no_root_squash)
	'';
    
    # Setting up extra drive mounts on the system
    fileSystems."/mnt/Jellyfin-Media" = {
	device = "/dev/disk/by-uuid/7c70e496-ffeb-465d-a6b2-65e92fa0fa77";
	fsType = "ext4";
	options = [
	    "defaults"
	    "noatime"
	    "nofail"
	    ];
    };

    fileSystems."/mnt/Jellyfin-Media-cont" = {
	device = "/dev/disk/by-uuid/cef187e0-f923-42ed-94e8-6e5a8c3b60e8"; 
	fsType = "ext4";
	options = [
	    "defaults"
	    "noatime"
	    "nofail"
	    ];
    };

    fileSystems."/mnt/Jellyfin-Staging" = {
	device = "/dev/disk/by-uuid/6b4dfa8d-b54b-4ca7-9eb9-987d7f767645";
	fsType = "ext4";
	options = [
	    "defaults"
	    "noatime"
	    "nofail"
	];
    };

    # Ensuring Jellyfin doesn't start until after the drives it needs are mounted.
    systemd.services.jellyfin.unitConfig.RequiredMountsFor = [
	"/mnt/Jellyfin-Media"
	"/mnt/Jellyfin-Media-cont"
    ]; 
    
    # Initial system state version. Don't change unless directed to by NixOS guidance when upgrading releaes versions
    system.stateVersion = "26.11";

}
