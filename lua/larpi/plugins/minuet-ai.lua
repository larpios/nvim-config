return {
    'milanglacier/minuet-ai.nvim',
    config = function()
        require('minuet').setup({
            virtualtext = {
                auto_trigger_ft = {
                    '*',
                },
                keymap = {
                    -- accept whole completion
                    accept = '<A-A>',
                    -- accept one line
                    accept_line = '<A-a>',
                    -- accept the next word
                    accept_word = '<A-w>',
                    -- accept n lines (prompts for number)
                    -- e.g. "A-z 2 CR" will accept 2 lines
                    accept_n_lines = '<A-z>',
                    -- Cycle to prev completion item, or manually invoke completion
                    prev = '<A-[>',
                    -- Cycle to next completion item, or manually invoke completion
                    next = '<A-]>',
                    dismiss = '<A-e>',
                },
            },
            provider = 'openai_compatible',
            duet = {
                provider = 'openai_compatible',
                provider_options = {
                    openai_compatible = {
                        model = 'openrouter/free',
                        optional = {
                            -- Disable thinking for reasoning models
                            reasoning = { effort = 'none' }, -- or "minimal", depending on the model (OpenRouter)
                            -- reasoning_effort = 'none', -- or "minimal", depending on the model (various providers)
                            -- thinking = { type = 'disabled' } -- DeepSeek API
                        },
                    },
                    gemini = {
                        model = 'gemini-3.8-flash',
                        optional = {
                            generationConfig = {
                                maxOutputTokens = 256,
                                thinkingConfig = {
                                    thinkingBudget = 0,
                                },
                            },
                            safetySettings = {
                                {
                                    -- HARM_CATEGORY_HATE_SPEECH,
                                    -- HARM_CATEGORY_HARASSMENT
                                    -- HARM_CATEGORY_SEXUALLY_EXPLICIT
                                    category = 'HARM_CATEGORY_DANGEROUS_CONTENT',
                                    -- BLOCK_NONE
                                    threshold = 'BLOCK_ONLY_HIGH',
                                },
                            },
                        },
                    },
                },
            },
        })
    end,
}
