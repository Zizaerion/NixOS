##################################
### Pi-hole Host Configuration ###
##################################

{ ... }:

{

    imports = [
	./hardware-configuration.nix
	../../modules/profiles/server.nix
	../../modules/services/unbound.nix
	../../modules/services/pihole.nix
	../../modules/services/caddy.nix
    ];

    networking.hostName = "raspberrypi";

    # Pi 4B uses U-boot/MBR (generic-extlinux-compatible) instead of UEFI/GPT
    myBoot.useUefi = false;

    system.stateVersion = "26.11";

}

