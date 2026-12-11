-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
local opts = { noremap = true, silent = true }
local keymap = vim.keymap
local wk = require("which-key")
local obsidian_utils = require("utilities.obsidian_utils")
local md_utils = require("utilities.markdown_utils")
local utils = require("utilities.utils")
local MiniMap = require("mini.map")
local opencode = require("opencode")
-------------------------------------------------------
--               Discipline
-------------------------------------------------------
-- discipline, custom plugin inspired by `craftzdog-max/devaslife`
local discipline = require("utilities.discipline")
discipline.strict()
-------------------------------------------------------
--              END Discipline
-------------------------------------------------------
-------------------------------------------------------
--              Trouble
-------------------------------------------------------
wk.add({
  mode = { "n", "v" },
  { "<leader>t", group = "[t]rouble" }, -- naming
  { "<leader>tt", group = "[t]odos" }, -- naming
  { "<leader>ttt", group = "[t]elescope" }, -- naming

  -- trouble
  { "<leader>tr", group = "[r]un" }, -- naming
  { "<leader>trd", group = "[d]iagnostics" }, -- open diagnostics
  { "<leader>trb", group = "[b]uffers diagnostics" }, -- open buffers
  { "<leader>trs", group = "[s]ymbols" }, -- open symbols
  { "<leader>trD", group = "[D]efinitions" }, -- open definitions
  { "<leader>trl", group = "[l]ocation List" }, -- open location list
  { "<leader>trq", group = "[q]uickfix List" }, -- open quickFix list

  -- todo
  { "<leader>tttf", group = "[f]ind todos" }, -- find todos
  { "<leader>ttQ", group = "[Q]uickfix todo" }, -- open quickFix todos
  { "<leader>ttL", group = "[L]ist todo" }, -- list all todos from project
  { "<leader>ttA", group = "[A]ll todo" }, -- all todos
})
keymap.set("n", "<leader>trd", ":Trouble diagnostics <cr>", { desc = "[TROUBLE] Diagnostics" })
keymap.set(
  "n",
  "<leader>trb",
  ":Trouble diagnostics toggle filter.bug=0<cr>",
  { desc = "[TROUBLE] Buffer Diagnostics" }
)
keymap.set("n", "<leader>trs", ":Trouble symbols toggle focus=false<cr>", { desc = "[TROUBLE] Symbols" })
keymap.set(
  "n",
  "<leader>trD",
  ":Trouble lsp toggle focus=false win.position=right <cr>",
  { desc = "[TROUBLE] LSP Definitions/references/..." }
)
keymap.set("n", "<leader>trl", ":Trouble loclist toggle <cr>", { desc = "[TROUBLE] Location List" })
keymap.set("n", "<leader>trq", ":Trouble qflist toggle <cr>", { desc = "[TROUBLE] QuickFix List" })
keymap.set("n", "<leader>tttf", ":TodoTelescope <cr>", { desc = "[TODO] TodoTelescope find" })
keymap.set("n", "<leader>ttQ", ":TodoQuickFix <cr>", { desc = "[TODO] TodoQuickFix fix" })
keymap.set("n", "<leader>ttL", ":TodoLocList <cr>", { desc = "[TODO] TodoLocList show all" })
keymap.set("n", "<leader>ttA", ":Trouble todo <cr>", { desc = "[TODO] use Troubles filtering show all" })

