######################################
### Aggregation Module for Servers ###
######################################

{ pkgs, ... }:

{

    imports = [
	../core/common-core-config.nix
	../hardware/common-hardware-config.nix
	../desktop-environments/kmscon.nix
	../services/ssh.nix
    ];

    # Make default kernel LTS
    boot.kernelPackages = pkgs.linuxPackages;

}
