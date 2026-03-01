{ config, pkgs, ... }:

{
  home.username = "immutaboy";
  home.homeDirectory = "/home/immutaboy";
  programs.git.enable = true;
  home.stateVersion = "25.11";
  programs.bash = {
    enable = true;
    shellAliases = {
	confignix = "nvim ~/nixos-dotfiles/configuration.nix";
	flakenix = "nvim ~/nixos-dotfiles/flake.nix";
	homenix = "nvim ~/nixos-dotfiles/home.nix";
	updtf = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#nixos";
	swmconf = "nvim ~/.config/sway/config";
	niriconf = "nvim ~/.config/niri/config.kdl";
	qsconf = "nvim ~/.config/quickshell/config.qml";
	ll = "ls -Flash";
	upall = "nix flake update --flake ~/nixos-dotfiles && updtf";
	gc5d = "nix-collect-garbage --delete-older-than 5d";
    };
  };
home.file.".config/fastfetch".source = ./config/fastfetch-configv1;
}
