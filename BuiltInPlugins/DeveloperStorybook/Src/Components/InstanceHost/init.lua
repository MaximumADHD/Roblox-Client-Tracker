local function makeInstanceHost(Roact)
	local InstanceHost = Roact.PureComponent:extend("InstanceHost")

	-- This factory binds the class to the story's Roact runtime; it is not a rendered component.
	-- lute-lint-ignore(noNestedReactDefinitions)
	function InstanceHost:init()
		self.ref = Roact.createRef()
	end

	function InstanceHost:didMount()
		-- Pcall to prevent errors from being thrown after the Instance has been destroyed
		pcall(function()
			self.props.Instance.Parent = self.ref.current
		end)
	end

	-- The render method must use the same Roact runtime as the class.
	-- lute-lint-ignore(noNestedReactDefinitions)
	function InstanceHost:render()
		return Roact.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			[Roact.Ref or "ref"] = self.ref,
		})
	end

	return InstanceHost
end

return makeInstanceHost
