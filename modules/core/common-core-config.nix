###############################
### Core Aggregation Module ###
###############################

{ ... }:

{

    imports = [
	./boot.nix
	./console.nix
	./kernel.nix
	./locale.nix
	./networking.nix
	./nix.nix
	./shell.nix
	./timezone.nix
	./users.nix
	./zram.nix
	./fonts.nix
    ];

}
