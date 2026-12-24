-- A local layout replaces the generic rule, rather than competing with it.
if pcall(require, "./monitors_local") then
	return
end

hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

hl.config({
	cursor = {
		no_break_fs_vrr = 1,
		min_refresh_rate = 48,
	},
})
