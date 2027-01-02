##########################
### Global Nix Configs ###
##########################

{ pkgs, ... }:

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
	persistent = true;
	randomizedDelaySec = "30min";
	channel = "https://channels.nixos.org/nixos-26.11";
    };

    # Systemd service to prepare the system for auto upgrades and rebuilds
    systemd.services.nixos-upgrade = { 
	after = [ "network-online.target" ];
	wants = [ " network-online.target" ];
	path = [ pkgs.git ];
	preStart = ''
	    REPO="/etc/nixos/NixOS"
	    git -C "REPO" fetch origin main
	    git -C "REPO" reset --hard origin/main
	'';

	# Systemd service to inform if boot is needed due to kernel upgrade
	postStart = ''
	if [ "$(readlink /run/booted-system/kernel)" != "$(readlink /nix/var/nix/profiles/system/kernel)" ]; then echo "Reboot required: kernel updated"
	fi
	'';
    };

    # Allow proprietary software packages
    nixpkgs.config.allowUnfree = true;

    # Allow precompiled non-NixOS Linux binaries to run cleanly
    programs.nix-ld.enable = true;

}
