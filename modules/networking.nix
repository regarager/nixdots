{pkgs, ...}: {
  networking = {
    hostName = "nix";
    networkmanager = {
      enable = true;
      plugins = [pkgs.networkmanager-openvpn];
    };
    wireguard.enable = true;
    hosts = {
      "127.0.0.1" = ["localhost"];
      "127.0.1.1" = ["nix"];
    };
  };

  boot.kernelModules = ["wireguard"];
  environment.systemPackages = [pkgs.wireguard-tools];

  services.netbird = {
    enable = true;
    useRoutingFeatures = "client";
  };

  environment.etc.hosts.mode = "0700"; # makes /etc/hosts writable
}
