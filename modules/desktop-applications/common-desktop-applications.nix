###################################################
### Aggregation module for desktop applications ###
###################################################

{ ... }:

{

    imports = [
	./cli-utilities.nix
	./editors.nix
	./misc.nix
	./terminal.nix
	./git.nix
	./discord.nix
    ];

}
