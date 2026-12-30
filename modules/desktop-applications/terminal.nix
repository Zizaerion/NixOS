#################
### Terminals ###
#################

{ pkgs, ... }:

{

    # Install favorite terminals as nixpkgs
    environment.systemPackages = with pkgs; [ 
	kitty 
    ];
    
}
