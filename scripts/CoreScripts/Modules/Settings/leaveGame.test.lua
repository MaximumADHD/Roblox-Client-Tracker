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
end)
