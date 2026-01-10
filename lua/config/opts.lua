-- UI & Visuals
vim.opt.number = true             -- Show line numbers
vim.opt.cursorline = true         -- Highlight the line the cursor is on
vim.opt.signcolumn = "yes"        -- Always show the signcolumn (prevents text shift)
vim.opt.termguicolors = true      -- Enable 24-bit RGB colors

-- Tabs & Indentation
vim.opt.tabstop = 4               -- Number of spaces that a <Tab> counts for
vim.opt.shiftwidth = 4            -- Number of spaces to use for autoindent
vim.opt.expandtab = false         -- Use spaces instead of tabs
vim.opt.smartindent = true        -- Insert indents automatically

-- Search settings
vim.opt.ignorecase = true         -- Ignore case in search patterns
vim.opt.smartcase = true          -- ...unless the pattern contains uppercase
vim.opt.hlsearch = true           -- Highlight search matches
vim.opt.incsearch = true          -- Show matches while typing

-- System Integration
vim.opt.mouse = "a"               -- Enable mouse support in all modes

-- User Experience
vim.opt.scrolloff = 8             -- Keep 8 lines above/below cursor
vim.opt.sidescrolloff = 8         -- Keep 8 columns to the left/right
vim.opt.updatetime = 250          -- Decrease update time (for git signs/plugins)
vim.opt.undofile = true           -- Persistent undo (keeps undo history on restart)
vim.opt.wrap = false              -- Disable line wrapping

