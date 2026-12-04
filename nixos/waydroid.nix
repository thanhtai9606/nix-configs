{pkgs, ...}: {
  virtualisation.waydroid.enable = true;
  # Newer kernel versions may need nftables-based networking.
  virtualisation.waydroid.package = pkgs.waydroid-nftables;
}