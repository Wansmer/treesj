describe('lazy language presets', function()
  it('loads a preset only when it is accessed', function()
    local langs = require('treesj.langs')

    assert.is_nil(package.loaded['treesj.langs.lua'])

    local settings = require('treesj.settings')
    assert.is_nil(package.loaded['treesj.langs.lua'])

    local preset = settings.settings.langs.lua

    assert.is_not_nil(preset)
    assert.is_not_nil(preset.table_constructor)
    assert.are.equal(preset, settings.settings.langs.lua)
    assert.is_not_nil(package.loaded['treesj.langs.lua'])
    assert.is_nil(settings.settings.langs.not_a_language)
    assert.are.same(langs.presets.lua, preset)
  end)
end)
