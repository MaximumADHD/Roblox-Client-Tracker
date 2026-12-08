--!strict
-- Server CoreScript that disables skinning on character joints when a UGC emote
-- with significant bone translation is playing.
--
-- Gated by DFFlag WeldRigidEnableSkinningProperty (for Weld/RigidConstraint)
-- and DFFlag JointEnableSkinningProperty (for Motor6D/AnimationConstraint/BallSocketConstraint).
--
-- The logic lives in Modules/Server/EmoteSkinning/EmoteSkinningController so it can be
-- unit tested; this script wires in the real services. ServerStarterScript only loads it
-- when FFlagEmoteSkinningDisableEnabled is on.

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local InsertService = game:GetService("InsertService")

local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local EmoteSkinningController = require(RobloxGui.Modules.Server.EmoteSkinning.EmoteSkinningController) :: any

EmoteSkinningController.new({
	Players = Players,
	InsertService = InsertService,
}).start()
