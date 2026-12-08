--!nonstrict
-- Minimal synchronous signal used by FacialAnimationStreaming test fakes.
-- Listeners run inline on Fire, so tests can assert immediately afterwards.

local function createFakeSignal()
	local listeners = {}
	local signal = {}

	function signal:Connect(callback)
		local connection = { Connected = true }
		listeners[connection] = callback
		function connection.Disconnect()
			connection.Connected = false
			listeners[connection] = nil
		end
		return connection
	end
	signal.connect = signal.Connect

	function signal:Fire(...)
		local snapshot = {}
		for connection, callback in listeners do
			snapshot[connection] = callback
		end
		for connection, callback in snapshot do
			if connection.Connected then
				callback(...)
			end
		end
	end

	function signal:getListenerCount()
		local count = 0
		for _ in listeners do
			count += 1
		end
		return count
	end

	return signal
end

return createFakeSignal
