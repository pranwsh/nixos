{ ... }: {
  # Monitor hotplug handling. hyprpaper already declares a wallpaper for both
  # outputs (see hyprpaper.nix), so it applies the right one itself on hotplug
  # -- no `hyprctl hyprpaper wallpaper` re-apply needed here.
  wayland.windowManager.hyprland.extraConfig = ''
    local last_docked = nil

    local function applyMonitors()
      local docked = false
      for _, m in ipairs(hl.get_monitors() or {}) do
        if m.name == "HDMI-A-1" then docked = true end
      end

      -- Our own hl.monitor() calls emit monitor.layout_changed, so bail unless
      -- the dock state actually changed (otherwise this re-applies forever).
      if docked == last_docked then return end
      last_docked = docked

      if docked then
        hl.monitor({ output = "HDMI-A-1", mode = "2560x1080@74.99", position = "auto", scale = 1, disabled = false })
        hl.monitor({ output = "eDP-1", disabled = true })
      else
        hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1, disabled = false })
        hl.monitor({ output = "HDMI-A-1", disabled = true })
      end
    end

    hl.timer(applyMonitors, { timeout = 1000, type = "oneshot" })

    hl.on("monitor.layout_changed", function()
      hl.timer(applyMonitors, { timeout = 300, type = "oneshot" })
    end)
  '';
}
