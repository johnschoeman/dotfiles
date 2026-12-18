# multica.nix
#
# Multica CLI — not packaged in nixpkgs, so fetch the pinned GitHub
# release binary directly instead of running the upstream install.sh
# (which writes outside the Nix store and edits shell rc files).

{ pkgs, ... }:
let
  multica-cli = pkgs.stdenv.mkDerivation {
    pname = "multica";
    version = "0.16.1";

    src = pkgs.fetchurl {
      url = "https://github.com/multica-ai/multica/releases/download/v0.16.1/multica_linux_amd64.tar.gz";
      sha256 = "1gv8r7szsysfl7wvw3aqr2w7q3mnrwx0rcqj5q0zii669xqcnylk";
    };

    sourceRoot = ".";

    installPhase = ''
      runHook preInstall
      install -Dm755 multica $out/bin/multica
      runHook postInstall
    '';
  };
in
{
  home.packages = [ multica-cli ];
}
