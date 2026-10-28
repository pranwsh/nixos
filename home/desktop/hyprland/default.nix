{ ... }: {
  imports = [
    ./settings.nix
    ./windows.nix
    ./monitors.nix
    ./hyprpaper.nix
    ./hyprshot.nix
    ./wl-clipboard.nix
    ./binds/default.nix
    ./groups.nix
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";

    # Drop the upstream "stop"/"start" pair: the stop tears down the whole
    # hyprland-session target (restarting hyprpaper) on every login. A plain
    # start is a no-op when the target is already up, so this only ever
    # brings it up once.
    systemd.extraCommands = [ "systemctl --user start hyprland-session.target" ];
  };
}
