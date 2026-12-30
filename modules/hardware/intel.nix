########################
### Intel GPU Config ###
########################

{ pkgs, ... }:

{

    # Load i915 (or "xe") in Stage 1 initrd for early KMS
    boot.initrd.kernelModules = [ "i915" ];

    hardware.graphics = {
	enable = true;
	enable32Bit = true;
	extraPackages = with pkgs; [
	    intel-media-driver # Broadwell (5th Gen) and newer, including Arc
	    vpl-gpu-rt         # Quick Sync Video (Gen12+ / Arc)
	];
    };

}

