-- Customize Treesitter

---@type LazySpec
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  -- Work around tree-sitter CLI >= 0.25 dropping the `--no-bindings` flag that
  -- nvim-treesitter's `main` branch still hardcodes. Without this, installing
  -- any parser generated from grammar.js (e.g. `latex`) fails.
  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "LazyLoad",
      callback = function(ev)
        if ev.data == "nvim-treesitter" then
          local ok, install = pcall(require, "nvim-treesitter.install")
          if ok then
            install.ts_generate_args = { "generate", "--abi", tostring(vim.treesitter.language_version) }
          end
          return true
        end
      end,
    })
  end,
  opts = {
    ensure_installed = {
      "lua",
      "vim",
      "rust",
      "typescript",
      "javascript",
      "json",
      "glsl",
      "latex",
    },
  },
}
