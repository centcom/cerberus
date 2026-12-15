{
  pkgs ?
    let
      lock = (builtins.fromJSON (builtins.readFile ./flake.lock)).nodes.nixpkgs.locked;
    in
    import (fetchTarball {
      url = "https://github.com/${lock.owner}/${lock.repo}/archive/${lock.rev}.tar.gz";
      sha256 = lock.narHash;
    }) { },
}:

pkgs.mkShell {
  packages = with pkgs; [
    # Rust
    cargo
    rustc
    rustfmt
    clippy
    rust-analyzer
    cargo-audit
    # C dependencies 
    cmake
    pkg-config
    openssl
    # mdbook
    mdbook
    mdbook-i18n-helpers
    gettext
    lychee
    # promtool
    prometheus.cli
  ];
  RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
}
