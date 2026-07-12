{ pkgs, lib, ... }:

pkgs.stdenv.mkDerivation {
  pname = "opentrack-launcher-nix";
  version = "unstable-2026-01-12";
  src = pkgs.fetchFromGitHub {
    owner = "markx86";
    repo = "opentrack-launcher";
    rev = "1204501968bf56e3e0859b636246731308812208";
    sha256 = "sha256-/UZdvikWaZeLuZ9+ESJ8tUExmoWx21m9srMgULr2zYc=";
  };

  nativeBuildInputs = [ pkgs.makeWrapper ];
  dontBuild = true;
  dontConfigure = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 opentrack-launcher $out/bin/opentrack-launcher
    patchShebangs $out/bin/opentrack-launcher

    chmod +x $out/bin/opentrack-launcher

    wrapProgram $out/bin/opentrack-launcher \
      --prefix PATH : ${
        lib.makeBinPath [
          pkgs.python314
          pkgs.p7zip
        ]
      }
    runHook postInstall
  '';
}
