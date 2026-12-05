{
  lib,
  stdenv,
  fetchFromGitHub,
  zig_0_17,
  versionCheckHook,
  nix-update-script,
}:

let
  zig = zig_0_17;
in
stdenv.mkDerivation (finalAttrs: {
  pname = "minizign";
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "jedisct1";
    repo = "zig-minisign";
    tag = finalAttrs.version;
    hash = "sha256-sQK+BWBHJUpAqjn1rDGFp2RL1A/ESkGhgGvqB9CV0qw=";
  };

  zigDeps = zig.fetchDeps {
    inherit (finalAttrs) src pname version;
    fetchAll = true;
    hash = "sha256-OSzH4Kt5G3WxLKv3MoK6ShHN47hxvCmf9xxFghcV1fY=";
  };

  postConfigure = ''
    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
  '';

  nativeBuildInputs = [
    zig
  ];

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Minisign reimplemented in Zig";
    homepage = "https://github.com/jedisct1/zig-minisign";
    license = lib.licenses.isc;
    maintainers = with lib.maintainers; [ kamadorueda ];
    mainProgram = "minizign";
    inherit (zig.meta) platforms;
  };
})
