with import <nixpkgs> { };
#let
#latino = stdenv.mkDerivation {
stdenv.mkDerivation {
        pname = "latino";
        version = "1.4.4";
        src = fetchFromGitHub {
            owner = "lenguaje-latino";
            repo = "latino-Core";
            #tag = "release-"
            rev = "3a6ecd46e30352c73ccc97988466e1b25d5baad9"; # Specific commit to download
            #hash = "";
            hash = "sha256-FL3IcJNfoFlsvJhvq3YWFCYv22prEPFQD/3mpfVaojM=";
        };
        license = lib.licenses.mit.fullName;

        buildInputs = [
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
        #symlinkJoin = { name = "latino-core"; paths = [ latino ]; };

        meta = {
            #inherit license;
            license = lib.licenses.mit.fullName;
            description = "Lenguaje de programación de código abierto para todos.";
            homepage = "https://www.lenguajelatino.org/";
        };

        #expEnv = mkShell rec {
        #    name = "exp01Env";
        #    buildInputs = [
        #        latino
        #    ];
        #};
}
#};
#in
    #    mkShell {
    #    name = "latinoShell";
    #    buildInputs = [ latino ];
    #}

