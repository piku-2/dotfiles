-- ============================================================================
-- Personal Hyprland keybinding overrides (Omarchy 4 / Quattro)
-- ============================================================================
-- Managed by: ~/dotfiles (GNU Stow package: hypr)
-- Omarchy default diff:
--   - SUPER + SPACE -> Switch input language (default was: Omarchy menu)
--   - SUPER + D     -> Omarchy menu          (default was: unbound)
--   - SUPER + I     -> Unbound               (default was: Switch input language)
-- Do NOT touch:
--   - Keep all other Omarchy default bindings intact (no Vim h/j/k/l remap).
--   - Keep CTRL + SPACE untouched (used as tmux primary prefix in ~/config/tmux).
--   - Do NOT alter other modifier combos (SUPER+SHIFT+SPACE, SUPER+CTRL+SPACE,
--     SUPER+ALT+SPACE, SUPER+SHIFT+I, SUPER+CTRL+I, etc.).
-- Validate after edits: `hyprctl reload && hyprctl configerrors`
-- ============================================================================

o.rebind("SUPER + SPACE", "Switch input language", "omarchy-input-method cycle")
o.bind("SUPER + D", "Omarchy menu", { menu = "root" })
hl.unbind("SUPER + I")

