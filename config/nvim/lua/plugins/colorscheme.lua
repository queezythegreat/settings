-- Theme/Colorscheme (uncomment section for whichever theme you prefer or use your own)
-- Kanagawa Theme (Custom Palette)
--
--
local palette = {
    uncleanWhite = "#FCFDFF", -- Normal background
    fadedBlack = "#494E4E",   -- Normal foreground

    paleGrey = "#F0F0F0",  -- Deleted text background
    darkGrey = "#C3C3C3",  -- Deleted text foreground

    paleBlueGrey = "#F2F3F7",  -- Gutter Background
    darkerGrey = "#B3B3B3",    -- Gutter line number
    lineGrey = "#E4EAED",  -- Caret line background

    pureWhite = "#FFFFFF",  -- Error foreground
    pastelRed = "#FF4648",  -- Erro backgorund
    richRed = "#F31806",    -- Error underline
    darkRed = "#BF0011",    -- Error border

    intenseRed = "#D90016",  -- Unknow symbol foreground
    fadedGrey = "#A3A3A3", -- Unused symbol foreground

    intenseYellow = "#FFFF00",   -- Warning background
    mellowYellow = "#F5C903",    -- Warning gutter sign

    lightPastelGreen = "#B7EE98",  -- Typo background
    darkPastelGreen = "#1EBC72",         -- Type border

    babyBlue = "#2783DE",      -- Link foreground and underline

    pastelGreen = "#6EA857",      -- Decorator foreground
    lightGrey = "#8E919E",        -- Comments foreground

    washedOrange = "#D58402",       -- Keyword and Number foreground
    juicyOrange = "#ff983b",               -- Search highlight
    juicyBlue = "#007FE7",          -- Identifier and Constants foreground
    juicyGreen = "#4EA24C",         --  String foreground
    mossyGreen = "#008080",         -- String foreground 2

    lotusInk1 = "#545464",
    lotusInk2 = "#43436c",
    lotusGray = "#dcd7ba",
    lotusGray2 = "#716e61",
    lotusGray3 = "#8a8980",
    lotusWhite0 = "#d5cea3",
    lotusWhite1 = "#dcd5ac",
    lotusWhite2 = "#e5ddb0",
    lotusWhite3 = "#f2ecbc",
    lotusWhite4 = "#e7dba0",
    lotusWhite5 = "#e4d794",
    lotusViolet1 = "#a09cac",
    lotusViolet2 = "#766b90",
    lotusViolet3 = "#c9cbd1",
    lotusViolet4 = "#624c83",
    lotusBlue1 = "#c7d7e0",
    lotusBlue2 = "#b5cbd2",
    lotusBlue3 = "#9fb5c9",
    lotusBlue4 = "#4d699b",
    lotusBlue5 = "#5d57a3",
    lotusGreen = "#6f894e",
    lotusGreen2 = "#6e915f",
    lotusGreen3 = "#b7d0ae",
    lotusPink = "#b35b79",
    lotusOrange = "#cc6d00",
    lotusOrange2 = "#e98a00",
    lotusYellow ="#77713f",
    lotusYellow2 = "#836f4a",
    lotusYellow3 = "#de9800",
    lotusYellow4 = "#f9d791",
    lotusRed = "#c84053",
    lotusRed2 = "#d7474b",
    lotusRed3 = "#e82424",
    lotusRed4 = "#d9a594",
    lotusAqua = "#597b75",
    lotusAqua2 = "#5e857a",
    lotusTeal1 = "#4e8ca2",
    lotusTeal2 = "#6693bf",
    lotusTeal3 = "#5a7785",
    lotusCyan = "#d7e3d8",


    -- Background colors
    sumiInk0 = "#161616", -- modified
    sumiInk1 = "#181818", -- modified
    sumiInk2 = "#1a1a1a", -- modified
    sumiInk3 = "#1F1F1F", -- modified
    -- sumiInk3 = "#fcfdff", -- modified me
    sumiInk4 = "#2A2A2A", -- modified
    sumiInk5 = "#363636", -- modified
    sumiInk6 = "#545454", -- modified


    -- Popup and Floats
    waveBlue1 = "#322C47", -- modified
    waveBlue2 = "#4c4464", -- modified

    -- Diff and Git
    winterGreen = "#2B3328",
    winterYellow = "#49443C",
    winterRed = "#43242B",
    winterBlue = "#252535",
    autumnGreen = "#76A56A", -- modified
    autumnRed = "#C34043",
    autumnYellow = "#DCA561",

    -- Diag
    samuraiRed = "#E82424",
    roninYellow = "#FF9E3B",
    waveAqua1 = "#7E9CD8", -- modified
    dragonBlue = "#7FB4CA", -- modified

    -- Foreground and Comments
    oldWhite = "#C8C093",
    fujiWhite = "#F9E7C0", -- modified
    -- fujiWhite = "#494e4e", -- modified me
    fujiGray = "#727169",
    oniViolet = "#BFA3E6", -- modified
    oniViolet2 = "#BCACDB", -- modified
    crystalBlue = "#8CABFF", -- modified
    springViolet1 = "#938AA9",
    springViolet2 = "#9CABCA",
    springBlue = "#7FC4EF", -- modified
    waveAqua2 = "#77BBDD", -- modified

    springGreen = "#98BB6C",
    boatYellow1 = "#938056",
    boatYellow2 = "#C0A36E",
    carpYellow = "#FFEE99", -- modified

    sakuraPink = "#D27E99",
    waveRed = "#E46876",
    peachRed = "#FF5D62",
    surimiOrange = "#FFAA44", -- modified
    katanaGray = "#717C7C",
}

