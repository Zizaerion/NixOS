#####################
### Kmscon Config ###
#####################

{ ... }:

{

    services.kmscon = {
	enable = true;
	config = {
	    hwaccel = true;
	    libseat = false;
	};
	extraOptions = "--no-session-control";
    };

}
