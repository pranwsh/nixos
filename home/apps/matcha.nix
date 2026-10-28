{ pkgs, ... }:
let
  matcha = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
    pname = "matcha";
    version = "1.1.0";

    src = pkgs.fetchurl {
      url = "https://github.com/floatpane/matcha/releases/download/v${finalAttrs.version}/matcha_${finalAttrs.version}_linux_amd64.tar.gz";
      hash = "sha256-m0qwwMzoesM/H7j7Mh19K6vTWt9ObHTW0lh4G2h1hOw=";
    };

    sourceRoot = ".";
    unpackPhase = "tar -xzf $src";

    installPhase = ''
      runHook preInstall
      install -Dm755 matcha "$out/bin/matcha"
      runHook postInstall
    '';

    meta = {
      description = "Terminal email client";
      homepage = "https://matcha.email";
      license = pkgs.lib.licenses.mit;
      platforms = [ "x86_64-linux" ];
      mainProgram = "matcha";
    };
  });
in
{
  home.packages = [ matcha ];
}
