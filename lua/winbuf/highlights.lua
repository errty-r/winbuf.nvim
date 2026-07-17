local M = {}
local api = vim.api

local hl_config = {}

local groups = {
	{ "WinBufActive", "active" },
	{ "WinBufActiveSep", "active_sep" },
	{ "WinBufInactive", "inactive" },
	{ "WinBufInactiveSep", "inactive_sep" },
	{ "WinBufActiveClose", "active_close" },
	{ "WinBufInactiveClose", "inactive_close" },
	{ "WinBufActiveModified", "active_modified" },
	{ "WinBufInactiveModified", "inactive_modified" },
	{ "WinBufActiveDiagError", "active_diag_error" },
	{ "WinBufActiveDiagWarn", "active_diag_warn" },
	{ "WinBufInactiveDiagError", "inactive_diag_error" },
	{ "WinBufInactiveDiagWarn", "inactive_diag_warn" },
	{ "WinBufFill", "fill" },
	{ "WinBufActiveUnderline", "active_underline" },
}

local function apply()
	for _, def in ipairs(groups) do
		local group = def[1]
		local hl = hl_config[def[2]]

		if hl then
			if hl.link then
				api.nvim_set_hl(0, group, {
					link = hl.link,
					default = false,
				})
			else
				local opts = {
					default = false,
				}

				if hl.fg then
					opts.fg = hl.fg
				end

				if hl.bg then
					opts.bg = hl.bg
				elseif hl.transparent then
					opts.bg = "NONE"
				end

				if hl.bold then
					opts.bold = hl.bold
				end

				if hl.italic then
					opts.italic = hl.italic
				end

				if hl.underline then
					opts.underline = hl.underline
				end

				if hl.sp then
					opts.sp = hl.sp
				end

				api.nvim_set_hl(0, group, opts)
			end
		end
	end
end

function M.setup(hl)
	hl_config = hl
	apply()

	api.nvim_create_autocmd("ColorScheme", {
		group = api.nvim_create_augroup("WinBufHighlights", { clear = true }),
		callback = apply,
	})

	-- Some themes apply colors on a deferred schedule. Reapply once more
	-- after the event loop settles to make sure we win.
	vim.schedule(apply)
end

return M
