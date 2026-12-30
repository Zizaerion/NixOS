#############################
### Kernel Package Config ###
#############################

{ lib, pkgs, ... }:

{

    # Default boot entry with latest linux kernel version
    boot.kernelPackages = pkgs.linuxPackages_latest;

    # Secondary boot entry with LTS kernel
    specialisation = {
	lts.configuration = {
	    system.nixos.tags = [ "LTS" ];
	    boot.kernelPackages = lib.mkForce pkgs.linuxPackages;
	    };
    };

}
