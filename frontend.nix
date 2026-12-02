{ config, lib, pkgs, ... }:

let
  cfg = config.services.tunwisp;
  frontend = pkgs.runCommand "tunwisp-for-walker" {
    nativeBuildInputs = [ pkgs.makeWrapper ];
  } ''
    install -Dm755 ${./bin/tunwisp-walker} "$out/bin/tunwisp-walker"
    install -Dm644 ${./lib/walker.sh} "$out/lib/walker.sh"
    patchShebangs "$out/bin"
    wrapProgram "$out/bin/tunwisp-walker" \
      --prefix PATH : ${lib.makeBinPath [ cfg.package pkgs.walker ]}:${cfg.frontendPath} \
      --set TUNWISP_LIB ${cfg.package}/lib \
      --set WALKER_VPN_FLATPAK ${lib.getExe pkgs.flatpak}
  '';
in {
  imports = [
    (lib.mkRenamedOptionModule
      [ "services" "walker-vpn" "walkerFrontend" "enable" ]
      [ "services" "tunwisp" "walker" "enable" ])
  ];

  options.services.tunwisp.walker.enable = lib.mkOption {
    type = lib.types.bool;
    default = true;
    description = "Install the Tunwisp Walker menu and Waybar status command.";
  };

  config = lib.mkIf cfg.walker.enable {
    environment.systemPackages = [ frontend ];
  };
}
