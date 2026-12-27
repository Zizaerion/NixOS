##################################
### Graphics and Gaming Config ###
##################################

{config, lib, pkgs, ... }:

{
    hardware.graphics = {
	enable = true;
	enable32Bit = true;
    };

    #############
    ### Steam ###
    #############
    programs.steam = {
	enable = true;
	extraCompatPackages = with pkgs; [
	    proton-ge-bin
	];
    };
}
