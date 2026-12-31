########################
### Intel GPU Config ###
########################

{ config, lib, pkgs, ... }:

    let 
	cfg = config.my.hardware.intel;
    in

{

    options.my.hardware.intel = {
	driver = lib.mkOption {
	    type = lib.types.enum [ "i915" "xe" ];
	    default = "i915";
	    description = "Intel GPU kernel driver to load in initrd (early KMS).";
	};

	forceProbePciID = lib.mkOption {
	    type = lib.types.nullOr lib.types.str;
	    default = null;
	    example = "56a5";
	    description = "PCI device ID to hand off from i915 to xe (required for Alchemist/Arc A-series on xe)";
	};
    };

    config = {
    # Load i915 (or "xe") in Stage 1 initrd for early KMS
    boot.initrd.kernelModules = [ cfg.driver ];
    
    # If switching an i915-default card (like Arc A380) to xe, unbind i915 and bind xe
    boot.kernelParams = lib.mkIf (cfg.driver == "xe" && cfg.forceProbePciID != null) [
	"i915.force_probe=!${cfg.forceProbePciId}"
	"xe.force_probe=${cfg.forceProbePciId}"
    ];

    hardware.graphics = {
	enable = true;
	enable32Bit = true;
	extraPackages = with pkgs; [
	    intel-media-driver # Broadwell (5th Gen) and newer, including Arc
	    vpl-gpu-rt         # Quick Sync Video (Gen12+ / Arc)
	    intel-compute-runtime
	    ];
	};
    };
    
    # Include the thermald daemon as it only works with intel hardware. 
    services.thermald.enable = lib.mkDefault true; # Optional override on systems without intel cpus that have gpus
}

