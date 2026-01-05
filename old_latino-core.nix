{
    lib,
    stdenv,
    fetchFromGitHub,
    #makeWrapper,
    symlinkJoin,
    cmake,
    readline,
}:
let
    pname = "latino-Core";
    version = "1.4.4";
    src = fetchFromGitHub {
        owner = "lenguaje-latino";
        repo = "latino-Core";
        #tag = "release-"
        rev = "3a6ecd46e30352c73ccc97988466e1b25d5baad9"; # Specific commit to download
        #hash = "";
    };
    license = lib.licences.mit;

    latino = stdenv.mkDerivation {
        pname = "latino";
        inherit version src;
        # sourceRoot =
        nativeBuildInputs = [
            cmake
            readline
        ];
        configurePhase = ''
            cmake .
        '';
        buildPhase = ''
            make
        '';
        installPhase = ''
            mkdir -p $out/bin
            mv latino $out/bin
        ''; # Should I also add liblatino.so?
    };
in
symlinkJoin {
    inherit pname version;
    paths = [
        latino
    ];
}
