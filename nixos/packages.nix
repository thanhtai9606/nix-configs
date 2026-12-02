{
  pkgs,
  ...
}:

let
  # SDK 10 + ASP.NET/runtime 6–10 so `dotnet run` works for net6.0+ (incl. ASP.NET).
  dotnet = with pkgs.dotnetCorePackages;
    combinePackages [
      sdk_10_0
      runtime_6_0
      aspnetcore_6_0
      runtime_8_0
      aspnetcore_8_0
      runtime_9_0
      aspnetcore_9_0
      runtime_10_0
      aspnetcore_10_0
    ];
in {
  environment.systemPackages = with pkgs; [
    # CLI / dev
    lsof
    just
    vim
    git
    wget
    unzip
    eza
    fzf
    ripgrep
    universal-ctags
    starship
    kubectl
    talosctl
    k9s
    lazygit
    lazydocker
    fastfetch
    bat
    qutebrowser
    google-chrome
    grim
    slurp
    satty
    yazi
    postman
    kubernetes-helm
    ugrep

    # VPN (fish alias vpn-becamex uses openconnect)
    openconnect
    networkmanager-openconnect

    # Desktop session (niri + noctalia; details in home-manager/)
    niri
    noctalia
    fuzzel
    xwayland-satellite
    pixman
    alacritty
    ghostty
    tmux
    fish
    wl-clipboard
    btop
    thunar
    firefox
    wpsoffice

    # Audio / power / display helpers
    wireplumber
    brightnessctl
    pavucontrol
    upower

    # Dev / containers / databases
    omnisharp-roslyn
    vscode
    docker
    docker-compose
    dbeaver-bin
    go
    gcc # CGO (e.g. media-service / webp)
    gnumake
    nodejs
    pnpm
    dotnet
    openssl # dotnet dev-certs https --trust (OpenSSL trust store)
    nssTools # certutil — trust dev cert in Chromium/Firefox NSS DB
  ];

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    fira-code
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code

    # Microsoft / Office-style (unfree; nixpkgs.config.allowUnfree = true)
    corefonts # Arial, Times New Roman, Verdana, Courier New, …
    vista-fonts # Calibri, Cambria, Consolas, Corbel, Candara, …
    liberation_ttf # fallback metric-compatible khi thiếu font MS
  ];
}
