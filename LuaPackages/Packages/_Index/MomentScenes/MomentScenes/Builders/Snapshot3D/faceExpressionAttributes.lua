--[[
	The attributes a captured face expression is saved under.

	FaceControls hold the expression in FACS properties that copy on Clone but
	are not saved to a file, so a saved snapshot loads with neutral faces.
	Before attaching a snapshot to its screenshot, lua-apps storeFaceExpressions
	writes each non-zero property in PROPERTIES as a number attribute on the
	same FaceControls, named PREFIX .. property (Scene3DFace_JawDrop). A missing
	attribute means 0. restoreFaceExpressions writes them back.

	lua-apps cannot require this package, so storeFaceExpressions hardcodes the
	same prefix and list. Change both sides together. The prefix keeps the
	capture's Scene3D name because saved screenshots already carry it.
]]
local PREFIX = "Scene3DFace_"

-- Every FACS property on FaceControls (Client/Schema/src/App/FaceControls.ridl),
-- each a float clamped to 0..1.
local PROPERTIES: { string } = table.freeze({
	"ChinRaiser",
	"ChinRaiserUpperLip",
	"Corrugator",
	"EyesLookDown",
	"EyesLookLeft",
	"EyesLookRight",
	"EyesLookUp",
	"FlatPucker",
	"Funneler",
	"JawDrop",
	"JawLeft",
	"JawRight",
	"LeftBrowLowerer",
	"LeftCheekPuff",
	"LeftCheekRaiser",
	"LeftDimpler",
	"LeftEyeClosed",
	"LeftEyeUpperLidRaiser",
	"LeftInnerBrowRaiser",
	"LeftLipCornerDown",
	"LeftLipCornerPuller",
	"LeftLipStretcher",
	"LeftLowerLipDepressor",
	"LeftNoseWrinkler",
	"LeftOuterBrowRaiser",
	"LeftUpperLipRaiser",
	"LipPresser",
	"LipsTogether",
	"LowerLipSuck",
	"MouthLeft",
	"MouthRight",
	"Pucker",
	"RightBrowLowerer",
	"RightCheekPuff",
	"RightCheekRaiser",
	"RightDimpler",
	"RightEyeClosed",
	"RightEyeUpperLidRaiser",
	"RightInnerBrowRaiser",
	"RightLipCornerDown",
	"RightLipCornerPuller",
	"RightLipStretcher",
	"RightLowerLipDepressor",
	"RightNoseWrinkler",
	"RightOuterBrowRaiser",
	"RightUpperLipRaiser",
	"TongueDown",
	"TongueOut",
	"TongueUp",
	"UpperLipSuck",
})

return {
	PREFIX = PREFIX,
	PROPERTIES = PROPERTIES,
}