-------------------------------------------------------
--              END Trouble
-------------------------------------------------------
-------------------------------------------------------
--               Telescope (Disabled)
-------------------------------------------------------
-- local telescopeBuiltin = require("telescope.builtin")
-- local telescope = require("telescope")
-- keymap.set("n", "<leader>fx", telescopeBuiltin.find_files, { desc = "Telescope find files" })
-- keymap.set("n", "<leader>fg", telescopeBuiltin.live_grep, { desc = "Telescope live grep" })
-- keymap.set("n", "<leader>fb", telescopeBuiltin.buffers, { desc = "Telescope buffers" })
-- keymap.set("n", "<leader>fh", telescopeBuiltin.help_tags, { desc = "Telescope help tags" })
-- keymap.set("n", "<leader>fi", telescopeBuiltin.resume, { desc = "Telescope resume" })
-- keymap.set("n", "<leader>fj", telescopeBuiltin.diagnostics, { desc = "Telescope diagnostics" })
-- keymap.set("n", "<leader>fk", telescopeBuiltin.treesitter, { desc = "Telescope treesitter" })
-- keymap.set("n", "<leader>fI", telescopeBuiltin.lsp_definitions, { desc = "Telescope Got to LSP Implementation" })
-- keymap.set("n", "<leader>fd", telescopeBuiltin.lsp_type_definitions, { desc = "Telescope Got to Type Definition" })
-- keymap.set("n", "<leader>fl", function()
--   local function telescope_buffer_dir()
--     return vim.fn.expand("%:p:h")
--   end
--   telescope.extensions.file_browser.file_browser({
--     path = "%:p:h",
--     cwd = telescope_buffer_dir(),
--     respect_gitignore = false,
--     hidden = true,
--     grouped = true,
--     previewer = false,
--     initial_mode = "normal",
--     layout_config = { height = 40 },
--   })
-- end, { desc = "Telescope files in current directory" })
-- telescope.load_extension("frecency")
-- keymap.set("n", "<leader>faf", ":Telescope frecency<cr>", { desc = "[Frec] Frecency Files" })
-- keymap.set("n", "<leader>ff", "<cmd>Telescope frecency workspace=CWD<CR>", {
--   desc = "[Frec] Frecency",
--   silent = true,
--   nowait = true,
-- })
-------------------------------------------------------
--              END Telescope
-------------------------------------------------------
-------------------------------------------------------
--               fzf-lua
-------------------------------------------------------
-- local fzf = require("fzf-lua")
-- keymap.set("n", "<leader>fx", fzf.files, { desc = "fzf find files" })
-- keymap.set("n", "<leader>fg", fzf.live_grep, { desc = "fzf live grep" })
-- keymap.set("n", "<leader>fb", fzf.buffers, { desc = "fzf buffers" })
-- keymap.set("n", "<leader>fh", fzf.help_tags, { desc = "fzf help tags" })
-- keymap.set("n", "<leader>fi", fzf.resume, { desc = "fzf resume" })
-- keymap.set("n", "<leader>fj", fzf.diagnostics_workspace, { desc = "fzf diagnostics" })
-- keymap.set("n", "<leader>fk", fzf.treesitter, { desc = "fzf treesitter" })
-- keymap.set("n", "<leader>fI", fzf.lsp_definitions, { desc = "fzf Got to LSP Implementation" })
-- keymap.set("n", "<leader>fd", fzf.lsp_typedefs, { desc = "fzf Got to Type Definition" })
-- -- Note: Replaced file_browser and frecency with fzf-lua equivalents or omitted if not straightforward.
-- keymap.set("n", "<leader>ff", function()
--   require("fzf-lua").files({ git_dir = true })
-- end, { desc = "fzf find files from ROOT" })
-------------------------------------------------------
--              END fzf-lua
-------------------------------------------------------
-------------------------------------------------------
--       Snacks Picker (replace Telescope)
-------------------------------------------------------
wk.add({
  mode = { "n", "v" },
  { "<leader>f", group = "[Snacks] Snacks" }, -- snacks
  { "<leader>ff", group = "[Snacks] picker" }, -- find files
  { "<leader>fg", group = "[Snacks] grep" }, -- live grep
  { "<leader>fG", group = "[Snacks] grep include hidden" }, -- live grep include hidden
  { "<leader>fb", group = "[Snacks] buffers" }, -- buffers
  { "<leader>fh", group = "[Snacks] help tags" }, -- help tags
  { "<leader>fi", group = "[Snacks] resume" }, -- resume
  { "<leader>fj", group = "[Snacks] diagnostics" }, -- open diagnostics
  { "<leader>fk", group = "[Snacks] treesitter" }, -- open treesitter
  { "<leader>fI", group = "[Snacks] LSP definitions" }, -- open lsp definitions
  { "<leader>fd", group = "[Snacks] LSP type definitions" }, -- open lsp type definitions
  { "<leader>fl", group = "[Snacks] picker current with hidden" }, -- find files include hidden
  { "<leader>fL", group = "[Snacks] picker root with hidden" }, -- find files from root include hidden
})
keymap.set("n", "<leader>ff", function()
  Snacks.picker.files()
end, { desc = "[Snacks] find files" })
keymap.set("n", "<leader>fg", function()
  Snacks.picker.grep()
end, { desc = "[Snacks] live grep" })
keymap.set("n", "<leader>fG", function()
  Snacks.picker.grep({
    hidden = true,
  })
end, { desc = "[Snacks] live grep include hidden" })
keymap.set("n", "<leader>fb", function()
  Snacks.picker.buffers()
end, { desc = "[Snacks] buffers" })
keymap.set("n", "<leader>fh", function()
  Snacks.picker.help()
end, { desc = "[Snacks] help tags" })
keymap.set("n", "<leader>fi", function()
  Snacks.picker.resume()
end, { desc = "[Snacks] resume" })
keymap.set("n", "<leader>fj", function()
  Snacks.picker.diagnostics()
end, { desc = "[Snacks] diagnostics" })
keymap.set("n", "<leader>fk", function()
  Snacks.picker.treesitter()
end, { desc = "[Snacks] treesitter" })
keymap.set("n", "<leader>fI", function()
  Snacks.picker.lsp_definitions()
end, { desc = "[Snacks] LSP definitions" })
keymap.set("n", "<leader>fd", function()
  Snacks.picker.lsp_type_definitions()
end, { desc = "[Snacks] LSP type definitions" })
keymap.set("n", "<leader>fl", function()
  Snacks.picker.files({
    cwd = vim.fn.expand("%:p:h"),
    hidden = true,
    follow = true,
  })
end, { desc = "[Snacks] files in current directory" })
keymap.set("n", "<leader>fL", function()
  Snacks.picker.files({
    root = true,
    hidden = true,
    follow = true,
  })
end, { desc = "[Snacks] files in root directory" })
-------------------------------------------------------
--       END Snacks Picker (replaces Telescope)
-------------------------------------------------------
-------------------------------------------------------
--              Snacks.LazyGit
-------------------------------------------------------
wk.add({
  mode = { "n", "v" },
  { "<leader>gl", group = "[l]azy" }, -- naming
  { "<leader>glg", group = "[g]it lazygit" }, -- open git
})
local snacks_lazygit = require("snacks.lazygit")
keymap.set("n", "<leader>glg", function()
  snacks_lazygit.open()
end, { desc = "[LAZYGIT] Open lazygit" })

