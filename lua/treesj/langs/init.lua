local M = {}
local utils = require('treesj.langs.utils')

M.configured_langs = {
  'javascript',
  'typescript',
  'lua',
  'html',
  'json',
  'jsonc',
  'json5',
  'vue',
  'css',
  'scss',
  'tsx',
  'perl',
  'php',
  'php_only',
  'ruby',
  'go',
  'java',
  'pug',
  'svelte',
  'rust',
  'python',
  'starlark',
  'r',
  'cpp',
  'c',
  'c_sharp',
  'toml',
  'yaml',
  'nix',
  'kotlin',
  'bash',
  'zsh',
  'sql',
  'dart',
  'elixir',
  'haskell',
  'zig',
  'julia',
  'terraform',
  'typst',
  'qml',
  'qmljs',
  'hcl',
}

local configured = {}

for _, lang in ipairs(M.configured_langs) do
  configured[lang] = true
end

function M.new_presets()
  local presets = {}

  setmetatable(presets, {
    __index = function(tbl, lang)
      if not configured[lang] then
        return nil
      end

      local loaded = utils._prepare_presets({
        [lang] = require('treesj.langs.' .. lang),
      })[lang]
      rawset(tbl, lang, loaded)
      return loaded
    end,
  })

  return presets
end

M.presets = M.new_presets()

return M
