local Util = require(script.Parent.Parent.Util)

local tool: Util.Tool = {
	name = "Reset Rotation",
	description = "Sets the rotation of each selected part or model back to zero without moving it.",

	run = function(selection)
		local items = Util.getMovables(selection)
		if #items == 0 then
			error("Select at least one part or model.", 0)
		end

		for _, item in items do
			item:PivotTo(CFrame.new(item:GetPivot().Position))
		end

		return `Reset rotation on {Util.plural(#items, "item")}.`
	end,
}

return tool
