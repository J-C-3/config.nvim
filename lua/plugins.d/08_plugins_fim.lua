plugins.fim = {
    {
        "milanglacier/minuet-ai.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            require("minuet").setup({
                provider = "openai_fim_compatible",
                n_completions = 1,
                context_window = 4096,
                request_timeout = 3,
                throttle = 400,
                debounce = 200,
                provider_options = {
                    openai_fim_compatible = {
                        name = "bifrost",
                        end_point = "https://bifrost.roci.wtf/v1/completions",
                        api_key = function()
                            return os.getenv("BIFROST_API_KEY") or "sk-bf-71f7d2f4-203f-4f35-befd-d7abfe3fdc75"
                        end,
                        model = "fim/Qwen2.5-Coder-3B",
                        stream = false,
                        -- llama.cpp ignores `suffix`; Qwen repo-level FIM tokens go in the prompt instead
                        template = {
                            prompt = function(before, after, _)
                                local cur = vim.api.nvim_get_current_buf()
                                local root = vim.fs.root(0, ".git") or vim.uv.cwd()
                                local rel = function(p) return vim.fs.relpath(root, p) or vim.fn.fnamemodify(p, ":t") end
                                local parts, budget = { "<|repo_name|>" .. vim.fs.basename(root) .. "\n" }, 6000
                                -- other listed buffers as context files, capped to stay well under the 8k server context
                                for _, b in ipairs(vim.api.nvim_list_bufs()) do
                                    local name = vim.api.nvim_buf_get_name(b)
                                    if b ~= cur and vim.bo[b].buflisted and name ~= "" and vim.bo[b].buftype == "" then
                                        local text = table.concat(vim.api.nvim_buf_get_lines(b, 0, 200, false), "\n")
                                        if #text <= budget then
                                            budget = budget - #text
                                            table.insert(parts, "<|file_sep|>" .. rel(name) .. "\n" .. text .. "\n")
                                        end
                                    end
                                end
                                table.insert(parts, "<|file_sep|>" .. rel(vim.api.nvim_buf_get_name(cur)) .. "\n")
                                return table.concat(parts) ..
                                    "<|fim_prefix|>" .. before .. "<|fim_suffix|>" .. after .. "<|fim_middle|>"
                            end,
                            suffix = false,
                        },
                        optional = {
                            max_tokens = 128,
                            temperature = 0,
                            top_k = 1,
                            stop = { "<|endoftext|>", "<|fim_pad|>", "<|file_sep|>" }
                        },
                    },
                },
                virtualtext = {
                    auto_trigger_ft = { "*" },
                    keymap = {
                        accept = "<C-l>",
                        accept_line = "<C-j>",
                        next = "<C-g>",
                        dismiss = "<C-e>",
                    },
                    show_on_completion_menu = true,
                },
            })
        end,
    },
}
