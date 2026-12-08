--!strict
local VoiceDebugFieldMeta = require(script.Parent.VoiceDebugFieldMeta)
type SeverityLevel = VoiceDebugFieldMeta.SeverityLevel

local QualityRating = {
	Good = "Good",
	Fair = "Fair",
	Poor = "Poor",
}

local ConnectionState = {
	Connected = "Connected",
	Connecting = "Connecting",
	Reconnecting = "Reconnecting",
	Disconnected = "Disconnected",
}

local CONNECTION_STATE_RANK = {
	[ConnectionState.Connected] = 1,
	[ConnectionState.Connecting] = 2,
	[ConnectionState.Reconnecting] = 3,
	[ConnectionState.Disconnected] = 4,
}

local ICE_CONNECTION_STATE_MAPPING = {
	new = ConnectionState.Connecting,
	checking = ConnectionState.Connecting,
	connecting = ConnectionState.Connecting,
	connected = ConnectionState.Connected,
	completed = ConnectionState.Connected,
	disconnected = ConnectionState.Reconnecting,
	failed = ConnectionState.Disconnected,
	closed = ConnectionState.Disconnected,
}

local CandidatePath = {
	Direct = "Direct",
	Relayed = "Relayed",
}

local QUALITY_SEVERITY: { [string]: SeverityLevel } = {
	[QualityRating.Good] = "ok",
	[QualityRating.Fair] = "warn",
	[QualityRating.Poor] = "error",
}

local RELAY_CANDIDATE_TYPE = "relay"

local SECONDS_PER_MINUTE = 60
local OPERATION_RATE_WINDOW_SECONDS = 300

local EventName = {
	VoiceSetupFailed = "VoiceSetupFailed",
	ReJoinedVoice = "ReJoinedVoice",
	ReJoinedVoiceV2 = "ReJoinedVoiceV2",
	ClientRetryJoin = "ClientRetryJoin",
	ClientRetryJoinWithConfig = "ClientRetryJoinWithConfig",
	JoinedVoice = "JoinedVoice",
	JoinedVoiceV2 = "JoinedVoiceV2",
	VoiceChatSubscriptionInitialBatchEmpty = "VoiceChatSubscriptionInitialBatchEmpty",
	VoiceMigration = "VoiceMigration",
	ACSCleanup = "ACSCleanup",
	VoiceChatPlayerMuteStatusChangedEvent = "VoiceChatplayerMuteStatusChangedEvent",
	VoiceChatPlayerMuteStateChangedClientToServer = "VoiceChatPlayerMuteStateChangedClientToServer",
	VoiceChatPlayerMuteStateChangedServerToClient = "VoiceChatPlayerMuteStateChangedServerToClient",
}

local OperationType = {
	ClientJoinOperation = "ClientJoinOperation",
	ClientLeaveOperation = "ClientLeaveOperation",
	ClientMuteUnmuteOperation = "ClientMuteUnmuteOperation",
	ClientPeerLocalMuteUnmuteOperation = "ClientPeerLocalMuteUnmuteOperation",
	ClientCullingOperation = "ClientCullingOperation",
	ConnectOperation = "ConnectOperation",
}

local QUALITY_FIELD_KEYS = {
	"rttMs",
	"incomingLossPercent",
	"incomingJitterMs",
	"outgoingLossPercent",
	"outgoingJitterMs",
}

