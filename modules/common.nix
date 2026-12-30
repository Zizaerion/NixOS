###################################################
### Common NixOS configurations for all devices ###
###################################################

{ config, lib, pkgs, ... }:

{
  ##################################################
  ### Nix Housekeeping & Nix Store Deduplication ###  
  ##################################################
  nix.gc = {
	automatic = true;
	dates = "weekly";
	options = "--delete-older-than 14d";
  };

  nix.optimise = {
	automatic = true;
	dates = [ "weekly" ];
  };

  system.autoUpgrade = {
    enable = true;
    operation = "boot";
    allowReboot = false;
    dates = "weekly";
    channel = "https://channels.nixos.org/nixos-26.11";
  };

  systemd.services.nixos-upgrade.postStart = ''
  if [ "$(readlink /run/booted-system/kernel)" != "$(readlink /nix/var/nix/profiles/system/kernel)" ]; then echo "Reboot required: kernel updated"
  fi
  '';

  ###########################################
  ### Systemd Initrd & GPT Auto-Discovery ###
  ###########################################
  boot.initrd.systemd.root = "gpt-auto";
  boot.initrd.supportedFilesystems = [ "ext4" "vfat"];

  ##################
  ### Bootloader ###
  ##################
  boot.loader.systemd-boot = {
	enable = true;
	consoleMode = "max";
	configurationLimit = 5;
  };

  boot.loader.efi = {
	efiSysMountPoint = "/boot";
	canTouchEfiVariables = true;
  };

  ######################
  ### Kernel Package ###
  ######################
  # Default boot entry with latest linux kernel version
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Secondary boot entry with LTS kernel
  specialisation = {
	lts.configuration = {
	    system.nixos.tags = [ "LTS" ];
	    boot.kernelPackages = lib.mkForce pkgs.linuxPackages;
	    };
  };

  #################################
  ### Enable all firmware files ###
  #################################
  hardware.enableAllFirmware = true;

  #################
  ### Zram Swap ###
  #################
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  ##################################
  ### Common Networking Settings ###
  ##################################
  networking = {
	useNetworkd = true;
	networkmanager.enable = false;
	wireless.iwd.enable = true;
	firewall.enable = false;
	nftables.enable = true;
  };

  # Systemd-Resolved enable
  services.resolved.enable = true;

  # Firewalld Config
  services.firewalld = {
    enable = true;
    settings = {
	DefaultZone = "home";
    };

    zones = {
	home = {
	    services = [
		"dhcpv6-client" 
		"mdns"
	    ];
	    protocols = [
		"ipv6-icmp"
	    ];
	};
    };
  };

  ################
  ### Timezone ###
  ################
  time.timeZone = "America/Denver";

  ##############
  ### Locale ###
  ##############
  i18n.defaultLocale = "en_US.UTF-8";

  ###############
  ### Console ###
  ###############
  console = {
    font = "Lat2-Terminus16";
    keyMap = "us";
    useXkbConfig = false;
  };

  ###############
  ### Keymaps ###
  ###############
  # Configure keymap in X11
  services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  #####################
  ### Systemd-homed ###
  #####################
  services.homed.enable = true;

  ###########################
  ### Nix Package Options ###
  ###########################
  # Allow proprietary software packages
  nixpkgs.config.allowUnfree = true;

  # Allow precompiled non-NixOS Linux binaries to run cleanly
  programs.nix-ld.enable = true;

  #####################################
  ### Common Packages and Utilities ###
  #####################################
  environment.systemPackages = with pkgs; [
  
    # Git programs
    git
    gh

    # sound
    pavucontrol

    # filesystems / files
    exfatprogs
    xdg-utils
    xdg-user-dirs
    stow
    
    # System info utilities
    btop
    fastfetch
    lm_sensors
    usbutils

    # GPU / Graphics utilities
    drm_info
    edid-decode
    vulkan-tools
    mesa-demos
    nvtopPackages.full

    #terminals
    kitty
    
    # For Neovim LSPs
    lua-language-server
    pyright
    clang-tools
    vscode-langservers-extracted
    vim-language-server
    nixd
    nixfmt

    # Ledger Live
    ledger-live-desktop

    # Add RSS Reader
    fluent-reader

  ];

  #############
  ### Fonts ###
  #############
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  ###########
  ### Zsh ###
  ###########
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
  };
  environment.shells = with pkgs; [ zsh ];

  ##############
  ### Neovim ###
  ##############
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  #############
  ### Fwupd ###
  #############
  services.fwupd = {
    enable = true;
    extraRemotes = [ "lvfs-testing" ];
  };

  ###############
  ### Firefox ###
  ###############
  programs.firefox.enable = true;
  
  ##############
  ### Kmscon ###
  ##############
  services.kmscon = {
    enable = true;
    config = {
	hwaccel = true;
	libseat = false;
    };
    extraOptions = "--no-session-control";
  };

  #########################
  ### Tuned + Tuned-PPD ###
  #########################
  services.tuned = {
    enable = true;
    ppdSupport = true;
  };

  ####################################
  ### SMART Disk Health Monitoring ###
  ####################################
  services.smartd.enable = true;

  ##################################
  ### LedgerHQ udev rules enable ###
  ##################################
  hardware.ledger.enable = true;

}
