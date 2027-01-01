##################################
### Bootloader / Initrd Config ###
##################################

{config, lib, ... }:

{
    
    options.myBoot.useUefi = lib.mkOption {
	type = lib.types.bool;
	default = true;
	description = "Use UEFI/GPT with systemd-boot. Set false for extlinux/SD-card boards.";
    };

    config = {
	boot = lib.mkMerge [
	# Shared across all systems
	{
	    initrd.supportedFilesystems = [ "ext4" "vfat" ];
	}

	# Default: any UEFI / GPT system (x86_64 or aarch64)
	(lib.mkIf config.myBoot.useUefi {
	    initrd.systemd.root = "gpt-auto";

	    loader.systemd-boot = {
	    enable = true;
	    consoleMode = "max";
	    configurationLimit = 5;
	    };

	    loader.efi = {
	    efiSysMountPoint = "/boot";
	    canTouchEfiVariables = true;
	    };
	})

	# Opt-out: non-UEFI SD-card / U-Boot systems (e.g., Raspberry Pi 4B)
	(lib.mkIf (!config.myBoot.useUefi) {
	    loader.grub.enable = false;
	    loader.generic-extlinux-compatible = {
	    enable = true;
	    configurationLimit = 5;
		};
	    })
	];
    };
}



