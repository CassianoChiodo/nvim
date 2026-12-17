require "nvchad.mappings"

-- add yours here

local builtin = require('telescope.builtin')
local actions = require('telescope.actions')
local action_state = require('telescope.actions.state')

-- Find a directory, then find_files inside it
vim.keymap.set('n', '<leader>fd', function()
  builtin.find_files({
    prompt_title = 'Select Directory (Find Files)',
    find_command = { 'fd', '--type', 'd', '--hidden', '--exclude', '.git' },
    attach_mappings = function(prompt_bufnr, _)
      actions.select_default:replace(function()
        local selection = action_state.get_selected_entry()
        actions.close(prompt_bufnr)
        if selection then
          builtin.find_files({ cwd = selection.path })
        end
      end)
      return true
    end,
  })
end, { desc = 'Find directory and search files' })

vim.keymap.set("x", "d", '"_d', { desc = "Delete without yanking" })
local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
