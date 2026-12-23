{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  calceph,
  curl,
  withCalceph ? true,
  cppSupport ? true,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "supernovas";
  version = "1.8.0";

  src = fetchFromGitHub {
    owner = "Sigmyne";
    repo = "supernovas";
    tag = "v${finalAttrs.version}";
    hash = "sha256-aJMIGiRnyZw4I2xdJBs4kCBNAS0hgtOygISaYIcVn5o=";
  };

  nativeBuildInputs = [
    cmake
  ];

  buildInputs = [ curl ] ++ lib.optionals withCalceph [ calceph ];

  cmakeFlags = [
    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
    (lib.cmakeBool "ENABLE_CALCEPH" withCalceph)
    (lib.cmakeBool "BUILD_EXAMPLES" false)
    (lib.cmakeBool "ENABLE_CPP" cppSupport)
    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
  ];

  doCheck = true;

  meta = {
    description = "High-performance astrometry library for C/C++";
    homepage = "https://smithsonian.github.io/SuperNOVAS/";
    changelog = "https://github.com/Sigmyne/supernovas/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.unlicense;
    maintainers = with lib.maintainers; [ kiranshila ];
    platforms = lib.platforms.all;
  };
})
