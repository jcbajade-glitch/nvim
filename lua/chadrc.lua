-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "kanagawa-dragon",
  theme_toggle = "kanagawa-dragon",
  -- transparency = true,

  integrations = {
    "render-markdown", -- Tells NvChad to build highlight bytecode for this plugin
  },

	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

M.term = {
  float = {
    relative = "editor",
    row = 0.05,
    col = 0.05,
    width = 0.9,  -- Increase to 0.9 (90% width)
    height = 0.85, -- Increase to 0.85 (85% height)
    border = "single",
  },
}

-- M.nvdash = { load_on_startup = true }
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
-- }

return M
