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
    tezcatl = {
      url = "github:Crux-xurC/tezcatl";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    xipe_totec = {
      url = "github:Crux-xurC/xipe_totec";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    citlalpol = {
      url = "github:Crux-xurC/Citlalpol";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    forbidden = {
      url = "github:Crux-xurC/forbidden";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zoozve = {
      url = "github:Crux-xurC/zoozve";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # embody: the seams Xipe Totec loads into a project's REPL (files, nothing to build); xipe is given its place
    embody = {
      url = "github:Crux-xurC/embody";
      flake = false;
    };
    # emacs-vent stays the person's (Emacs is theirs, as are its packages): not an input.
  };

  outputs = { self, nixpkgs, poca, witness, tezcatl, xipe_totec, citlalpol, forbidden, zoozve, embody }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      lib = pkgs.lib;

      components = { inherit poca witness tezcatl xipe_totec citlalpol forbidden zoozve embody; };
      pkg = c: c.packages.${system}.default;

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
          ln -s ${pkg poca}/bin/poca $out/bin/poca
          # Poca's icon where a desktop entry finds it (share/icons), whatever the package's own layout
          for n in 128 256; do
            install -Dm644 ${pkg poca}/bin/poca_resources/poca-$n.png $out/share/icons/hicolor/''${n}x''${n}/apps/poca.png
          done
          ln -s ${pkg witness}/bin/witness $out/bin/witness
          ln -s ${pkg tezcatl}/bin/tezcatl $out/bin/tezcatl
          ln -s ${pkg citlalpol}/bin/citl $out/bin/citl
          ln -s ${pkg forbidden}/bin/forbidden $out/bin/forbidden
          ln -s ${pkg zoozve}/bin/zoozve $out/bin/zoozve
          # xipe with embody's place, unless the person names another
          makeWrapper ${pkg xipe_totec}/bin/xipe $out/bin/xipe --set-default XIPE_TOTEC_EMBODY_DIR ${embody}
        '';
      };
    in
    {
      packages.${system} = {
        default = mict;
        inherit mict;
        poca = pkg poca;
        witness = pkg witness;
        tezcatl = pkg tezcatl;
        xipe_totec = pkg xipe_totec;
        citlalpol = pkg citlalpol;
        forbidden = pkg forbidden;
        zoozve = pkg zoozve;
      };

      apps.${system}.default = { type = "app"; program = "${mict}/bin/mict"; };
    };
}
