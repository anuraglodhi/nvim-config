return {
	{ -- Autocomplete
		"milanglacier/minuet-ai.nvim",
		config = function()
			require("minuet").setup({
				provider = "openai_fim_compatible",
				provider_options = {
					openai_fim_compatible = {
						api_key = "DEEPSEEK_API_KEY",
						name = "deepseek",
						model = "deepseek-v4-flash",
						end_point = "https://api.deepseek.com/beta/completions",
						optional = {
							max_tokens = 256,
							top_p = 0.9,
						},
						stream = true,
					},
				},
				virtualtext = {
					auto_trigger_ft = { "c", "cpp", "go" },
				},
			})
		end,
	},
}
