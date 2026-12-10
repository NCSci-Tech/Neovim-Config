-- Leader Key
vim.g.mapleader = " "

-- Basic Settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true

-- Tab Stuff
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4

-- Indentation
vim.opt.autoindent = true
vim.opt.smartindent = false
vim.opt.cindent = true

-- Diagnostics Module
require("config.diagnostics").setup()

-- Load Lazy
require("config.lazy")

-- Helper function for setting highlight groups
local hl = function(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Background & Default Text
hl("Normal", { bg = "#000000", fg = "#e0e0e0" })

-- 1. Variables & Parameters (C, Python, Bash, Lua)
hl("@variable", { fg = "#9cdcfe" })
hl("@variable.parameter", { fg = "#f8c555" })
hl("@variable.member", { fg = "#9cdcfe" })
hl("@lsp.type.variable", { fg = "#9cdcfe" })
hl("@lsp.type.parameter", { fg = "#f8c555" })

-- 2. Keywords & Control Flow
hl("Keyword", { fg = "#c586c0" })
hl("@keyword", { fg = "#c586c0" })
hl("@keyword.return", { fg = "#c586c0", bold = true })

-- 3. Macros & Constants
hl("Macro", { fg = "#4fc1ff" })
hl("@function.macro", { fg = "#4fc1ff" })
hl("@constant", { fg = "#4fc1ff" })
hl("@constant.macro", { fg = "#4fc1ff" })
hl("@constant.builtin", { fg = "#569cd6" })
hl("@boolean", { fg = "#569cd6", bold = true })
hl("@lsp.type.macro", { fg = "#4fc1ff" })

-- 4. Functions, Methods & Types
hl("@function", { fg = "#dcdcaa" })
hl("@function.call", { fg = "#dcdcaa" })
hl("@lsp.type.method", { fg = "#dcdcaa" })
hl("@type.builtin", { fg = "#4ec9b0" })
hl("@module", { fg = "#4ec9b0" })
hl("@lsp.type.class", { fg = "#4ec9b0" })

-- 5. Strings, Numbers & Escape Characters
hl("@string", { fg = "#ce9178" })
hl("@string.escape", { fg = "#d7ba7d" })
hl("@number", { fg = "#b5cea8" })
hl("@number.float", { fg = "#b5cea8" })

-- 6. Operators & Punctuation
hl("@operator", { fg = "#d4d4d4" })
hl("@punctuation.bracket", { fg = "#ffd700" })
hl("@punctuation.delimiter", { fg = "#808080" })

-- 7. Assembly & Shell Built-ins
hl("@variable.builtin", { fg = "#ff7b72" })
hl("@function.builtin", { fg = "#79c0ff" })
hl("@label", { fg = "#ffa657", bold = true })
