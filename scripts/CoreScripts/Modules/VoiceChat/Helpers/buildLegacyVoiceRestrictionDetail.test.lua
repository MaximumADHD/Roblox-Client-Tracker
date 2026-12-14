local CorePackages = game:GetService("CorePackages")

local JestGlobals = require(CorePackages.Packages.Dev.JestGlobals3)
local buildLegacyVoiceRestrictionDetail = require(script.Parent.buildLegacyVoiceRestrictionDetail)

local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local expect = JestGlobals.expect
local it = JestGlobals.it
local jest = JestGlobals.jest

local NUDGE_VARIANT_FLAG = "ProactiveVoiceNudgeCopyVariant"
local TIMEOUT_VARIANT_FLAG = "ProactiveVoiceTimeoutCopyVariant"

local LABELS = {
	["Feature.UniversalFeatureRestrictions.AbuseVector.LabelName.Voice"] = "Voice",
	["Feature.UniversalFeatureRestrictions.AbuseVector.Lowercase.LabelName.Voice"] = "voice",
}

local function buildWith(builder: typeof(buildLegacyVoiceRestrictionDetail), settings)
	return builder({
		settings = settings,
		userId = 123,
		now = 1000,
		format = function(key: string, arguments: { [string]: any }?): string
			if LABELS[key] then
				return LABELS[key]
			end
			return if arguments then `{key}:{arguments.abuseVector or ""}:{arguments.number or ""}` else key
		end,
	})
end

local function loadBuilder(nudgeVariant: string, timeoutVariant: string)
	game:SetFastStringForTesting(NUDGE_VARIANT_FLAG, nudgeVariant)
	game:SetFastStringForTesting(TIMEOUT_VARIANT_FLAG, timeoutVariant)
	jest.resetModules()
	return require(script.Parent.buildLegacyVoiceRestrictionDetail)
end

