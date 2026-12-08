--!nonstrict
-- Fake instance tree for FacialAnimationStreaming tests. It models the parts
-- of the Instance API the player tracker relies on: class checks, child
-- lookup, DataModel membership, and DescendantAdded/DescendantRemoving/
-- AncestryChanged ordering (DescendantRemoving fires while the descendant
-- is still parented, matching the engine).

local createFakeSignal = require(script.Parent.createFakeSignal)

local CLASS_ANCESTRY = {
	MeshPart = { "MeshPart", "BasePart", "Instance" },
	Part = { "Part", "BasePart", "Instance" },
}

local FakeInstance = {}
FakeInstance.__index = FakeInstance

function FakeInstance.new(className, name)
	return setmetatable({
		ClassName = className,
		Name = name or className,
		Parent = nil,
		_children = {},
		_isDataModelRoot = false,
		DescendantAdded = createFakeSignal(),
		DescendantRemoving = createFakeSignal(),
		AncestryChanged = createFakeSignal(),
		Destroyed = false,
	}, FakeInstance)
end

-- A root standing in for the DataModel; anything under it IsDescendantOf(game).
function FakeInstance.newDataModelRoot()
	local root = FakeInstance.new("Workspace")
	root._isDataModelRoot = true
	return root
end

function FakeInstance:IsA(className)
	if self.ClassName == className then
		return true
	end
	local ancestry = CLASS_ANCESTRY[self.ClassName]
	if ancestry then
		return table.find(ancestry, className) ~= nil
	end
	return className == "Instance"
end

function FakeInstance:IsDescendantOf(other)
	local node = self.Parent
	while node do
		if node == other then
			return true
		end
		if other == game and node._isDataModelRoot then
			return true
		end
		node = node.Parent
	end
	return false
end

function FakeInstance:GetChildren()
	return table.clone(self._children)
end

function FakeInstance:GetDescendants()
	local result = {}
	for _, child in self._children do
		table.insert(result, child)
		for _, descendant in child:GetDescendants() do
			table.insert(result, descendant)
		end
	end
	return result
end

function FakeInstance:FindFirstChildOfClass(className)
	for _, child in self._children do
		if child.ClassName == className then
			return child
		end
	end
	return nil
end

function FakeInstance:FindFirstChildWhichIsA(className, recursive)
	local candidates = if recursive then self:GetDescendants() else self._children
	for _, child in candidates do
		if child:IsA(className) then
			return child
		end
	end
	return nil
end

local function forEachAncestor(node, callback)
	local ancestor = node
	while ancestor do
		callback(ancestor)
		ancestor = ancestor.Parent
	end
end

local function fireAncestryChanged(instance, parent)
	instance.AncestryChanged:Fire(instance, parent)
	for _, descendant in instance:GetDescendants() do
		descendant.AncestryChanged:Fire(instance, parent)
	end
end

function FakeInstance:setParent(newParent)
	local oldParent = self.Parent
	if oldParent == newParent then
		return
	end

	if oldParent then
		local removed = { self }
		for _, descendant in self:GetDescendants() do
			table.insert(removed, descendant)
		end
		forEachAncestor(oldParent, function(ancestor)
			for _, instance in removed do
				ancestor.DescendantRemoving:Fire(instance)
			end
		end)
		local index = table.find(oldParent._children, self)
		if index then
			table.remove(oldParent._children, index)
		end
	end

	self.Parent = newParent

	if newParent then
		table.insert(newParent._children, self)
		local added = { self }
		for _, descendant in self:GetDescendants() do
			table.insert(added, descendant)
		end
		forEachAncestor(newParent, function(ancestor)
			for _, instance in added do
				ancestor.DescendantAdded:Fire(instance)
			end
		end)
	end

	fireAncestryChanged(self, newParent)
end

function FakeInstance:Destroy()
	self.Destroyed = true
	self:setParent(nil)
end

return FakeInstance
