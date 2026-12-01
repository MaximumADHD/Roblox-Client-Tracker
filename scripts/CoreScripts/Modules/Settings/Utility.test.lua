--!nonstrict
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local Rhodium = require(CorePackages.Packages.Dev.Rhodium)
local TestUtils = require(CorePackages.Workspace.Packages.TestUtils)
local waitForEvents = TestUtils.DeferredLuaHelpers.waitForEvents
local waitUntil = TestUtils.waitUntil

local FFlagAddFromUserToIndexChanged = require(script.Parent.Flags.FFlagAddFromUserToIndexChanged)
local FFlagUIScaleEngineOptions = require(CorePackages.Workspace.Packages.SharedFlags).FFlagUIScaleEngineOptions
local FFlagUIScaleSliderImprovements = require(script.Parent.Flags.FFlagUIScaleSliderImprovements)
local FFlagEnablePioneerIGMAccountSection = require(script.Parent.Flags.FFlagEnablePioneerIGMAccountSection)

local utility = require(script.Parent.Utility)

local STEP_COUNT = 7

local function createSlider(startStep: number)
	local slider = utility:CreateNewSlider(STEP_COUNT, startStep)
	local leftButton = slider.SliderFrame:FindFirstChild("LeftButton", true)
	local rightButton = slider.SliderFrame:FindFirstChild("RightButton", true)
	return slider, leftButton, rightButton
end

describe("Settings slider", function()
	it("keeps the regular slider behavior without enabled steps", function()
		local slider, leftButton, rightButton = createSlider(1)
		slider:SetValue(4)
		expect(slider:GetValue()).toBe(4)
		expect(leftButton.Visible).toBe(true)
		expect(rightButton.Visible).toBe(true)
	end)

	if not FFlagUIScaleEngineOptions then
		it("ignores enabled steps", function()
			local slider, leftButton, rightButton = createSlider(4)
			slider:SetEnabledSteps({ true, true, true, true, false, false, false })
			slider:SetValue(6)
			expect(slider:GetValue()).toBe(6)
			expect(leftButton.Visible).toBe(true)
			expect(rightButton.Visible).toBe(true)
		end)
	end
end)

-- The flag also requires the Responsive Units engine features, so these run only on engines that have them.
if FFlagUIScaleEngineOptions then
	describe("Settings slider enabled steps", function()
		it("shows both arrows when enabled steps lie on both sides", function()
			local slider, leftButton, rightButton = createSlider(4)
			slider:SetEnabledSteps({ true, true, true, true, true, false, false })
			expect(leftButton.Visible).toBe(true)
			expect(rightButton.Visible).toBe(true)
		end)

		it("hides the arrow toward a range of disabled steps", function()
			local slider, leftButton, rightButton = createSlider(4)
			slider:SetEnabledSteps({ true, true, true, true, false, false, false })
			expect(leftButton.Visible).toBe(true)
			expect(rightButton.Visible).toBe(false)
		end)

		it("dims a selected step that is disabled", function()
			local slider = createSlider(1)
			slider:SetEnabledSteps({ true, true, true, true, false, false, false })
			slider:SetValue(7)
			expect(slider.Steps[4].BackgroundTransparency).toBe(0)
			expect(slider.Steps[6].BackgroundTransparency).toBeCloseTo(0.8)
			expect(slider.Steps[7].BackgroundTransparency).toBeCloseTo(
				if FFlagUIScaleSliderImprovements then 0.8 else 0
			)
		end)

		it("keeps a programmatic value on a disabled step", function()
			local slider = createSlider(1)
			slider:SetEnabledSteps({ true, true, false, false, false, false, false })
			slider:SetValue(3)
			expect(slider:GetValue()).toBe(3)
		end)

		if FFlagUIScaleSliderImprovements then
			-- Only a held step press waits for its release; programmatic updates still notify at once.
			it("notifies a programmatic value at once", function()
				local slider = createSlider(1)
				slider:SetEnabledSteps({ true, true, true, true, true, true, true })
				local notified = {}
				slider.ValueChanged:connect(function(value)
					table.insert(notified, value)
				end)
				slider:SetValue(5)
				expect(notified).toEqual({ 5 })
			end)
		end
	end)
end

