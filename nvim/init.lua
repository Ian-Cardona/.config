vim.g.mapleader = " "

-- --- options ---
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.smartindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = "yes"
vim.opt.wrap = false
vim.opt.termguicolors = true
vim.opt.undofile = true -- undo still works after closing a file
vim.opt.winborder = "rounded"

-- --- completion: pops up as you type; Ctrl+N/Ctrl+P to pick, Ctrl+Y to accept ---
vim.opt.autocomplete = true
vim.opt.complete = "o,.,w,b" -- language server first, then words from open files
vim.opt.completeopt = "menuone,noselect,popup,fuzzy"
vim.api.nvim_create_autocmd("FileType", { -- not in the search box
  pattern = "TelescopePrompt",
  callback = function()
    vim.opt_local.autocomplete = false
  end,
})

-- --- plugins (built-in manager; update with :lua vim.pack.update()) ---
vim.pack.add({
  { src = "https://github.com/ellisonleao/gruvbox.nvim" },
  { src = "https://github.com/nvim-lua/plenary.nvim" }, -- needed by telescope
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },
  { src = "https://github.com/stevearc/oil.nvim" },
}, { confirm = false })

-- same colours as Ghostty's "Gruvbox Dark Hard"
require("gruvbox").setup({ contrast = "hard" })
vim.o.background = "dark"
vim.cmd.colorscheme("gruvbox")

require("oil").setup({ view_options = { show_hidden = true } })

-- --- keys (leader is Space) ---
local telescope = require("telescope.builtin")
vim.keymap.set("n", "<leader>p", telescope.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>/", telescope.live_grep, { desc = "Search text in project" })
vim.keymap.set("n", "<leader>b", telescope.buffers, { desc = "Open files" })
vim.keymap.set("n", "<leader>h", telescope.help_tags, { desc = "Search help" })
vim.keymap.set("n", "<leader>e", "<cmd>Oil<cr>", { desc = "Browse folder" })

-- --- language servers ---
if vim.fn.executable("gopls") == 1 then
  vim.lsp.enable("gopls")
end

vim.diagnostic.config({ virtual_text = true, severity_sort = true })

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    if client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = false })
    end

    local function map(lhs, rhs)
      vim.keymap.set("n", lhs, rhs, { buffer = args.buf, nowait = true })
    end
    map("gd", vim.lsp.buf.definition)
    map("gD", vim.lsp.buf.declaration)
    map("gr", vim.lsp.buf.references)
    map("gi", vim.lsp.buf.implementation)
    map("<leader>rn", vim.lsp.buf.rename)
    map("<leader>ca", vim.lsp.buf.code_action)
    map("<leader>f", function() vim.lsp.buf.format() end)
  end,
})

-- Go: tidy imports and format on save
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function(args)
    local client = vim.lsp.get_clients({ bufnr = args.buf, name = "gopls" })[1]
    if not client then
      return
    end
    local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
    params.context = { only = { "source.organizeImports" }, diagnostics = {} }
    local result = client:request_sync("textDocument/codeAction", params, 1000, args.buf)
    for _, action in pairs(result and result.result or {}) do
      if action.edit then
        vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
      end
    end
    vim.lsp.buf.format({ async = false })
  end,
})
