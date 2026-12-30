{ pkgs, ... }:

{

    #################################
    ### System Graphics Utilities ###
    #################################
    environment.systemPackages = with pkgs; [
	drm_info
	edid-decode
	vulkan-tools
	mesa-demos
	nvtopPackages.full
    ];

}
