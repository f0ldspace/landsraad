# Workaround: newer exiftool (seen with 13.68) reports the Orientation stored in
# the JPEG XL image header. mat2 0.15.0 doesn't allowlist it, so its JXL tests
# fail even though the actual metadata is removed. Treat it as a structural
# property, like ImageWidth/ImageHeight.
# Remove once mat2 or nixpkgs handles this (--replace-fail will flag changes).
final: prev: {
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (pyFinal: pyPrev: {
      mat2 = pyPrev.mat2.overridePythonAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          substituteInPlace libmat2/images.py --replace-fail \
            "class JXLParser(exiftool.ExiftoolParser):
              mimetypes = {'image/jxl'}
              meta_allowlist = {" \
            "class JXLParser(exiftool.ExiftoolParser):
              mimetypes = {'image/jxl'}
              meta_allowlist = {'Orientation', "
        '';
      });
    })
  ];
}
