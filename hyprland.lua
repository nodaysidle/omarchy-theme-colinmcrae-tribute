-- Colin McRae Tribute — Hyprland Configuration (Lua)
-- Tribute to Colin McRae MBE & Nicky Grist — 1997 Subaru Impreza WRC97 (P2 WRC)
--
-- Features:
--   - "Night Special Stage" laser sweep: stealth carbon base with focused 555 Yellow + Gold + STi Red beam
--   - Frosted motorsport glass with illuminated specular inner glow
--   - Superellipse continuous curvature window corners (power 4.5, rounding 18)
--   - Single sweep on focus change (no idle redraws on the iGPU)

-- ── "Night Special Stage" Laser Sweep Gradient ──
-- 75% stealth carbon, 25% concentrated high-intensity rally light beam
local active_border_color = {
  colors = {
    "rgba(070B14F5)", -- Deep Stealth Cockpit Carbon
    "rgba(0B162EF5)", -- Subtle SWRT Midnight Blue transition
    "rgba(1359D5EE)", -- SWRT Sonic Blue halo
    "rgba(D4AF37FF)", -- Speedline Magnesium Gold
    "rgba(FFF200FF)", -- 555 Pure Neon Laser Tip
    "rgba(FF0055FF)", -- STi Cherry Red trailing spark
    "rgba(0B162EF5)", -- Subtle SWRT Midnight Blue transition
    "rgba(070B14F5)", -- Deep Stealth Cockpit Carbon
  },
  angle = 45,
}

local inactive_border_color = {
  colors = {
    "rgba(070B1499)", -- Stealth Carbon
    "rgba(141D3066)", -- Muted SWRT Navy
    "rgba(070B1499)", -- Stealth Carbon
  },
  angle = 45,
}

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
    gaps_in = 6,
    gaps_out = 14,
    border_size = 4,
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
      border_locked_active = active_border_color,
      border_locked_inactive = inactive_border_color,
    },

    groupbar = {
      col = {
        active = "rgba(1359D566)", -- Sonic Blue translucent tab
        inactive = "rgba(0B101D80)", -- Dark cockpit acrylic
      },
      text_color = "rgb(FFF200)", -- 555 Neon Yellow active tab title
      text_color_inactive = "rgba(F2F5F899)",
      blur = false,
      gradient_rounding = 10,
    },
  },

  decoration = {
    rounding = 18,
    rounding_power = 4.5, -- Superellipse smooth curvature

    active_opacity = 1.0,
    inactive_opacity = 1.0,

    -- Dimming re-renders every unfocused surface; the carbon inactive border
    -- already separates windows.
    dim_inactive = false,
    dim_special = 0.35,

    blur = {
      enabled = false,
    },

    -- ── Specular Inner Rim Light ──
    glow = {
      enabled = false,
    },

    shadow = {
      enabled = false,
    },
  },
})

-- ── Motion Curves ──
hl.curve("glassSettle", { type = "bezier", points = { { 0.16, 1.0 }, { 0.3, 1.0 } } })
hl.curve("glassDismiss", { type = "bezier", points = { { 0.42, 0.0 }, { 1.0, 1.0 } } })

-- ── Laser Sweep: one pass per focus change ──
-- A "loop" style redraws every frame forever (120 fps on the Odyssey G5) and
-- keeps the Arc iGPU awake; "once" sweeps when a window takes focus, then idles.
hl.animation({
  leaf = "borderangle",
  enabled = true,
  speed = 14,
  bezier = "glassSettle",
  style = "once",
})

hl.animation({ leaf = "layersIn", enabled = true, speed = 3.5, bezier = "glassSettle", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 2, bezier = "glassDismiss", style = "fade" })

-- ── Window Translucency Rules (Solid Opaque) ──
o.window({ tag = "terminal" }, { tag = "-default-opacity", opacity = "1.0 1.0" })
o.window({ tag = "default-opacity" }, { opacity = "1.0 1.0" })
o.window({ tag = "chromium-based-browser" }, { opacity = "1.0 1.0" })
o.window({ tag = "firefox-based-browser" }, { opacity = "1.0 1.0" })

-- ── Layer Surface Blurs ──
hl.layer_rule({ match = { namespace = "^(omarchy-notifications|omarchy-osd|omarchy-reminders)$" }, blur = false })
