{ pkgs, ... }:

{
  environment.systemPackages = [
    (pkgs.python3.withPackages (
      ps: with ps; [
        marimo
        numpy
        scipy
        matplotlib
        pandas
      ]
    ))
  ];
}
