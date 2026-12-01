{ pkgs ? import <nixpkgs> { }
, lib ? pkgs.lib
, buildGoModule ? pkgs.buildGoModule
, fetchFromGitHub ? pkgs.fetchFromGitHub
}:

buildGoModule rec {
  pname = "wolt-cli";
  version = "2.6.0";

  src = fetchFromGitHub {
    owner = "mekedron";
    repo = "wolt-cli";
    rev = "v${version}";
    hash = "sha256-cdZd9Y3gGgsIvVQGeyBS5+y/bdO7ieeZtY/JXFNBFyo=";
  };

  vendorHash = "sha256-5Nwu9B4KGYsJQc2lUM/3Bw0/KYn+v/SKMdO8Ecet1J8=";

  subPackages = [
    "cmd/wolt"
    "cmd/wolt-mcp"
  ];

  meta = with lib; {
    homepage = "https://github.com/mekedron/wolt-cli";
    description = "CLI for Wolt: discover venues, inspect menus and options, manage carts, and preview checkout from the terminal";
    mainProgram = "wolt";
    license = licenses.mit;
    maintainers = [ ];
  };
}
