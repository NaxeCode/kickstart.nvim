local M = {}
local reindent = vim.keycode '<C-F>'

function M.on_blank()
    if vim.api.nvim_get_current_line() ~= '' or vim.bo.buftype ~= '' or not vim.bo.autoindent then return end
    local keys = vim.bo.indentexpr ~= '' and vim.bo.indentkeys or vim.bo.cindent and vim.bo.cinkeys
    if keys and (',' .. keys .. ','):find(',!^F,', 1, true) then
        -- Use the filetype's own indenter. Native Insert mode discards unused indent on departure.
        vim.api.nvim_feedkeys(reindent, 'in', false)
    end
end

function M.setup()
    for _, key in ipairs { '<Up>', '<Down>' } do
        vim.keymap.set('i', key, key .. "<Cmd>lua require('custom.blank_indent').on_blank()<CR>", { desc = 'Move and restore blank-line indent' })
    end
    vim.api.nvim_create_autocmd('InsertEnter', {
        group = vim.api.nvim_create_augroup('blank-line-indent', { clear = true }),
        callback = function()
            if vim.v.insertmode == 'i' then M.on_blank() end
        end,
    })
end

return M
