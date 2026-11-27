-- Mason installs language servers; mason-lspconfig enables them with
-- Neovim's built-in vim.lsp. Neovim 0.11+ provides default LSP keymaps
-- (gd, K, gra, grn, grr, ...), so no extra mappings are needed here.

-- Each server may need an external toolchain to install/run. Mason packages
-- are grouped here so Neovim only auto-installs what this machine can handle.
-- Install the missing packages from the "Arch packages" section in the final
-- message, then restart Neovim to pick up the rest automatically.
local servers = {
	-- Self-contained Mason downloads (no extra Arch package required).
	lua_ls = {},
	phpactor = {},
	jdtls = { "java" },

	-- Need Node.js. Check the *executables*: Arch's package is `nodejs`,
	-- but the binaries are `node` and `npm`.
	bashls = { "node", "npm" },
	cssls = { "node", "npm" },
	dockerls = { "node", "npm" },
	html = { "node", "npm" },
	jsonls = { "node", "npm" },
	pyright = { "node", "npm" },
	sqlls = { "node", "npm" },
	ts_ls = { "node", "npm" },
	vimls = { "node", "npm" },
	yamlls = { "node", "npm" },

	-- Need language runtimes/toolchains. Check binaries, not package names:
	-- Arch's `rust` package provides `cargo`/`rustc`, not a `rust` executable.
	clangd = { "unzip", "clang" },
	gopls = { "go" },
	ruby_lsp = { "gem" },
	rust_analyzer = { "cargo" },
}

local function missing_for(binaries)
	local missing = {}
	for _, binary in ipairs(binaries) do
		if vim.fn.executable(binary) ~= 1 then
			table.insert(missing, binary)
		end
	end
	return missing
end

local ensure_installed = {}
local skipped = {}

for server, binaries in pairs(servers) do
	local missing = missing_for(binaries)
	if #missing == 0 then
		table.insert(ensure_installed, server)
	else
		table.insert(skipped, server .. " (" .. table.concat(missing, ", ") .. ")")
	end
end

table.sort(ensure_installed)
table.sort(skipped)

return {
	{ "neovim/nvim-lspconfig" },
	{
		"mason-org/mason.nvim",
		opts = {},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		opts = {
			ensure_installed = ensure_installed,
			automatic_enable = true,
		},
		init = function()
			if #skipped > 0 then
				vim.notify(
					"Skipping LSP auto-install: " .. table.concat(skipped, "; "),
					vim.log.levels.INFO,
					{ title = "Mason" }
				)
			end
		end,
	},
}
