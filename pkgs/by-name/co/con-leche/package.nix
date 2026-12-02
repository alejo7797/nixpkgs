{
  lib,
  leanPackages,
  fetchFromGitHub,
}:

leanPackages.buildLakePackage {
  pname = "con-leche";
  version = "0-unstable-2026-11-30";

  isLibrary = false;

  src = fetchFromGitHub {
    owner = "leanprover";
    repo = "con-leche";
    # Make sure https://github.com/leanprover/con-leche/blob/${rev}/lean-toolchain matches our `lean4`
    rev = "b39985264357084714510fb740b6bb1bd41d1e67";
    hash = "sha256-gCXtBNrP+LjyOsCocu+sGzh3oyrw+vbU/GAZBhtNwAE=";
  };

  meta = {
    description = "External lean checker with a proof of consistency";
    license = lib.licenses.asl20;
    homepage = "https://github.com/leanprover/con-leche";
    maintainers = with lib.maintainers; [
      alejo7797
      stephen-huan
    ];
  };
}
