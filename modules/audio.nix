# Sound via PipeWire (also handles PulseAudio apps).
{
  services.pipewire = {
    enable = true;
    pulse.enable = true;

    # Anmelden über den Login-Bildschirm manchmal ab, und sie tauchen nicht als Ausgang auf.
    wireplumber.extraConfig."10-bluetooth" = {
      "wireplumber.profiles".main."monitor.bluez.seat-monitoring" = "disabled";
    };
  };

  # Erlaubt dem Ton-Dienst hohe Priorität, damit nichts knackt oder aussetzt
  security.rtkit.enable = true;
}
