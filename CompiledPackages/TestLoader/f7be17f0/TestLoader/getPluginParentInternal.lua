local plugin = script:FindFirstAncestorWhichIsA("Plugin")
if plugin == nil then
	-- The DeveloperStorybook embed clones TestLoader into a running place, where
	-- there is no Plugin ancestor to search down from.
	return script:FindFirstAncestor("Packages").Parent
end
return plugin:FindFirstChild("Packages", true).Parent
