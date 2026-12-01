# Hardware & platform tuning for Lenovo LOQ 15IRX10
# (Intel 13th/14th Gen HX + NVIDIA GeForce RTX 50-series Blackwell)
{ config, pkgs, ... }:

{
  # Bootloader & Kernel
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    kernelPackages = pkgs.linuxPackages_latest;
    kernelModules = [ "kvm-intel" "ntsync" ];
    extraModprobeConfig = "options kvm_intel nested=1";
    kernelParams = [
      "btusb.enable_autosuspend=n"
      "nvidia-drm.fbdev=1"
    ];
  };

  # Graphics & Hardware Video Acceleration
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # Required for Steam / Proton / 32-bit apps
    extraPackages = with pkgs; [
      intel-media-driver # VA-API (iHD) for Intel 13th/14th Gen iGPU
      vpl-gpu-rt         # Intel oneVPL / Quick Sync
      nvidia-vaapi-driver
    ];
  };

  # Always-on NVIDIA (PRIME Sync) for RTX 50-series (Blackwell)
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;

    # Mandatory for RTX 50-series (Blackwell)
    open = true;

    nvidiaSettings = true;

    # Enables nvidia-powerd so the RTX GPU can boost to its full 100-115W TGP
    dynamicBoost.enable = true;

    # Track the newest stable/New Feature Branch driver (`max(production, new_feature)`).
    # Switch to `.bleeding_edge` only if you want NVIDIA's pre-release beta branch.
    package = config.boot.kernelPackages.nvidiaPackages.latest;

    powerManagement = {
      # Preserves VRAM across suspend/resume (fixes S0ix wake issues)
      enable = true;
      # Must remain false when using PRIME sync mode
      finegrained = false;
    };

    # For Hybrid/Dynamic BIOS mode.
    # TIP for maximum FPS & lowest latency on Wayland (Hyprland/GNOME):
    # Enable "dGPU Only" (Hardware MUX switch) in the LOQ BIOS (F2) and comment out
    # this entire `prime = { ... };` block so the RTX 5060 drives the panel directly.
    prime = {
      sync.enable = true;
      # Verify on the machine with: nix-shell -p pciutils --run "lspci -d ::03xx"
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };

  # GPU passthrough for Docker containers (--device=nvidia.com/gpu=all)
  hardware.nvidia-container-toolkit.enable = true;

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        FastConnectable = "true";
        JustWorksRepairing = "always";
      };
    };
  };

  # Intel HX thermal management, Lenovo Fn+Q platform profiles, firmware & SSD maintenance
  services.thermald.enable = true;
  services.power-profiles-daemon.enable = true;
  services.fwupd.enable = true;
  services.fstrim.enable = true;

  # Compressed in-RAM swap (prevents OOM freezes with zero disk swap configured)
  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };

  # Optional: Uncomment to cap battery charge at ~80% (Lenovo Conservation Mode)
  # systemd.tmpfiles.rules = [
  #   "w /sys/bus/platform/drivers/ideapad_acpi/VPC2004:00/conservation_mode - - - - 1"
  # ];
}
