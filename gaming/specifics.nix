{flake, inputs, lib, self , config, pkgs, nixvim, ... }:
{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  networking.hostName = "gaming"; # Define your hostname.
	# Enable OpenGL
	hardware.graphics = {
	  enable = true;
	  enable32Bit = true;
	};
  environment.systemPackages = with pkgs; [
    nvtopPackages.nvidia
    cudatoolkit
  ];
  services.xserver.videoDrivers = [ "nvidia" ];
	# Configure the NVIDIA driver
  
	hardware.nvidia = {
	  modesetting.enable = true;
	  open = true; # Use the open-source kernel module
	  nvidiaSettings = true;
	  package = config.boot.kernelPackages.nvidiaPackages.stable;
	};

  programs.steam = {
    remotePlay.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };
  # Common kernel params required for many programs on linux to work
  boot.kernelParams = [
    "nvidia-drm.modeset=1"
    "nvidia-drm.fbdev=1"
  ];

}
