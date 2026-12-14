export type ColorMode = "Dark" | "Light"

local ColorMode = {
	Dark = "Dark" :: "Dark",
	Light = "Light" :: "Light",
}

export type Theme =
	"Christmas2026"
	| "CircuitRush"
	| "Classic"
	| "CosmicDust"
	| "Default"
	| "ElectricLime"
	| "Halloween2026"
	| "HyperPlum"
	| "InfernoBlast"
	| "Kids"
	| "KineticEnergy"
	| "LavaGlow"
	| "NebulaDrift"
	| "NitroFrost"
	| "PixelPop"
	| "PolarFreeze"
	| "QuantumPulse"
	| "StarBurst"
	| "SuperCharge"

local Theme = {
	Christmas2026 = "Christmas2026" :: "Christmas2026",
	CircuitRush = "CircuitRush" :: "CircuitRush",
	Classic = "Classic" :: "Classic",
	CosmicDust = "CosmicDust" :: "CosmicDust",
	Default = "Default" :: "Default",
	ElectricLime = "ElectricLime" :: "ElectricLime",
	Halloween2026 = "Halloween2026" :: "Halloween2026",
	HyperPlum = "HyperPlum" :: "HyperPlum",
	InfernoBlast = "InfernoBlast" :: "InfernoBlast",
	Kids = "Kids" :: "Kids",
	KineticEnergy = "KineticEnergy" :: "KineticEnergy",
	LavaGlow = "LavaGlow" :: "LavaGlow",
	NebulaDrift = "NebulaDrift" :: "NebulaDrift",
	NitroFrost = "NitroFrost" :: "NitroFrost",
	PixelPop = "PixelPop" :: "PixelPop",
	PolarFreeze = "PolarFreeze" :: "PolarFreeze",
	QuantumPulse = "QuantumPulse" :: "QuantumPulse",
	StarBurst = "StarBurst" :: "StarBurst",
	SuperCharge = "SuperCharge" :: "SuperCharge",
}

return {
	ColorMode = ColorMode,
	Theme = Theme,
}
