{
  lib,
  buildLakePackage,
  fetchFromGitHub,
  batteries,
}:

buildLakePackage {
  pname = "lean4-aesop";
  # nixpkgs-update: no auto update
  version = "4.37.0-rc2-unstable-2026-12-03";

  src = fetchFromGitHub {
    owner = "leanprover-community";
    repo = "aesop";
    rev = "b6c08e4ab3d2e53692e6ff1d59c05756b30633a7";
    hash = "sha256-+5V58CF+r6SyI7X2vmcedDFD0yz248oB3xnvhigTTpc=";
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
