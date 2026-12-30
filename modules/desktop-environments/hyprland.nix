#############################
### Hyprland NixOS config ###
#############################

{ pkgs, ... }:

{

    # import rofi and waybar
    imports = [
	./kmscon.nix
	../desktop-applications/rofi.nix
	../desktop-applications/waybar.nix
    ];


    #################################
    ### Hyprland & Hypr Ecosystem ###
    #################################
    programs.hyprland = {
	enable = true;
	withUWSM = true;
    };

    programs.hyprlock.enable = true;
    services.hypridle.enable = true;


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
	swaynotificationcenter
    ];

}
