with import <nixpkgs>{};

pkgs.mkShell {
	inputsFrom = [pkgs.linux];
	buildInputs = with pkgs; [ncurses pkg-config];
}
