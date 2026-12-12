-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function ()
  hl.exec_cmd("noctalia")
  hl.exec_cmd("playerctl daemon")
  hl.exec_cmd("wl-clip-persist --clipboard regular")
  hl.exec_cmd("hyprctl setcursor 'Bibata-Modern-Classic' 24")
  hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Classic'")
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE")
end)
