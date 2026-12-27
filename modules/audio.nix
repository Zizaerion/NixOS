####################
### Audio Config ###
####################

{ config, lib, pkgs, ... }:

{
    ##############################
    ### Pipewire & Wireplumber ###
    ##############################
    security.rtkit.enable = true;
    services.pipewire = {
	enable = true;
	alsa.enable = true;
	pulse.enable = true;
	wireplumber.enable = true;
    };
}
