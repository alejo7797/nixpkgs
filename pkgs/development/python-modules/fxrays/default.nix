{
  lib,
  python,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  cython,
  nix-update-script,
}:

buildPythonPackage (finalAttrs: {
  pname = "fxrays";
  version = "1.3.7";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "3-manifolds";
    repo = "FXrays";
    tag = "${finalAttrs.version}_as_released";
    hash = "sha256-/vSRAabTWsqM6OXcPr8r4ThOiIR9MJfryaNUIYCcaYE=";
  };

  build-system = [
    setuptools
    cython
  ];

  pythonImportsCheck = [ "FXrays" ];

  checkPhase = ''
    runHook preCheck
    ${python.interpreter} -m FXrays.test
    runHook postCheck
  '';

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "(.*)_as_released"
    ];
  };

  meta = {
    description = "Computes extremal rays of polyhedral cones with filtering";
    changelog = "https://github.com/3-manifolds/FXrays/releases/tag/${finalAttrs.src.tag}";
    homepage = "https://github.com/3-manifolds/FXrays";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [
      noiioiu
      alejo7797
    ];
  };
})
