{ config, pkgs, pkgs-unstable, lib, inputs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  services.gvfs.enable = true;

  services.gnome.gnome-keyring.enable = true;
  # programs.seahorse.enable = true; # Графический менеджер ключей (полезно для отладки)
  # Активируем gcr-ssh-agent (компонент gnome-keyring для SSH)
  services.gnome.gcr-ssh-agent.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;
  programs.seahorse.enable = true;

  programs.npm.enable = true;
  programs.steam.enable = true;
  services.flatpak.enable = true;

  programs.amnezia-vpn = {
    enable = true;
    # Optional: if you want to use a specific package variant
    package = pkgs-unstable.amnezia-vpn; 
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "qtwebengine-5.15.19"
  ];
  
  environment.systemPackages = with pkgs; [
  
    # --------- kdePackages
    kdePackages.dolphin
    kdePackages.ark
    kdePackages.kolourpaint
    kdePackages.kdeconnect-kde
    kdePackages.kdenlive
    kdePackages.qtdeclarative

    # --------- TextEditors
    vim
    neovim
    helix

    # --------- Utils
    fastfetch
    htop
    wine64
    ntfs3g
    exfatprogs
    cava
    eza
    rar
    unrar
    zip
    unzip
    bat
    stow
    fzf
    arp-scan
    wget
    curl
    efibootmgr
    libsecret
    nmap
    superfile
    clock-rs
    printrun
    lm_sensors
    stress-ng
    # --- Graphical
    gparted
    mission-center
    crosspipe
    cpu-x
    typst
    tinymist
    # typstyle
    
    # --------- Screenshoters
    hyprshot
    flameshot
    grim
    slurp

    # --------- Hyprland
    waybar
    wofi
    hyprpaper
    hyprpolkitagent
    hyprlock
    hypridle
    hyprcursor
    adwaita-icon-theme
    nwg-drawer
    wlogout
    swaynotificationcenter
    xdg-desktop-portal-hyprland
    hyprland-per-window-layout

    # --------- Programms
    discord
    vscode
    # pgadmin4
    bottles
    yandex-music
    spotify
    alacritty
    # kitty
    cool-retro-term
    tmux
    telegram-desktop
    onlyoffice-desktopeditors
    libreoffice
    # teamspeak6-client
    element-desktop
    virt-manager
    qemu 
    brave
    drawing
    pipes-rs
    krita
    element-desktop
    cinny-desktop
    lmms
    orca-slicer
    drawio
    blender
    kicad
    # penpot-desktop
    # repath-studio
    # graphite
    # vivaldi
    firefox
    # qutebrowser # UNSECURE
    easyeffects
    evince

    # --------- Dev
    rustc
    cargo
    # rustup
    rust-analyzer
    rustfmt
    cargo-dist
    rustfmt
    zig
    gcc
    clang
    clang-tools
    gnumake
    cmake
    git
    jdk21
    maven
    # pkgsCross.mingwW64.stdenv.cc
    figlet
    python314
    python314Packages.pip
    python314Packages.virtualenv
    python314Packages.numpy
    hyperfine
    binutils
    go
    lua5_5
    lua-language-server
    nls
    nickel
    nixd
    nil
    vscode-langservers-extracted
    superhtml
    svelte-language-server
    typescript-language-server
    lldb
    android-tools
    ty
    ruff
    python3Packages.jedi-language-server
    python3Packages.python-lsp-server
    slint-lsp

    # --------- Viewers
    vlc
    sxiv
    loupe

    # --------- Others
    jq
    pavucontrol
    networkmanager
    libnotify
    pipewire
    # postgresql
    clinfo
    vulkan-tools
    cmatrix
    genact
    usbutils

    # --------- Testing
    appflowy
    logseq
    quickshell
    tokei
    graphite
  ] ++ (with pkgs-unstable; [
    # amnezia-vpn
    # graphite
    luciole
  ]);
}
