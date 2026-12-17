{
  lib,
  buildLakePackage,
  fetchFromGitHub,
  batteries,
}:

buildLakePackage {
  pname = "lean4-aesop";
  # nixpkgs-update: no auto update
  version = "4.38.0-rc2-unstable-2026-12-19";

  src = fetchFromGitHub {
    owner = "leanprover-community";
    repo = "aesop";
    rev = "f87ccd51e281863b9c2122609584fed4e6146ead";
    hash = "sha256-WGpyADxGdQVMutcM7aq+Q8sUL0klPZSfedFux8Z2Lyo=";
  };

  leanPackageName = "aesop";
  leanDeps = [ batteries ];

  meta = {
    description = "White-box automation for Lean 4";
    homepage = "https://github.com/leanprover-community/aesop";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ nadja-y ];
  };
}
