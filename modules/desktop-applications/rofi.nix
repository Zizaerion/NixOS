###################
### Rofi Config ###
###################

{ pkgs, ... }:

{

    # Install Rofi through Nixpkgs
    environment.systemPackages = with pkgs; [
	rofi
	rofi-calc
    ];

}
