local map = vim.keymap.set

map("i", "<D-v>", "<C-r>+", { desc = "Paste from clipboard" })
map("v", "<D-c>", '"+y', { desc = "Copy to clipboard" })
map("v", "<D-x>", '"+d', { desc = "Cut to clipboard" })
map("n", "<D-a>", "ggVG", { desc = "Select all" })
map("v", "<D-a>", "<Esc>ggVG", { desc = "Select all" })
map("i", "<D-a>", "<Esc>ggVG", { desc = "Select all" })
map("n", "<D-z>", "u", { desc = "Undo" })
map("i", "<D-z>", "<C-o>u", { desc = "Undo" })
map("n", "<D-Z>", "<C-r>", { desc = "Redo" })
map("i", "<D-Z>", "<C-o><C-r>", { desc = "Redo" })
map("n", "<D-s>", ":w<CR>", { desc = "Save" })
map("i", "<D-s>", "<C-o>:w<CR>", { desc = "Save" })
map("v", "<D-s>", "<Esc>:w<CR>", { desc = "Save" })
map("n", "<D-w>", ":bd<CR>", { desc = "Close buffer" })

map("v", "y", '"+y', { desc = "Yank to clipboard" })
map("v", "<BS>", "d", { desc = "Delete selection" })
map("i", "<C-BS>", "<C-w>", { desc = "Delete word" })

map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line up" })
map("v", "<", "<gv")
map("v", ">", ">gv")
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
map("n", "<Esc>", ":noh<CR>", { desc = "Clear search highlight" })
map("i", "jk", "<Esc>", { desc = "Escape insert mode" })
map("i", "kj", "<Esc>", { desc = "Escape insert mode" })

local ru_maps = {
  ["н"] = "j", ["л"] = "k", ["р"] = "h", ["д"] = "l",
  ["ф"] = "a", ["в"] = "i", ["о"] = "o", ["щ"] = "O",
  ["ц"] = "w", ["у"] = "e", ["е"] = "b", ["й"] = "q",
  ["к"] = "n", ["г"] = "d", ["з"] = "z", ["м"] = "m",
  ["ж"] = ";", ["б"] = ",", ["я"] = "x", ["ч"] = "c",
  ["т"] = "y", ["ь"] = "'", ["п"] = "p", ["и"] = "f",
  ["с"] = "f",
}

for ru, en in pairs(ru_maps) do
  if ru ~= en then
    map("n", ru, en, { noremap = true, silent = true })
    map("v", ru, en, { noremap = true, silent = true })
  end
end

map("i", "ов", "<Esc>", { desc = "Escape (RU jk)" })
map("i", "ко", "<Esc>", { desc = "Escape (RU kj)" })
