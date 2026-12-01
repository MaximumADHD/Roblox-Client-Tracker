type RunServiceWithArchitecture = { GetRobloxArchitecture: (unknown) -> unknown }

-- Returns "/<arch>" (e.g. "/arm64") for the server's Help menu version string, or "" if the architecture is unavailable.
-- Callers gate on the RunServiceGetRobloxArchitectureEnabled engine feature; the pcall still covers its flag being
-- turned off after the caller read it, which makes GetRobloxArchitecture throw.
return function(runService: RunService): string
	local success, architecture = pcall(function()
		-- GetRobloxArchitecture is not in the engine type definitions yet.
		return ((runService :: unknown) :: RunServiceWithArchitecture):GetRobloxArchitecture()
	end)
	if success and type(architecture) == "string" and architecture ~= "" then
		return "/" .. architecture
	end
	return ""
end
