#####################
### Waybar Config ###
#####################

{ pkgs, ... }:

{

    ##############
    ### Waybar ###
    ##############
    programs.waybar.enable = true;
    
    # Allow wttrbar and other third party modules to work
    systemd.user.services.waybar = {
	serviceConfig.Environment = [
	    "PATH=/run/current-system/sw/bin:/run/wrappers/bin"
	];
    };

    # Bring in Wttrbar through Nixpkgs
    environment.systemPackages = with pkgs; [
	wttrbar
    ];

}
