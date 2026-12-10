local M = {}

-- Disable remapping sS
M.init = function()
  -- Sneak only claims s/S if nothing maps to <Plug>Sneak_s/S when it loads,
  -- so this must run in `init` (before load), not `config` (after load).
  -- Pointing them at unused <Plug> keys keeps Vim's built-in s/S.
  -- vim.keymap.set({ "n", "x" }, "<Plug>(sneak-unused-s)", "<Plug>Sneak_s")
  -- vim.keymap.set({ "n", "x" }, "<Plug>(sneak-unused-S)", "<Plug>Sneak_S")
end

-- Remap fFtT
M.config = function()
  local map = vim.keymap.set
  map("n", "f", "<Plug>Sneak_f", { desc = "Sneak f" })
  map("n", "F", "<Plug>Sneak_F", { desc = "Sneak F" })
  map("n", "t", "<Plug>Sneak_t", { desc = "Sneak t" })
  map("n", "T", "<Plug>Sneak_T", { desc = "Sneak T" })
end

return M
