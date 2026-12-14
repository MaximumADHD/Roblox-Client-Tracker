local _, SignalsSchedulerResetStateAfterErrors = xpcall(function()
	return game:DefineFastFlag("SignalsSchedulerResetStateAfterErrors", false)
end, function()
	return true
end)

local _, SignalsEffectCleanup = xpcall(function()
	return game:DefineFastFlag("SignalsEffectCleanup", false)
end, function()
	return true
end)

local _, SignalsCompactSignal = xpcall(function()
	return game:DefineFastFlag("SignalsCompactSignal", false)
end, function()
	return true
end)

local _, SignalsCompactComputed = xpcall(function()
	return game:DefineFastFlag("SignalsCompactComputed", false)
end, function()
	return true
end)

local _, SignalsCompactEffect = xpcall(function()
	return game:DefineFastFlag("SignalsCompactEffect", false)
end, function()
	return true
end)

return {
	SignalsSchedulerResetStateAfterErrors = SignalsSchedulerResetStateAfterErrors,
	SignalsEffectCleanup = SignalsEffectCleanup,
	SignalsCompactSignal = SignalsCompactSignal,
	SignalsCompactComputed = SignalsCompactComputed,
	SignalsCompactEffect = SignalsCompactEffect,
}
