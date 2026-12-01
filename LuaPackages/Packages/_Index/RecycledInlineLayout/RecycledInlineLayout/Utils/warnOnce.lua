--!strict
local warned: { [string]: boolean } = {}

-- For warnings about input that would otherwise repeat on every render or layout pass.
local function warnOnce(message: string)
	if not warned[message] then
		warned[message] = true
		warn(message)
	end
end

return warnOnce
