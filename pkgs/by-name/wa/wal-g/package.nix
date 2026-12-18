{
  lib,
  stdenv,
  buildGoModule,
  fetchFromGitHub,
  brotli,
  libsodium,
  installShellFiles,
  pkg-config,
  versionCheckHook,
}:

buildGoModule (finalAttrs: {
  pname = "wal-g";
  version = "3.0.11";

  src = fetchFromGitHub {
    owner = "wal-g";
    repo = "wal-g";
    rev = "v${finalAttrs.version}";
    sha256 = "sha256-0HAegP2N1Uy63/i7eeENrqk/oyzVe+DCDuf62a4G+Ao=";
  };

  vendorHash = "sha256-onYcQKHjUdNMqWRJ0WSiIOUx+UVyAxJnVaH1fpvbJBU=";

  nativeBuildInputs = [
    installShellFiles
    pkg-config
  ];

  buildInputs = [
    brotli
    libsodium
  ];

  subPackages = [ "main/pg" ];

  tags = [
    "brotli"
    "libsodium"
  ];

  ldflags = [
    "-s"
    "-w"
    "-X github.com/wal-g/wal-g/cmd/pg.walgVersion=${finalAttrs.version}"
    "-X github.com/wal-g/wal-g/cmd/pg.gitRevision=${finalAttrs.src.rev}"
  ];

  postInstall = ''
    mv $out/bin/pg $out/bin/wal-g
  ''
  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd wal-g \
      --bash <($out/bin/wal-g completion bash) \
      --zsh <($out/bin/wal-g completion zsh)
  '';

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  meta = {
    homepage = "https://github.com/wal-g/wal-g";
    license = lib.licenses.asl20;
    description = "Archival restoration tool for PostgreSQL";
    mainProgram = "wal-g";
    maintainers = with lib.maintainers; [ kamadorueda ];
  };
})
