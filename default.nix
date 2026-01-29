{
  description = "Digital audio workstation";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      packages.${system}.default = pkgs.bitwig-studio5-unwrapped.overrideAttrs (old: {
        installPhase = ''
          runHook preInstall

          mkdir -p $out/bin
          cp -r opt/bitwig-studio $out/libexec
          cp -f ${./bitwig.jar} $out/libexec/bin/bitwig.jar
          ln -s $out/libexec/bitwig-studio $out/bin/bitwig-studio
          cp -r usr/share $out/share

          # Bitwig includes a copy of libxcb-imdkit.
          # Removing it will force it to use our version.
          rm $out/libexec/lib/bitwig-studio/libxcb-imdkit.so.1

          runHook postInstall
        '';
      });
    };
}
