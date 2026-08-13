return { 
    "danymat/neogen", 
    config = function()
        require('neogen').setup({ snippet_engine = "luasnip" })
        local opts = {noremap = true, silent = true}
        vim.keymap.set("n", "<Leader>nf", function() require('neogen').generate() end , opts)
    end
}
