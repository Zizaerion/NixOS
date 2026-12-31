############################
### Display Tools Config ###
############################

{pkgs, ... }:

{

    # Install tools from nixpkgs
    environment.systemPackages = with pkgs; [ 
	# ArgyllCMS for display calibration
	argyllcms

	# ddcutil support for external display brightness control
	ddcutil
    ];

    ###################
    ### i2c Support ###
    ###################
    hardware.i2c.enable = true;

}
