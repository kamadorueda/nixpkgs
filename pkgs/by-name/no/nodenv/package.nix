{
  stdenv,
  lib,
  fetchFromGitHub,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "nodenv";
  version = "1.6.2";

  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "nodenv";
    repo = "nodenv";
    tag = "v${finalAttrs.version}";
    hash = "sha256-mcufvNPjLkriafbCkLH6gLNL/4+3qEZce5uNEtaUBrs=";
  };

  installPhase = ''
    runHook preInstall

    mkdir -p $out
    cp -r libexec $out/
    cp -r bin $out/

    runHook postInstall
  '';

  meta = {
    description = "Manage multiple NodeJS versions";
    mainProgram = "nodenv";
    homepage = "https://github.com/nodenv/nodenv/";
    changelog = "https://github.com/nodenv/nodenv/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ alexnortung ];
    platforms = lib.platforms.unix;
  };
})
