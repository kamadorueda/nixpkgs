{
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  protobuf,
  rust-jemalloc-sys,
  aws-lc,
  nix-update-script,
  versionCheckHook,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "sozu";
  version = "2.3.8";

  src = fetchFromGitHub {
    owner = "sozu-proxy";
    repo = "sozu";
    tag = finalAttrs.version;
    hash = "sha256-/enQLGvii1550BdraYU5rwdAxqHPhsAxi8QH3WPkbtQ=";
  };

  cargoHash = "sha256-1Hr7kcwjFaxEpncRjjsYgPjo3stFs5i5wI4Yfc6rFDc=";

  nativeBuildInputs = [
    pkg-config
    protobuf
  ];

  buildInputs = [
    aws-lc
    rust-jemalloc-sys
  ];

  doCheck = false;

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Open Source HTTP Reverse Proxy built in Rust for Immutable Infrastructures";
    homepage = "https://www.sozu.io";
    changelog = "https://github.com/sozu-proxy/sozu/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ kamadorueda ];
    mainProgram = "sozu";
    # error[E0432]: unresolved import `std::arch::x86_64`
    broken = !stdenv.hostPlatform.isx86_64;
  };
})
