############################################
### Tier 2 common hardware config module ###
############################################

{ ... }:

{

    imports = [
	./audio.nix
	./firmware.nix
	./gpu-tools.nix
	./power-management.nix
	./disks.nix
    ];

}
