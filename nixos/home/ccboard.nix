{ pkgs, ... }:

let
  ccboard = pkgs.callPackage ../pkgs/ccboard.nix { };
in
{
  home.packages = [
    ccboard
  ];
}
