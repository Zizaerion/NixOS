##################
### Git Config ###
##################

{ pkgs, ... }:

{

    # Install git and github-cli through nixpkgs
    environment.systemPackages = with pkgs; [ 
	git
	gh
    ];

}
