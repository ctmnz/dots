{
  description = "NixOS configuration for Lenovo LOQ 15IRX10 (nixos-unstable)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
  };

  outputs = { self, nixpkgs, nixos-hardware, ... }:
    let
      system = "x86_64-linux";
    in
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          # Generic hardware defaults for Intel CPU, laptops, and SSDs
          nixos-hardware.nixosModules.common-cpu-intel
          nixos-hardware.nixosModules.common-pc-laptop
          nixos-hardware.nixosModules.common-pc-ssd

          # Auto-generated hardware scan & filesystems
          ./hardware-configuration.nix

          # Lenovo LOQ 15IRX10 specific tuning (NVIDIA RTX 50-series, thermals, power)
          ./laptop-loq.nix

          # Main system configuration
          ./configuration.nix
        ];
      };
    };
}
