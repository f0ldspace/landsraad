{
  description = "This Mac's Aurora NixOS configuration";

  inputs.aurora.url = "github:aurora-silicon/nixos-aurora/channel-testing";

  outputs =
    { aurora, ... }:
    let
      system = aurora.inputs.nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [
          aurora.inputs.apple-silicon.nixosModules.default
          aurora.nixosModules.default
          aurora.nixosModules.image
          aurora.nixosModules.installed
          {
            nixpkgs.overlays = [
              aurora.inputs.apple-silicon.overlays.default
              aurora.overlays.default
            ];
            nix.registry.nixpkgs.flake = aurora.inputs.nixpkgs.lib.mkDefault aurora.inputs.nixpkgs;
          }
          # Hardware and installer layout (keep this import).
          ./machine.nix
          # Put your own packages, services, and NixOS options here.
          ./owner.nix
        ];
      };
    in
    {
      # The `aurora` output stays available even if you change networking.hostName.
      nixosConfigurations =
        { aurora = system; }
        // { ${system.config.networking.hostName} = system; };
    };
}
