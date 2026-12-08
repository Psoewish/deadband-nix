{
  pkgs,
  lib,
  config,
  ...
}: let
  cfg = config.programs.deadband;
in {
  options.programs.deadband = {
    enable = lib.mkEnableOption "Linux configuration app for GameSir controllers and Logitech mice";

    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.callPackage ./package.nix {};
      description = "The Deadband package to use";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [cfg.package];
    services.udev.packages = [cfg.package];
  };
}
