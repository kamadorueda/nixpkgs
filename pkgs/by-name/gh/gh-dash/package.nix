{
  lib,
  fetchFromGitHub,
  buildGo127Module,
  versionCheckHook,
  writableTmpDirAsHomeHook,
}:

buildGo127Module (finalAttrs: {
  pname = "gh-dash";
  version = "4.28.0";

  src = fetchFromGitHub {
    owner = "dlvhdr";
    repo = "gh-dash";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Vn3zV6N6HN7cBiTCf5gqaL6wr8mxEJKAMMBjbZTammc=";
  };

  vendorHash = "sha256-KtX46koRoAJxhCRWO93BYW3CirpV4BJFATM03CAB83Y=";

  ldflags = [
    "-s"
    "-w"
    "-X github.com/dlvhdr/gh-dash/v4/cmd.Version=${finalAttrs.version}"
  ];

  checkFlags = [
    # TestFullOutput requires network, TestSteepRepoNameInFooter a git checkout
    "-skip=TestFullOutput|TestSteepRepoNameInFooter"
  ];

  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  meta = {
    changelog = "https://github.com/dlvhdr/gh-dash/releases/tag/${finalAttrs.src.rev}";
    description = "Github Cli extension to display a dashboard with pull requests and issues";
    homepage = "https://www.gh-dash.dev";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ matthiasbeyer ];
    mainProgram = "gh-dash";
  };
})
