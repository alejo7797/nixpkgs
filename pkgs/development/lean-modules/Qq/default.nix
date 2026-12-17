{
  lib,
  buildLakePackage,
  fetchFromGitHub,
}:

buildLakePackage {
  pname = "lean4-Qq";
  # nixpkgs-update: no auto update
  version = "4.38.0-rc2-unstable-2026-12-19";

  src = fetchFromGitHub {
    owner = "leanprover-community";
    repo = "quote4";
    rev = "8fd9207ab2d145907fc9e34d772fe56a188c195f";
    hash = "sha256-jivQm7wrfdukXPoD2Xgs9XhV1z99vocTqyka1y4jDiQ=";
  };

  leanPackageName = "Qq";

  meta = {
    description = "Lean 4 compile-time quote and antiquote macros for metaprogramming";
    homepage = "https://github.com/leanprover-community/quote4";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ nadja-y ];
  };
}
