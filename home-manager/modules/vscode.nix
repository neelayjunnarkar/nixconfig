{pkgs, ...}: {
  programs.vscode = {
    enable = false;
    package = pkgs.vscode.fhs;
    profiles.default.extensions = with pkgs.vscode-extensions; [
      ms-vscode-remote.remote-ssh
      charliermarsh.ruff
      myriad-dreamin.tinymist
    ];
  };
}
