{
  description = "A Nix-flake-based Typst development environment";

  inputs.nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1"; # unstable Nixpkgs

  outputs =
    { self, ... }@inputs:

    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forEachSupportedSystem =
        f:
        inputs.nixpkgs.lib.genAttrs supportedSystems (
          system:
          f {
            inherit system;
            pkgs = import inputs.nixpkgs {
              inherit system;
            };
          }
        );
    in
    {
      devShells = forEachSupportedSystem (
        { pkgs, system }:
        {
          default = pkgs.mkShellNoCC {
            packages =
              with pkgs;
              [
                typst
                typstyle
                tinymist
                self.formatter.${system}
              ]
              ++ (with typstPackages; [
                # Typst packages
              ]);
            shellHook =
              let
                fonts = with pkgs; [
                  source-sans
                  source-sans-pro
                  libertinus # resume.typ body font
                  roboto # modern-cv header font
                  font-awesome_7 # modern-cv / fontawesome icons
                  paratype-pt-serif # modernpro-coverletter body font
                ];
              in
              ''
                export TYPST_FONT_PATHS="${
                  pkgs.lib.concatMapStringsSep ":" (f: "${f}/share/fonts") fonts
                }"
              '';
          };
        }
      );

      formatter = forEachSupportedSystem ({ pkgs, ... }: pkgs.nixfmt);
    };
}
