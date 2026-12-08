-- Routes EmoteHelper's loop timeout and chat transition delay through the injectable
-- EmoteHelper.wait so tests can drive them with Jest fake timers.
return game:DefineFastFlag("EmoteHelperInjectableWait", false)