describe("CreateSelector", function()
	local screenGui
	local selector
	local onIndexChanged
	local connection

	beforeEach(function()
		screenGui = Instance.new("ScreenGui")
		screenGui.Name = "UtilityCreateSelectorTest"
		screenGui.DisplayOrder = 1000
		screenGui.IgnoreGuiInset = true
		local container = Instance.new("Frame")
		container.Size = UDim2.fromOffset(500, 100)
		container.Parent = screenGui

		selector = utility:CreateNewSelector({ "Disconnected", "Connected" }, 1)
		selector.SelectorFrame.Parent = container
		screenGui.Parent = CoreGui

		onIndexChanged = jest.fn()
		connection = selector.IndexChanged:Connect(function(...)
			onIndexChanged(...)
		end)

		local autoSelectButton = selector.SelectorFrame:FindFirstChild("AutoSelectButton")
		waitUntil(function()
			return autoSelectButton.AbsoluteSize.X > 0
		end)
	end)

	afterEach(function()
		connection:Disconnect()
		screenGui:Destroy()
	end)

	if FFlagAddFromUserToIndexChanged then
		it("SHOULD fire IndexChanged with fromUser false WHEN the selection is set programmatically", function()
			selector:SetSelectionIndex(2)
			waitForEvents()

			expect(onIndexChanged).toHaveBeenCalledWith(2, false)
		end)

		it("SHOULD fire IndexChanged with fromUser true WHEN the user clicks the selection to cycle it", function()
			Rhodium.Element.new(selector.SelectorFrame:FindFirstChild("AutoSelectButton")):click()

			waitUntil(function()
				return #onIndexChanged.mock.calls > 0
			end)
			expect(onIndexChanged).toHaveBeenCalledWith(2, true)
		end)

		it("SHOULD fire IndexChanged with fromUser true WHEN the user clicks an arrow", function()
			Rhodium.Element.new(selector.SelectorFrame:FindFirstChild("RightButton")):click()

			waitUntil(function()
				return #onIndexChanged.mock.calls > 0
			end)
			expect(onIndexChanged).toHaveBeenCalledWith(2, true)
		end)
	else
		it("SHOULD fire IndexChanged with only the index WHEN the selection is set programmatically", function()
			selector:SetSelectionIndex(2)
			waitForEvents()

			expect(onIndexChanged).toHaveBeenCalledWith(2)
		end)

		it("SHOULD fire IndexChanged with only the index WHEN the user clicks the selection", function()
			Rhodium.Element.new(selector.SelectorFrame:FindFirstChild("AutoSelectButton")):click()

			waitUntil(function()
				return #onIndexChanged.mock.calls > 0
			end)
			expect(onIndexChanged).toHaveBeenCalledWith(2)
		end)
	end
end)

describe("AddNewRowObject", function()
	local function createPage()
		local addedRows = {}
		local page = {
			Page = Instance.new("Frame"),
			AddRow = function(_self, rowFrame, rowLabel, valueChanger)
				table.insert(addedRows, { frame = rowFrame, label = rowLabel, valueChanger = valueChanger })
			end,
		}
		return page, addedRows
	end

	it("renders the label directly in the row when no description is given", function()
		local page, addedRows = createPage()
		local rowObject = Instance.new("TextButton")
		local row = utility:AddNewRowObject(page, "Thing", rowObject)

		local label = row:FindFirstChild("ThingLabel")
		assert(label, "expected the row label to be a direct child of the row")
		expect(label.Text).toBe("Thing")
		expect(row:FindFirstChild("ThingRowLabelAndDescriptionFrame")).toBeNil()
		expect(row:FindFirstChild("ThingDescription", true)).toBeNil()
		expect(rowObject.Parent).toBe(row)
		expect(addedRows[1].label).toBe(label)
	end)

	if FFlagEnablePioneerIGMAccountSection then
		it("stacks the label and the description when a description is given", function()
			local page, addedRows = createPage()
			local rowObject = Instance.new("TextButton")
			local row = utility:AddNewRowObject(page, "Thing", rowObject, nil, nil, "Some details.")

			local labelAndDescription = row:FindFirstChild("ThingRowLabelAndDescriptionFrame")
			assert(labelAndDescription, "expected a label and description frame")
			local label = labelAndDescription:FindFirstChild("ThingLabel") :: TextLabel
			local description = labelAndDescription:FindFirstChild("ThingDescription") :: TextLabel
			expect(label.Text).toBe("Thing")
			expect(description.Text).toBe("Some details.")
			expect(label.LayoutOrder < description.LayoutOrder).toBe(true)
			expect(rowObject.Parent).toBe(row)
			expect(addedRows[1].label).toBe(label)
		end)
	end
end)