return {
    -- https://github.com/rebelot/kanagawa.nvim
    'rebelot/kanagawa.nvim', -- You can replace this with your favorite colorscheme
    lazy = false, -- We want the colorscheme to load immediately when starting Neovim
    priority = 1000, -- Load the colorscheme before other non-lazy-loaded plugins
    opts = {
        -- Replace this with your scheme-specific settings or remove to use the defaults
        -- transparent = true,
        background = {
            -- light = "lotus",
            dark = "lotus", -- "wave, dragon"
            -- dark = "wave", -- "wave, dragon"
        },
        overrides = function(_colors)

            vim.cmd.highlight('NormalFloat guibg=None')
            vim.cmd.highlight('FloatBorder guibg=None')


            return {
                Boolean = { fg=palette.washedOrange },
                ['@keyword.operator.python'] = { fg=palette.washedOrange},

                ['@constructor'] = { fg=palette.juicyBlue },

                ['@variable.member'] = { fg=palette.fadedBlack},
                ['@constant.python'] = { fg=palette.fadedBlack},

                BufferLineOffsetSeparator = { bg=palette.uncleanWhite, fg=palette.lineGrey },

                DiagnosticUnderlineWarn = { bg=palette.intenseYellow },
                DiagnosticUnderlineError = { bg=palette.pastelRed, fg=palette.pureWhite,sp=palette.pureWhite},
                ColorColumn = { bg=palette.paleBlueGrey },

                -- IncSearch = { bg='#ff983b' },
                IncSearch = { bg=palette.juicyOrange, fg=palette.pureWhite },
                Search = { link='IncSearch' },

                NoiceCmdlinePopupTitle = { fg=palette.darkGrey, bg=palette.uncleanWhite },
                NoiceCmdlinePopupBorder = { fg=palette.darkGrey, bg=palette.uncleanWhite },
                NoiceConfirmBorder = { link='DiagnosticInfo' },
                NoiceCmdlineIcon = { link='DiagnosticInfo' },

                NoiceCmdlineIconSearch = { link='DiagnosticWarn' },
                NoiceCmdlinePopupBorderSearch = { link='DiagnosticWarn' },

                MarkSignHL = { link='DiagnosticSignWarn' },

                -- DiffAdd        xxx guifg=#00ff00 guibg=#005500
                -- DiffChange     xxx guifg=#cccccc guibg=#555555
                -- DiffDelete     xxx guifg=#ff0000 guibg=#550000
                -- DiffText       xxx guifg=#00ff00 guibg=#005500
            }
        end,
        colors = {
            palette = palette,
            theme = {
                lotus = {
                    ui = {
                        fg         = palette.fadedBlack,
                        fg_dim     = palette.lotusInk2,
                        fg_reverse = palette.lotusGray,

                        bg_dim     = palette.lotusWhite1,
                        bg_gutter  = palette.paleBlueGrey,

                        bg         = palette.uncleanWhite,
                        bg_m3      = palette.lineGrey,
                        bg_m2      = palette.lineGrey,
                        bg_m1      = palette.uncleanWhite,
                        bg_p1      = palette.lineGrey,
                        bg_p2      = palette.lineGrey,

                        nontext    = palette.darkGrey,
                        whitespace = palette.darkGrey,
                        special    = palette.lotusViolet2,

                        bg_visual  = palette.lotusViolet3,
                        bg_search  = palette.lotusBlue2,

                        pmenu      = {
                            fg       = palette.fadedBlack,
                            fg_sel   = "none",               -- This is important to make highlights pass-through
                            bg       = palette.paleBlueGrey,
                            bg_sel   = palette.darkGrey,
                            bg_sbar  = palette.paleBlueGrey,
                            bg_thumb = palette.darkGrey,
                        },
                        float      = {
                            fg        = palette.fadedBlack,
                            bg        = palette.uncleanWhite,
                            fg_border = palette.fadedBlack,
                            bg_border = palette.uncleanWhite,
                        },
                    },
                    syn = {
                        string     = palette.mossyGreen,
                        variable   = "none",
                        number     = palette.washedOrange,
                        constant   = palette.juicyBlue,
                        identifier = palette.juicyBlue,
                        parameter  = palette.fadedBlack,
                        fun        = palette.juicyBlue,
                        statement  = palette.lotusViolet4,
                        keyword    = palette.washedOrange,
                        operator   = palette.fadedBlack,
                        preproc    = palette.washedOrange,  -- import from
                        type       = palette.juicyBlue,
                        regex      = palette.juicyGreen,
                        deprecated = palette.lotusGray3,
                        comment    = palette.lightGrey,
                        punct      = palette.fadedBlack,
                        special1   = palette.washedOrange,
                        special2   = palette.washedOrange,
                        special3   = palette.washedOrange,   -- return and exception
                    },
                    vcs = {
                        added   = palette.juicyGreen,
                        removed = palette.richRed,
                        changed = palette.washedOrange,
                    },
                    diff = {
                        add    = palette.juicyGreen,
                        delete = palette.richRed,
                        change = palette.washedOrange,
                        text   = palette.fadedBlack,
                    },
                    diag = {
                        error   = palette.pastelRed,
                        ok      = palette.juicyGreen,
                        warning = palette.juicyOrange,
                        info    = palette.juicyBlue,
                        hint    = palette.darkGrey,
                    },
                    term = {
                        palette.sumiInk3, -- black
                        palette.lotusRed, -- red
                        palette.lotusGreen, -- green
                        palette.lotusYellow, -- yellow
                        palette.lotusBlue4, -- blue
                        palette.lotusPink, -- magenta
                        palette.lotusAqua, -- cyan
                        palette.lotusInk1, -- white
                        palette.lotusGray3 , -- bright black
                        palette.lotusRed2, -- bright red
                        palette.lotusGreen2, -- bright green
                        palette.lotusYellow2, -- bright yellow
                        palette.lotusTeal2, -- bright blue
                        palette.lotusViolet4, -- bright magenta
                        palette.lotusAqua2, -- bright cyan
                        palette.lotusInk2, -- bright white
                        palette.lotusOrange2, -- extended color 1
                        palette.lotusRed3, -- extended color 2
                    },
                },
            },
        },
    },
    config = function(_, opts)
        require('kanagawa').setup(opts) -- Replace this with your favorite colorscheme
        vim.cmd("colorscheme kanagawa") -- Replace this with your favorite colorscheme

        -- Custom diff colors
        vim.cmd([[
      autocmd VimEnter * hi DiffAdd guifg=#00FF00 guibg=#005500
      autocmd VimEnter * hi DiffDelete guifg=#FF0000 guibg=#550000
      autocmd VimEnter * hi DiffChange guifg=#CCCCCC guibg=#555555
      autocmd VimEnter * hi DiffText guifg=#00FF00 guibg=#005500
      ]])

        -- Custom border colors
        vim.cmd([[
      autocmd ColorScheme * hi NormalFloat guifg=#F9E7C0 guibg=#1F1F1F
      autocmd ColorScheme * hi FloatBorder guifg=#F9E7C0 guibg=#1F1F1F
      ]])
    end
}

