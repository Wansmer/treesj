local lang_utils = require('treesj.langs.utils')
local terraform = require('treesj.langs.terraform')

return lang_utils.merge_preset(terraform, {})
