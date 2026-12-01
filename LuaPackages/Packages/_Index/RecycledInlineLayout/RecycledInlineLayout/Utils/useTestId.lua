--!strict
local Root = script:FindFirstAncestor("RecycledInlineLayout")
local Packages = Root.Parent

local CollectionService = game:GetService("CollectionService")

local React = require(Packages.React)

-- The tag Foundation's testId prop sets and testing libraries' getByTestId finds.
local PREFIX = "data-testid="

-- Tags the Instances behind `refs` with a Leaf's or Span's testId Binding, as Foundation's testId
-- prop would, without rendering: a recycled view moving to content with another testId never
-- renders. With `count`, only the first `count` refs are tagged, e.g. a Decoration's rows that
-- exist, so hidden ones can't match a query. Runs after every render, since a render can swap the
-- Instances behind the refs.
local function useTestId(
	testId: React.Binding<string?>,
	refs: { { current: Instance? } },
	count: React.Binding<number>?
)
	React.useLayoutEffect(function(): () -> ()
		local source: React.Binding<any> = if count ~= nil
			then React.joinBindings({ id = testId, count = count })
			else testId:map(function(id: string?)
				return { id = id }
			end)
		local tagged: { [Instance]: string } = {}
		local function apply(current: { id: string?, count: number? })
			for index, ref in refs do
				local instance = ref.current
				local value = if current.count == nil or index <= current.count then current.id else nil
				if instance ~= nil and tagged[instance] ~= value then
					if tagged[instance] ~= nil then
						CollectionService:RemoveTag(instance, PREFIX .. tagged[instance])
					end
					tagged[instance] = value :: any
					if value ~= nil then
						CollectionService:AddTag(instance, PREFIX .. value)
					end
				end
			end
		end
		apply(source:getValue())
		local disconnect = React.__subscribeToBinding(source, apply)
		return function()
			disconnect()
			for instance, value in tagged do
				CollectionService:RemoveTag(instance, PREFIX .. value)
			end
		end
	end)
end

return useTestId
