local Framework = script:FindFirstAncestor("UI").Parent
local Roact = require(Framework.Parent.Roact)

local AssetPreview = require(script.Parent)

local Cryo = require(Framework.Parent.Cryo)

local Pane = require(Framework.UI.Components.Pane)
local TextLabel = require(Framework.UI.Components.TextLabel)

return function()
	local model = Instance.new("Model")
	local part = Instance.new("Part")
	part.Parent = model

	local props = {
		AssetData = {
			Asset = {
				TypeId = 10,
				Updated = "6/14/2016 6:43:37 PM",
				Id = 1234,
				AssetGenres = {},
				Description = "Cause heck, why not? \r\n\r\nA pine tree is cool, right? And here is some very long text that I have added specificially to test wrapping.",
				Name = "Pine Tree with a very long name",
				IsEndorsed = true,
				Created = "10/21/2014 8:59:44 PM",
			},
			Creator = {
				Name = "Someone",
				Type = 1,
				Id = 5678,
			},
			Thumbnail = {
				EndpointType = "Avatar",
				Url = "rbxasset://textures/face.png",
				Final = true,
				UserId = 0,
			},
		},
		AssetInstance = model,
		ActionText = "Insert",
		OnClickAction = function() end,
		OnClickCreator = function() end,
		OnClickContext = function() end,
		Favorites = {
			Count = 10500,
			IsFavorited = false,
			OnClick = function() end,
		},
		Voting = {
			UpVotes = 5,
			DownVotes = 4,
		},
		OnVoteUp = function() end,
		OnVoteDown = function() end,
	}

	return {
		Basic = Roact.createElement(Pane, {
			Size = UDim2.fromOffset(368, 700),
		}, {
			AssetPreview = Roact.createElement(
				AssetPreview,
				Cryo.Dictionary.join(props, {
					Size = UDim2.new(0, 368, 1, 0),
				})
			),
		}),

		BasicNoDescription = Roact.createElement(Pane, {
			Size = UDim2.fromOffset(368, 700),
		}, {
			AssetPreview = Roact.createElement(
				AssetPreview,
				Cryo.Dictionary.join(props, {
					Size = UDim2.new(0, 368, 1, 0),
					AssetData = Cryo.Dictionary.join(props.AssetData, {
						Asset = Cryo.Dictionary.join(props.AssetData.Asset, {
							Description = Cryo.None,
						}),
					}),
				})
			),
		}),

		BasicVideo = Roact.createElement(Pane, {
			Size = UDim2.fromOffset(368, 700),
		}, {
			AssetPreview = Roact.createElement(
				AssetPreview,
				Cryo.Dictionary.join(props, {
					Size = UDim2.new(0, 368, 1, 0),
					AssetData = Cryo.Dictionary.join(props.AssetData, {
						Asset = Cryo.Dictionary.join(props.AssetData.Asset, {
							Id = 5608250999,
							TypeId = Enum.AssetType.Video.Value,
						}),
					}),
				})
			),
		}),

		BasicWithISODates = Roact.createElement(Pane, {
			Size = UDim2.fromOffset(368, 700),
		}, {
			AssetPreview = Roact.createElement(
				AssetPreview,
				Cryo.Dictionary.join(props, {
					Size = UDim2.new(0, 368, 1, 0),
					AssetData = Cryo.Dictionary.join(props.AssetData, {
						Asset = Cryo.Dictionary.join(props.AssetData.Asset, {
							Created = "2014-10-21T08:59:44Z",
							Updated = "2016-06-14T18:43:37Z",
						}),
					}),
				})
			),
		}),

		BasicWithRawDates = Roact.createElement(Pane, {
			Size = UDim2.fromOffset(368, 700),
		}, {
			AssetPreview = Roact.createElement(
				AssetPreview,
				Cryo.Dictionary.join(props, {
					Size = UDim2.new(0, 368, 1, 0),
					AssetData = Cryo.Dictionary.join(props.AssetData, {
						Asset = Cryo.Dictionary.join(props.AssetData.Asset, {
							CreatedRaw = "/Date(1413925184257)/",
							UpdatedRaw = "/Date(1413925184257)/",
						}),
					}),
				})
			),
		}),

		BasicWithDescriptionLinks = Roact.createElement(Pane, {
			Size = UDim2.fromOffset(368, 700),
		}, {
			AssetPreview = Roact.createElement(
				AssetPreview,
				Cryo.Dictionary.join(props, {
					Size = UDim2.new(0, 368, 1, 0),
					AssetData = Cryo.Dictionary.join(props.AssetData, {
						Asset = Cryo.Dictionary.join(props.AssetData.Asset, {
							Description = "See the web marketplace at https://create.roblox.com/marketplace",
						}),
					}),
				})
			),
		}),

		NoVoting = Roact.createElement(Pane, {
			Size = UDim2.fromOffset(368, 700),
		}, {
			AssetPreview = Roact.createElement(
				AssetPreview,
				Cryo.Dictionary.join(props, {
					Size = UDim2.new(0, 368, 1, 0),
					Voting = Cryo.None,
				})
			),
		}),

		Scrolling = Roact.createElement(Pane, {
			Size = UDim2.fromOffset(368, 500),
		}, {
			AssetPreview = Roact.createElement(
				AssetPreview,
				Cryo.Dictionary.join(props, {
					Size = UDim2.new(0, 368, 1, 0),
				})
			),
		}),

		FontFamily = Roact.createElement(Pane, {
			Size = UDim2.fromOffset(368, 700),
		}, {
			AssetPreview = Roact.createElement(
				AssetPreview,
				Cryo.Dictionary.join(props, {
					Size = UDim2.new(0, 368, 1, 0),
					AssetData = Cryo.Dictionary.join(props.AssetData, {
						Asset = Cryo.Dictionary.join(props.AssetData.Asset, {
							Id = 8836875837,
							TypeId = Enum.AssetType.FontFamily.Value,
						}),
					}),
				})
			),
		}),

		Narrow = Roact.createElement(Pane, {
			Size = UDim2.fromOffset(207, 750),
		}, {
			AssetPreview = Roact.createElement(
				AssetPreview,
				Cryo.Dictionary.join(props, {
					Size = UDim2.new(0, 207, 1, 0),
				})
			),
		}),

		Footer = Roact.createElement(Pane, {
			Size = UDim2.fromOffset(207, 750),
		}, {
			AssetPreview = Roact.createElement(
				AssetPreview,
				Cryo.Dictionary.join(props, {
					Size = UDim2.new(0, 207, 1, 0),
					RenderFooter = function(props)
						return Roact.createElement(
							TextLabel,
							Cryo.Dictionary.join(props, {
								Text = "Hello world from Footer",
								Size = UDim2.fromScale(1, 0),
							})
						)
					end,
				})
			),
		}),
	}
end
