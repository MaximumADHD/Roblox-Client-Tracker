-- Server runner for the CCL Animate, the Animate script the CCL (Character Controller Library) / AbilityManager provides. RunContext=Legacy (`.legacyServer`) so it runs
-- per-character once cloned into the live character in Workspace (matching AbilityManagerActor/
-- ServerInitialize), NOT as a StarterCharacterScripts template. Mirrors the engine's RunAnimate.Server.
--
-- Always calls setupAnimation; the module's per-frame dual-mode gate scopes drawing to instances the
-- server actually simulates (under Server Authority), and skips characters owned by a predicting client
-- (under Client Authority the owning client drives locally). setupAnimation also creates the replicated
-- EmoteAction. No workspace.AuthorityMode read here; prediction status scopes what the server drives.
require(script.Parent).setupAnimation(script.Parent.Parent)
