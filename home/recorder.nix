{ pkgs, ... }:
{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "screenrec";
      runtimeInputs = with pkgs; [
        wf-recorder
        slurp
        jq
        niri
        pulseaudio
        libnotify
        systemd
      ];
      text = ''
        # Running the same command again stops the recording
        if systemctl --user --quiet is-active screenrec.service; then
          systemctl --user stop screenrec.service
          notify-send "Recording saved" "$HOME/Videos/Recordings"
          exit 0
        fi

        case "''${1:-screen}" in
          screen) target=(-o "$(niri msg --json focused-output | jq -r .name)") ;;
          region) target=(-g "$(slurp)") ;;
          *) echo "usage: screenrec [screen|region]" >&2; exit 1 ;;
        esac

        dir="$HOME/Videos/Recordings"
        mkdir -p "$dir"

        # Records desktop audio, not the microphone.
        # H.264 needs even dimensions, hence the scale filter.
        systemd-run --user --collect --unit=screenrec --property=KillSignal=SIGINT \
          wf-recorder "''${target[@]}" \
          --audio="$(pactl get-default-sink).monitor" \
          -x yuv420p -F "scale=trunc(iw/2)*2:trunc(ih/2)*2" \
          -f "$dir/$(date +%Y%m%d-%H%M%S).mp4"

        notify-send -t 1500 "Recording started"
      '';
    })
  ];
}
