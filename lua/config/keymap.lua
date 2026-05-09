function Map(mode, lhs, rhs, opts)
	local options = { noremap = true, silent = true }
	if opts then
		options = vim.tbl_extend("force", options, opts)
	end
	vim.keymap.set(mode, lhs, rhs, options)
end

-- LSP
Map("n", "gd", ":lua vim.lsp.buf.definition()<CR>", { desc = "Go to definition" })
Map("n", "gi", ":lua vim.lsp.buf.implementation()<CR>", { desc = "Go to implementation" })
Map("n", "K", ":lua vim.lsp.buf.hover()<CR>", { desc = "Show hover information" })
Map("n", "gn", ":lua vim.lsp.buf.rename()<CR>", { desc = "Rename symbol" })

-- Fuzzy find
Map("n", "<leader>ff", "<cmd> Telescope find_files <CR>", { desc = "Telescope find files" })
Map(
	"n",
	"<leader>fa",
	"<cmd> Telescope find_files follow=true no_ignore=true hidden=true <CR>",
	{ desc = "Telescope find all files" }
)
Map("n", "<leader>fg", "<cmd> Telescope live_grep <CR>", { desc = "Telescope live grep" })
Map("n", "<leader>fb", "<cmd> Telescope buffers <CR>", { desc = "Telescope buffers" })
Map("n", "<leader><leader>", "<cmd> Telescope buffers <CR>", { desc = "Telescope buffers" })
Map("n", "<leader>fh", "<cmd> Telescope help_tags <CR>", { desc = "Telescope help tags" })
Map("n", "<leader>fc", "<cmd> Telescope commands <CR>", { desc = "Telescope run commands" })
Map("n", "<leader>fm", "<cmd> Telescope man_pages <CR>", { desc = "Telescope man pages" })
Map("n", "<leader>fr", "<cmd> Telescope lsp_references <CR>", { desc = "Telescope (lsp) find all references" })

-- Indentation
Map("v", "<", "<gv", { desc = "Add indent" })
Map("v", ">", ">gv", { desc = "Remove indent" })

-- AI autocomplete
local minuet_action = require("minuet.virtualtext").action
Map("i", "<A-y>", minuet_action.accept, { desc = "Minuet: Accept whole completion" })
Map("i", "<A-l>", minuet_action.accept_line, { desc = "Minuet: Accept line" })
Map("i", "<A-j>", minuet_action.accept_n_lines, { desc = "Minuet: Accept N lines" })
Map("i", "<A-]>", minuet_action.next, { desc = "Minuet: Next completion" })
Map("i", "<A-[>", minuet_action.prev, { desc = "Minuet: Prev completion" })
Map("i", "<A-e>", minuet_action.dismiss, { desc = "Minuet: Dismiss completion" })

-- Movement between windows
Map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
Map("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
Map("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
Map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
-- terminal
Map("t", "<C-h>", "<cmd>wincmd h<CR>", { desc = "Move to left window" })
Map("t", "<C-j>", "<cmd>wincmd j<CR>", { desc = "Move to bottom window" })
Map("t", "<C-k>", "<cmd>wincmd k<CR>", { desc = "Move to top window" })
Map("t", "<C-l>", "<cmd>wincmd l<CR>", { desc = "Move to right window" })

-- Resize windows
Map("n", "<C-Up>", ":resize -2<CR>")
Map("n", "<C-Down>", ":resize +2<CR>")
Map("n", "<C-Left>", ":vertical resize -2<CR>")
Map("n", "<C-Right>", ":vertical resize +2<CR>")
-- terminal
Map("t", "<C-Up>", "<cmd>resize -2<CR>")
Map("t", "<C-Down>", "<cmd>resize +2<CR>")
Map("t", "<C-Left>", "<cmd>vertical resize -2<CR>")
Map("t", "<C-Right>", "<cmd>vertical resize +2<CR>")
