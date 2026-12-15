# Settings that belong only to this machine.
# Shared settings live in ../../modules.
{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules
  ];

  # Boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.graceful = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Network
  networking.hostName = "kuss";
  networking.networkmanager.enable = true;

  # Alias
  environment.shellAliases = {
    bau = "sudo nixos-rebuild switch --flake ~/nixos#kuss";
  };

  # Time zone
  time.timeZone = "Europe/Berlin";

  # User 
  users.users.kuss = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
      tree
    ];
  };

  system.stateVersion = "25.05";
}
