--!nonstrict
-- Fake Instance tree for AvatarMood tests. It models the Instance API the mood
-- controller relies on: class checks, child lookup, and ChildAdded/ChildRemoved/
-- DescendantAdded/DescendantRemoving/Changed. DescendantRemoving fires while the
-- descendant is still parented, matching the engine.

local createFakeSignal = require(script.Parent.createFakeSignal)

local CLASS_ANCESTRY = {
	MeshPart = { "BasePart" },
	Part = { "BasePart" },
	LocalScript = { "BaseScript" },
}

local FakeInstance = {}
FakeInstance.__index = FakeInstance

function FakeInstance.new(className, name)
	return setmetatable({
		ClassName = className,
		Name = name or className,
		Parent = nil,
		_children = {},
		ChildAdded = createFakeSignal(),
		ChildRemoved = createFakeSignal(),
		DescendantAdded = createFakeSignal(),
		DescendantRemoving = createFakeSignal(),
		Changed = createFakeSignal(),
	}, FakeInstance)
end

function FakeInstance:IsA(className)
	if self.ClassName == className or className == "Instance" then
		return true
	end
	local ancestry = CLASS_ANCESTRY[self.ClassName]
	return ancestry ~= nil and table.find(ancestry, className) ~= nil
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

function FakeInstance:FindFirstChild(name)
	for _, child in self._children do
		if child.Name == name then
			return child
		end
	end
	return nil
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

local function subtree(instance)
	local nodes = { instance }
	for _, descendant in instance:GetDescendants() do
		table.insert(nodes, descendant)
	end
	return nodes
end

local function forEachAncestor(node, callback)
	while node do
		callback(node)
		node = node.Parent
	end
end

function FakeInstance:setParent(newParent)
	local oldParent = self.Parent
	if oldParent == newParent then
		return
	end

	if oldParent then
		local removed = subtree(self)
		forEachAncestor(oldParent, function(ancestor)
			for _, instance in removed do
				ancestor.DescendantRemoving:Fire(instance)
			end
		end)
		table.remove(oldParent._children, table.find(oldParent._children, self))
		self.Parent = nil
		oldParent.ChildRemoved:Fire(self)
	end

	self.Parent = newParent

	if newParent then
		table.insert(newParent._children, self)
		newParent.ChildAdded:Fire(self)
		local added = subtree(self)
		forEachAncestor(newParent, function(ancestor)
			for _, instance in added do
				ancestor.DescendantAdded:Fire(instance)
			end
		end)
	end
end

function FakeInstance:setProperty(name, value)
	self[name] = value
	self.Changed:Fire(name)
end

function FakeInstance:Destroy()
	self.Destroyed = true
	self:setParent(nil)
end

return FakeInstance
