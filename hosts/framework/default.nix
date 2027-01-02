############################
### Host Specific Config ###
############################

{ ... }:

{
    
    imports = [
	../../modules/profiles/desktop.nix
	../../modules/hardware/amd.nix
	../../modules/desktop-environments/hyprland.nix
    ];

    ######################
    ### Network Config ###
    ######################
    networking.hostName = "framework";
    
    # Enable iwd for wireless networking when needed
    networking.wireless.iwd = {
	enable = true;
    };

    # Don't change unless directed to upon upgrading to a new NixOS release
    system.stateVersion = "26.11"; # Did you read the comment?

}
