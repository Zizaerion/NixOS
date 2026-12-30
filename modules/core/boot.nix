##################################
### Bootloader / Initrd Config ###
##################################

{ ... }:

{
    ###########################################
    ### Systemd Initrd & GPT Auto-Discovery ###
    ###########################################
    boot.initrd.systemd.root = "gpt-auto";
    boot.initrd.supportedFilesystems = [ "ext4" "vfat"];

    ##################
    ### Bootloader ###
    ##################
    boot.loader.systemd-boot = {
	enable = true;
	consoleMode = "max";
	configurationLimit = 5;
    };

    boot.loader.efi = {
	efiSysMountPoint = "/boot";
	canTouchEfiVariables = true;
    };

}
