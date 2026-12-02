{ ... }:

let
  lock = (builtins.fromJSON (builtins.readFile ./flake.lock)).nodes.tunwisp.locked;
  core = builtins.fetchTarball {
    url = "https://codeload.github.com/${lock.owner}/${lock.repo}/tar.gz/${lock.rev}";
    sha256 = lock.narHash;
  };
in {
  imports = [ (core + "/default.nix") ./frontend.nix ];
}
