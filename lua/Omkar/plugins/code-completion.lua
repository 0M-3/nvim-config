-- return {
--     "olimorris/codecompanion.nvim",
--     version = "^19.0.0",
--     keys = {
--         { "<leader>cc", "<cmd>CodeCompanionChat<cr>", desc = "CodeCompanion Chat"},
--         { "<leader>ca", "<cmd>CodeCompanionAction<cr>", desc = "CodeCompanion Action"}
--     },
--     opts = {
--         adapters = {
--             http = {
--                 openwebui = function()
--                     return require("codecompanion.adapters").extend("openai_compatible", {
--                         env = {
--                             -- url = "https://openrouter.ai/api",
--                             url = "https://openrouter.ai/api/v1/chat/completions",
--                             api_key = "OPENROUTER_API_KEY",
--                             -- chat_url = "v1/chat/completions",
--                         },
--                         name = "openwebui",
--                         schema = {
--                             models = {
--                                 default = "z-ai/glm-5.1"
--                             },
--                         },
--                     })
--                 end,
--             },
--         },
--         interactions = {
--             chat = {
--                 adapter = "openwebui",
--                 model = "z-ai/glm-5.1",
--             },
--             inline = {
--                 adapter = "openwebui",
--                 model = "z-ai/glm-5.1",
--             }
--         }
--     },
--     dependencies = {
--         "nvim-lua/plenary.nvim",
--         "nvim-treesitter/nvim-treesitter",
--     },
-- }
return {
    "olimorris/codecompanion.nvim",
    version = "^19.0.0",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
    },
    config = function()
        require("codecompanion").setup({
            adapters = {
                http = {
                    -- The "http" table is required for custom openai_compatible adapters
                    openwebui = function()
                        return require("codecompanion.adapters").extend("openai_compatible", {
                            name = "openwebui",
                            env = {
                                url = "https://openrouter.ai/api", 
                                api_key = "OPENROUTER_API_KEY", 
                                chat_url = "/v1/chat/completions",
                            },
                            schema = {
                                model = {
                                    default = "z-ai/glm-5.1",
                                    choices = { "z-ai/glm-5.1" }
                                },
                            },
                        })
                    end,
                },
            },
            strategies = {
                chat = {
                    adapter = "openwebui",
                },
                inline = {
                    adapter = "openwebui",
                }
            }
        })
    end,
    keys = {
        { "<leader>cc", "<cmd>CodeCompanionChat<cr>", desc = "CodeCompanion Chat"},
        { "<leader>ca", "<cmd>CodeCompanionAction<cr>", desc = "CodeCompanion Action"}
    },
}
