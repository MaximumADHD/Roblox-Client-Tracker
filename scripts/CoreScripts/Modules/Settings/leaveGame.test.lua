local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local mockLeaveExperienceWithReason = jest.fn()
jest.mock(CorePackages.Workspace.Packages.ExperienceService, function()
	return {
		ExperienceService = {
			LeaveExperienceWithReason = function(_self, reason)
				mockLeaveExperienceWithReason(reason)
			end,
		},
	}
end)

-- VoiceChatServiceManager waits for Players.LocalPlayer while loading, and a failed join can
-- show its error prompt before the player exists.
local voiceChatServiceManagerLoaded = false
local mockReportVoiceVolumeImpressions = jest.fn()
jest.mock(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager, function()
	voiceChatServiceManagerLoaded = true
	return {
		default = {
			ReportVoiceVolumeImpressionsIfNeeded = function()
				mockReportVoiceVolumeImpressions()
			end,
		},
	}
end)

-- PerfUtils.leavingGame waits for LocalPlayer through isNewInGameMenuEnabled.
local mockLeavingGame = jest.fn()
jest.mock(RobloxGui.Modules.Common.PerfUtils, function()
	return {
		leavingGame = function()
			mockLeavingGame()
		end,
	}
end)

local leaveGame = require(RobloxGui.Modules.Settings.leaveGame)
local FFlagLeaveGameButtonKeepsFocusWhileLeaving =
	require(RobloxGui.Modules.Settings.Flags.FFlagLeaveGameButtonKeepsFocusWhileLeaving)

describe("leaveGame", function()
	-- Only the reason branch is exercised: the others shut down or natively exit the DataModel
	-- the suite runs in.
	it("SHOULD leave through ExperienceService with the reason WHEN a leave reason is given", function()
		leaveGame(false, {
			leaveReason = "Logout",
			inhibitAppRating = true,
			telemetryFields = {},
		})

		expect(mockLeaveExperienceWithReason).toHaveBeenCalledTimes(1)
		expect(mockLeaveExperienceWithReason).toHaveBeenCalledWith("Logout")
	end)

	describe("the selected button", function()
		local screenGui: ScreenGui
		local selectedButton: TextButton

		beforeEach(function()
			-- GuiService only selects a GuiObject that is under PlayerGui in this suite.
			local localPlayer = Players.LocalPlayer
			assert(localPlayer, "LocalPlayer must exist to select a button")
			screenGui = Instance.new("ScreenGui")
			screenGui.Name = "LeaveGameSelectionTestGui"
			selectedButton = Instance.new("TextButton")
			selectedButton.Size = UDim2.fromOffset(100, 40)
			selectedButton.Parent = screenGui
			screenGui.Parent = localPlayer:WaitForChild("PlayerGui")
			GuiService.SelectedCoreObject = selectedButton
			expect(GuiService.SelectedCoreObject).toBe(selectedButton)
		end)

		afterEach(function()
			GuiService.SelectedCoreObject = nil
			screenGui:Destroy()
			mockLeaveExperienceWithReason.mockClear()
		end)

		it("SHOULD clear the selection WHEN the caller does not keep it", function()
			leaveGame(false, {
				leaveReason = "Logout",
				inhibitAppRating = true,
				telemetryFields = {},
			})

			expect(GuiService.SelectedCoreObject).toBeNil()
		end)

		if FFlagLeaveGameButtonKeepsFocusWhileLeaving then
			it("SHOULD keep the selection WHEN the caller keeps it", function()
				leaveGame(false, {
					leaveReason = "Logout",
					inhibitAppRating = true,
					telemetryFields = {},
					keepSelection = true,
				})

				expect(GuiService.SelectedCoreObject).toBe(selectedButton)
			end)
		else
			it("SHOULD clear the selection WHEN the caller asks to keep it", function()
				leaveGame(false, {
					leaveReason = "Logout",
					inhibitAppRating = true,
					telemetryFields = {},
					keepSelection = true,
				})

				expect(GuiService.SelectedCoreObject).toBeNil()
			end)
		end
	end)

	describe("without a LocalPlayer", function()
		local previousFlags = {}

		local function setFlag(name: string, value: boolean)
			local previous = game:SetFastFlagForTesting(name, value)
			if previousFlags[name] == nil then
				previousFlags[name] = previous
			end
		end

		local function requireFreshLeaveGame(helperFlag: boolean, pioneer: boolean)
			setFlag("ErrorPromptUseLeaveGameHelper2", helperFlag)
			setFlag("DebugEnablePioneerUX", pioneer)
			jest.resetModules()
			voiceChatServiceManagerLoaded = false
			return require(RobloxGui.Modules.Settings.leaveGame)
		end

		beforeEach(function()
			setFlag("VoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry", true)
			setFlag("EnableInGameMenuDurationLogger", true)
			mockReportVoiceVolumeImpressions.mockClear()
			mockLeavingGame.mockClear()
		end)

		afterEach(function()
			for name, value in previousFlags do
				game:SetFastFlagForTesting(name, value)
			end
			table.clear(previousFlags)
			jest.resetModules()
		end)

		it("SHOULD NOT load VoiceChatServiceManager on require WHEN the helper flag is on", function()
			requireFreshLeaveGame(true, false)

			expect(voiceChatServiceManagerLoaded).toBe(false)
		end)

		it("SHOULD NOT load VoiceChatServiceManager on require WHEN launched from Pioneer", function()
			requireFreshLeaveGame(false, true)

			expect(voiceChatServiceManagerLoaded).toBe(false)
		end)

		-- The allOn leg cannot turn these flags off, so only the default leg reaches this branch.
		if not game:GetFastFlag("ErrorPromptUseLeaveGameHelper2") and not game:GetFastFlag("EnablePioneerUX") then
			it("SHOULD load VoiceChatServiceManager on require WHEN the flag is off outside Pioneer", function()
				requireFreshLeaveGame(false, false)

				expect(voiceChatServiceManagerLoaded).toBe(true)
			end)
		end

		it("SHOULD skip menu session and voice telemetry WHEN the caller skips session telemetry", function()
			local freshLeaveGame = requireFreshLeaveGame(true, false)

			freshLeaveGame(false, {
				leaveReason = "Logout",
				inhibitAppRating = true,
				telemetryFields = {},
				skipSessionTelemetry = true,
			})

			expect(voiceChatServiceManagerLoaded).toBe(false)
			expect(mockReportVoiceVolumeImpressions).never.toHaveBeenCalled()
			expect(mockLeavingGame).never.toHaveBeenCalled()
		end)

		it("SHOULD report menu session and voice telemetry WHEN the caller does not skip session telemetry", function()
			local freshLeaveGame = requireFreshLeaveGame(true, false)

			freshLeaveGame(false, {
				leaveReason = "Logout",
				inhibitAppRating = true,
				telemetryFields = {},
			})

			expect(mockReportVoiceVolumeImpressions).toHaveBeenCalledTimes(1)
			expect(mockLeavingGame).toHaveBeenCalledTimes(1)
		end)
	end)
end)
