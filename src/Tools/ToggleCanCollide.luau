local Util = require(script.Parent.Parent.Util)

local tool: Util.Tool = {
	name = "Toggle CanCollide",
	description = "Sets CanCollide on every selected part from the first part's current value.",

	run = function(selection)
		local parts = Util.getParts(selection)
		if #parts == 0 then
			error("Select at least one part or model.", 0)
		end

		local target = not parts[1].CanCollide
		for _, part in parts do
			part.CanCollide = target
		end

		return `Turned CanCollide {if target then "on" else "off"} for {Util.plural(#parts, "part")}.`
	end,
}

return tool
