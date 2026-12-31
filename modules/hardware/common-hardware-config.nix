############################################
### Tier 2 common hardware config module ###
############################################

{ ... }:

{

    imports = [
	./firmware.nix
	./power-management.nix
	./disks.nix
    ];

}
