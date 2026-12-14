MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Cryo"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Flags"]
       20 GETTABLEKS                       R3 R3 K10 ["getFFlagAvatarPreviewerClassicClothingPalettes"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Flags"]
       29 GETTABLEKS                       R4 R4 K11 ["getFFlagAvatarPreviewerLookApiOrderMeta"]
       31 CALL                             R3 1 1
       32 NEWTABLE                         R4 0 15
       34 LOADK                            R5 K12 ["Head"]
       35 LOADK                            R6 K13 ["UpperTorso"]
       36 LOADK                            R7 K14 ["LowerTorso"]
       37 LOADK                            R8 K15 ["LeftUpperLeg"]
       38 LOADK                            R9 K16 ["LeftLowerLeg"]
       39 LOADK                            R10 K17 ["LeftFoot"]
       40 LOADK                            R11 K18 ["RightUpperLeg"]
       41 LOADK                            R12 K19 ["RightLowerLeg"]
       42 LOADK                            R13 K20 ["RightFoot"]
       43 LOADK                            R14 K21 ["LeftUpperArm"]
       44 LOADK                            R15 K22 ["LeftLowerArm"]
       45 LOADK                            R16 K23 ["LeftHand"]
       46 LOADK                            R17 K24 ["RightUpperArm"]
       47 LOADK                            R18 K25 ["RightLowerArm"]
       48 LOADK                            R19 K26 ["RightHand"]
       49 SETLIST                          R4 R5 15 [1]
       51 NEWTABLE                         R5 0 7
       53 GETIMPORT                        R6 K30 [Enum.AssetType.ShirtAccessory]
       55 GETIMPORT                        R7 K32 [Enum.AssetType.TShirtAccessory]
       57 GETIMPORT                        R8 K34 [Enum.AssetType.JacketAccessory]
       59 GETIMPORT                        R9 K36 [Enum.AssetType.SweaterAccessory]
       61 GETIMPORT                        R10 K38 [Enum.AssetType.PantsAccessory]
       63 GETIMPORT                        R11 K40 [Enum.AssetType.ShortsAccessory]
       65 GETIMPORT                        R12 K42 [Enum.AssetType.DressSkirtAccessory]
       67 SETLIST                          R5 R6 7 [1]
       69 NEWTABLE                         R6 0 0
       71 MOVE                             R7 R3
       72 CALL                             R7 0 1
       73 JUMPIFNOT                        R7 ; [+36]
       74 GETTABLEKS                       R7 R1 K43 ["List"]
       76 GETTABLEKS                       R7 R7 K44 ["join"]
       78 NEWTABLE                         R8 0 5
       80 GETIMPORT                        R9 K46 [Enum.AssetType.FaceMakeup]
       82 GETIMPORT                        R10 K48 [Enum.AssetType.LipMakeup]
       84 GETIMPORT                        R11 K50 [Enum.AssetType.EyeMakeup]
       86 GETIMPORT                        R12 K52 [Enum.AssetType.LeftShoeAccessory]
       88 GETIMPORT                        R13 K54 [Enum.AssetType.RightShoeAccessory]
       90 SETLIST                          R8 R9 5 [1]
       92 MOVE                             R9 R5
       93 NEWTABLE                         R10 0 2
       95 GETIMPORT                        R11 K56 [Enum.AssetType.EyebrowAccessory]
       97 GETIMPORT                        R12 K58 [Enum.AssetType.EyelashAccessory]
       99 SETLIST                          R10 R11 2 [1]
      101 CALL                             R7 3 1
      102 MOVE                             R8 R7
      103 LOADNIL                          R9
      104 LOADNIL                          R10
      105 FORGPREP                         R8
      106 LOADB                            R13 1
      107 SETTABLE                         R13 R6 R12
      108 FORGLOOP                         R8 2 ; [-3]
      110 NEWTABLE                         R7 128 0
      112 LOADK                            R8 K59 ["NoValidScaleError"]
      113 SETTABLEKS                       R8 R7 K60 ["ERROR_NO_VALID_SCALE_ERROR"]
      115 LOADK                            R8 K61 ["builtin"]
      116 SETTABLEKS                       R8 R7 K62 ["SOURCE_BUILTIN"]
      118 LOADK                            R8 K63 ["instance"]
      119 SETTABLEKS                       R8 R7 K64 ["SOURCE_INSTANCE"]
      121 LOADK                            R8 K65 ["marketplace"]
      122 SETTABLEKS                       R8 R7 K66 ["SOURCE_MARKETPLACE"]
      124 LOADK                            R8 K67 ["Assertion for Luau typechecking"]
      125 SETTABLEKS                       R8 R7 K68 ["LUAU_ANALYZE_ERROR"]
      127 LOADK                            R8 K69 ["rbxasset://models/AvatarCompatibilityPreviewer/bodyPreview.rbxm"]
      128 SETTABLEKS                       R8 R7 K70 ["BODY_PREVIEW_PATH"]
      130 LOADK                            R8 K71 ["rbxasset://models/AvatarCompatibilityPreviewer/headPreview.rbxm"]
      131 SETTABLEKS                       R8 R7 K72 ["HEAD_PREVIEW_PATH"]
      133 LOADK                            R8 K73 ["rbxasset://models/AvatarCompatibilityPreviewer/pedestal.rbxm"]
      134 SETTABLEKS                       R8 R7 K74 ["PEDESTAL_PATH"]
      136 LOADK                            R8 K75 ["rbxasset://models/Thumbnails/MakeupCameras.rbxm"]
      137 SETTABLEKS                       R8 R7 K76 ["MAKEUP_CAMERAS_ASSET_PATH"]
      139 LOADK                            R8 K77 ["RBX_AvatarPreviewer_"]
      140 SETTABLEKS                       R8 R7 K78 ["ATTRIBUTE_PREFIX"]
      142 LOADK                            R8 K79 ["RBX_AutoSetup_OriginalScale"]
      143 SETTABLEKS                       R8 R7 K80 ["ATTRIBUTE_ORIGINAL_SETUP_SCALE"]
      145 LOADK                            R8 K81 ["RBX_AutoSetup_ScaleErrorList"]
      146 SETTABLEKS                       R8 R7 K82 ["ATTRIBUTE_SCALE_ERROR_LIST"]
      148 LOADK                            R8 K83 ["RBX_AutoSetupped"]
      149 SETTABLEKS                       R8 R7 K84 ["ATTRIBUTE_CREATED_BY_AUTO_SETUP"]
      151 LOADK                            R8 K85 ["RBX_AvatarCreation"]
      152 SETTABLEKS                       R8 R7 K86 ["ATTRIBUTE_CREATED_BY_AVATAR_CREATION"]
      154 LOADK                            R8 K87 ["RBX_AvatarCreationJobId"]
      155 SETTABLEKS                       R8 R7 K88 ["ATTRIBUTE_AVATAR_CREATION_JOB_ID"]
      157 LOADK                            R8 K89 ["RBX_AvatarCreationPrompt"]
      158 SETTABLEKS                       R8 R7 K90 ["ATTRIBUTE_AVATAR_CREATION_PROMPT"]
      160 LOADK                            R8 K91 ["RBX_AutoSetupOriginalModelHash"]
      161 SETTABLEKS                       R8 R7 K92 ["ATTRIBUTE_ORIGINAL_MODEL_HASH"]
      163 LOADK                            R8 K93 ["RBX_ImportMethod"]
      164 SETTABLEKS                       R8 R7 K94 ["ATTRIBUTE_IMPORT_METHOD"]
      166 LOADK                            R8 K95 ["RBX_AutoSetupInputAsset"]
      167 SETTABLEKS                       R8 R7 K96 ["ATTRIBUTE_AUTO_SETUP_INPUT_ASSET"]
      169 LOADK                            R8 K97 ["RBX_OriginalBuiltinAssetId"]
      170 SETTABLEKS                       R8 R7 K98 ["ATTRIBUTE_ORIGINAL_BUILTIN_ASSET_ID"]
      172 LOADK                            R8 K99 ["RBX_IsPreviewAccessory"]
      173 SETTABLEKS                       R8 R7 K100 ["ATTRIBUTE_IS_PREVIEW_ACCESSORY"]
      175 LOADK                            R8 K101 ["RBX_AutoSetup_AssetConfiguration"]
      176 SETTABLEKS                       R8 R7 K102 ["ATTRIBUTE_ASSET_CLASSIFICATION"]
      178 LOADK                            R8 K103 ["RBX_AvatarPreviewer_shouldReimport"]
      179 SETTABLEKS                       R8 R7 K104 ["ATTRIBUTE_SHOULD_REIMPORT"]
      181 LOADK                            R8 K105 ["RBX_AvatarPreviewer_Platform"]
      182 SETTABLEKS                       R8 R7 K106 ["ATTRIBUTE_PLATFORM"]
      184 LOADK                            R8 K107 ["AutoSetup_OriginalObjectInstance"]
      185 SETTABLEKS                       R8 R7 K108 ["ORIGINAL_INSTANCE_VALUE_NAME"]
      187 LOADK                            R8 K109 ["AvatarPreviewer_OriginalObjectReference_"]
      188 SETTABLEKS                       R8 R7 K110 ["REFERENCE_VALUE_NAME"]
      190 LOADK                            R8 K111 ["AvatarPreviewer_DisplayName"]
      191 SETTABLEKS                       R8 R7 K112 ["DISPLAY_NAME"]
      193 LOADK                            R8 K113 ["AutoSetupJobInitialization"]
      194 SETTABLEKS                       R8 R7 K114 ["AUTO_SETUP_JOB_INITIALIZATION"]
      196 NEWTABLE                         R8 32 0
      198 GETIMPORT                        R9 K116 [Enum.AssetType.BackAccessory]
      200 GETIMPORT                        R10 K119 [Enum.AccessoryType.Back]
      202 SETTABLE                         R10 R8 R9
      203 GETIMPORT                        R9 K42 [Enum.AssetType.DressSkirtAccessory]
      205 GETIMPORT                        R10 K121 [Enum.AccessoryType.DressSkirt]
      207 SETTABLE                         R10 R8 R9
      208 GETIMPORT                        R9 K56 [Enum.AssetType.EyebrowAccessory]
      210 GETIMPORT                        R10 K123 [Enum.AccessoryType.Eyebrow]
      212 SETTABLE                         R10 R8 R9
      213 GETIMPORT                        R9 K58 [Enum.AssetType.EyelashAccessory]
      215 GETIMPORT                        R10 K125 [Enum.AccessoryType.Eyelash]
      217 SETTABLE                         R10 R8 R9
      218 GETIMPORT                        R9 K127 [Enum.AssetType.FaceAccessory]
      220 GETIMPORT                        R10 K129 [Enum.AccessoryType.Face]
      222 SETTABLE                         R10 R8 R9
      223 GETIMPORT                        R9 K131 [Enum.AssetType.FrontAccessory]
      225 GETIMPORT                        R10 K133 [Enum.AccessoryType.Front]
      227 SETTABLE                         R10 R8 R9
      228 GETIMPORT                        R9 K135 [Enum.AssetType.Gear]
      230 GETIMPORT                        R10 K137 [Enum.AccessoryType.Unknown]
      232 SETTABLE                         R10 R8 R9
      233 GETIMPORT                        R9 K139 [Enum.AssetType.HairAccessory]
      235 GETIMPORT                        R10 K141 [Enum.AccessoryType.Hair]
      237 SETTABLE                         R10 R8 R9
      238 GETIMPORT                        R9 K143 [Enum.AssetType.Hat]
      240 GETIMPORT                        R10 K144 [Enum.AccessoryType.Hat]
      242 SETTABLE                         R10 R8 R9
      243 GETIMPORT                        R9 K34 [Enum.AssetType.JacketAccessory]
      245 GETIMPORT                        R10 K146 [Enum.AccessoryType.Jacket]
      247 SETTABLE                         R10 R8 R9
      248 GETIMPORT                        R9 K52 [Enum.AssetType.LeftShoeAccessory]
      250 GETIMPORT                        R10 K148 [Enum.AccessoryType.LeftShoe]
      252 SETTABLE                         R10 R8 R9
      253 GETIMPORT                        R9 K150 [Enum.AssetType.NeckAccessory]
      255 GETIMPORT                        R10 K152 [Enum.AccessoryType.Neck]
      257 SETTABLE                         R10 R8 R9
      258 GETIMPORT                        R9 K38 [Enum.AssetType.PantsAccessory]
      260 GETIMPORT                        R10 K154 [Enum.AccessoryType.Pants]
      262 SETTABLE                         R10 R8 R9
      263 GETIMPORT                        R9 K54 [Enum.AssetType.RightShoeAccessory]
      265 GETIMPORT                        R10 K156 [Enum.AccessoryType.RightShoe]
      267 SETTABLE                         R10 R8 R9
      268 GETIMPORT                        R9 K30 [Enum.AssetType.ShirtAccessory]
      270 GETIMPORT                        R10 K158 [Enum.AccessoryType.Shirt]
      272 SETTABLE                         R10 R8 R9
      273 GETIMPORT                        R9 K160 [Enum.AssetType.ShoulderAccessory]
      275 GETIMPORT                        R10 K162 [Enum.AccessoryType.Shoulder]
      277 SETTABLE                         R10 R8 R9
      278 GETIMPORT                        R9 K40 [Enum.AssetType.ShortsAccessory]
      280 GETIMPORT                        R10 K164 [Enum.AccessoryType.Shorts]
      282 SETTABLE                         R10 R8 R9
      283 GETIMPORT                        R9 K36 [Enum.AssetType.SweaterAccessory]
      285 GETIMPORT                        R10 K166 [Enum.AccessoryType.Sweater]
      287 SETTABLE                         R10 R8 R9
      288 GETIMPORT                        R9 K32 [Enum.AssetType.TShirtAccessory]
      290 GETIMPORT                        R10 K168 [Enum.AccessoryType.TShirt]
      292 SETTABLE                         R10 R8 R9
      293 GETIMPORT                        R9 K170 [Enum.AssetType.WaistAccessory]
      295 GETIMPORT                        R10 K172 [Enum.AccessoryType.Waist]
      297 SETTABLE                         R10 R8 R9
      298 SETTABLEKS                       R8 R7 K173 ["ASSET_TYPE_TO_ACCESSORY_TYPE"]
      300 NEWTABLE                         R8 4 0
      302 GETIMPORT                        R9 K46 [Enum.AssetType.FaceMakeup]
      304 GETIMPORT                        R10 K175 [Enum.MakeupType.Face]
      306 SETTABLE                         R10 R8 R9
      307 GETIMPORT                        R9 K48 [Enum.AssetType.LipMakeup]
      309 GETIMPORT                        R10 K177 [Enum.MakeupType.Lip]
      311 SETTABLE                         R10 R8 R9
      312 GETIMPORT                        R9 K50 [Enum.AssetType.EyeMakeup]
      314 GETIMPORT                        R10 K179 [Enum.MakeupType.Eye]
      316 SETTABLE                         R10 R8 R9
      317 SETTABLEKS                       R8 R7 K180 ["ASSET_TYPE_TO_MAKEUP_TYPE"]
      319 NEWTABLE                         R8 0 50
      321 LOADK                            R9 K181 ["ChinRaiser"]
      322 LOADK                            R10 K182 ["ChinRaiserUpperLip"]
      323 LOADK                            R11 K183 ["Corrugator"]
      324 LOADK                            R12 K184 ["EyesLookDown"]
      325 LOADK                            R13 K185 ["EyesLookLeft"]
      326 LOADK                            R14 K186 ["EyesLookRight"]
      327 LOADK                            R15 K187 ["EyesLookUp"]
      328 LOADK                            R16 K188 ["FlatPucker"]
      329 LOADK                            R17 K189 ["Funneler"]
      330 LOADK                            R18 K190 ["JawDrop"]
      331 LOADK                            R19 K191 ["JawLeft"]
      332 LOADK                            R20 K192 ["JawRight"]
      333 LOADK                            R21 K193 ["LeftBrowLowerer"]
      334 LOADK                            R22 K194 ["LeftCheekPuff"]
      335 LOADK                            R23 K195 ["LeftCheekRaiser"]
      336 LOADK                            R24 K196 ["LeftDimpler"]
      337 SETLIST                          R8 R9 16 [1]
      339 LOADK                            R9 K197 ["LeftEyeClosed"]
      340 LOADK                            R10 K198 ["LeftEyeUpperLidRaiser"]
      341 LOADK                            R11 K199 ["LeftInnerBrowRaiser"]
      342 LOADK                            R12 K200 ["LeftLipCornerDown"]
      343 LOADK                            R13 K201 ["LeftLipCornerPuller"]
      344 LOADK                            R14 K202 ["LeftLipStretcher"]
      345 LOADK                            R15 K203 ["LeftLowerLipDepressor"]
      346 LOADK                            R16 K204 ["LeftNoseWrinkler"]
      347 LOADK                            R17 K205 ["LeftOuterBrowRaiser"]
      348 LOADK                            R18 K206 ["LeftUpperLipRaiser"]
      349 LOADK                            R19 K207 ["LipPresser"]
      350 LOADK                            R20 K208 ["LipsTogether"]
      351 LOADK                            R21 K209 ["LowerLipSuck"]
      352 LOADK                            R22 K210 ["MouthLeft"]
      353 LOADK                            R23 K211 ["MouthRight"]
      354 LOADK                            R24 K212 ["Pucker"]
      355 SETLIST                          R8 R9 16 [17]
      357 LOADK                            R9 K213 ["RightBrowLowerer"]
      358 LOADK                            R10 K214 ["RightCheekPuff"]
      359 LOADK                            R11 K215 ["RightCheekRaiser"]
      360 LOADK                            R12 K216 ["RightDimpler"]
      361 LOADK                            R13 K217 ["RightEyeClosed"]
      362 LOADK                            R14 K218 ["RightEyeUpperLidRaiser"]
      363 LOADK                            R15 K219 ["RightInnerBrowRaiser"]
      364 LOADK                            R16 K220 ["RightLipCornerDown"]
      365 LOADK                            R17 K221 ["RightLipCornerPuller"]
      366 LOADK                            R18 K222 ["RightLipStretcher"]
      367 LOADK                            R19 K223 ["RightLowerLipDepressor"]
      368 LOADK                            R20 K224 ["RightNoseWrinkler"]
      369 LOADK                            R21 K225 ["RightOuterBrowRaiser"]
      370 LOADK                            R22 K226 ["RightUpperLipRaiser"]
      371 LOADK                            R23 K227 ["TongueDown"]
      372 LOADK                            R24 K228 ["TongueOut"]
      373 SETLIST                          R8 R9 16 [33]
      375 LOADK                            R9 K229 ["TongueUp"]
      376 LOADK                            R10 K230 ["UpperLipSuck"]
      377 SETLIST                          R8 R9 2 [49]
      379 SETTABLEKS                       R8 R7 K231 ["FACE_CONTROLS_PROPERTIES"]
      381 SETTABLEKS                       R4 R7 K232 ["LIMBS"]
      383 GETTABLEKS                       R8 R1 K43 ["List"]
      385 GETTABLEKS                       R8 R8 K44 ["join"]
      387 MOVE                             R9 R4
      388 NEWTABLE                         R10 0 2
      390 LOADK                            R11 K233 ["Handle"]
      391 LOADK                            R12 K234 ["HumanoidRootPart"]
      392 SETLIST                          R10 R11 2 [1]
      394 CALL                             R8 2 1
      395 SETTABLEKS                       R8 R7 K235 ["ALL_ALLOWED_PART_NAMES"]
      397 DUPTABLE                         R8 K245 [{["BodyPoints"] = "AvatarPreviewerEditingBodyPoints", ["EditingToolbar"] = "AvatarPreviewerEditingToolbar", ["BodyPointsToolToolbar"] = "AvatarPreviewerBodyPointsToolToolbar", ["CageEditingToolToolbar"] = "AvatarPreviewerCageEditingToolToolbar", ["MeshEditingModuleControlPointsAdornments"] = "MeshEditingModuleControlPointsAdornments"}]
      398 SETTABLEKS                       R8 R7 K246 ["EDITING_TOOLS_GUI_NAMES"]
      400 LOADK                            R8 K247 ["AvatarPreviewerClonedDummy"]
      401 SETTABLEKS                       R8 R7 K248 ["CLONED_DUMMY_NAME"]
      403 LOADK                            R8 K249 ["OriginalPosition"]
      404 SETTABLEKS                       R8 R7 K250 ["ORIGINAL_POSITION_VALUE"]
      406 LOADK                            R8 K251 ["NoSelection"]
      407 SETTABLEKS                       R8 R7 K252 ["PHONY_NO_SELECTION"]
      409 LOADK                            R8 K253 ["AvatarPreviewerMakeup"]
      410 SETTABLEKS                       R8 R7 K254 ["MAKEUP_FOLDER_NAME"]
      412 LOADK                            R8 K255 ["AvatarPreviewerMakeupDecal"]
      413 SETTABLEKS                       R8 R7 K256 ["MAKEUP_DECAL_NAME"]
      415 LOADK                            R8 K257 ["RenderRig"]
      416 SETTABLEKS                       R8 R7 K258 ["RENDER_RIG_NAME"]
      418 LOADK                            R8 K259 ["MakeupPreviewWorldModel"]
      419 SETTABLEKS                       R8 R7 K260 ["MAKEUP_PREVIEW_WORLD_MODEL_NAME"]
      421 LOADN                            R8 150
      422 SETTABLEKS                       R8 R7 K261 ["LOOK_PREVIEW_SIZE"]
      424 LOADK                            R8 K262 [1.8]
      425 SETTABLEKS                       R8 R7 K263 ["LOOK_COMPOSER_INPUT_WIDTH_SCALE"]
      427 GETIMPORT                        R8 K266 [CFrame.lookAt]
      429 LOADK                            R9 K267 [{-5.2, 1, -9.2}]
      430 LOADK                            R10 K268 [{0.5, -1.2, 0.85}]
      431 CALL                             R8 2 1
      432 SETTABLEKS                       R8 R7 K269 ["DEFAULT_CAMERA_ANGLE"]
      434 DUPTABLE                         R8 K284 [{["Eyelashes"] = 1, ["Eyebrows"] = 2, ["Face"] = 3, ["Hair"] = 4, ["Shoes"] = 5, ["Bottoms"] = 6, ["Tops"] = 7, ["Outerwear"] = 8}]
      435 SETTABLEKS                       R8 R7 K285 ["PREFERRED_LAYERS"]
      437 DUPTABLE                         R8 K288 [{["Positions"] = 1, ["Dummy"] = 2}]
      438 SETTABLEKS                       R8 R7 K289 ["FOCUS_CALLBACK_PRIORITIES"]
      440 GETIMPORT                        R8 K292 [Color3.fromRGB]
      442 LOADN                            R9 130
      443 LOADN                            R10 130
      444 LOADN                            R11 130
      445 CALL                             R8 3 1
      446 SETTABLEKS                       R8 R7 K293 ["DEFAULT_SKIN_COLOR"]
      448 LOADK                            R8 K294 ["_geo"]
      449 SETTABLEKS                       R8 R7 K295 ["BODY_MESH_SUFFIX"]
      451 LOADK                            R8 K296 ["_autosetup"]
      452 SETTABLEKS                       R8 R7 K297 ["OUTPUT_MODEL_SUFFIX"]
      454 DUPTABLE                         R8 K303 [{["Head"] = "Head", ["UpperTorso"] = "Torso", ["LowerTorso"] = "Torso", ["LeftUpperArm"] = "LeftArm", ["LeftLowerArm"] = "LeftArm", ["LeftHand"] = "LeftArm", ["RightUpperArm"] = "RightArm", ["RightLowerArm"] = "RightArm", ["RightHand"] = "RightArm", ["LeftUpperLeg"] = "LeftLeg", ["LeftLowerLeg"] = "LeftLeg", ["LeftFoot"] = "LeftLeg", ["RightUpperLeg"] = "RightLeg", ["RightLowerLeg"] = "RightLeg", ["RightFoot"] = "RightLeg"}]
      455 SETTABLEKS                       R8 R7 K304 ["BODY_PART_TO_LIMB_NAME"]
      457 LOADK                            R8 K305 [0.7]
      458 SETTABLEKS                       R8 R7 K306 ["FALLOFF_CURSOR_ADJUSTMENT"]
      460 LOADK                            R8 K307 [0.1]
      461 SETTABLEKS                       R8 R7 K308 ["THROTTLE_DELAY"]
      463 LOADK                            R8 K309 [16562317918]
      464 SETTABLEKS                       R8 R7 K310 ["IDLE_ANIMATION_ID"]
      466 LOADK                            R8 K311 ["Avatar Setup Add Items"]
      467 SETTABLEKS                       R8 R7 K312 ["WAYPOINT_NAME_ADD_ITEMS"]
      469 LOADK                            R8 K313 ["Avatar Setup Select Palettes"]
      470 SETTABLEKS                       R8 R7 K314 ["WAYPOINT_NAME_DISAMBIGUATION"]
      472 LOADK                            R8 K315 ["Avatar Setup Edit Cage Mesh"]
      473 SETTABLEKS                       R8 R7 K316 ["WAYPOINT_NAME_EDIT_CAGE_MESH"]
      475 DUPTABLE                         R8 K319 [{"Radius", "Falloff"}]
      476 DUPTABLE                         R9 K323 [{["minimum"] = 0.01, ["maximum"] = 2}]
      477 SETTABLEKS                       R9 R8 K317 ["Radius"]
      479 DUPTABLE                         R9 K325 [{["minimum"] = 1, ["maximum"] = 100}]
      480 SETTABLEKS                       R9 R8 K318 ["Falloff"]
      482 SETTABLEKS                       R8 R7 K326 ["CAGE_BRUSH_SETTINGS"]
      484 LOADK                            R8 K327 [12006493372]
      485 SETTABLEKS                       R8 R7 K328 ["TEMPLATE_BODY_OUTFIT_ID"]
      487 DUPTABLE                         R8 K335 [{["Head"] = 72510165520892, ["Torso"] = 116488623753864, ["LeftArm"] = 133986177057036, ["RightArm"] = 101158810738872, ["LeftLeg"] = 78536356632840, ["RightLeg"] = 129290873866258}]
      488 SETTABLEKS                       R8 R7 K336 ["TEMPLATE_BODY_PARTS_ASSET_IDS"]
      490 NEWTABLE                         R8 0 5
      492 GETIMPORT                        R9 K56 [Enum.AssetType.EyebrowAccessory]
      494 GETIMPORT                        R10 K58 [Enum.AssetType.EyelashAccessory]
      496 GETIMPORT                        R11 K46 [Enum.AssetType.FaceMakeup]
      498 GETIMPORT                        R12 K48 [Enum.AssetType.LipMakeup]
      500 GETIMPORT                        R13 K50 [Enum.AssetType.EyeMakeup]
      502 SETLIST                          R8 R9 5 [1]
      504 SETTABLEKS                       R8 R7 K337 ["MAKEUP_ASSET_TYPES"]
      506 SETTABLEKS                       R5 R7 K338 ["CLOTHING_ASSET_TYPES"]
      508 SETTABLEKS                       R6 R7 K339 ["ASSET_TYPES_WITH_ORDER_SET"]
      510 NEWTABLE                         R8 0 12
      512 GETIMPORT                        R9 K143 [Enum.AssetType.Hat]
      514 GETIMPORT                        R10 K139 [Enum.AssetType.HairAccessory]
      516 GETIMPORT                        R11 K127 [Enum.AssetType.FaceAccessory]
      518 GETIMPORT                        R12 K150 [Enum.AssetType.NeckAccessory]
      520 GETIMPORT                        R13 K160 [Enum.AssetType.ShoulderAccessory]
      522 GETIMPORT                        R14 K131 [Enum.AssetType.FrontAccessory]
      524 GETIMPORT                        R15 K116 [Enum.AssetType.BackAccessory]
      526 GETIMPORT                        R16 K170 [Enum.AssetType.WaistAccessory]
      528 GETIMPORT                        R17 K52 [Enum.AssetType.LeftShoeAccessory]
      530 GETIMPORT                        R18 K54 [Enum.AssetType.RightShoeAccessory]
      532 GETIMPORT                        R19 K56 [Enum.AssetType.EyebrowAccessory]
      534 GETIMPORT                        R20 K58 [Enum.AssetType.EyelashAccessory]
      536 SETLIST                          R8 R9 12 [1]
      538 SETTABLEKS                       R8 R7 K340 ["ACCESSORY_ASSET_TYPES"]
      540 GETTABLEKS                       R8 R1 K341 ["Dictionary"]
      542 GETTABLEKS                       R8 R8 K44 ["join"]
      544 NEWTABLE                         R9 32 0
      546 GETIMPORT                        R10 K143 [Enum.AssetType.Hat]
      548 GETTABLEKS                       R10 R10 K342 ["Name"]
      550 LOADK                            R11 K12 ["Head"]
      551 SETTABLE                         R11 R9 R10
      552 GETIMPORT                        R10 K139 [Enum.AssetType.HairAccessory]
      554 GETTABLEKS                       R10 R10 K342 ["Name"]
      556 LOADK                            R11 K140 ["Hair"]
      557 SETTABLE                         R11 R9 R10
      558 GETIMPORT                        R10 K127 [Enum.AssetType.FaceAccessory]
      560 GETTABLEKS                       R10 R10 K342 ["Name"]
      562 LOADK                            R11 K128 ["Face"]
      563 SETTABLE                         R11 R9 R10
      564 GETIMPORT                        R10 K150 [Enum.AssetType.NeckAccessory]
      566 GETTABLEKS                       R10 R10 K342 ["Name"]
      568 LOADK                            R11 K151 ["Neck"]
      569 SETTABLE                         R11 R9 R10
      570 GETIMPORT                        R10 K160 [Enum.AssetType.ShoulderAccessory]
      572 GETTABLEKS                       R10 R10 K342 ["Name"]
      574 LOADK                            R11 K161 ["Shoulder"]
      575 SETTABLE                         R11 R9 R10
      576 GETIMPORT                        R10 K131 [Enum.AssetType.FrontAccessory]
      578 GETTABLEKS                       R10 R10 K342 ["Name"]
      580 LOADK                            R11 K132 ["Front"]
      581 SETTABLE                         R11 R9 R10
      582 GETIMPORT                        R10 K116 [Enum.AssetType.BackAccessory]
      584 GETTABLEKS                       R10 R10 K342 ["Name"]
      586 LOADK                            R11 K118 ["Back"]
      587 SETTABLE                         R11 R9 R10
      588 GETIMPORT                        R10 K170 [Enum.AssetType.WaistAccessory]
      590 GETTABLEKS                       R10 R10 K342 ["Name"]
      592 LOADK                            R11 K171 ["Waist"]
      593 SETTABLE                         R11 R9 R10
      594 GETIMPORT                        R10 K343 [Enum.AssetType.Torso]
      596 GETTABLEKS                       R10 R10 K342 ["Name"]
      598 LOADK                            R11 K298 ["Torso"]
      599 SETTABLE                         R11 R9 R10
      600 GETIMPORT                        R10 K344 [Enum.AssetType.RightArm]
      602 GETTABLEKS                       R10 R10 K342 ["Name"]
      604 LOADK                            R11 K300 ["RightArm"]
      605 SETTABLE                         R11 R9 R10
      606 GETIMPORT                        R10 K345 [Enum.AssetType.LeftArm]
      608 GETTABLEKS                       R10 R10 K342 ["Name"]
      610 LOADK                            R11 K299 ["LeftArm"]
      611 SETTABLE                         R11 R9 R10
      612 GETIMPORT                        R10 K346 [Enum.AssetType.LeftLeg]
      614 GETTABLEKS                       R10 R10 K342 ["Name"]
      616 LOADK                            R11 K301 ["LeftLeg"]
      617 SETTABLE                         R11 R9 R10
      618 GETIMPORT                        R10 K347 [Enum.AssetType.RightLeg]
      620 GETTABLEKS                       R10 R10 K342 ["Name"]
      622 LOADK                            R11 K302 ["RightLeg"]
      623 SETTABLE                         R11 R9 R10
      624 GETIMPORT                        R10 K349 [Enum.AssetType.DynamicHead]
      626 GETTABLEKS                       R10 R10 K342 ["Name"]
      628 LOADK                            R11 K350 ["HeadBodyPart"]
      629 SETTABLE                         R11 R9 R10
      630 GETIMPORT                        R10 K32 [Enum.AssetType.TShirtAccessory]
      632 GETTABLEKS                       R10 R10 K342 ["Name"]
      634 LOADK                            R11 K351 ["TShirts"]
      635 SETTABLE                         R11 R9 R10
      636 GETIMPORT                        R10 K30 [Enum.AssetType.ShirtAccessory]
      638 GETTABLEKS                       R10 R10 K342 ["Name"]
      640 LOADK                            R11 K352 ["Shirts"]
      641 SETTABLE                         R11 R9 R10
      642 GETIMPORT                        R10 K38 [Enum.AssetType.PantsAccessory]
      644 GETTABLEKS                       R10 R10 K342 ["Name"]
      646 LOADK                            R11 K153 ["Pants"]
      647 SETTABLE                         R11 R9 R10
      648 GETIMPORT                        R10 K34 [Enum.AssetType.JacketAccessory]
      650 GETTABLEKS                       R10 R10 K342 ["Name"]
      652 LOADK                            R11 K353 ["Jackets"]
      653 SETTABLE                         R11 R9 R10
      654 GETIMPORT                        R10 K36 [Enum.AssetType.SweaterAccessory]
      656 GETTABLEKS                       R10 R10 K342 ["Name"]
      658 LOADK                            R11 K354 ["Sweaters"]
      659 SETTABLE                         R11 R9 R10
      660 GETIMPORT                        R10 K40 [Enum.AssetType.ShortsAccessory]
      662 GETTABLEKS                       R10 R10 K342 ["Name"]
      664 LOADK                            R11 K163 ["Shorts"]
      665 SETTABLE                         R11 R9 R10
      666 GETIMPORT                        R10 K42 [Enum.AssetType.DressSkirtAccessory]
      668 GETTABLEKS                       R10 R10 K342 ["Name"]
      670 LOADK                            R11 K355 ["Skirts"]
      671 SETTABLE                         R11 R9 R10
      672 GETIMPORT                        R10 K56 [Enum.AssetType.EyebrowAccessory]
      674 GETTABLEKS                       R10 R10 K342 ["Name"]
      676 LOADK                            R11 K272 ["Eyebrows"]
      677 SETTABLE                         R11 R9 R10
      678 GETIMPORT                        R10 K58 [Enum.AssetType.EyelashAccessory]
      680 GETTABLEKS                       R10 R10 K342 ["Name"]
      682 LOADK                            R11 K270 ["Eyelashes"]
      683 SETTABLE                         R11 R9 R10
      684 GETIMPORT                        R10 K46 [Enum.AssetType.FaceMakeup]
      686 GETTABLEKS                       R10 R10 K342 ["Name"]
      688 LOADK                            R11 K45 ["FaceMakeup"]
      689 SETTABLE                         R11 R9 R10
      690 GETIMPORT                        R10 K48 [Enum.AssetType.LipMakeup]
      692 GETTABLEKS                       R10 R10 K342 ["Name"]
      694 LOADK                            R11 K47 ["LipMakeup"]
      695 SETTABLE                         R11 R9 R10
      696 GETIMPORT                        R10 K50 [Enum.AssetType.EyeMakeup]
      698 GETTABLEKS                       R10 R10 K342 ["Name"]
      700 LOADK                            R11 K49 ["EyeMakeup"]
      701 SETTABLE                         R11 R9 R10
      702 MOVE                             R11 R2
      703 CALL                             R11 0 1
      704 JUMPIFNOT                        R11 ; [+21]
      705 NEWTABLE                         R10 4 0
      707 GETIMPORT                        R11 K356 [Enum.AssetType.Shirt]
      709 GETTABLEKS                       R11 R11 K342 ["Name"]
      711 LOADK                            R12 K357 ["ClassicShirts"]
      712 SETTABLE                         R12 R10 R11
      713 GETIMPORT                        R11 K358 [Enum.AssetType.TShirt]
      715 GETTABLEKS                       R11 R11 K342 ["Name"]
      717 LOADK                            R12 K359 ["ClassicTShirts"]
      718 SETTABLE                         R12 R10 R11
      719 GETIMPORT                        R11 K360 [Enum.AssetType.Pants]
      721 GETTABLEKS                       R11 R11 K342 ["Name"]
      723 LOADK                            R12 K361 ["ClassicPants"]
      724 SETTABLE                         R12 R10 R11
      725 JUMP                             ; [+2]
      726 NEWTABLE                         R10 0 0
      728 CALL                             R8 2 1
      729 SETTABLEKS                       R8 R7 K362 ["MARKETPLACE_ASSET_TYPE_TO_PALETTE_KEY"]
      731 NEWTABLE                         R8 8 0
      733 GETIMPORT                        R9 K46 [Enum.AssetType.FaceMakeup]
      735 LOADK                            R10 K363 ["makeup"]
      736 SETTABLE                         R10 R8 R9
      737 GETIMPORT                        R9 K48 [Enum.AssetType.LipMakeup]
      739 LOADK                            R10 K363 ["makeup"]
      740 SETTABLE                         R10 R8 R9
      741 GETIMPORT                        R9 K50 [Enum.AssetType.EyeMakeup]
      743 LOADK                            R10 K363 ["makeup"]
      744 SETTABLE                         R10 R8 R9
      745 GETIMPORT                        R9 K56 [Enum.AssetType.EyebrowAccessory]
      747 LOADK                            R10 K364 ["layered"]
      748 SETTABLE                         R10 R8 R9
      749 GETIMPORT                        R9 K58 [Enum.AssetType.EyelashAccessory]
      751 LOADK                            R10 K364 ["layered"]
      752 SETTABLE                         R10 R8 R9
      753 SETTABLEKS                       R8 R7 K365 ["MARKETPLACE_PUBLISH_ASSET_TYPE_TO_MAKEUP_ASSET_TYPE"]
      755 NEWTABLE                         R8 8 0
      757 GETIMPORT                        R9 K32 [Enum.AssetType.TShirtAccessory]
      759 LOADK                            R10 K366 ["Top"]
      760 SETTABLE                         R10 R8 R9
      761 GETIMPORT                        R9 K30 [Enum.AssetType.ShirtAccessory]
      763 LOADK                            R10 K366 ["Top"]
      764 SETTABLE                         R10 R8 R9
      765 GETIMPORT                        R9 K36 [Enum.AssetType.SweaterAccessory]
      767 LOADK                            R10 K366 ["Top"]
      768 SETTABLE                         R10 R8 R9
      769 GETIMPORT                        R9 K38 [Enum.AssetType.PantsAccessory]
      771 LOADK                            R10 K367 ["Bottom"]
      772 SETTABLE                         R10 R8 R9
      773 GETIMPORT                        R9 K40 [Enum.AssetType.ShortsAccessory]
      775 LOADK                            R10 K367 ["Bottom"]
      776 SETTABLE                         R10 R8 R9
      777 GETIMPORT                        R9 K42 [Enum.AssetType.DressSkirtAccessory]
      779 LOADK                            R10 K367 ["Bottom"]
      780 SETTABLE                         R10 R8 R9
      781 SETTABLEKS                       R8 R7 K368 ["MARKETPLACE_CLOTHING_SLOTS"]
      783 GETIMPORT                        R8 K292 [Color3.fromRGB]
      785 LOADN                            R9 205
      786 LOADN                            R10 205
      787 LOADN                            R11 204
      788 CALL                             R8 3 1
      789 SETTABLEKS                       R8 R7 K369 ["DEFAULT_SKIN_TONE"]
      791 RETURN                           R7 1
