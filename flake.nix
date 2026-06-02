{
  description = "CS3110 OCaml learning environment with Nix flakes";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:

    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      ocamlPackages = pkgs.ocaml-ng.ocamlPackages_5_3;
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with ocamlPackages; [
          ocaml
          findlib
          dune_3
          utop
          odoc
          ounit2
          qcheck
          bisect_ppx
          menhir
          ocaml-lsp
          ocamlformat
        ];
        shellHook = ''
          echo "CS3110 OCaml environment"
          echo "OCaml: $(ocamlc -version)"
          echo "Try: utop"
        '';
      };
    };
}
