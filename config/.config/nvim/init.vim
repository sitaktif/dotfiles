set runtimepath^=~/.vim runtimepath+=~/.vim/after
" let &packpath = &runtimepath
source ~/.vim/vimrc

" Enable the new way to display log messages.
" This allows `g<` to show the log history as a vim buffer, allowing search,
" copy, etc.
lua <<EOF
require('vim._core.ui2').enable()
EOF

if exists("g:neovide")
    " Cmd-C / Cmd-V
    vmap <D-c> "+y
    nmap <D-v> "+P
    vmap <D-v> "+P
    cmap <D-v> <C-R>+
    imap <D-v> <C-o>"+P

    " Cmd+ / Cmd-
    let g:neovide_scale_factor=1.0
    function! ChangeScaleFactor(delta)
        let g:neovide_scale_factor = g:neovide_scale_factor * a:delta
    endfunction
    function! ResetScaleFactor()
        let g:neovide_scale_factor = 1.0
    endfunction
    nnoremap <expr><D-=> ChangeScaleFactor(1.1)
    nnoremap <expr><D--> ChangeScaleFactor(1/1.1)
    nnoremap <expr><D-0> ResetScaleFactor()

    nnoremap <D-a> G$vgg0

    " Tabs
    nmap <D-t> :tabnew<CR>
    imap <D-t> <C-o>:tabnew<CR>
    nmap <D-w> :tabclose<CR>
    imap <D-w> <C-o>:tabclose<CR>

    " Disable animations
    let g:neovide_position_animation_length = 1
    let g:neovide_cursor_animation_length = 0.02
    let g:neovide_cursor_trail_size = 0
    let g:neovide_cursor_animate_in_insert_mode = v:true
    let g:neovide_cursor_animate_command_line = v:true
    let g:neovide_scroll_animation_far_lines = 1
    let g:neovide_scroll_animation_length = 0.02
end

lua << EOF
vim.g.pkl_neovim = {
    start_command = { "pkl-lsp" },
    pkl_cli_path = "/opt/homebrew/bin/pkl"
}
EOF

lua << EOF
require("snacks").setup({
  bigfile   = { enabled = true },
  bufdelete = { enabled = true },
  indent = {
    enabled = true,
    animate = { duration = { step = 10, total = 200 } },
  },
  picker    = {
    enabled = true,
    prompt = "> "
  },
})

-- SnacksPickerDir links to NonText by default; in the hybrid theme NonText's fg
-- matches the Visual selection background, making the //pkg: prefix invisible.
vim.api.nvim_set_hl(0, "SnacksPickerDir", { link = "Comment" })

require("bazel-nvim").setup({
  keys = {
    targets = "<localleader>g",
  },
  source_keys = {
    targets = "<localleader>g",
  },
})
EOF

lua << EOF
require("lualine").setup({
  options = {
    theme = "auto",
    icons_enabled = false,
    section_separators    = { left = "", right = "" },
    component_separators  = { left = "|", right = "|" },
    -- disable lualine in snacks picker windows to avoid the statusbar issue
    disabled_filetypes = { "snacks_picker_input", "snacks_picker_list", "snacks_picker_preview" },
  },
  sections = {
    lualine_a = {
      "mode",
      { function() return "PASTE" end, cond = function() return vim.o.paste end },
    },
    lualine_b = {
      "readonly",
      { "filename", path = 1, symbols = { modified = "[+]", unnamed = "[No Name]" } },
      { function() return "[+]" end, cond = function() return vim.bo.modified end, color = { fg = "orange" } },
    },
    lualine_c = {},
    lualine_x = { "fileformat", "encoding", "filetype" },
    lualine_y = { "progress" },
    lualine_z = {
      -- line:col/linewidth  (matches lightline custom lineinfo)
      function()
        local line  = vim.fn.line(".")
        local col   = vim.fn.virtcol(".")
        local width = vim.fn.strwidth(vim.fn.getline("."))
        return string.format("%3d:%-2d/%d", line, col, width)
      end,
    },
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {
      { "filename", path = 1, symbols = { modified = "[+]" } },
    },
    lualine_c = {},
    lualine_x = {},
    lualine_y = { "progress" },
    lualine_z = {
      function()
        local line  = vim.fn.line(".")
        local col   = vim.fn.virtcol(".")
        local width = vim.fn.strwidth(vim.fn.getline("."))
        return string.format("%3d:%-2d/%d", line, col, width)
      end,
    },
  },
  tabline = {
    lualine_a = { "tabs" },
    lualine_z = { function() return "X" end },
  },
})
EOF



" -- Allow clipboard copy paste in neovim
" vim.api.nvim_set_keymap('', '<D-v>', '+p<CR>', { noremap = true, silent = true})
" vim.api.nvim_set_keymap('!', '<D-v>', '<C-R>+', { noremap = true, silent = true})
" vim.api.nvim_set_keymap('t', '<D-v>', '<C-R>+', { noremap = true, silent = true})
" vim.api.nvim_set_keymap('v', '<D-v>', '<C-R>+', { noremap = true, silent = true})
