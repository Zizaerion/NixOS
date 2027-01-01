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
    
    # Enable graphics support for kmscon on raspberrypi 4B
    hardware.graphics.enable = true;
    boot.initrd.kernelModules = [ "vc4" "v3d" ];

    # Disable the smartd service since SD cards don't have support for it
    services.smartd.enable = false;


    system.stateVersion = "26.11";

}

