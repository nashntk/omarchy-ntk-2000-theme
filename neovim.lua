return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#e7e6e4", -- Default background
                base01 = "#dfdcd6", -- Lighter background (status bars)
                base02 = "#e7e6e4", -- Selection background
                base03 = "#dfdcd6", -- Comments, invisibles
                base04 = "#000000", -- Dark foreground
                base05 = "#000000", -- Default foreground
                base06 = "#000000", -- Light foreground
                base07 = "#000000", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#d20f39", -- Variables, errors, red
                base09 = "#d20f39", -- Integers, constants, orange
                base0A = "#df8e1d", -- Classes, types, yellow
                base0B = "#40a02b", -- Strings, green
                base0C = "#3b5893", -- Support, regex, cyan
                base0D = "#afa899", -- Functions, keywords, blue
                base0E = "#ea76cb", -- Keywords, storage, magenta
                base0F = "#df8e1d", -- Deprecated, brown/yellow
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
