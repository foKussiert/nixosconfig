# Sound via PipeWire (also handles PulseAudio apps).
{
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # Erlaubt dem Ton-Dienst hohe Priorität, damit nichts knackt oder aussetzt
  security.rtkit.enable = true;
}
