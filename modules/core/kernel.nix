#############################
### Kernel Package Config ###
#############################

{ config, lib, pkgs, ... }:

    let
	cfg = config.custom.kernel;
    in

{

    options.custom.kernel = {
	enableLtsSpecialisation = lib.mkEnableOption "secondary LTS kernel boot entry";
    };
    
    config = {
    # Default boot entry to latest kernel, overridable by any host or profile
    boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

    # Secondary boot entry with LTS kernel when specialisation is enabled
    specialisation = lib.mkIf cfg.enableLtsSpecialisation {
	lts.configuration = {
	    system.nixos.tags = [ "LTS" ];
	    boot.kernelPackages = lib.mkForce pkgs.linuxPackages;
	    };
	};
    };
}
