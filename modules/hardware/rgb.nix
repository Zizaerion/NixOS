################################
### RGB Settings / Utilities ###
################################

{ lib, pkgs, ... }:

{

    ###############
    ### Openrgb ###
    ###############
    services.hardware.openrgb = {
	enable = true;
	package = pkgs.openrgb-with-all-plugins;
	motherboard = "amd";
	server.port = 6742;
    };
    
    # Point the OpenRGB daemon itself at your user's config/profiles direcotry
    systemd.services.openrgb = {
	after = [ "openlinkhub.service" ];
	wants = [ "openlinkhub.service" ];
	partOf = [ "openlinkhub.service" ];
	serviceConfig = {
	    ExecStartPre = "${pkgs.coreutils}/bin/sleep 2";
	    ExecStart = lib.mkForce "${pkgs.openrgb-with-all-plugins}/bin/openrgb --server --server-port 6742 --config /home/nathan/.config/OpenRGB";
	};
    };
    # 1. Oneshot service & timer to START openrgb (Day profile)
    systemd.services.openrgb-day = {
	description = "Switch OpenRGB to Day profile (all devices synched)";
	serviceConfig = {
	Type = "oneshot";
	ExecStart = "${pkgs.openrgb-with-all-plugins}/bin/openrgb --config /home/nathan/.config/OpenRGB --client 127.0.0.1:6742 --profile Day";
	};
    };

    systemd.timers.openrgb-day = {
	description = "Timer to start OpenRGB day profile";
	wantedBy = [ "timers.target" ];
	timerConfig = {
	OnCalendar = "*-*-* 05:30:00";
	Persistent = true; # Runs on next boot if the machine was off at 5:30 AM
	};
    };

    # 2. Oneshot service & timer to STOP openrgb (Night profile on exit)
    systemd.services.openrgb-night = {
	description = "Switch OpenRGB to Night profile";
	serviceConfig = {
	    Type = "oneshot";
	    ExecStart = [

        # 2. Apply the Night profile directly (connects to OpenLinkHub on 6743 + local devices)
        "${pkgs.openrgb-with-all-plugins}/bin/openrgb --config /home/nathan/.config/OpenRGB --client 127.0.0.1:6742 --profile Night"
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

    ###########
    ### i2c ###
    ###########
    hardware.i2c.enable = true;

    ##############################################
    ### Other Packages Needed for Installation ###
    ##############################################
    environment.systemPackages = with pkgs; [
	# Openrgb
	openrgb-with-all-plugins

	# OpenLinkHub
	openlinkhub
    ];

}
