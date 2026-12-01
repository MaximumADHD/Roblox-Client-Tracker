local CorePackages = game:GetService("CorePackages")
local AppStorageService = game:GetService("AppStorageService")
local CoreGui = game:GetService("CoreGui")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local expect = JestGlobals.expect
local it = JestGlobals.it
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach

local APP_STORAGE_KEY = "HasSeenFirstSpawnEffect"
local hasRequiredEngineFeatures = game:GetEngineFeature("SpawnEffectPlayedSignal")
	and game:GetEngineFeature("HasSeenFirstSpawnEffect")

describe("SpawnEffectTooltip init", function()
	it("SHOULD export a function", function()
		local init = require(script.Parent)
		expect(type(init)).toBe("function")
	end)

	it("SHOULD return early when required engine features are unavailable", function()
		local init = require(script.Parent)
		if hasRequiredEngineFeatures then
			return
		end

		init()

		local tooltipGui = CoreGui:FindFirstChild("SpawnEffectTooltip")
		expect(tooltipGui).toBeNil()
	end)

	if hasRequiredEngineFeatures then
		beforeEach(function()
			pcall(function()
				AppStorageService:SetItem(APP_STORAGE_KEY, "")
				AppStorageService:Flush()
			end)
		end)

		afterEach(function()
			pcall(function()
				AppStorageService:SetItem(APP_STORAGE_KEY, "")
				AppStorageService:Flush()
			end)
			local tooltipGui = CoreGui:FindFirstChild("SpawnEffectTooltip")
			if tooltipGui then
				tooltipGui:Destroy()
			end
		end)

		it("SHOULD not show tooltip when it has already been seen", function()
			pcall(function()
				AppStorageService:SetItem(APP_STORAGE_KEY, "true")
				AppStorageService:Flush()
			end)

			local init = require(script.Parent)
			init()

			local tooltipGui = CoreGui:FindFirstChild("SpawnEffectTooltip")
			expect(tooltipGui).toBeNil()
		end)

		it("SHOULD not show tooltip immediately when it has not been seen", function()
			local init = require(script.Parent)
			init()

			local tooltipGui = CoreGui:FindFirstChild("SpawnEffectTooltip")
			expect(tooltipGui).toBeNil()
		end)
	end
end)
