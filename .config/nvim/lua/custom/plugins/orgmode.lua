vim.pack.add {
  'https://github.com/nvim-orgmode/orgmode',
  'https://github.com/nvim-orgmode/org-bullets.nvim',
}

local org_dir = vim.fn.expand '~/repos/orgfiles'

require('orgmode').setup {
  org_agenda_files = org_dir .. '/**/*',
  org_startup_folded = 'content', -- Show two heading levels on open
  -- Keep { and } as paragraph motions
  mappings = {
    org = {
      org_next_visible_heading = false,
      org_previous_visible_heading = false,
    },
  },
}
require('org-bullets').setup()
vim.lsp.enable 'org'

vim.pack.add { 'https://github.com/chipsenkbeil/org-roam.nvim' }

-- Don't let org-roam create a missing notes folder
if vim.fn.isdirectory(org_dir) == 1 then require('org-roam').setup { directory = org_dir } end
