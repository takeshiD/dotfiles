return {
    "takeshiD/qzss.nvim",
    -- event = "VeryLazy",
    keys = {
        {
            mode = "n",
            "<leader>go",
            "<cmd>Qzss<cr>",
            desc = "Outline (qzss)",
        },
    },
    opts = {
        backends = { "treesitter", "lsp" }, -- order/availability of sources
        detail_source = "merge", -- "merge" | "treesitter" | "lsp"
        autojump = true,
        layout = {
            mode = "float",
            position = "right",
            width = 36,
            max_width = 64,
            float = {
                relative = "editor",
                width = 0.5,
                height = 0.8,
                position = "center",
                border = "rounded",
                winblend = 0,
                title = true,
                close_on_jump = true,
            },
        },
        icons = "unicode", -- "unicode" | "ascii" | "nerd" | { Kind = "icon" }
        kind_labels = {}, -- { Interface = "iface" }; false hides labels
        show_kind = true,
        show_detail = true,
        highlights = {}, -- { Class = "MyGroup", Detail = { fg = "#888888" } }
        format_name = nil, -- function(symbol, ctx) -> string
        format_detail = nil, -- function(symbol, ctx) -> string ("" hides)
        get_icon = nil, -- function(symbol, ctx) -> icon, hl_group?
        filter = nil, -- function(symbol, ctx) -> false hides it
        filter_kinds = {}, -- per filetype, e.g. { typescript = { "Class", "Interface" } }
        collapse_level = nil, -- collapse nodes deeper than this on first open
        follow_cursor = true,
        update_delay = 150, -- ms after an edit
        close_on_jump = false, -- inherited by float unless layout.float.close_on_jump overrides it
        toggle_key = nil, -- e.g. "<leader>o"
        keymaps = {
            jump = "<CR>",
            preview = "p",
            toggle_fold = { "o", "za", "<Tab>" },
            open_fold = { "zo", "l" },
            close_fold = { "zc", "h" },
            open_all = "zR",
            close_all = "zM",
            refresh = "r",
            close = "q",
            help = "?",
            float_close = "<Esc>",
        },
        max_detail = 48, -- max characters of a value preview
    },
}
