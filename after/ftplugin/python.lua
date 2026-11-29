vim.keymap.set('n', '<leader>rr', function()
    if vim.api.nvim_buf_get_name(0) == '' then
        vim.notify('Save this Python file before running it.', vim.log.levels.WARN)
        return
    end
    vim.cmd.update()
    vim.cmd 'botright 12split | terminal python3 %:p:S'
    vim.cmd.startinsert()
end, { buffer = true, desc = 'Save and run Python in a terminal' })

vim.b.undo_ftplugin = (vim.b.undo_ftplugin or '') .. ' | silent! nunmap <buffer> <leader>rr'
