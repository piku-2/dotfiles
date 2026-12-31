-- ============================================================================
-- Personal Hyprland keybinding overrides (Omarchy 4 / Quattro)
-- ============================================================================
-- Managed by: ~/dotfiles (GNU Stow package: hypr)
-- Omarchy default diff:
--   - Swaps ONLY SUPER + SPACE and SUPER + I:
--       SUPER + SPACE -> Switch input language (default was: Omarchy menu)
--       SUPER + I     -> Omarchy menu          (default was: Switch input language)
-- Do NOT touch:
--   - Keep all other Omarchy default bindings intact (no Vim h/j/k/l remap).
--   - Do NOT alter other modifier combos (SUPER+SHIFT+SPACE, SUPER+CTRL+SPACE,
--     SUPER+ALT+SPACE, SUPER+SHIFT+I, SUPER+CTRL+I, etc.).
-- Validate after edits: `hyprctl reload && hyprctl configerrors`
-- ============================================================================

o.rebind("SUPER + SPACE", "Switch input language", "omarchy-input-method cycle")
o.rebind("SUPER + I", "Omarchy menu", { menu = "root" })

