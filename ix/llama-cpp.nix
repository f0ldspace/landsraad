# llama.cpp with Vulkan, shared by configuration.nix and ai.nix so it is built once.
#
# Workaround: since 1.2.0 the Vulkan backend downloads Shaderc and its deps during
# the build, which fails in the Nix sandbox. Prefetch the archives llama.cpp pins
# and point CMake at them, like upstream's .devops/nix/package.nix does.
# Once nixpkgs handles this, go back to a plain `.override { vulkanSupport = true; }`.
{ pkgs }:
(pkgs.llama-cpp.override { vulkanSupport = true; }).overrideAttrs (
  old:
  let
    # Read from the llama.cpp source, so version bumps need no changes here.
    archives = pkgs.lib.mapAttrs (_: source: pkgs.fetchurl source) (
      pkgs.lib.importJSON "${old.src}/ggml/src/ggml-vulkan/cmake/shaderc/sources.json"
    );
    shadercSources = pkgs.runCommand "ggml-vulkan-shaderc-sources" { } ''
      unpack() {
        mkdir -p "$2"
        tar -xzf "$1" --strip-components=1 -C "$2"
      }
      unpack ${archives.shaderc} "$out"
      unpack ${archives.glslang} "$out/third_party/glslang"
      unpack ${archives.spirv-tools} "$out/third_party/spirv-tools"
      unpack ${archives.spirv-headers} "$out/third_party/spirv-headers"
    '';
  in
  {
    cmakeFlags = old.cmakeFlags ++ [ "-DGGML_VULKAN_SHADERC_SOURCE_DIR=${shadercSources}" ];
  }
)
