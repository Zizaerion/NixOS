{ pkgs, ... }:

{

    ##############
    ### Neovim ###
    ##############
    programs.neovim = {
	enable = true;
	defaultEditor = true;
	viAlias = true;
	vimAlias = true;
    };

    ########################
    ### LSP's for Neovim ###
    ########################
    environment.systemPackages = with pkgs; [
	lua-language-server
	pyright
	clang-tools
	vscode-langservers-extracted
	vim-language-server
	nixd
	nixfmt
    ];

}
