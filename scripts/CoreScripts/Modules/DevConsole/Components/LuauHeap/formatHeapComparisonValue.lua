--!strict
local CorePackages = game:GetService("CorePackages")
local Foundation = require(CorePackages.Packages.Foundation)

local function formatHeapComparisonValue(value: number, baseline: number?, tokens: Foundation.Tokens): string
	if baseline == nil or value == baseline then
		return string.format("%.0f", value)
	end
	local color = if value < baseline then tokens.Color.System.Success else tokens.Color.System.Alert
	return string.format(
		'%d <font color="#%s">(%s%d)</font>',
		value,
		color.Color3:ToHex(),
		if value < baseline then "" else "+",
		value - baseline
	)
end

return formatHeapComparisonValue
