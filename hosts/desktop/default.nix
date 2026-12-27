############################
### Host Specific Config ###
############################

{ config, lib, pkgs, ... }:

{
    imports = [
	./hardware-configuration.nix
	../../modules/common.nix
	../../modules/hyprland.nix
	../../modules/audio.nix
	../../modules/gaming.nix
    ];

    #########################
    ### Early KMS for GPU ###
    #########################
    hardware.amdgpu.initrd.enable = true;

    ###########
    ### i2c ###
    ###########
    hardware.i2c.enable = true;
    environment.systemPackages = with pkgs; [
	ddcutil
    ];

    ######################
    ### Network Config ###
    ######################
    networking.hostName = "Nix-Desktop";

    ###############
    ### Openrgb ###
    ###############
    services.hardware.openrgb = {
	enable = true;
	package = pkgs.openrgb-with-all-plugins;
	motherboard = "amd";
	server.port = 6743;
    };


    ###################
    ### Openlinkhub ###
    ###################
    environment.systemPackages = with pkgs; [
	openlinkhub
    ];

    # Allow access to Corsair USB devices
    services.udev.extraRules = ''
	SUBSYSTEM=="usb", ATTRS{idVendor}=="1b1c", MODE="0666"	    '';

    # Run Openlinkhub as a background service
    systemd.services.openlinkhub = {
	description = "Openlinkhub Corsair RGB and Fan Manager";
	wantedBy = [ "multi-user.target" ];
	after = [ "network.target" ];
	serviceConfig = {
	    ExecStart = "${pkgs.openlinkhub}/bin/Openlinkhub";
	    StateDirectory = "openlinkhub";
	    WorkingDirectory = "/var/lib/openlinkhub";
	    Restart = "on-failure";
	    User = "root";
	};
    };

    #########################################
    ### ArgyllCMS for Display Calibration ###
    #########################################
    environment.systemPackages = with pkgs; [
	argyllcms
	openrgb-with-all-plugins
    ];

    ###################################
    ### Secondary drives on desktop ###
    ###################################
    fileSystems."/mnt/slow-games" = {
	device = "/dev/disk/by-uuid/5b351e95-579f-4b56-9f16-85a936d1a113";
	fsType = "ext4";
	options = [
	    "defaults"
	    "noatime"
	    "nofail"
	];
    };

    fileSystems."/mnt/slow-games-extended" = {
	device = "/dev/disk/by-uuid/85cfd2fa-577f-4cfb-989c-2e8fe45d76a6";
	fsType = "ext4";
	options = [
	    "defaults"
	    "noatime"
	    "nofail"
	];
    };


# This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
system.stateVersion = "26.11"; # Did you read the comment?
}
