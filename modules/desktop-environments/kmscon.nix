#####################
### Kmscon Config ###
#####################

{ lib, ... }:

{

    services.kmscon = {
	enable = true;
	config = {
	    hwaccel = lib.mkDefault true;
	    libseat = lib.mkDefault false;
	    dpms-timeout = lib.mkDefault 300; # 5 minutes (use 0 to disable)
	};
	extraOptions = lib.mkDefault "--no-session-control";
    };

}
