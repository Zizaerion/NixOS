##################################
### Firmware Files / Utilities ###
##################################

{ lib, ... }:

{

    #############
    ### Fwupd ###
    #############
    services.fwupd = {
	enable = true;
	extraRemotes = lib.mkDefault [ "lvfs-testing" ];
    };

    #################################
    ### Enable all firmware files ###
    #################################
    hardware.enableRedistributableFirmware = true;

}
