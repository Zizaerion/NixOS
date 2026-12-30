######################
### Discord Config ###
######################

{ pkgs, ... }:

{

    # Install Discord through nixpkgs
    environment.systemPackages = with pkgs; [ 
	discord 
    ];

}