describe("buildLegacyVoiceRestrictionDetail", function()
	local previousNudgeVariant: string
	local previousTimeoutVariant: string

	beforeEach(function()
		previousNudgeVariant = game:SetFastStringForTesting(NUDGE_VARIANT_FLAG, "")
		previousTimeoutVariant = game:SetFastStringForTesting(TIMEOUT_VARIANT_FLAG, "")
		jest.resetModules()
	end)

	afterEach(function()
		game:SetFastStringForTesting(NUDGE_VARIANT_FLAG, previousNudgeVariant)
		game:SetFastStringForTesting(TIMEOUT_VARIANT_FLAG, previousTimeoutVariant)
		jest.resetModules()
	end)

	local function build(settings)
		return buildWith(loadBuilder("", ""), settings)
	end

	it("builds non-acknowledgeable nudges with generic UFR copy and a lowercase label", function()
		local detail = build(nil)
		expect(detail.title).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Nudge:voice:")
		expect(detail.body).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Nudge")
		expect(detail.punishmentTypeDescription).toBe("nudge")
		expect(detail.acknowledgeable).toBe(false)
		expect(detail.interventionId).toBe("")
		expect(detail.endDate).toBe("")
	end)

	it("builds timeout titles from the remaining minutes and authoritative end date", function()
		for _, case in
			{
				{
					settings = { isBanned = true, banReason = 6, bannedUntil = { Seconds = 1060 } },
					title = "Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Suspended.Minute:Voice:1",
					endDate = "1970-01-01T00:17:40Z",
				},
				{
					settings = { isBanned = true, banReason = 7, bannedUntil = { Seconds = 1061 } },
					title = "Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Suspended.Minutes:Voice:2",
					endDate = "1970-01-01T00:17:41Z",
				},
			}
		do
			local detail = build(case.settings)
			expect(detail.punishedUserId).toBe(123)
			expect(detail.title).toBe(case.title)
			expect(detail.body).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Suspended")
			expect(detail.punishmentTypeDescription).toBe("timeout")
			expect(detail.endDate).toBe(case.endDate)
			expect(detail.beginDate).toBe("")
			expect(detail.duration).toBeNil()
			expect(detail.acknowledgeable).toBe(false)
		end
	end)

	it("builds permanent bans with generic UFR copy and no invented end date", function()
		local detail = build({ isBanned = true, banReason = 1 })
		expect(detail.punishmentTypeDescription).toBe("ban")
		expect(detail.title).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogTitle.Banned:voice:")
		expect(detail.body).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Banned")
		expect(detail.beginDate).toBe("")
		expect(detail.endDate).toBe("")
		expect(detail.acknowledgeable).toBe(false)
	end)

	it("displays at least one remaining minute for stale legacy settings", function()
		local detail = build({ isBanned = true, banReason = 7, bannedUntil = { Seconds = 100 } })
		expect(detail.title).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Suspended.Minute:Voice:1")
		expect(detail.endDate).toBe("1970-01-01T00:01:40Z")
	end)

	describe("proactive copy variants", function()
		it("uses VariantA warning copy for proactive nudges", function()
			local builder = loadBuilder("VariantA", "")
			local detail, disclaimerVariant = buildWith(builder, nil)

			expect(detail.title).toBe(
				"Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Nudge.Warning"
			)
			expect(detail.body).toBe("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Nudge.Warning")
			expect(detail.punishmentTypeDescription).toBe("nudge")
			expect(disclaimerVariant).toBe("SendFeedback")
		end)

		it("uses VariantB remember-rules copy for proactive nudges", function()
			local builder = loadBuilder("VariantB", "")
			local detail, disclaimerVariant = buildWith(builder, nil)

			expect(detail.title).toBe(
				"Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Nudge.RememberRules"
			)
			expect(detail.body).toBe(
				"Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Nudge.RememberRules"
			)
			expect(detail.punishmentTypeDescription).toBe("nudge")
			expect(disclaimerVariant).toBe("SendFeedback")
		end)

		it("falls back to generic nudge copy for an unrecognized nudge variant", function()
			local builder = loadBuilder("UnknownVariant", "")
			local detail, disclaimerVariant = buildWith(builder, nil)

			expect(detail.title).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Nudge:voice:")
			expect(detail.body).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Nudge")
			expect(disclaimerVariant).toBeNil()
		end)

		it("uses VariantA copy for proactive timeouts in singular and plural minute forms", function()
			local builder = loadBuilder("", "VariantA")
			local singleMinute, singleDisclaimer =
				buildWith(builder, { isBanned = true, banReason = 7, bannedUntil = { Seconds = 1060 } })
			local multiMinute, multiDisclaimer =
				buildWith(builder, { isBanned = true, banReason = 7, bannedUntil = { Seconds = 1300 } })

			expect(singleMinute.title).toBe(
				"Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Suspended.Minute"
			)
			expect(singleMinute.body).toBe(
				"Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Suspended"
			)
			expect(singleDisclaimer).toBe("SendFeedback")
			expect(multiMinute.title).toBe(
				"Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Suspended.Minutes::5"
			)
			expect(multiMinute.body).toBe("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Suspended")
			expect(multiDisclaimer).toBe("SendFeedback")
		end)

		it("keeps generic copy for non-nudge temporary bans and permanent bans when timeout VariantA is set", function()
			local builder = loadBuilder("", "VariantA")
			local nonNudgeTimeout, nonNudgeDisclaimer =
				buildWith(builder, { isBanned = true, banReason = 6, bannedUntil = { Seconds = 1300 } })
			local permanentBan, permanentDisclaimer = buildWith(builder, { isBanned = true, banReason = 1 })

			expect(nonNudgeTimeout.title).toBe(
				"Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Suspended.Minutes:Voice:5"
			)
			expect(nonNudgeTimeout.body).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Suspended")
			expect(nonNudgeDisclaimer).toBeNil()
			expect(permanentBan.title).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogTitle.Banned:voice:")
			expect(permanentBan.body).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Banned")
			expect(permanentDisclaimer).toBeNil()
		end)

		it("falls back to generic timeout copy for an unrecognized timeout variant", function()
			local builder = loadBuilder("", "UnknownVariant")
			local detail, disclaimerVariant =
				buildWith(builder, { isBanned = true, banReason = 7, bannedUntil = { Seconds = 1300 } })

			expect(detail.title).toBe(
				"Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Suspended.Minutes:Voice:5"
			)
			expect(detail.body).toBe("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Suspended")
			expect(disclaimerVariant).toBeNil()
		end)
	end)
end)