-- Kanagawa Theme (Original)
-- return {
--   -- https://github.com/rebelot/kanagawa.nvim
--   'rebelot/kanagawa.nvim', -- You can replace this with your favorite colorscheme
--   lazy = false, -- We want the colorscheme to load immediately when starting Neovim
--   priority = 1000, -- Load the colorscheme before other non-lazy-loaded plugins
--   opts = {
--     -- Replace this with your scheme-specific settings or remove to use the defaults
--     -- transparent = true,
--     background = {
--       -- light = "lotus",
--       dark = "wave", -- "wave, dragon"
--     },
--   },
--   config = function(_, opts)
--     require('kanagawa').setup(opts) -- Replace this with your favorite colorscheme
--     vim.cmd("colorscheme kanagawa") -- Replace this with your favorite colorscheme
--   end
-- }

-- Tokyo Night Theme
-- return {
--   -- https://github.com/folke/tokyonight.nvim
--   'folke/tokyonight.nvim', -- You can replace this with your favorite colorscheme
--   lazy = false, -- We want the colorscheme to load immediately when starting Neovim
--   priority = 1000, -- Load the colorscheme before other non-lazy-loaded plugins
--   opts = {
--     -- Replace this with your scheme-specific settings or remove to use the defaults
--     -- transparent = true,
--     style = "night", -- other variations "storm, night, moon, day"
--   },
--   config = function(_, opts)
--     require('tokyonight').setup(opts) -- Replace this with your favorite colorscheme
--     vim.cmd("colorscheme tokyonight") -- Replace this with your favorite colorscheme
--   end
-- }

