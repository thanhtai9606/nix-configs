{ pkgs, ... }:

{
  home.packages = with pkgs; [
    python312
    uv
    libpq
    zlib
  ];

  home.sessionVariables = {
    LD_LIBRARY_PATH = "${pkgs.lib.makeLibraryPath [
      pkgs.stdenv.cc.cc.lib
      pkgs.libpq
      pkgs.zlib
      pkgs.openssl
    ]}";
  };
}
