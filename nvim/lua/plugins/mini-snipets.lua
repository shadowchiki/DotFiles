
return {
    "nvim-mini/mini.nvim",
    dependencias = {
        "rafamadriz/frienly-snippets"
    },
    version = false,
    config = function ()
        local gen_loader = require("mini.snippets").gen_loader
        require("mini.snippets").setup({
            snippets = {
                gen_loader.from_runtime("*.json"),
            },
            mappings = {
                stop = "<Esc>"
            }
        })
    end
}

