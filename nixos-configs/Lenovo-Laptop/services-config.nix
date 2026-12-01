{ ... }:

{
  # Enable the X11 windowing system (also provides XKB config for Wayland/X11)
  services.xserver = {
    enable = true;
    xkb = {
      layout = "us,bg";
      variant = "";
      options = "grp:win_space_toggle";
    };
  };

  # GNOME & GDM (modern non-xserver namespaces)
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Printing (CUPS)
  services.printing.enable = true;

  # Audio via PipeWire (Realtek ALC3287)
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}
