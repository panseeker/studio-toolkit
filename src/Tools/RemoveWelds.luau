local Util = require(script.Parent.Parent.Util)

local tool: Util.Tool = {
	name = "Remove Welds",
	description = "Removes welds inside the selection, keeping Motor6Ds.",

	run = function(selection)
		local found: { [Instance]: boolean } = {}

		local function check(item: Instance)
			if item:IsA("Weld") or item:IsA("WeldConstraint") or item:IsA("ManualWeld") then
				found[item] = true
			end
		end

		for _, item in selection do
			check(item)
			for _, descendant in item:GetDescendants() do
				check(descendant)
			end
		end

		local count = 0
		for weld in found do
			weld.Parent = nil -- not Destroy, so undo can restore it
			count += 1
		end

		if count == 0 then
			error("No welds found in the selection.", 0)
		end

		return `Removed {Util.plural(count, "weld")}.`
	end,
}

return tool
