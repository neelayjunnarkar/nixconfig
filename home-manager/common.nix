{
  inputs,
  lib,
  pkgs,
  pkgs-unstable,
  ...
}: let
  sharedPackages = with pkgs;
    [
      ripgrep
      fd
      tealdeer
      tree
      cheat
      fzf
      htop
      unzip
      zip
      texliveFull
      pciutils
      dust
      duf
      wl-clipboard
      restic
      yt-dlp
      distrobox
      typst
      polylux2pdfpc
      pdfpc
      (python3.withPackages (ps: [ps.numpy ps.scipy ps.cvxpy ps.matplotlib ps.sympy ps.jupyterlab ps.torch ps.pandas ps.polars ps.scikit-learn]))
      nvtopPackages.full
      xauth
      xhost
      waypipe
      poppler-utils
      wineWow64Packages.stable
      gh
      # Graphical applications
      firefox
      chromium
      signal-desktop
      zotero
      rhythmbox
      easyeffects
      discord
      zoom-us
      slack
      onlyoffice-desktopeditors
      (prismlauncher.override {
        jdks = [
          pkgs.jdk8
          pkgs.jdk25
        ];
      })
      orca-slicer
      freecad
      inkscape
      syncthing
      vlc
      bottles
      heroic
      # Fonts
      iosevka
      newcomputermodern
      nerd-fonts.caskaydia-cove
    ]
    ++ (with pkgs-unstable; [
      ])
    ++ [
      inputs.insanity.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

  commonImports = [
    ./modules
    inputs.stylix.homeModules.stylix
  ];
in {
  home.username = "neelay";
  home.homeDirectory = "/home/neelay";

  nixpkgs = {
    config = {
      allowUnfree = true;
      # TODO: drop after zotero 11 (firefox 153) lands in nixpkgs.
      # Matches nixos/common.nix; needed because HM uses its own pkgs instance.
      permittedInsecurePackages = [
        "firefox-esr-140-bin-unwrapped-140.17.0esr"
      ];
    };
  };

  imports = commonImports;

  home.packages = sharedPackages;

  programs.home-manager.enable = true;
  fonts.fontconfig.enable = true;

  systemd.user.startServices = "sd-switch";

  home.stateVersion = "24.05";
}
