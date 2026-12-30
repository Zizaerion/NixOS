########################################################
### Aggregation Module to serve as a desktop profile ###
########################################################

{ ... }:

{

    imports = [
	../core/common-core-config.nix
	../desktop-applications/common-desktop-applications.nix
	../hardware/common-hardware-config.nix
    ];

}
