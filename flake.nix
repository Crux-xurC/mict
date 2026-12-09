{
  description = "mict -- the Crux-xurC tools (Poca, tezcatl, Xipe Totec, witness, ...) installed and updated as one";

  inputs = {
    # One nixpkgs for every component (the pin tezcatl, Xipe Totec, Citlalpol, Poca and witness share).
    nixpkgs.url = "github:NixOS/nixpkgs/6201e203d09599479a3b3450ed24fa81537ebc4e";
    poca = {
      url = "github:Crux-xurC/poca";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    witness = {
      url = "github:Crux-xurC/witness";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # To come once each has a package (docs/scope.md, "Planned"): tezcatl, xipe_totec, embody, emacs-vent,
    # forbidden, Citlalpol, zoozve.
  };

  outputs = { self, nixpkgs, poca, witness }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      lib = pkgs.lib;

      components = {
        poca = poca;
        witness = witness;
      };

      # `mict version`: what this build was made from, one line a component
      versions = pkgs.writeText "mict-versions" (lib.concatStringsSep "\n" (
        [ "mict ${self.shortRev or self.dirtyShortRev or "unknown"}" ]
        ++ lib.mapAttrsToList (name: src: "${name} ${src.rev or src.dirtyRev or "unknown"} (${src.lastModifiedDate or "?"})") components
      ) + "\n");

      mict = pkgs.stdenvNoCC.mkDerivation {
        pname = "mict";
        version = "0.0.1";
        src = lib.fileset.toSource { root = ./.; fileset = ./bin; };
        nativeBuildInputs = [ pkgs.makeWrapper ];
        installPhase = ''
          mkdir -p $out/bin $out/share/mict
          cp ${versions} $out/share/mict/versions
          install -m 755 bin/mict $out/share/mict/mict
          makeWrapper $out/share/mict/mict $out/bin/mict \
            --set MICT_SHARE $out/share/mict --set MICT_BIN $out/bin \
            --prefix PATH : ${lib.makeBinPath [ pkgs.coreutils pkgs.gawk pkgs.gnused ]}
          ln -s ${poca.packages.${system}.default}/bin/poca $out/bin/poca
          ln -s ${witness.packages.${system}.default}/bin/witness $out/bin/witness
        '';
      };
    in
    {
      packages.${system} = {
        default = mict;
        inherit mict;
        poca = poca.packages.${system}.default;
        witness = witness.packages.${system}.default;
      };

      apps.${system}.default = { type = "app"; program = "${mict}/bin/mict"; };
    };
}
