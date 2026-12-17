{
  lib,
  buildLakePackage,
  fetchFromGitHub,
}:

buildLakePackage {
  pname = "lean4-batteries";
  # nixpkgs-update: no auto update
  version = "4.38.0-rc2-unstable-2026-12-19";

  src = fetchFromGitHub {
    owner = "leanprover-community";
    repo = "batteries";
    rev = "208461cbfb241b1a1c2bcb0b3f8e5d8f26a0d5a4";
    hash = "sha256-KC0k1Nfj5hdEoeGOSjQ0E6AT/SuXyJd8NoIT6Jh/esI=";
  };

  leanPackageName = "batteries";

  # Pre-build static library for downstream executables.
  # TODO: upstream this to batteries
  postPatch = ''
    substituteInPlace lakefile.toml \
      --replace-fail '[[lean_lib]]
    name = "Batteries"' '[[lean_lib]]
    name = "Batteries"
    defaultFacets = ["static"]'
  '';

  meta = {
    description = "The batteries-included extended library for Lean 4";
    homepage = "https://github.com/leanprover-community/batteries";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ nadja-y ];
  };
}
