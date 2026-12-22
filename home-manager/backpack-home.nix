{
  inputs,
  lib,
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
# Backpack-specific home-manager overrides.
{
  imports = [
    ./common.nix
  ];

  # Extend the shared package set with backpack-specific packages.
  home.packages = with pkgs; [
    amdgpu_top
    pkgsRocm.blender
  ];
}
