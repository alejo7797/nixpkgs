{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage {
  pname = "con-ron";
  version = "0-unstable-2026-11-30";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "leanprover";
    repo = "con-ron";
    rev = "45af676e734c2abdf6d3178f86bdf945b701b963";
    hash = "sha256-UwHHeOwZ6U66u/RdpUjZ6KlnWOPukrO4IHZ0wayN1VM=";
  };

  cargoHash = "sha256-cxUCIOZDmZ1F2YoNQ2+C5XRUxPowGHZdVJ7ZPhnOjUc=";

  meta = {
    description = "Rust port of con-leche";
    license = lib.licenses.asl20;
    homepage = "https://github.com/leanprover/con-ron";
    maintainers = with lib.maintainers; [
      alejo7797
      stephen-huan
    ];
  };
}