-- Catppuccin Theme
-- return {
--   -- https://github.com/catppuccin/nvim
--   'catppuccin/nvim',
--   name = "catppuccin", -- name is needed otherwise plugin shows up as "nvim" due to github URI
--   lazy = false, -- We want the colorscheme to load immediately when starting Neovim
--   priority = 1000, -- Load the colorscheme before other non-lazy-loaded plugins
--   opts = {
--   --   -- Replace this with your scheme-specific settings or remove to use the defaults
--     -- transparent = true,
--     flavour = "mocha", -- "latte, frappe, macchiato, mocha"
--   },
--   config = function(_, opts)
--     require('catppuccin').setup(opts) -- Replace this with your favorite colorscheme
--     vim.cmd("colorscheme catppuccin") -- Replace this with your favorite colorscheme
--   end
-- }

-- Sonokai Theme
-- return {
--   -- https://github.com/sainnhe/sonokai
--   'sainnhe/sonokai',
--   lazy = false, -- We want the colorscheme to load immediately when starting Neovim
--   priority = 1000, -- Load the colorscheme before other non-lazy-loaded plugins
--   config = function(_, opts)
--     vim.g.sonokai_style = "default" -- "default, atlantis, andromeda, shusia, maia, espresso"
--     vim.cmd("colorscheme sonokai") -- Replace this with your favorite colorscheme
--   end
-- }

-- One Nord Theme
-- return {
--   -- https://github.com/rmehri01/onenord.nvim
--   'rmehri01/onenord.nvim',
--   lazy = false, -- We want the colorscheme to load immediately when starting Neovim
--   priority = 1000, -- Load the colorscheme before other non-lazy-loaded plugins
--   config = function(_, opts)
--     vim.cmd("colorscheme onenord") -- Replace this with your favorite colorscheme
--   end
-- }


