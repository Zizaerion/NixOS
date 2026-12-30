##################################
### Miscellaneous Applications ###
##################################

{ pkgs, ... }:

{

    # Install Firefox
    programs.firefox.enable = true;
    
    # Install other programs as needed as nixpkgs
    environment.systemPackages = with pkgs; [ 

	# Ledger Live Desktop
	ledger-live-desktop

	# Fluent Reader
	fluent-reader
    ];

    # Enable ledger devices in udev rules
    hardware.ledger.enable = true;

}
