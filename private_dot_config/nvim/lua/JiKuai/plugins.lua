vim.api.nvim_create_autocmd('PackChanged', {
    group = vim.api.nvim_create_augroup('JiKuaiPackHooks', { clear = true }),
    callback = function(ev)
        local name, kind, path = ev.data.spec.name, ev.data.kind, ev.data.path
        if kind ~= 'install' and kind ~= 'update' then
            return
        end

        local function run(cmd, cwd)
            local ok, res = pcall(function() return vim.system(cmd, { cwd = cwd }):wait() end)
            if not ok or res.code ~= 0 then
                vim.notify(('%s: `%s` failed'):format(name, table.concat(cmd, ' ')), vim.log.levels.ERROR)
            end
        end

        if name == 'telescope-fzf-native.nvim' then
            run({ 'make' }, path)
        elseif name == 'markdown-preview.nvim' then
            run({ 'npm', 'install' }, path .. '/app')
        elseif name == 'nvim-treesitter' and kind == 'update' then
            if not ev.data.active then
                vim.cmd.packadd('nvim-treesitter')
            end
            pcall(vim.cmd, 'TSUpdate')
        end
    end,
})

local function gh(repo)
    return 'https://github.com/' .. repo
end

local plugins = {
    -- LSP, linters
    gh('mason-org/mason.nvim'),
    gh('mason-org/mason-lspconfig.nvim'),
    gh('neovim/nvim-lspconfig'),
    gh('mfussenegger/nvim-lint'),
    gh('rshkarin/mason-nvim-lint'),
    gh('p00f/clangd_extensions.nvim'),

    -- Telescope
    gh('nvim-lua/plenary.nvim'),
    gh('nvim-telescope/telescope.nvim'),
    gh('nvim-telescope/telescope-fzf-native.nvim'),

    -- UI
    { src = gh('catppuccin/nvim'), name = 'catppuccin' },
    gh('nvim-tree/nvim-web-devicons'),
    gh('nvim-tree/nvim-tree.lua'),
    gh('nvim-lualine/lualine.nvim'),
    gh('lewis6991/gitsigns.nvim'),
    gh('romgrk/barbar.nvim'),
    gh('lukas-reineke/indent-blankline.nvim'),

    -- Editing
    gh('nvim-treesitter/nvim-treesitter'),
    gh('mbbill/undotree'),
    gh('stevearc/aerial.nvim'),
    { src = gh('kylechui/nvim-surround'), version = vim.version.range("4.x") },

    -- Markdown, LaTeX
    gh('jghauser/follow-md-links.nvim'),
    gh('iamcco/markdown-preview.nvim'),
    gh('lervag/vimtex'),
}

if vim.fn.has('linux') == 1 then
    table.insert(plugins, gh('h-hg/fcitx.nvim'))
end

vim.pack.add(plugins)

-- Other plugin configs live in after/plugin/. Mason is set up here because
-- both lint.lua and lsp.lua depend on it.
require('mason').setup({
    ui = {
        icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗"
        }
    }
})
require('nvim-surround').setup({})
require('lualine').setup()
require('ibl').setup()
