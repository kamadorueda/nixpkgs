{
  lib,
  buildGoModule,
  fetchFromGitHub,
  nix-update-script,
}:

buildGoModule (finalAttrs: {
  pname = "hydroxide";
  version = "0.2.32";

  src = fetchFromGitHub {
    owner = "emersion";
    repo = "hydroxide";
    tag = "v${finalAttrs.version}";
    hash = "sha256-3cSJkNTD5+L3VXO5I/1xo1tp9+H4/Z/tc2f8B63lGrc=";
  };

  vendorHash = "sha256-BIHvURCgqEzhl4NsVB7vBwLqMPxkM3CQgHmIcSTdOE4=";

  doCheck = false;

  subPackages = [ "cmd/hydroxide" ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Third-party, open-source ProtonMail bridge";
    homepage = "https://github.com/emersion/hydroxide";
    license = lib.licenses.mit;
    mainProgram = "hydroxide";
    maintainers = with lib.maintainers; [ kamadorueda ];
  };
})
