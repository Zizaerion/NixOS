############################
### Host Specific Config ###
############################

{ ... }:

{

    imports = [
	./hardware-configuration.nix
	../../modules/profiles/desktop.nix
	../../modules/hardware/amd.nix
	../../modules/hardware/rgb.nix
	../../modules/desktop-environments/hyprland.nix
	../../modules/desktop-applications/gaming.nix
	../../modules/hardware/display-tools.nix
    ];

    ######################
    ### Network Config ###
    ######################
    networking.hostName = "Nix-Desktop";
    
    ###################################
    ### Secondary drives on desktop ###
    ###################################
    fileSystems."/mnt/slow-games" = {
	device = "/dev/disk/by-uuid/5b351e95-579f-4b56-9f16-85a936d1a113";
	fsType = "ext4";
	options = [
	    "defaults"
	    "noatime"
	    "nofail"
	    ];
    };

    fileSystems."/mnt/slow-games-extended" = {
	device = "/dev/disk/by-uuid/85cfd2fa-577f-4cfb-989c-2e8fe45d76a6";
	fsType = "ext4";
	options = [
	    "defaults"
	    "noatime"
	    "nofail"
	    ];
    };
    
    # Don't change this unless directed to upon upgrading to a new NixOS release
    system.stateVersion = "26.11";

}
