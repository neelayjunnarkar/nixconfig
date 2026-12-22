{
  inputs,
  lib,
  config,
  pkgs,
  pkgs-unstable,
  ...
}: let
  nvidia-offload = pkgs.writeShellScriptBin "nvidia-offload" (builtins.readFile ./scripts/nvidia-offload);
in {
  imports = [./common.nix];

  # Extend the shared package set with waffle-specific packages.
  home.packages =
    [nvidia-offload]
    ++ (with pkgs; [
      blender
    ]);
}
