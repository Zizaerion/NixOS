####################
### Fonts Config ###
####################

{ pkgs, ... }:

{

    # Enable default fonts
    fonts = {
	enableDefaultPackages = true;
    
	packages = with pkgs; [
	    noto-fonts
	    noto-fonts-color-emoji
	    noto-fonts-cjk-sans
	    liberation_ttf
	    inter

	    # Nerd fonts
	    nerd-fonts.jetbrains-mono
	    nerd-fonts.fira-code
	];

	# Enable font config
	fontconfig = {
	    enable = true;
	    defaultFonts = {
		serif = [ "Noto Serif" ];
		sansSerif = [ "Inter" "Noto Sans" ];
		monospace = [ "JetBrainsMono Nerd Font" ];
		emoji = [ "Noto Color Emoji" ];
	    };
	};

    };

}
