-- List of favorite files/marks per project
return {
    -- https://github.com/ThePrimeagen/harpoon
    'ThePrimeagen/harpoon',
    branch = 'master',
    event = 'VeryLazy',
    dependencies = {
        -- https://github.com/nvim-lua/plenary.nvim
        'nvim-lua/plenary.nvim',
        'nvim-telescope/telescope.nvim',
    },
    opts = {
        menu = {
            width = 120
        }
    },
    config = function (lazy, opts)
        require('harpoon').setup(opts);

        require("telescope").load_extension('harpoon');
    end
}

