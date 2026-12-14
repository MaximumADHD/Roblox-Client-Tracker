--!strict
-- Whether vrService's session is presented flat (the game on a quad, aimed at with a laser): the session is active, but
-- the stereo VREnabled is false. False for a nil vrService, which callers pass when the flag or the
-- VRFlatPresentationModeAvailable engine feature is off; older engines have no VRService.VRSessionActive.
return function(vrService: VRService?): boolean
	return vrService ~= nil and vrService.VRSessionActive and not vrService.VREnabled
end
