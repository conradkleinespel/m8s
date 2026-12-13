{pkgs ? import <nixpkgs> {}}:
pkgs.mkShell {
  packages = with pkgs; [
    rustup
    kubectl
    kubernetes-helm
  ];

  shellHook = ''
    git config set core.hooksPath githooks

    rustup default stable
    rustup component add rust-src

    echo "Environment loaded."
    kubectl version --client
  '';
}
