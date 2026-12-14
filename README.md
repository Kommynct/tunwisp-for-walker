# Tunwisp for Walker

A Walker menu and Waybar status widget for the [Tunwisp VPN service](https://github.com/Kommynct/tunwisp). Manage the VPN location, kill switch, saved PIA login, and per-app routes from Walker.

## Install

1. Add `github:Kommynct/tunwisp-for-walker` as a flake input and import its `nixosModules.default`. For a non-flake setup, import `default.nix` from this checkout. Both entry points include the pinned Tunwisp core. If you already import Tunwisp, import only `nixosModules.frontend` or `frontend.nix`.
2. Rebuild NixOS. If more than one regular user belongs to `wheel`, set `services.tunwisp.user` to the intended desktop account.
3. Run `tunwisp-walker menu`. To add the Waybar button, merge [module.json](waybar/module.json) into the bar configuration and add `custom/vpn` to a module list. The [CSS snippet](waybar/style.css) is optional.

Existing `walker-vpn menu`, `walker-vpn waybar`, and `walker-vpn waybar-watch` commands still open this frontend. The legacy NixOS option `services.walker-vpn.walkerFrontend.enable` maps to `services.tunwisp.walker.enable`.

**VPN settings… → VPN startup…** controls the host VPN on the next boot. Choose **Remember previous state**, **Start off** (the default), or **Start on**. VPN-only app routes still require a VPN in every mode.

## Managed child apps

The pinned Tunwisp core supports `services.tunwisp.managedNativeChildren`. After an administrator configures a native parent and child in NixOS, set each app’s route in Walker. Restart the parent to apply the mapping. See the core documentation for executable coverage and limitations.

## Diagnostics and development

Run `tunwisp logs` or `tunwisp logs INCIDENT_ID` to diagnose a failure. The core owns the service, firewall and app policy implementation. This repository supplies the Walker prompts and Waybar presentation.

Run `bash tests/change-mode.sh /path/to/tunwisp` with a checkout of the pinned core to verify the menu’s location and routing behavior.