-------------------------------------------------------
--     Print Current Directory and Date UTILS
-------------------------------------------------------
wk.add({
  mode = { "n", "v" },
  { "<leader>mp", group = "[p]rint" }, -- naming
  { "<leader>mpd", group = "[d]irectory" }, -- print directory path
  { "<leader>mpr", group = "[r]elative directory" }, -- print relative directory path
  { "<leader>mpf", group = "[f]ilename" }, -- print filename
  { "<leader>mpD", group = "[D]ate" }, -- print date
})
-- print full working directory
keymap.set("n", "<leader>mpd", utils.copy_full_path, { desc = "[Dir] Copy current file fullpath (pwd)" })
-- print relative path
keymap.set("n", "<leader>mpr", utils.copy_relative_path, { desc = "[Dir] Copy current file relative path" })
-- print current file name
keymap.set("n", "<leader>mpf", utils.copy_file_name, { desc = "[Dir] Copy current file name" })
-- print current date
keymap.set("n", "<leader>mpD", utils.copy_current_date, { desc = "[Date] Print current date" })
-------------------------------------------------------
--                  NeoGen
-------------------------------------------------------
vim.api.nvim_set_keymap("n", "<leader>ng", ":lua require('neogen').generate()<CR>", opts)
-------------------------------------------------------
--         Increment / Decrement
-------------------------------------------------------
keymap.set("n", "+", "<C-a>")
keymap.set("n", "-", "<C-x>")
-------------------------------------------------------
--              New Tab
-------------------------------------------------------
keymap.set("n", "te", ":tabedit", opts)
keymap.set("n", "<tab>", ":tabnext<Return>", opts)
keymap.set("n", "<s-tab>", ":tabprev<Return>", opts)
-------------------------------------------------------
--              Split Window
-------------------------------------------------------
keymap.set("n", "ss", ":split<Return>", opts)
keymap.set("n", "sv", ":vsplit<Return>", opts)
-------------------------------------------------------
--              Move Windows
-------------------------------------------------------
keymap.set("n", "sh", "<C-w>h")
keymap.set("n", "sk", "<C-w>k")
keymap.set("n", "sj", "<C-w>j")
keymap.set("n", "sl", "<C-w>l")
-------------------------------------------------------
--              Resize Window
-------------------------------------------------------
keymap.set("n", "<C-w><left>", "<C-w><")
keymap.set("n", "<C-w><right>", "<C-w>>")
keymap.set("n", "<C-w><up>", "<C-w>+")
keymap.set("n", "<C-w><down>", "<C-w>-")
-------------------------------------------------------
--              Diagnostics
-------------------------------------------------------
-- keymap.set("n", "<C-j>", function()
--   vim.diagnostic.jump({ buffer = 0, severity = vim.diagnostic.severity.ERROR })
--   vim.diagnostic.jump({ count = 1, float = true })
-- end, { desc = "Get next diagnostics error" })
-------------------------------------------------------
--         Open HTML Files in Browser
-------------------------------------------------------
keymap.set("n", "<leader>O", function()
  vim.ui.open(vim.fn.expand("%"))
end, { desc = "[O]pen in Browser" }) -- open html in browser
-------------------------------------------------------
--               IncRename
-------------------------------------------------------
keymap.set("n", "<leader>rn", ":IncRename ") -- rename file/folder

