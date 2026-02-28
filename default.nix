{
  pkgs,
  buildGoModule,
  lib,
  wrapper,
  makeWrapper,
  ...
}:

let
  pname = "wrapper-manager";
  version = "0.1.0";

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      (lib.fileset.fileFilter (file: file.name == "go.mod" || file.name == "go.sum") ./.)
      (lib.fileset.fileFilter (file: file.hasExt "go") ./.)
      (lib.fileset.fileFilter (file: file.hasExt "proto") ./.)
    ];
  };
in
buildGoModule (finalAttrs: {

  inherit pname version src;

  vendorHash = "sha256-k96WzMBkhLtBBpPRs1cHioLpTVF3KPhm1bCmnw7R5t0=";

  nativeBuildInputs = [
    makeWrapper
  ];

  postInstall = ''
    wrapProgram $out/bin/wrapper-manager \
      --add-flags '-wrapper-binary ${wrapper}/bin/wrapper'
  '';

  doCheck = true;

})
