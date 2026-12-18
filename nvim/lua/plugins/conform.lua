return {
    {
        "stevearc/conform.nvim",
        cmd = { "ConformInfo" },
        keys = {
            {
                "<leader>cf",
                function()
                    require("conform").format()
                end,
                desc = "Format buffer"
            }
        },
        opts = {
            formatters_by_ft = {
                c = { "clang_format" },
                cpp = { "clang_format" },
                cmake = { "cmake_format" },
                lua = { "stylua" },
                python = { "ruff_format" },
                klint = { "ktlint" },
                json = { "prettier" },
                yaml = { "prettier" },
                markdown = { "prettier" },
                xml = { "xmlformatter" },
                qml = { "qmlformat" },
                sh = { "shfmt" },
            },
            formatters = {
                qmlformat = {
                    command = "/usr/lib/qt6/bin/qmlformat"
                }
            }
        },
    }
}