-------------------------------------------------------
--              LinkPaste
-------------------------------------------------------
-- paste a github link and add it in this format but works for every url
keymap.set({ "n", "v", "i" }, "<C-p>", function()
  -- Insert the text in the desired format
  vim.cmd("normal! a[]() ")
  vim.cmd("normal! F(pv2F/lyF[p")
  -- Leave me in normal mode or command mode
  vim.cmd("stopinsert")
end, { desc = "[P]Paste link" }) -- fast paste url link
-- ############################################################################
--                          Markdown
-- ############################################################################
-------------------------------------------------------------------------------
--               Markdown Folding Keymaps
-------------------------------------------------------------------------------
wk.add({
  mode = { "n", "v" }, -- Applies to normal and visual modes for these groups
  -- groups
  { "<leader>m", group = "[m]arkdown" }, -- naming
  { "<leader>mf", group = "[f]old Markdown" }, -- naming
  { "<leader>mt", group = "[t]ext" }, -- naming
  { "<leader>mth", desc = "[h]eadings" }, -- naming
  { "<leader>mr", desc = "[r]ender" }, -- naming
  -- obsidian
  { "<leader>mo", desc = "[o]bsidian" }, -- naming
  { "<leader>mot", desc = "[t]table" }, -- naming
  { "<leader>moto", desc = "[o]ff" }, -- naming
  -- fold
  { "<leader>mf1", group = "[1] fold headings level 1 or above" }, -- folds all headings level 1 and/or above
  { "<leader>mf2", group = "[2] fold headings level 2 or above" }, -- folds all headings level 2 and/or above
  { "<leader>mf3", group = "[3] fold headings level 3 or above" }, -- folds all headings level 3 and/or above
  { "<leader>mf4", group = "[4] fold headings level 4 or above" }, -- folds all headings level 4 and/or above
  { "<leader>mfu", group = "[u]nfold all headings" }, -- unfolds all headings
  { "<leader>mff", group = "[f]old the heading cursor currently on" }, -- folds the current heading under cursor
  { "<leader>mft", group = "[t]oggle fold" }, -- toggles folding
  { "<leader>mfs", group = "[s]how current, next and same-level headings" }, -- logs current, next and same-level headings
  -- text
  { "<leader>mts", group = "[s]trikethrough" }, -- strikes through selected word
  { "<leader>mtc", group = "[c]heckbox select all" }, -- checks all checkboxes
  { "<leader>mthd", desc = "[d]ashes to heading" }, -- add dashes to heading
  { "<CR>", desc = "[f]Toggle fold (Current)" }, -- toggle folding Explicitly with CR
  -- render
  { "<leader>mrt", desc = "[t]oggle preview in browser" }, -- opens the markdown preview in the browser
  -- TOC for obsidian
  { "<leader>motoc", desc = "[c]ontents TOC obisidian wikilinks" }, -- create Obsidian TOC
  { "<leader>motoC", desc = "[C]ontents TOC browser compatible" }, -- create default TOC (browser compatible)
})
keymap.set("n", "<leader>mf1", function()
  md_utils.fold_headings_cmd({ 6, 5, 4, 3, 2, 1 })
end, { desc = "[1] fold headings level 1 or above" })
keymap.set("n", "<leader>mf2", function()
  md_utils.fold_headings_cmd({ 6, 5, 4, 3, 2 })
end, { desc = "[2] fold headings level 2 or above" })
keymap.set("n", "<leader>mf3", function()
  md_utils.fold_headings_cmd({ 6, 5, 4, 3 })
end, { desc = "[3] fold headings level 3 or above" })
keymap.set("n", "<leader>mf4", function()
  md_utils.fold_headings_cmd({ 6, 5, 4 })
end, { desc = "[4] fold headings level 4 or above" })
keymap.set("n", "<leader>mfu", md_utils.unfold_all, { desc = "[u]nfold all headings" })
keymap.set("n", "<leader>mff", md_utils.fold_current_heading, { desc = "[f]old the heading cursor currently on" })
keymap.set("n", "<leader>mft", md_utils.toggle_fold, { desc = "[t]oggle fold" })
-- Print details of current markdown heading, next heading and next same level heading
keymap.set(
  "n",
  "<leader>mfs",
  md_utils.show_markdown_headings,
  { desc = "[s]how current, next and same-level headings" }
)
-------------------------------------------------------------------------------
--               END Markdown Folding Keymaps
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
--             Markdown text actions
-------------------------------------------------------------------------------
-- open Markdown in Browser
keymap.set("n", "<leader>mrt", "<cmd>MarkdownPreviewToggle<CR>", { desc = "[t]oggle preview in browser" })
-- strikethrough
keymap.set("n", "<leader>mts", md_utils.toggle_strikethrough, { desc = "[s]trikethrough" })
-- Use <CR> to fold when in normal mode
-- To see help about folds use `:help fold`
keymap.set("n", "<CR>", md_utils.toggle_fold_cr, { desc = "[P]Toggle fold" })
-- Markdown, adds dashes to headings
keymap.set(
  "n",
  "<leader>mthd",
  md_utils.dashes_to_heading,
  { noremap = true, silent = true, desc = "[d]ashes to heading" }
)
-- clipboard Regex to Select all Checkboxes in Markdown Files
keymap.set("n", "<leader>mtc", md_utils.copy_checkbox_regex, { desc = "[c]heckbox select all" })

-------------------------------------------------------------------------------
--             Word actions
-------------------------------------------------------------------------------
wk.add({
  mode = { "n", "x" },
  { "<leader>wv", group = "[v]isual" }, -- naming

  { "<leader>w`", group = "wrap word with backticks" }, -- command
  { "<leader>wv`", group = "wrap visual selection with backticks" }, -- command
})

-- wrap text with mini-surround for backticks
keymap.set("n", "<leader>w`", function()
  vim.cmd.normal({ "viwgsa`" })
end, { desc = "wrap word with backticks" })

