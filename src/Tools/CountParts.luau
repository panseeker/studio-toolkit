local Util = require(script.Parent.Parent.Util)

local tool: Util.Tool = {
	name = "Count Parts",
	description = "Counts the parts and models in the selection without changing anything.",

	run = function(selection)
		local parts = Util.getParts(selection)

		local unanchored = 0
		for _, part in parts do
			if not part.Anchored then
				unanchored += 1
			end
		end

		local seen: { [Instance]: boolean } = {}
		local models = 0
		local function add(instance: Instance)
			if instance:IsA("Model") and not instance:IsA("WorldRoot") and not seen[instance] then
				seen[instance] = true
				models += 1
			end
		end
		for _, item in selection do
			add(item)
			for _, descendant in item:GetDescendants() do
				add(descendant)
			end
		end

		if #parts == 0 and models == 0 then
			error("Select at least one part or model.", 0)
		end

		return `{Util.plural(#parts, "part")} ({unanchored} unanchored), {Util.plural(models, "model")}.`
	end,
}

return tool
