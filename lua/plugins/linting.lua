return {
	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			local lint = require("lint")

			-- Custom GDScript formatter linter
			lint.linters.gdscript_formatter = {
				cmd = "gdscript-formatter",
				args = { "lint" },
				stdin = false,
				append_fname = true,
				stream = "stdout",
				ignore_exitcode = true,
				parser = function(output)
					local diagnostics = {}

					for line in output:gmatch("[^\r\n]+") do
						local lnum, rule, severity, message = line:match("^.*:(%d+):([^:]+):(%w+):%s*(.*)$")

						if lnum then
							local severity_map = {
								error = vim.diagnostic.severity.ERROR,
								warning = vim.diagnostic.severity.WARN,
								information = vim.diagnostic.severity.INFO,
								hint = vim.diagnostic.severity.HINT,
							}

							table.insert(diagnostics, {
								lnum = tonumber(lnum) - 1,
								col = 0,
								severity = severity_map[severity:lower()] or vim.diagnostic.severity.WARN,
								source = "gdscript-formatter",
								code = rule,
								message = message,
							})
						end
					end

					return diagnostics
				end,
			}

			lint.linters_by_ft = {
				gdscript = { "gdscript_formatter" },
			}

			-- Lint after saving
			vim.api.nvim_create_autocmd("BufWritePost", {
				group = vim.api.nvim_create_augroup("GDScriptLint", { clear = true }),
				pattern = "*.gd",
				callback = function()
					lint.try_lint("gdscript_formatter")
				end,
			})

			-- Manually trigger linting
			vim.keymap.set("n", "<leader>l", function()
				lint.try_lint()
			end, { desc = "[L]int current buffer" })
		end,
	},
}
