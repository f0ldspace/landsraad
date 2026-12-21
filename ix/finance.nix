{
  config,
  pkgs,
  inputs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    portfolio
    # nixpkgs 26.11 makes aws-lc-sys link the system AWS-LC, which railoxide's
    # flake doesn't list.
    (inputs.railoxide.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
      buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.aws-lc ];
    }))
  ];
}
