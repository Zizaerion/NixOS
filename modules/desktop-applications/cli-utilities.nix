{ pkgs, ... }:

{

    ########################
    ### Common CLI Tools ###
    ########################
    environment.systemPackages = with pkgs; [
	
	# Filesystems / files
	exfatprogs
	xdg-utils
	xdg-user-dirs
	stow
	unzip
	lsof
	tree
	ripgrep
	zip
	dig

	# System Info Utilities
	btop
	fastfetch
	lm_sensors
	usbutils
    ];

}
