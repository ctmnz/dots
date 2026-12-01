# Note: flake.nix imports hardware-configuration.nix, laptop-loq.nix,
# and nixos-hardware modules alongside this file.
{ config, pkgs, ... }:

{
  imports = [
    ./network-config.nix
    ./services-config.nix
    ./virtualization-config.nix
  ];

  # Nix settings & automatic store maintenance
  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };

  nixpkgs.config.allowUnfree = true;

  # Time zone & internationalisation
  time.timeZone = "Europe/Sofia";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "bg_BG.UTF-8";
    LC_IDENTIFICATION = "bg_BG.UTF-8";
    LC_MEASUREMENT = "bg_BG.UTF-8";
    LC_MONETARY = "bg_BG.UTF-8";
    LC_NAME = "bg_BG.UTF-8";
    LC_NUMERIC = "bg_BG.UTF-8";
    LC_PAPER = "bg_BG.UTF-8";
    LC_TELEPHONE = "bg_BG.UTF-8";
    LC_TIME = "bg_BG.UTF-8";
  };

  # System programs
  programs = {
    firefox.enable = true;

    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };

    steam = {
      enable = true;
      gamescopeSession.enable = true;
    };
    gamemode.enable = true;

    wireshark = {
      enable = true;
      package = pkgs.wireshark;
    };

    git = {
      enable = true;
      config = {
        user.name = "Daniel Stoinov";
        user.email = "daniel.stoinov@gmail.com";
        init.defaultBranch = "main";
      };
    };

    zsh = {
      enable = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
      ohMyZsh = {
        enable = true;
        theme = "robbyrussell";
        plugins = [
          "terraform"
          "sudo"
          "ansible"
          "git"
        ];
      };
      shellAliases = {
        vim = "nvim";
        ll = "ls -l";
        k = "kubectl";
        update = "sudo nixos-rebuild switch --flake /etc/nixos";
        update-flake = "sudo nix flake update --flake /etc/nixos && sudo nixos-rebuild switch --flake /etc/nixos";
      };
    };

    # Dynamic libraries for unpatched prebuilt binaries
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc.lib
        zlib
      ];
    };
  };

  # User account
  users.users.daniel = {
    isNormalUser = true;
    description = "Daniel Stoinov";
    extraGroups = [ "networkmanager" "wheel" "docker" "libvirtd" "wireshark" ];
    shell = pkgs.zsh;
    packages = with pkgs; [
      # DevOps / Cloud / Kubernetes
      terraform
      go-task
      kubectl
      kind
      vault
      crane
      ansible
      kubectx
      kubebuilder
      kyverno
      kubernetes-controller-tools

      # CLI & Shell utilities
      tldr
      bat
      bat-extras.batman
      ripgrep
      fd
      fzf
      jq
      lazygit
      yazi
      tmux
      zellij
      htop
      whois
      toybox
      gnused
      xclip
      wl-clipboard # Wayland clipboard for Hyprland
      asciinema
      espeak-ng
      man-pages
      man-pages-posix

      # Security / Networking / Systems / Debugging
      tcpdump
      openssl
      gnupg
      trace-cmd
      strace
      kernelshark
      perf-tools
      bcc
      bpftrace
      sysstat
      perf
      gdb
      gdb-dashboard
      delve
      gdlv
      rizin
      cutter

      # Development & Languages
      nodejs_24
      uv
      ruff
      gotools
      openresty
      sqlite
      mongosh
      helix
      hugo
      jetbrains.pycharm
      opencode
      godot
      logisim-evolution

      # AI / Local LLMs (Vulkan-accelerated on RTX 50-series from binary cache;
      # replace with `(llama-cpp.override { cudaSupport = true; })` if you want native CUDA)
      llama-cpp-vulkan

      # Apps
      obsidian
      mupdf
      brave
    ];
  };

  # Session & Environment variables (Wayland + always-on NVIDIA)
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    LIBVA_DRIVER_NAME = "nvidia";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    # Prevent NVIDIA's default 1 GB shader cache cap from causing game stutter
    __GL_SHADER_DISK_CACHE = "1";
    __GL_SHADER_DISK_CACHE_SKIP_CLEANUP = "1";
    # Uncomment if needed for Hyprland, but note it can cause crashes in Firefox:
    # GBM_BACKEND = "nvidia-drm";
  };

  environment.variables.EDITOR = "nvim";

  # System packages
  environment.systemPackages = with pkgs; [
    neovim
    gcc
    gnumake
    ghostty
    kitty
    vscode
    google-chrome
    curl
    go
    kubernetes-helm
    helmfile
    (python3.withPackages (ps: [ ps.tkinter ]))
    kns
    nushell
    k9s
    skaffold
    kubespy
    dive
    lazydocker
    waybar
    wofi
    nwg-look
    kanshi
    tree-sitter
    imagemagick
    stylua
  ];

  # Fonts
  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
    nerd-fonts.droid-sans-mono
    nerd-fonts.hurmit
  ];

  # OpenSSH (key-based auth by default for laptop security)
  services.openssh = {
    enable = true;
    ports = [ 22 ];
    settings = {
      PasswordAuthentication = false;
      AllowUsers = [ "daniel" ];
      UseDns = true;
      X11Forwarding = false;
      PermitRootLogin = "prohibit-password";
    };
  };

  # Do NOT change this on an existing installation
  system.stateVersion = "25.05";
}
