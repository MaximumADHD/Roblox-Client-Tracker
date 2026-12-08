--!nonstrict
-- Stand-in for FaceAnimatorService. Properties are plain fields so production
-- reads (`FaceAnimatorService.VideoAnimationEnabled`) work unchanged; tests
-- write them through `set`, which fires GetPropertyChangedSignal listeners
-- synchronously so assertions do not depend on deferred signal scheduling.

local createFakeSignal = require(script.Parent.createFakeSignal)

local FakeFaceAnimatorService = {}
FakeFaceAnimatorService.__index = FakeFaceAnimatorService

function FakeFaceAnimatorService.new()
	return setmetatable({
		VideoAnimationEnabled = false,
		AudioAnimationEnabled = false,
		_signals = {},
	}, FakeFaceAnimatorService)
end

function FakeFaceAnimatorService:GetPropertyChangedSignal(propertyName)
	if not self._signals[propertyName] then
		self._signals[propertyName] = createFakeSignal()
	end
	return self._signals[propertyName]
end

function FakeFaceAnimatorService:set(propertyName, value)
	if self[propertyName] == value then
		return
	end
	self[propertyName] = value
	local signal = self._signals[propertyName]
	if signal then
		signal:Fire()
	end
end

function FakeFaceAnimatorService:getListenerCount(propertyName)
	local signal = self._signals[propertyName]
	return if signal then signal:getListenerCount() else 0
end

return FakeFaceAnimatorService
