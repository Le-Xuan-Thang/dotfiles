-- [[ LaTeX ]]
-- VimTeX handles compiling (latexmk), viewing, motions and text objects.
-- texlab (LSP, see SECTION 5 in init.lua) adds completion, diagnostics and references.
--
-- Keymaps (<localleader> is <Space>):
--   <Space>ll  toggle continuous compile      <Space>lv  open PDF at cursor (forward search)
--   <Space>lk  stop compile                   <Space>lc  clean aux files
--   <Space>le  show errors                    <Space>lt  table of contents
--   dse / cse / tse   delete / change / toggle-star surrounding environment
--   ie / ae, i$ / a$  environment and math text objects
--
-- Viewer: zathura with SyncTeX.
--   Forward search: <Space>lv highlights the cursor line in the PDF.
--   Inverse search: Ctrl+click in zathura jumps to that line in Neovim.
-- `zathura_simple` is used because the `zathura` method needs xdotool, which does not
-- work on Wayland. On X11 you can switch to 'zathura' for better window reuse.

-- VimTeX reads its options when it loads, so set them before `vim.pack.add`.
vim.g.vimtex_compiler_method = 'latexmk'
vim.g.vimtex_view_method = 'zathura_simple'
vim.g.vimtex_quickfix_open_on_warning = 0
vim.g.vimtex_quickfix_ignore_filters = { 'Underfull', 'Overfull' }

-- Pinned: VimTeX master requires Neovim >= 0.12.4. Drop `version` after upgrading Neovim.
vim.pack.add { { src = 'https://github.com/lervag/vimtex', version = 'v2.18' } }

require('which-key').add {
  { '<localleader>l', group = '[L]aTeX', mode = { 'n', 'x' } },
}

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('custom-latex', { clear = true }),
  pattern = 'tex',
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.spell = true
    vim.opt_local.spelllang = 'en_us'
  end,
})
