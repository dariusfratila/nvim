local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- smart toggle tree <-> buffer
local smart_toggle_tree = function()
  local ok, view = pcall(require, "nvim-tree.view")
  if not ok then return end

  if view.is_visible() and vim.api.nvim_get_current_win() == view.get_winnr() then
    vim.cmd("wincmd p")
  else
    vim.cmd("NvimTreeFocus")
  end
end

-- nvim-tree mappings
keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file tree" })
keymap.set("n", "<leader>m", "<cmd>NvimTreeFocus<CR>", { desc = "Focus file tree" })
keymap.set("n", "<leader>b", smart_toggle_tree, { desc = "Tree <-> buffer" })

-- window navigation
keymap.set("n", "<C-h>", "<C-w>h", opts)
keymap.set("n", "<C-j>", "<C-w>j", opts)
keymap.set("n", "<C-k>", "<C-w>k", opts)
keymap.set("n", "<C-l>", "<C-w>l", opts)

keymap.set("n", "<leader>sv", "<cmd>vsplit<CR>", { desc = "Vertical split" })
keymap.set("n", "<leader>sh", "<cmd>split<CR>", { desc = "Horizontal split" })
keymap.set("n", "<leader>sm", "<cmd>MaximizerToggle<CR>", { desc = "Toggle maximize split" })

keymap.set('n', '<leader>tn', '<cmd>tabnext<CR>', { desc = 'Next tab' })
keymap.set('n', '<leader>tp', '<cmd>tabprevious<CR>', { desc = 'Prev tab' })

vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { noremap = true, silent = true })
vim.keymap.set('n', '<leader>tt', '<cmd>tabnew | terminal<CR>', { desc = 'Terminal (tab)' })
