local Root = script:FindFirstAncestor("ChromeShared")

local CorePackages = game:GetService("CorePackages")
local SignalLib = require(CorePackages.Workspace.Packages.AppCommonLib)
local Signal = SignalLib.Signal

local ChromePackage = require(CorePackages.Workspace.Packages.Chrome)

local ViewportUtil = require(Root.Service.ViewportUtil)
local Constants = require(Root.Unibar.Constants)

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagChromeWindowSignalConstraintsToggle = SharedFlags.FFlagChromeWindowSignalConstraintsToggle
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

export type WindowSizeSignal = ChromePackage.WindowSizeSignal

-- returned constrained window size for mobile devices depending on if portrait or landscape
local function getConstrainedWindowSize(width: number, height: number, ignoreConstraints: boolean?): UDim2
	local isMobile = ViewportUtil.mobileDevice:get()
	local screenSize = ViewportUtil.screenSize:get()
	local isPortrait = screenSize.Y > screenSize.X

	local newWidth = width
	local newHeight = height

	-- TODO support constraints on other device types
	if isMobile and (not FFlagChromeWindowSignalConstraintsToggle or not ignoreConstraints) then
		if isPortrait then
			newHeight = math.min(height, Constants.MAX_HEIGHT_PORTRAIT)
			newWidth = math.min(width, Constants.MAX_WIDTH_PORTRAIT)
		elseif not isPortrait then
			newHeight = math.min(height, Constants.MAX_HEIGHT_LANDSCAPE)
			newWidth = math.min(width, Constants.MAX_WIDTH_LANDSCAPE)
		end
	end

	return UDim2.new(0, newWidth, 0, newHeight)
end

local WindowSizeSignal = {}
WindowSizeSignal.__index = WindowSizeSignal

function WindowSizeSignal.new(
	initialWidth: number?,
	initialHeight: number?,
	isLarge: boolean?,
	ignoreConstraints: boolean?
): WindowSizeSignal
	local self = {
		_state = if FFlagChromeWindowSignalConstraintsToggle
			then (getConstrainedWindowSize(
				initialWidth or Constants.DEFAULT_WIDTH,
				initialHeight or Constants.DEFAULT_HEIGHT,
				ignoreConstraints or false
			)) :: UDim2
			else (getConstrainedWindowSize(
				initialWidth or Constants.DEFAULT_WIDTH,
				initialHeight or Constants.DEFAULT_HEIGHT
			)) :: UDim2,
		_isLarge = isLarge or false,
		_ignoreConstraints = if FFlagChromeWindowSignalConstraintsToggle then ignoreConstraints or false else nil,
		_changeSignal = Signal.new(),
	}
	return (setmetatable(self, WindowSizeSignal) :: any) :: WindowSizeSignal
end

function WindowSizeSignal:connect(callback)
	return self._changeSignal:connect(callback)
end

-- Request a window of newWidth by newHeight, clamped to the device max.
-- ignoreConstraints skips that clamp for this request and for later constraint updates,
-- until a request opts back in.
-- The mobile landscape max is smaller than the rectangle beside the side sheet, so this
-- request can opt out. Revisit whether requestSize should clamp sizes at all.
function WindowSizeSignal:requestSize(newWidth: number, newHeight: number, ignoreConstraints: boolean?)
	if FFlagKeepSideSheetOpenBesideMenu then
		self._requestIgnoreConstraints = ignoreConstraints == true
	end

	local newState: UDim2
	if FFlagKeepSideSheetOpenBesideMenu and ignoreConstraints == true then
		newState = UDim2.new(0, newWidth, 0, newHeight)
	elseif FFlagChromeWindowSignalConstraintsToggle then
		newState = getConstrainedWindowSize(newWidth, newHeight, self._ignoreConstraints)
	else
		newState = getConstrainedWindowSize(newWidth, newHeight)
	end

	if self._state :: UDim2 ~= newState then
		self._state = newState
		self._changeSignal:fire(newState)
	end
end

function WindowSizeSignal:toggleIsLarge()
	local isLarge = not self._isLarge
	self._isLarge = isLarge
	self._changeSignal:fire(isLarge)
end

function WindowSizeSignal:get(): UDim2
	return self._state
end

function WindowSizeSignal:getIsLarge(): boolean
	return self._isLarge
end

-- Re-request size when device constraints updated
function WindowSizeSignal:updateConstraints()
	self:requestSize(
		self._state.Width.Offset,
		self._state.Height.Offset,
		if FFlagKeepSideSheetOpenBesideMenu then self._requestIgnoreConstraints else nil
	)
end

return WindowSizeSignal
