{  inputs, lib, config, pkgs, ...}: 

{
  imports = [
    ./hardware-configuration.nix
  ];
  
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.extraModulePackages = with config.boot.kernelPackages; [amneziawg];

  time.timeZone = "Europe/Moscow";
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocales = [ "ru_RU.UTF-8/UTF-8" ]
    extraLocaleSettings = {
        LC_TIME = "ru_RU.UTF-8";
        LC_MEASUREMENT = "ru_RU.UTF-8";
      };
  };
  nixpkgs.config.allowUnfree = true; # yeahhh.......

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking.hostName = "nixosAtHome";
  networking.networkmanager.enable = true;
  services.openssh.enable = true;
  programs.hyprland.enable = true;
  programs.sway.enable = true;
  programs.firefox.enable = true;
  hardware.pulseaudio.package = pkgs.pulseaudioFull; # support for bluetooth headsets
  hardware.bluetooth.enable = true;
  xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [xdg-desktop-portal-wlr xdg-desktop-portal-hyprland];
    };

    networking.wg-quick.interfaces = {
	    wg0 = { configFile = "/home/scinetist/share/wgs/wg0.conf"; };
	    wg1 = { configFile = "/home/scinetist/share/wgs/wg1.conf"; };
	    wg2 = { configFile = "/home/scinetist/share/wgs/wg2.conf"; };
	    wg3 = { configFile = "/home/scinetist/share/wgs/wg3.conf"; };
	    wg4 = { configFile = "/home/scinetist/share/wgs/wg4.conf"; };
    };
  
fonts.packages = with pkgs; [ nerd-fonts.fira-code nerd-fonts.droid-sans-mono ];

  hardware.opengl.enable = true;

  services.pipewire = {
      enable = true;
      pulse.enable = true;
      jack.enable = true;
  };

  environment.systemPackages = with pkgs; [
      #stuff
    neovim nano kitty alacritty
      #tf is this
    git gcc clang cmake gnumake python314 stow
      #cli stiff
    htop btop fastfetch ripgrep fd eza fzf zoxide jq yazi zellij amnezia-vpn amneziawg-go amneziawg-tools
      #zip stuff
    zip unzip p7zip
      #web stuff
    curl wget
      #stuffy stuff
    mpv vlc ffmpeg firefox telegram-desktop
      #visual stuff
    waybar rofi hyprpaper hyprshot hyprlock swayidle swaylock
      #not visual stuff
    dunst swaynotificationcenter wl-clipboard 
  ];


  users.users = {
    scinetist = {
      initialPassword = "passwd";
      isNormalUser = true;
      extraGroups = ["wheel" "networkmanager" "audio" "inputs"];
    };
  };

  system.stateVersion = "25.11";
}
