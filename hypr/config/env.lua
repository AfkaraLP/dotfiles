hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("XCURSOR_SIZE", "12")
hl.env("HYPRCURSOR_SIZE", "12")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("NVD_BACKEND", "direct")
-- Use the local WezTerm config wrapper (adds max_fps = 30 on top of the
-- Home Manager-generated, read-only config).
hl.env("WEZTERM_CONFIG_FILE", "/home/afkara/.config/wezterm/local.lua")
