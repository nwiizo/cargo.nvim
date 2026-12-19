local M = {}

function M.check()
	local cargo = require("cargo")
	local health = vim.health
	local start = health.start or health.report_start
	local ok = health.ok or health.report_ok
	local err = health.error or health.report_error
	start("cargo.nvim " .. cargo.version)
	local path = cargo.library_path()
	if vim.fn.filereadable(path) == 1 then
		ok("Found native module at " .. path)
	else
		err("Missing native module at " .. path, { "Run cargo build --locked --release in the plugin directory." })
	end
	if vim.fn.executable("cargo") == 1 then
		ok("Cargo executable at " .. vim.fn.exepath("cargo"))
	else
		err("Cargo is missing from Neovim's PATH")
	end
end

return M
