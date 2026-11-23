{
  lib,
  buildLakePackage,
  fetchFromGitHub,
}:

buildLakePackage {
  pname = "lean4-Qq";
  # nixpkgs-update: no auto update
  version = "4.37.0-rc2-unstable-2026-12-03";

  src = fetchFromGitHub {
    owner = "leanprover-community";
    repo = "quote4";
    rev = "7a1919c71246628c549c802b971212a21af77eb3";
    hash = "sha256-OdFXrfSwhMinyyLcTAIc880xTVpnD97EoYaK5EYTnYM=";
  };

  leanPackageName = "Qq";

  meta = {
    description = "Lean 4 compile-time quote and antiquote macros for metaprogramming";
    homepage = "https://github.com/leanprover-community/quote4";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ nadja-y ];
  };
}
