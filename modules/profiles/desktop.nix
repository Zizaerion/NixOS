########################################################
### Aggregation Module to serve as a desktop profile ###
########################################################

{ ... }:

{

    imports = [
	../core/common-core-config.nix
	../core/fonts.nix
	../desktop-applications/common-desktop-applications.nix
	../hardware/common-hardware-config.nix
	../hardware/audio.nix
	../hardware/gpu-tools.nix
    ];

    # Enable LTS kernel specialisation
    custom.kernel.enableLtsSpecialisation = true;

}
