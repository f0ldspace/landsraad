# Aurora image machine configuration
{ pkgs, lib, ... }: {
  # The account password unlocks the disk; the first-boot PAM hooks are done.
  aurora.firstboot.passwordHooks = false;

  # claude-code is unfree; allow just that package.
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "claude-code" ];

  environment.systemPackages = [ pkgs.claude-code ];
}
