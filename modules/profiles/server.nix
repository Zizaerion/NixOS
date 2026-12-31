######################################
### Aggregation Module for Servers ###
######################################

{ ... }:

{

    imports = [
	../core/common-core-config.nix
	../hardware/common-hardware-config.nix
	../desktop-environments/kmscon.nix
	../services/ssh.nix
    ];

}
