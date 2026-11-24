{flake, inputs, lib, self , config, pkgs, nixvim, ... }:
{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  networking.hostName = "lappy"; # Define your hostname.
}
