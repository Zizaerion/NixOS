##################################
### Gaming Config ################
##################################

{ pkgs, ... }:

{

    #############
    ### Steam ###
    #############
    programs.steam = {
	enable = true;
	extraCompatPackages = with pkgs; [
	    proton-ge-bin
	];
    };

    #######################
    ### Gaming Packages ###
    #######################
    environment.systemPackages = with pkgs; [
	# Retroarch
	retroarch-full

	# Heroic Launcher
	heroic
    ];
}
