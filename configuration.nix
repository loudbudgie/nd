# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

# hardware services
hardware.graphics = {
	enable = true;
	enable32Bit = true;
#	extraPackages = with pkgs; [
#	libvdpau-va-gl
#	libva-vdpau-driver
#	mesa
#	];
};

hardware.bluetooth.enable = true;


  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  # Enable networking
  networking.networkmanager.enable = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Set your time zone.
  time.timeZone = "America/New_York";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Enable the X11 windowing system.
# services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
# services.xserver.displayManager.gdm.enable = true;
# services.xserver.desktopManager.gnome.enable = true;

  # Configure keymap in X11
 services.xserver.xkb = {
   layout = "us";
   variant = "";
 };

# Define services
  # Enable CUPS to print documents.
  services.printing.enable = true;
services.displayManager.ly.enable = true;
services.gnome.gnome-keyring.enable = true;
services.flatpak.enable = true;
  # thunar stuff
  services.gvfs.enable = true; # mount, trash, and more
  services.tumbler.enable = true; # thumbnail support for images
services.power-profiles-daemon.enable = true;

# security services I guess
security.polkit.enable = true;
security.pam.services.swaylock = {};

virtualisation.libvirtd.enable = true;
virtualisation.spiceUSBRedirection.enable = true;

# Systemd services
systemd.user.services.hyprpolkitagent = {
  description = "hyprpolkitagent";
  wantedBy = [ "graphical-session.target" ];
  wants = [ "graphical-session.target" ];
  after = [ "graphical-session.target" ];
  serviceConfig = {
    Type = "simple";
    ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
    Restart = "on-failure";
    RestartSec = 1;
    TimeoutStopSec = 10;
  };
};

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this:
    # jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    # media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.immutaboy = {
    isNormalUser = true;
    description = "immutaboy";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

# Define packages with programs.enable
programs.firefox.enable = true;

programs.virt-manager.enable = true;

#programs.sway = {
#	enable = true;
#	wrapperFeatures.gtk = true;
#};

#programs.steam = {
#	enable = true;
#	remotePlay.openFirewall = true;
#	dedicatedServer.openFirewall = true;
#};

# programs.waybar.enable = true;

programs.niri.enable = true;

programs.thunar.enable = true;
programs.xfconf.enable = true;
programs.thunar.plugins = with pkgs.xfce; [
	thunar-archive-plugin
	thunar-volman
];


nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim
    wget
git
neovim
fastfetch
obs-studio
prismlauncher
vlc
mission-center
rpi-imager
xfce.ristretto
# discord
alacritty
file-roller # archive manager that works with thunar
htop
bibata-cursors
papirus-icon-theme
nautilus
kitty
ranger
mullvad-browser
playerctl
emacs
kdePackages.kdenlive
# bottles

# WM
# grim
# slurp
wl-clipboard
mako
swaybg
wofi
fuzzel
swaylock
swayidle
xwayland-satellite
quickshell
# xdg-utils
nwg-look
xeyes
hyprpolkitagent

# Proprietary codecs
ffmpeg-full
#dav1d
#gst_all_1.gstreamer
#gst_all_1.gst-plugins-base
#gst_all_1.gst-plugins-good
#gst_all_1.gst-plugins-bad
#gst_all_1.gst-plugins-ugly
#gst_all_1.gst-libav
  ];

fonts.packages = with pkgs; [
	nerd-fonts.jetbrains-mono
	fira
	adwaita-fonts
];

nix.settings.experimental-features = [ "nix-command" "flakes" ];


  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

}
