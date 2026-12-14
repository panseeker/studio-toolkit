local Util = require(script.Parent.Parent.Util)

local tool: Util.Tool = {
	name = "Toggle Transparency",
	description = "Switches selected parts between fully visible and see-through.",

	run = function(selection)
		local parts = Util.getParts(selection)
		if #parts == 0 then
			error("Select at least one part or model.", 0)
		end

		local target = if parts[1].Transparency == 0 then 0.5 else 0
		for _, part in parts do
			part.Transparency = target
		end

		return `Set {Util.plural(#parts, "part")} to {if target == 0 then "visible" else "see-through"}.`
	end,
}

return tool
