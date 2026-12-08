--[[
	Creates and caches the shared IEC publish prompt store.
	Consumers pass false for an untracked store read, then subscribe to individual signal getters.
]]
local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local createIECPublishPromptStore = require(script.createIECPublishPromptStore)

return Signals.createComputed(createIECPublishPromptStore)
