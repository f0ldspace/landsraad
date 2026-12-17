# Workaround: python3Packages.openexr fails to build on nixos-26.11
# (https://github.com/NixOS/nixpkgs/issues/599382). It is only a test
# dependency of pillow-jxl-plugin (pulled in by immich-machine-learning).
# Remove once the fix (nixpkgs 29fa53578b) reaches the nixos-26.11 branch.
final: prev: {
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (pyFinal: pyPrev: {
      pillow-jxl-plugin = pyPrev.pillow-jxl-plugin.overridePythonAttrs { doCheck = false; };
    })
  ];
}
