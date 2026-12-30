###########################
### AMD Graphics Config ###
###########################

{ ... }:

{

    ############################
    ### Early KMS Enablement ###
    ############################
    hardware.amdgpu.initrd.enable = true;

    #################################
    ### OpenGL and Vulkan Drivers ###
    #################################
    hardware.graphics = {
	enable = true;
	enable32Bit = true;
    };

}
