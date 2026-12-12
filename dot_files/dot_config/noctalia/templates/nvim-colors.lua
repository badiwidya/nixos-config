local colors_name = 'noctalia'
vim.g.colors_name = colors_name

local lush = require('lush')
local hsluv = lush.hsluv
local util = require('zenbones.util')

local bg = '{{ mode }}'

local palette = util.palette_extend({
	bg      = hsluv '{{ colors.background.default.hex }}',
	fg      = hsluv '{{ colors.on_background.default.hex }}',
	comment = hsluv '{{ colors.on_surface_variant.default.hex }}',
	primary = hsluv '{{ colors.primary.default.hex }}',
	string  = hsluv '{{ colors.tertiary.default.hex }}',
}, bg)

local generator = require('zenbones.specs')
local base_specs = generator.generate(
	palette,
	bg,
	generator.get_global_config(colors_name, bg)
)

local specs = lush.extends({ base_specs }).with(function()
	return {
		Normal     { fg = palette.fg },
		Identifier { fg = palette.fg },
		Function   { fg = palette.fg },
		Type       { fg = palette.fg },
		Number     { fg = palette.fg },
		Boolean    { fg = palette.fg },
		Operator   { fg = palette.fg },
		Constant   { fg = palette.fg },
		PreProc    { fg = palette.fg },
		Label      { fg = palette.fg },
		Special    { fg = palette.fg },

		Keyword    { fg = palette.primary },
		Statement  { fg = palette.primary },

		String     { fg = palette.string },
		Character  { fg = palette.string },
		Delimiter  { fg = palette.fg },

		Comment    { fg = palette.comment, gui = 'italic' },

		LineNr       { fg = palette.comment },
		IncSearch    { fg = palette.bg, bg = palette.primary, gui = 'bold' },
		Search       { fg = palette.primary, bg = palette.primary.mix(palette.bg, 60) },

		CursorLineNr { fg = palette.primary, gui = 'bold' },
		CursorLine   { bg = palette.bg.darken(4) },
		Visual       { fg = palette.fg, bg = palette.primary.mix(palette.bg, 75) },
		VisualNOS    { fg = palette.fg, bg = palette.primary.mix(palette.bg, 75) },
		Cursor       { bg = palette.fg, fg = palette.bg },
	}
end)

lush(specs)

require('zenbones.term').apply_colors(palette)
