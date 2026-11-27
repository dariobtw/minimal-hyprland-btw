-- nvim-treesitter main branch: parsers are installed explicitly and
-- highlighting is started per filetype. Requires tree-sitter CLI >= 0.26.1.
-- On Arch, `tree-sitter` is only the C library; the CLI is `tree-sitter-cli`.

-- Cargo-installed binaries are not always on Neovim's PATH.
local cargo_bin = vim.fn.expand("~/.cargo/bin")
if vim.fn.isdirectory(cargo_bin) == 1 and not vim.env.PATH:find(cargo_bin, 1, true) then
	vim.env.PATH = cargo_bin .. ":" .. vim.env.PATH
end

local parsers = {
	"bash",
	"c",
	"cpp",
	"css",
	"dockerfile",
	"go",
	"html",
	"java",
	"javascript",
	"json",
	"lua",
	"markdown",
	"markdown_inline",
	"nix",
	"php",
	"python",
	"ruby",
	"rust",
	"sql",
	"toml",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"yaml",
}

local filetypes = {
	"bash",
	"c",
	"cpp",
	"css",
	"dockerfile",
	"go",
	"html",
	"java",
	"javascript",
	"javascriptreact",
	"json",
	"lua",
	"markdown",
	"nix",
	"php",
	"python",
	"ruby",
	"rust",
	"sh",
	"sql",
	"toml",
	"tsx",
	"typescript",
	"typescriptreact",
	"vim",
	"yaml",
}

return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").setup({})

			if vim.fn.executable("tree-sitter") == 1 then
				require("nvim-treesitter").install(parsers)
			else
				vim.notify(
					"tree-sitter CLI not found; install it with: sudo pacman -S tree-sitter-cli",
					vim.log.levels.WARN
				)
			end

			vim.api.nvim_create_autocmd("FileType", {
				pattern = filetypes,
				callback = function()
					pcall(vim.treesitter.start)
				end,
			})
		end,
	},
}