keymap.set("x", "<leader>wv`", function()
  vim.cmd.normal({ "gsa`" })
end, { desc = "wrap selection with backticks" })
-------------------------------------------------------------------------
--     HACKS provided by Linkarzu
--     https://github.com/linkarzu/dotfiles-latest
--     https://youtu.be/EYczZLNEnIY
-------------------------------------------------------------------------
-- Keymap for folding markdown headings of level 1 or above
keymap.set("n", "zj", function()
  -- "Update" saves only if the buffer has been modified since the last save
  vim.cmd("silent update")
  -- keymap.set("n", "<leader>mfj", function()
  -- Reloads the file to refresh folds, otheriise you have to re-open neovim
  vim.cmd("edit!")
  -- Unfold everything first or I had issues
  vim.cmd("normal! zR")
  md_utils.fold_markdown_headings({ 6, 5, 4, 3, 2, 1 })
  vim.cmd("normal! zz") -- center the cursor line on screen
end, { desc = "[P]Fold all headings level 1 or above" })
-- Keymap for folding markdown headings of level 2 or above
-- I know, it reads like "madafaka" but "k" for me means "2"
keymap.set("n", "zk", function()
  -- "Update" saves only if the buffer has been modified since the last save
  vim.cmd("silent update")
  -- keymap.set("n", "<leader>mfk", function()
  -- Reloads the file to refresh folds, otherwise you have to re-open neovim
  vim.cmd("edit!")
  -- Unfold everything first or I had issues
  vim.cmd("normal! zR")
  md_utils.fold_markdown_headings({ 6, 5, 4, 3, 2 })
  vim.cmd("normal! zz") -- center the cursor line on screen
end, { desc = "[P]Fold all headings level 2 or above" })
-- Keymap for folding markdown headings of level 3 or above
keymap.set("n", "zl", function()
  -- "Update" saves only if the buffer has been modified since the last save
  vim.cmd("silent update")
  -- keymap.set("n", "<leader>mfl", function()
  -- Reloads the file to refresh folds, otherwise you have to re-open neovim
  vim.cmd("edit!")
  -- Unfold everything first or I had issues
  vim.cmd("normal! zR")
  md_utils.fold_markdown_headings({ 6, 5, 4, 3 })
  vim.cmd("normal! zz") -- center the cursor line on screen
end, { desc = "[P]Fold all headings level 3 or above" })
-- Keymap for folding markdown headings of level 4 or above
keymap.set("n", "z;", function()
  -- "Update" saves only if the buffer has been modified since the last save
  vim.cmd("silent update")
  -- keymap.set("n", "<leader>mf;", function()
  -- Reloads the file to refresh folds, otherwise you have to re-open neovim
  vim.cmd("edit!")
  -- Unfold everything first or I had issues
  vim.cmd("normal! zR")
  md_utils.fold_markdown_headings({ 6, 5, 4 })
  vim.cmd("normal! zz") -- center the cursor line on screen
end, { desc = "[P]Fold all headings level 4 or above" })
-- Keymap for unfolding markdown headings of level 2 or above
-- Changed all the markdown folding and unfolding keymaps from <leader>mfj to
-- zj, zk, zl, z; and zu respectively lamw25wmal
keymap.set("n", "zu", function()
  -- "Update" saves only if the buffer has been modified since the last save
  vim.cmd("silent update")
  -- keymap.set("n", "<leader>mfu", function()
  -- Reloads the file to reflect the changes
  vim.cmd("edit!")
  vim.cmd("normal! zR") -- Unfold all headings
  vim.cmd("normal! zz") -- center the cursor line on screen
end, { desc = "[P]Unfold all headings level 2 or above" })
-- gk jummps to the markdown heading above and then folds it
-- zi by default toggles folding, but I don't need it lamw25wmal
keymap.set("n", "zi", function()
  -- "Update" saves only if the buffer has been modified since the last save
  vim.cmd("silent update")
  -- Difference between normal and normal!
  -- - `normal` executes the command and respects any mappings that might be defined.
  -- - `normal!` executes the command in a "raw" mode, ignoring any mappings.
  vim.cmd("normal gk")
  -- This is to fold the line under the cursor
  vim.cmd("normal! za")
  vim.cmd("normal! zz") -- center the cursor line on screen
end, { desc = "[P]Fold the heading cursor currently on" })

-------------------------------------------------------------------------
--               End Linkarzu Hack Section
-------------------------------------------------------------------------

-- ############################################################################
--                          MiniMap
-- ############################################################################
wk.add({
  mode = { "n", "v" },
  { "<leader>UM", group = "[M]inimap" },
  { "<leader>UMc", group = "[c]lose" },
  { "<leader>UMf", group = "[f]focus toggle" },
  { "<leader>UMo", group = "[o]pen" },
  { "<leader>UMr", group = "[r]efresh" },
  { "<leader>UMs", group = "[s]ide toggle" },
  { "<leader>UMt", group = "[t]oggle" },
})
keymap.set("n", "<leader>UMc", MiniMap.close)
keymap.set("n", "<leader>UMf", MiniMap.toggle_focus)
keymap.set("n", "<leader>UMo", MiniMap.open)
keymap.set("n", "<leader>UMr", MiniMap.refresh)
keymap.set("n", "<leader>UMs", MiniMap.toggle_side)
keymap.set("n", "<leader>UMt", MiniMap.toggle)

-- ############################################################################
--                          END MiniMap
-- ############################################################################
-- ############################################################################
--                          END Markdown
-- ############################################################################

-- ############################################################################
--                          Obsidian
-- ############################################################################
wk.add({
  mode = { "n", "v" },
  { "<leader>o", group = "[o]bsidian" }, -- naming

  -- create new note
  { "<leader>on", group = "[n]ew" }, -- naming
  { "<leader>onn", group = "[n]ote" }, -- TODO: command

  -- daily notes
  { "<leader>od", group = "[d]aily" }, -- naming
  { "<leader>odf", group = "[f]ormat" }, -- naming
  { "<leader>odft", group = "[t]itle" }, -- TODO: command

  -- format
  { "<leader>of", group = "[f]ormat" }, -- naming
  { "<leader>oft", group = "[t]itle" }, -- formats title
  { "<leader>ofT", group = "[T]odo" }, -- formats todo title

  -- insert template
  { "<leader>oi", group = "[i]nsert" }, -- naming
  { "<leader>oin", group = "[n]otes" }, -- insert new note from template
  { "<leader>oip", group = "[p]ersonal" }, -- obsidian insert personal template
  { "<leader>oit", group = "[t]odo" }, -- insert new todo note from template
  { "<leader>oiw", group = "[w]ork-tracker" }, -- insert new work-tracker note from template

  -- backlinks
  { "<leader>oB", group = "[B]ack" }, -- naming
  { "<leader>oBl", group = "[l]inks" }, -- follow link

  -- zettlekasten save and delete
  { "<leader>ok", group = "[k] zettlekasten move to folder" }, -- save note to zettelkasten
  { "<leader>oD", group = "[D]elete note" }, -- delete note

  -- windows
  { "<leader>oW", group = "[W]indows" }, -- command
  { "<leader>oWk", group = "[k] zettlekasten move to folder" }, -- save note to zettlekasten in windows
  { "<leader>oWD", group = "[D]elte note" }, -- delete note in windows

  -- Utils
  { "<leader>ou", group = "[u]tils" }, -- obsidian utils
  { "<leader>oub", group = "[b]acklinks" }, -- obsidian backlinks
  { "<leader>oud", group = "[d]ailies" }, -- obsidian dailies
  { "<leader>oul", group = "[l]inks" }, -- obsidian links
  { "<leader>out", group = "[t]ags" }, -- obsidian tags
})
-------------------------------------------------------------------------------
--                         Obsidian Keymaps
-------------------------------------------------------------------------------
--- TODO: create Keymaps for dailynotes - grouping already added

-- These commands below are tested and fully working in Ubuntu, MacOS, and Win
-- apply template `notes.md` to new notes using `<leader>oin`
-- FORMAT
-- strip date from note title and replace dashes with spaces
keymap.set(
  "n",
  "<leader>oft",
  ":s/# \\d\\{4\\}-\\d\\{2\\}-\\d\\{2\\}_\\(.*\\)/\\=('# ' . substitute(substitute(submatch(1), '-', ' ', 'g'), '\\(\\w\\)', '\\u\\1', ''))<cr>"
)
-- strip date, ignore `# Todo` e.g `# Todo: My New Note`
keymap.set("n", "<leader>ofT", ":s/\\(# TODO: \\)[^_]*_\\(.*\\)/\\1\\2/ | s/-/ /g<cr>")

-- INSERT
keymap.set("n", "<leader>oin", ":Obsidian template notes<CR>", { desc = "Insert notes template" })
keymap.set("n", "<leader>oit", ":Obsidian template todo<CR>", { desc = "Insert todo template" })
keymap.set("n", "<leader>oiw", ":Obsidian template work-tracker<CR>", { desc = "Insert work-tracker template" })
keymap.set("n", "<leader>oip", ":Obsidian template personal<CR>", { desc = "Insert personal template" })

-- BACKLINKS
keymap.set("n", "<leader>oBl", ":Obsidian backlinks<CR>")

-- utils
keymap.set("n", "<leader>oub", ":Obsidian backlinks<CR>")
keymap.set("n", "<leader>oud", ":Obsidian dailies<CR>")
keymap.set("n", "<leader>oul", ":Obsidian links<CR>")
keymap.set("n", "<leader>out", ":Obsidian tags<CR>")

-- NEW NOTES
-------------------------------------------------------------------------------
--                   MacOS/Win CROSS-PLATFORM
-------------------------------------------------------------------------------
-- ok: Move current file to zettelkasten folder
-- oD: Delete current file in buffer
keymap.set(
  "n",
  "<leader>ok",
  obsidian_utils.move_current_file_to_zettelkasten,
  { desc = "move current fiel to zettelkasten" }
)
keymap.set(
  "n",
  "<leader>oD",
  obsidian_utils.delete_current_file_and_buffer,
  { desc = "delete current file and buffer" }
)
-------------------------------------------------------------------------------
--                     MacOS section LEGACY
-------------------------------------------------------------------------------
-- OK: Move current file to zettelkasten folder
-- ODD: Delete current file in buffer
-- add keymap to move file in current buffer to zettelkasten folder
-- local keymap = vim.keymap
-- local obsidian_utils = require("utilities.obsidian_utils")
--
-- keymap.set("n", "<leader>ok", function()
--   local source = vim.fn.expand("%:p")
--   if source == "" then
--     return
--   end
--
--   local vault = obsidian_utils.get_vault()
--   local target = vault .. "/zettelkasten/" .. vim.fn.fnamemodify(source, ":t")
--
--   -- try fast move
--   local ok = os.rename(source, target)
--
--   -- fallback (cross-drive / Google Drive)
--   if not ok then
--     vim.fn.writefile(vim.fn.readfile(source), target)
--     os.remove(source)
--   end
--
--   vim.cmd("bd")
-- end)
-- -- delete file in current buffer MacOs
-- keymap.set("n", "<leader>oD", ":!rm '%:p'<cr>:bd<cr>")
-------------------------------------------------------------------------------
--                    END MacOS section
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
--                    Windows section LEGACY
-------------------------------------------------------------------------------
-- WOK: Move current file to zettelkasten folder
-- WOD: Delete current file in buffer

-- add keymap to move file in current buffer to zettelkasten folder
-- keymap.set("n", "<leader>wok", function()
--   local current_file = vim.fn.expand("%:p")
--   local zettelkasten_folder_expanded = vim.fn.expand("G:/My Drive/obsidian-work/zettelkasten")
--   local filename = vim.fn.fnamemodify(current_file, ":t") -- Get the filename without the path
--   local destination_path = zettelkasten_folder_expanded .. "\\" .. filename
--
--   if vim.fn.isdirectory(zettelkasten_folder_expanded) == 0 then
--     vim.notify("Zettelkasten folder does not exist: " .. zettelkasten_folder_expanded, vim.log.levels.ERROR)
--     return
--   end
--   -- Rename/Move the file
--   local status = vim.fn.rename(current_file, destination_path)
--   if status == 0 then
--     print("File moved successfully to: " .. destination_path)
--     vim.cmd(":bd") -- Close the current buffer after moving the file
--   else
--     print("Error moving file, Status: " .. status)
--   end
-- end, { desc = "Move current file to zettelkasten folder (PowerShell)" })
-- delete file in current buffer windows
-- keymap.set("n", "<leader>wod", function()
--   local buffer_functions = require("utilities.delete_current_buffer_win")
--   buffer_functions.del_buffer_win()
-- end, { desc = "Delete current buffer from system" })
-------------------------------------------------------------------------------
--                         END Windows section
-------------------------------------------------------------------------------
-- ############################################################################
--                          END Obsidian
-- ############################################################################
-- ############################################################################
--                          OpenCode
-- ############################################################################
-- TODO: provide the proper keymaps once the opencode has been updated.
-- wk.add({
--   mode = { "n", "v" },
--   { "<leader>a", group = "[ai]" }, -- naming
--   { "<leader>at", group = "[t]oggle opencode (keep session)" }, -- open opencode session
--   { "<leader>aa", group = "[a]sk question" }, -- ask question to opencode
-- })
wk.add({
  mode = { "n", "x" },
  { "<leader>a", group = "[ai] OpenCode" },
  { "<leader>ao", group = "[o]pen Opencode TUI" },
  { "<leader>aa", group = "[a]sk question from context" },
  { "<leader>as", group = "[s]elect OpenCode actions" },
  { "<leader>ar", group = "[r]ange selection" },
})
-- open opencode TUI
keymap.set({ "n", "t" }, "<leader>ao", function()
  vim.cmd("vsplit term://opencode")
end, { desc = "[o]pen OpenCode TUI" })
-- ask questions
keymap.set("n", "<leader>aa", function()
  opencode.ask("@this: ")
end, { desc = "ask question from context" })
-- select opencode
keymap.set("n", "<leader>as", function()
  opencode.select()
end, { desc = "select opencode actions" })
-- add range opencode
keymap.set("n", "<leader>ar", function()
  opencode.operator("@this: ")
end, { desc = "send range to opencode" })
-- Scrolling the OpenCode TUI.
-- `opencode.command("session.*")` targets the API/session, not the TUI viewport,
-- and normal-mode-only mappings never fire while focus is inside the terminal.
-- Send the TUI's native navigation keys straight to its terminal job instead.
--
-- Bind <C-u>/<C-d> (not <S-C-u>/<S-C-d>): most terminals, WezTerm included
-- unless the kitty keyboard protocol is enabled, encode Ctrl+Shift+U/D as the
-- plain control bytes 0x15/0x04, so a Shift-modified mapping never fires in
-- terminal mode. The physical Ctrl+Shift+U/D press therefore lands here, and
-- the TUI receives a real PageUp/PageDown instead of its own ctrl+u/ctrl+d
-- input-editing bindings.
vim.api.nvim_create_autocmd("TermOpen", {
  pattern = "term://*opencode*",
  callback = function(ev)
    local buf = ev.buf
    local job = vim.b[buf].terminal_job_id
    -- `pageup`/`pagedown` are OpenCode's session.page.up/.down defaults.
    keymap.set("t", "<C-u>", function()
      if job then
        vim.api.nvim_chan_send(job, "\27[5~")
      end
    end, { buffer = buf, desc = "scroll OpenCode up" })
    keymap.set("t", "<C-d>", function()
      if job then
        vim.api.nvim_chan_send(job, "\27[6~")
      end
    end, { buffer = buf, desc = "scroll OpenCode down" })
  end,
})
-- ############################################################################
--                        end OpenCode
-- ############################################################################
-- ############################################################################
--                          GPrompt Template
-- ############################################################################
local home = os.getenv("HOME") or os.getenv("USERPROFILE")
local template_file = home .. "/.config/.dotfiles/prompt-generator/templates/work-prompt.md"
wk.add({
  mode = { "n", "v" },
  { "<leader>mP", group = "[P]rompt" }, -- naming
  { "<leader>mPi", group = "[i]nsert" }, -- naming
  { "<leader>mPiw", group = "[w]ork" }, -- naming
  { "<leader>mPiwt", group = "[t]emplate" }, -- insert context prompt for AI
})

local function insert_work_prompt()
  print("attempting to insert template...")
  if vim.fn.filereadable(template_file) == 1 then
    local date = os.date("%Y-%m-%d")
    local row, _ = unpack(vim.api.nvim_win_get_cursor(0))

    -- 1. Insert the Date Header
    vim.api.nvim_buf_set_lines(0, row, row, false, { "# Date: " .. date, "" })

    -- 2. Read the template file into the buffer
    -- We use 'execute' to ensure the path is handled correctly across OSs
    vim.cmd(string.format("silent %dread %s", row + 1, vim.fn.fnameescape(template_file)))

    print("✅ Template inserted successfully!")
  else
    print("❌ Error: Cannot find template at: " .. template_file)
  end
end
-- create keymap specific to markdown
keymap.set("n", "<leader>mPiwt", insert_work_prompt, { desc = "Insert AI Work Prompt" })
-- ############################################################################
--                          END GPrompt Template
-- ############################################################################
-- ############################################################################
--                  Sticky Annotations and Notes
-- ############################################################################
wk.add({
  mode = { "n", "v" },
  { "<leader>A", group = "[A]annotation/Notes" }, -- naming
  { "<leader>AS", group = "[S]ticky" }, -- naming
  { "<leader>AN", group = "[N]otes" }, -- naming

  -- sticky annotations
  { "<leader>ASa", group = "[a]dd/edit note" }, -- naming
  { "<leader>ASc", group = "[c]lear note" }, -- naming
  { "<leader>ASC", group = "[C]lear buffer notes" }, -- naming
  { "<leader>ASD", group = "[D]elete/clear ALL notes" }, -- naming
  { "<leader>ASn", group = "[n]ext note" }, -- naming
  { "<leader>ASp", group = "[p]revious note" }, -- naming
  { "<leader>ASl", group = "[l]ist all notes" }, -- naming

  -- sidebar notes
  { "<leader>ANt", group = "[t]oggle right sidebar" }, -- naming
  { "<leader>ANf", group = "[f]loating window toggle" }, -- naming
  { "<leader>ANs", group = "[s]how notes" }, -- naming
  { "<leader>ANh", group = "[h]ide notes" }, -- naming
  { "<leader>ANe", group = "[e]dit notes file" }, -- naming
})
-- ############################################################################
--                END Sticky Annotations and Notes
-- ############################################################################
-- ############################################################################
--                         UTILS
-- ############################################################################
wk.add({
  mode = { "n", "v" },
  { "<leader>U", group = "[U]tils" }, -- naming
  { "<leader>Uc", group = "[c]onsole" }, -- naming
  { "<leader>UD", group = "[D]ata" }, -- naming

  { "<leader>Ucl", group = "[l]og variable copy" }, -- create a `console.log()` with variable under cursor
  { "<leader>UcL", group = "[L]og full copy" }, -- create a `console.log()` with variable under cursor includes special characters

  { "<leader>UDk", group = "[k]eep matching" }, -- create a `console.log()` with variable under cursor includes special characters
  { "<leader>UDe", group = "[e]xclude matching" }, -- create a `console.log()` with variable under cursor includes special characters
  { "<leader>UDa", group = "[a]any matching" }, -- create a `console.log()` with variable under cursor includes special characters
})
--- CONSOLE.LOG() --
-- Custom log from any variable
-- put your cursor on a variable and this command will generate this structure
-- `console.log('myVar: ', myVar)`
-- useful when debuging js,ts files
keymap.set("n", "<leader>Ucl", function()
  local var = vim.fn.expand("<cword>")
  local log = string.format("console.log('[DEBUG]: %s: ', %s);", var, var)
  vim.fn.setreg("+", log)
  print("copied: " .. log)
end, { desc = "[LOG] Copy console.log variable under cursor" })
-- same as above but this time it will copy special characters if they are
-- part of the variable name e.g. $variableName
-- `console.log('$variableName: ', $variableName)`
keymap.set("n", "<leader>UcL", function()
  local var = vim.fn.expand("<cWORD>")
  local log = string.format("console.log('[DEBUG]: %s: ', %s);", var, var)
  vim.fn.setreg("+", log)
  print("copied: " .. log)
end, { desc = "[LOG] Full Token Copy console.log variable under cursor" })

-- Keep ONLY lines containing `term` (equivalent to :g!/term/d)
keymap.set({ "n", "v" }, "<leader>UDk", utils.buf_keep_matching, { desc = "Keep matching lines" })
keymap.set({ "n", "v" }, "<leader>UDe", utils.buf_exclude_matching, { desc = "Exclude matching lines" })
keymap.set({ "n", "v" }, "<leader>UDa", utils.buf_keep_any, { desc = "Keep lines matching any term" })

-- Terminal --
-- map <Esc> to behave like normal mode in terminal/input buffers
-- map these in 't' (terminal) mode so they work inside OpenCode
keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit Terminal Input Mode" })
keymap.set("t", "<C-h>", [[<C-\><C-n><C-w>h]], { desc = "Move to left pane" })
keymap.set("t", "<C-j>", [[<C-\><C-n><C-w>j]], { desc = "Move to bottom pane" })
keymap.set("t", "<C-k>", [[<C-\><C-n><C-w>k]], { desc = "Move to top pane" })
keymap.set("t", "<C-l>", [[<C-\><C-n><C-w>l]], { desc = "Move to right pane" })

-- Text UTILS --
-- insert bold and place cursor in middle.
keymap.set("i", "<C-b>", function()
  vim.api.nvim_put({ "****" }, "c", true, true)
  vim.cmd("normal! 2h")
end, { noremap = true, silent = true })

-- ############################################################################
--                       END UTILS
-- ############################################################################
