{
  description = "Unreal Engine 5 / C++ game-dev shell (clang, cmake, ninja, Vulkan/OpenGL tools, Rider)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs";

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
  in
  {
    devShells.${system}.default = pkgs.mkShell {
      packages = with pkgs; [
        git-lfs
        wget
        curl
        unzip
        p7zip
        rsync

        cmake
        ninja
        pkg-config
        gnumake
        ccache
        llvmPackages_18.clang
        llvmPackages_18.lld
        llvmPackages_18.clang-tools

        vulkan-tools
        mesa-demos

        jetbrains.rider

        steam-run
        distrobox
      ];
    };
  };
}
