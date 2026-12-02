{
  description = "Tunwisp for Walker";

  inputs.tunwisp.url = "github:Kommynct/tunwisp";

  outputs = { self, tunwisp }: {
    nixosModules.frontend = import ./frontend.nix;
    nixosModules.default = {
      imports = [ tunwisp.nixosModules.default self.nixosModules.frontend ];
    };
  };
}
