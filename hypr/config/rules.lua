hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})
hl.window_rule({
	name = "wezterm_starting_width",
	match = { class = "wezterm" },
	scrolling_width = 1.0,
})

require("config/fl-studio")

hl.layer_rule({ match = { namespace = "waybar" }, blur = true, ignore_alpha = 0.5 })
hl.layer_rule({ match = { namespace = "launcher" }, blur = true, ignore_alpha = 0.5 })

hl.permission(
	"/nix/store/[a-z0-9]{32}-xdg-desktop-portal-hyprland-[0-9.]*/libexec/.xdg-desktop-portal-hyprland-wrapped",
	"screencopy",
	"allow"
)

-- Minecraft (Lunar 1.8.9 / LWJGL2 under XWayland) can't lock the pointer itself;
-- fast flicks right escaped onto the second monitor. Confine it in the window.
hl.window_rule({
	name = "minecraft-confine-pointer",
	match = { class = "^(Lunar Client.*|Minecraft.*)$" },
	confine_pointer = true,
})
