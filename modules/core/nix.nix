##########################
### Global Nix Configs ###
##########################

{ ... }:

{
    # Automatic nix garbage collection  
    nix.gc = {
	automatic = true;
	dates = "weekly";
	options = "--delete-older-than 14d";
    };

    # Automatic nix store optimization
    nix.optimise = {
	automatic = true;
	dates = [ "weekly" ];
    };

    # Automatic system upgrades
    system.autoUpgrade = {
	enable = true;
	operation = "boot";
	allowReboot = false;
	dates = "weekly";
	channel = "https://channels.nixos.org/nixos-26.11";
    };

    # Systemd service to inform if boot is needed due to kernel upgrade
    systemd.services.nixos-upgrade.postStart = ''
	if [ "$(readlink /run/booted-system/kernel)" != "$(readlink /nix/var/nix/profiles/system/kernel)" ]; then echo "Reboot required: kernel updated"
	fi
    '';

    # Allow proprietary software packages
    nixpkgs.config.allowUnfree = true;

    # Allow precompiled non-NixOS Linux binaries to run cleanly
    programs.nix-ld.enable = true;

}
