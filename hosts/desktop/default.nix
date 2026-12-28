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

    
    # 1. Oneshot service & timer to START openrgb (Day profile)
    systemd.services.openrgb-day = {
	description = "Start OpenRGB service for day profile";
	serviceConfig = {
	Type = "oneshot";
	ExecStart = "${pkgs.systemd}/bin/systemctl start openrgb.service";
	};
    };

    systemd.timers.openrgb-day = {
	description = "Timer to start OpenRGB day profile";
	wantedBy = [ "timers.target" ];
	timerConfig = {
	OnCalendar = "*-*-* 05:30:00";
	Persistent = true; # Runs on next boot if the machine was off at 7:00 AM
	};
    };

    # 2. Oneshot service & timer to STOP openrgb (Night profile on exit)
    systemd.services.openrgb-night = {
    description = "Stop OpenRGB service and apply night profile";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = [
        # 1. Stop the running daemon so local hardware handles are released
        "${pkgs.systemd}/bin/systemctl stop openrgb.service"
        # 2. Apply the Night profile directly (connects to OpenLinkHub on 6743 + local devices)
        "${pkgs.openrgb}/bin/openrgb --client 127.0.0.1:6743 --profile Night"
	    ];
	};
    };

    systemd.timers.openrgb-night = {
	description = "Timer to stop OpenRGB night profile";
	wantedBy = [ "timers.target" ];
	timerConfig = {
	OnCalendar = "*-*-* 21:00:00";
	Persistent = false; # Don't immediately kill it on boot if you missed 9:00 PM
	};
    };
    

    ###################
    ### Openlinkhub ###
    ###################

    # Allow access to Corsair USB devices
    services.udev.extraRules = ''
	SUBSYSTEM=="usb", ATTRS{idVendor}=="1b1c", MODE="0666"	    '';

    # Run Openlinkhub as a background service
    systemd.services.openlinkhub = {
	description = "Openlinkhub Corsair RGB and Fan Manager";
	wantedBy = [ "multi-user.target" ];
	after = [ "network.target" ];

      preStart = ''
	cd /var/lib/openlinkhub

	# Symlink read-only assets/folders from the Nix store
	for item in ${pkgs.openlinkhub}/opt/OpenLinkHub/*; do
	name=$(basename "$item")
	    case "$name" in
	    config.json|database|logs)
	    continue
	    ;;
        *)
          if [ ! -e "$name" ]; then
            ln -s "$item" "$name"
          fi
          ;;
	esac
	done

	# Copy config.json once as a writable file
	if [ ! -f config.json ] && [ -f ${pkgs.openlinkhub}/opt/OpenLinkHub/config.json ]; then
	    cp ${pkgs.openlinkhub}/opt/OpenLinkHub/config.json config.json
	    chmod 644 config.json
	fi

	# Copy database once as a writable directory (replacing any symlink)
	if [ -L database ]; then
	    rm database
	fi
	if [ ! -d database ] && [ -d ${pkgs.openlinkhub}/opt/OpenLinkHub/database ]; then
	    cp -r ${pkgs.openlinkhub}/opt/OpenLinkHub/database database
	    chmod -R u+rwX database
	fi

	# Ensure logs is a writable directory
	if [ -L logs ]; then
	    rm logs
	fi
	mkdir -p logs
    '';
    
    serviceConfig = {
	ExecStart = "${pkgs.openlinkhub}/bin/OpenLinkHub";
	StateDirectory = "openlinkhub";
	WorkingDirectory = "/var/lib/openlinkhub";
	Restart = "on-failure";
	User = "root";
	};
    };
 

    ##############################################
    ### Other Packages Needed for Installation ###
    ##############################################
    environment.systemPackages = with pkgs; [
	# Argyllcms for display calibration
	argyllcms

	# Openrgb
	openrgb-with-all-plugins

	# OpenLinkHub
	openlinkhub

	# i2c
	ddcutil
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
