###################################
### Hard Disc Tools & Utilities ###
###################################

{ lib, ... }:

{

    # Enable SMART Disk Health Monitoring
    services.smartd.enable = lib.mkDefault true;

}
