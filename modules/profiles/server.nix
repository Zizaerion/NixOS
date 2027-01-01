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
	../desktop-applications/git.nix
	../desktop-applications/cli-utilities.nix
    ];

    # Make default kernel LTS
    boot.kernelPackages = pkgs.linuxPackages;

    # Make all servers get the terminfo for all terminals
    environment.enableAllTerminfo = true;

}
