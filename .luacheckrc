-- Neovim runs LuaJIT; `vim` and plugin-injected globals are not in any std set.
std = "luajit"

-- `vim` is mutated by lua/settings.lua (vim.opt.*), so it is a writable global.
globals = { "vim" }

-- Injected by plugins at runtime.
read_globals = { "Snacks" }

-- This is a config repo: long lines are mostly commented-out upstream option
-- docs, so line length carries no correctness signal.
max_line_length = false
