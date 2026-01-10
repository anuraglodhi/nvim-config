return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		opts_extend = { "ensure_installed" },
		opts = {
			auto_install = true,
			highlight = { enable = true },
			indent = { enable = true },
			folds = { enable = true },
			context = { enable = true },
		},
		config = function(_, opts)
			local TS = require("nvim-treesitter")
			TS.install {
				"bash",
				"c",
				"cpp",
				"diff",
				"go",
				"gomod",
				"gosum",
				"html",
				"javascript",
				"json",
				"jsx",
				"lua",
				"luadoc",
				"make",
				"markdown",
				"markdown_inline",
				"toml",
				"tsx",
				"typescript",
				"vim",
				"vimdoc",
				"yaml",
				"zig",
			}


			vim.api.nvim_create_autocmd("FileType", {
				pattern = "*",
				callback = function(args)
					-- Highlighting --
					local ft = vim.bo[args.buf].filetype
					local lang = vim.treesitter.language.get_lang(ft) or ft

					if vim.treesitter.language.add(lang) then
						vim.treesitter.start(args.buf, lang)
					end

					-- Indentation -- 
					vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end,
			})
		end,
	},
}

