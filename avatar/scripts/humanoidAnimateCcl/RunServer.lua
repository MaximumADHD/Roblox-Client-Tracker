-- Starts Animate on the server for this character. Each step, Animate drives only a character the server simulates
-- (under Server Authority); a character whose owning client drives it is left to that client. Animate also creates the
-- player's replicated EmoteAction here.
require(script.Parent).setupAnimation(script.Parent.Parent)
