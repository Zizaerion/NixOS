#############################
### Hyprland NixOS config ###
#############################

{ config, lib, pkgs, ... }:

{
    #################################
    ### Hyprland & Hypr Ecosystem ###
    #################################
    programs.hyprland = {
	enable = true;
	withUWSM = true;
    };

    programs.hyprlock.enable = true;
    services.hypridle.enable = true;

    ##############
    ### Waybar ###
    ##############
    programs.waybar.enable = true;

    systemd.user.services.waybar = {
	serviceConfig.Environment = [
	    "PATH=/run/current-system/sw/bin:/run/wrappers/bin"
	];
    };

    ############
    ### UWSM ###
    ############
    programs.uwsm.enable = true;

    ##########################
    ### XDG Desktop Portal ###
    ##########################
    xdg.portal = {
	enable = true;
	extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    };

    ###################################
    ### NixOS Packages for Hyprland ###
    ###################################
    environment.systemPackages = with pkgs; [
	hyprpaper
	hyprpolkitagent
	rose-pine-hyprcursor
	rofi
	rofi-calc
	swaynotificationcenter
	wttrbar
    ];
}