return {
	QualityRating = QualityRating,
	ConnectionState = ConnectionState,
	CONNECTION_STATE_RANK = CONNECTION_STATE_RANK,
	ICE_CONNECTION_STATE_MAPPING = ICE_CONNECTION_STATE_MAPPING,
	CandidatePath = CandidatePath,
	RELAY_CANDIDATE_TYPE = RELAY_CANDIDATE_TYPE,

	SECONDS_PER_MINUTE = SECONDS_PER_MINUTE,
	OPERATION_RATE_WINDOW_SECONDS = OPERATION_RATE_WINDOW_SECONDS,

	CREATOR_TAB_LAYOUT_ORDER = 13,
	PLAYER_TAB_LAYOUT_ORDER = 3,

	ROW_HEIGHT = 20,
	LOG_ROW_HEIGHT = 22,
	MAX_MESSAGE_LOG_HEIGHT = 280,
	MAX_ACTIVITY_LIST_HEIGHT = 320,
	EMPTY_LIST_ROW_COUNT = 2,

	LABEL_COL_SCALE = 0.4,
	LEG_COL_SCALE = 0.3,
	SUBSCRIPTION_COL_SCALE = 0.25,
	SSRC_COLUMN_INDEX = 0,
	SUMMARY_VALUE_WIDTH = 56,
	SUMMARY_RATE_WIDTH = 96,
	SUMMARY_COLUMN_GAP = 8,

	POOR_LOSS_PERCENT = 10,

	STATUS_DOT_SIZE = 7,
	STATUS_DOT_GAP = 5,
	CENTER_Y_SCALE = 0.5,

	BADGE_HEIGHT = 16,
	BADGE_CORNER_RADIUS = 8,
	BADGE_PADDING_X = 7,
	BADGE_TEXT_SIZE_DELTA = -2,
	BADGE_BACKGROUND_COLOR = Color3.fromRGB(28, 28, 28),
	BADGE_TEXT_COLOR = Color3.fromRGB(184, 184, 184),

	CULLED_ROW_TRANSPARENCY = 0.6,

	ROLE_SWITCHER_LAYOUT_ORDER = 0,
	ROLE_SWITCHER_INLINE_MIN_WINDOW_WIDTH = 640,
	ROLE_SWITCHER_SEGMENT_HEIGHT = 20,
	ROLE_SWITCHER_UNDERLINE_HEIGHT = 2,
	ROLE_SWITCHER_UNDERLINE_INSET = 8,
	ROLE_SWITCHER_UNDERLINE_ANCHOR_X = 0.5,
	ROLE_SWITCHER_SEGMENT_PADDING_X = 8,
	ROLE_SWITCHER_TEXT_SIZE_DELTA = -2,
	MIN_SWITCHABLE_ROLES = 2,

	RTT_DECIMALS = 2,
	LOSS_DECIMALS = 1,
	JITTER_DECIMALS = 2,
	MIN_ACTIVE_STREAMS = 1,

	QUALITY_SEVERITY = QUALITY_SEVERITY,
	QUALITY_FIELD_KEYS = QUALITY_FIELD_KEYS,

	EventName = EventName,
	OperationType = OperationType,

	SINGULAR_COUNT = 1,

	Text = {
		RoundTripCaption = "Round-trip",
		LossInCaption = "Loss in",
		JitterInCaption = "Jitter in",
		StreamsCaption = "Streams",
		StreamsValueFormat = "%s / %s",
		StreamsSubCaption = "in / out",
		MillisecondsUnit = "ms",
		PercentUnit = "%",
		ConnectionCaption = "Connection",
		ConnectionSubCaptionPlayer = "voice quality",
		ConnectionSubCaptionCreator = "from RTT, loss, jitter",
		HearingCaption = "Hearing",
		HearingValueFormat = "%d people",
		HearingValueSingularFormat = "%d person",
		MicConnected = "Mic connected",
		NoMicConnected = "No mic connected",
		PlayerTip = "Your connection is unstable. Close other apps using the network or move closer to your Wi-Fi router.",
		Unknown = "—",

		ConnectivityTitle = "Connectivity",
		VoiceConnectionLabel = "Voice connection",
		TransportTitle = "Transport state",
		PublishHeader = "Publish",
		SubscribeHeader = "Subscribe",
		IceRestartsLabel = "ICE restarts (this session)",
		TimeToConnectedLabel = "Time to connected",
		TimeToConnectedFormat = "%.0f ms",
		ConnectionPathLabel = "Connection path",

		SubscriptionsTitle = "Subscriptions",
		AudioSsrcHeader = "Audio Ssrc",
		CulledHeader = "Culled",
		MutedHeader = "Muted",
		MutedLocallyHeader = "Receiving Paused",
		Yes = "Yes",
		No = "No",
		SsrcFormat = "0x%08X",

		MessageLogTitle = "Message Log",
		ReconnectingBanner = "Reconnecting voice…",
		NoMessagesYet = "No messages observed yet.",
		MessageCaptureOffBanner = "Voice message capture is off, so messages can't be shown.",
		CreatorNoteSeparator = " · ",
		Reconnecting = "Reconnecting…",
		Reconnected = "Reconnected",
		VoiceSetupFailedLabel = "Voice couldn't start",
		JoinSucceededNote = "join succeeded",
		JoinedHearsNoOneNote = "joined but hears no one",
		MigrationNote = "may cause a brief glitch",
		TeardownConfirmedNote = "teardown confirmed",

		ClientActivityTitle = "Client Activity",
		NoActivityYet = "No activity observed yet.",
		ActivityCaptureOffBanner = "Voice activity capture is off, so activity can't be shown.",
		OperationStateSeparator = ": ",
		JoinedVoiceLabel = "Joining voice",
		LeftVoiceLabel = "Leaving voice",
		MicToggledLabel = "Turning mic on or off",
		PeerHearingToggledLabel = "Stopping or resuming hearing someone",
		RateFormat = "%.1f steps / min",
		CountFormat = "%d steps",

		RoleSwitcherPlayer = "Player",
		RoleSwitcherCreator = "Creator",
		RoleSwitcherBuilder = "Builder",
	},

	PlayerSubscriptionBadges = {
		culled = "Too far away to hear",
		isMuted = "Muted",
		isMutedLocally = "Not receiving audio",
	},
}
