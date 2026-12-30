##################################
### Power Management Utilities ###
##################################

{ ... }:

{

    #########################
    ### Tuned + Tuned-PPD ###
    #########################
    services.tuned = {
	enable = true;
	ppdSupport = true;
    };

}
