{pkgs ? import <nixpkgs> {}}:
pkgs.mkShell {
  packages = with pkgs; [
    rustup
    kubectl
    kubernetes-helm
  ];

  shellHook = ''
    rustup default stable
    rustup component add rust-src rustfmt clippy
    rustup target add x86_64-unknown-linux-gnu

    git config set core.hooksPath githooks

    echo "Environment loaded."
    kubectl version --client
  '';
}
