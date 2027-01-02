{ lib, stdenv, fetchurl }:

stdenv.mkDerivation (finalAttrs: {
  pname = "pavages-dlx";
  version = "1.1.0";

  src = fetchurl {
    url = "https://github.com/glime32/pavages-dlx/releases/download/v${finalAttrs.version}/pavages-dlx-${finalAttrs.version}.tar.gz";
    hash = "sha256-m7HIwE6rYTPKONUBo3M7RMb8Fl8PUK9NRjJmh0fZiGM=";
  };

  makeFlags = [ "PREFIX=${placeholder "out"}" ];
  doCheck = true;

  meta = {
    description = "Tiling puzzle solver (pentominoes, Soma cube) with Dancing Links";
    homepage = "https://github.com/glime32/pavages-dlx";
    license = lib.licenses.mit;
    mainProgram = "pavages";
    platforms = lib.platforms.unix;
  };
})
