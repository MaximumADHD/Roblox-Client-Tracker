return function(host)
	local label = Instance.new("TextLabel")
	label.Name = "LifecycleStory"
	label.Text = "LifecycleStory"
	label.Parent = host
	return function()
		label:Destroy()
	end
end
