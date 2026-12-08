MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 256 0
        3 LOADK                            R1 K0 ["AnimationClipEditor"]
        4 SETTABLEKS                       R1 R0 K1 ["PLUGIN_NAME"]
        6 LOADK                            R1 K2 [""]
        7 SETTABLEKS                       R1 R0 K3 ["PLUGIN_ICON"]
        9 LOADK                            R1 K4 ["rbxasset://textures/ui/LuaChat/icons/ic-check@2x.png"]
       10 SETTABLEKS                       R1 R0 K5 ["CHECK_IMAGE"]
       12 DUPTABLE                         R1 K16 [{["EulerAnglesOrder"] = "ACE_EulerAnglesOrder", ["RotationType"] = "ACE_RotationType", ["ShowAsSeconds"] = "ACE_ShowAsSeconds", ["SnapMode"] = "ACE_SnapMode", ["TimelineUnit"] = "ACE_TimelineUnit"}]
       13 SETTABLEKS                       R1 R0 K17 ["SETTINGS"]
       15 DUPTABLE                         R1 K24 [{["AnimSaves"] = "RBX_ANIMSAVES", ["Microbones"] = "RBX_MICROBONE_NODES", ["IkData"] = "IkData", ["IkTargets"] = "IkTargets"}]
       16 SETTABLEKS                       R1 R0 K25 ["FOLDERS"]
       18 LOADK                            R1 K26 ["animationUploadSuccess"]
       19 SETTABLEKS                       R1 R0 K27 ["ANIMATION_UPLOAD_SUCCESS_EVENT_NAME"]
       21 LOADK                            R1 K28 [0.04]
       22 SETTABLEKS                       R1 R0 K29 ["ZOOM_INCREMENT"]
       24 LOADN                            R1 30
       25 SETTABLEKS                       R1 R0 K30 ["DEFAULT_FRAMERATE"]
       27 LOADN                            R1 1
       28 SETTABLEKS                       R1 R0 K31 ["MIN_FRAMERATE"]
       30 LOADN                            R1 120
       31 SETTABLEKS                       R1 R0 K32 ["MAX_FRAMERATE"]
       33 LOADK                            R1 K33 [0.01]
       34 SETTABLEKS                       R1 R0 K34 ["MIN_PLAYBACK_SPEED"]
       36 LOADN                            R1 10
       37 SETTABLEKS                       R1 R0 K35 ["MAX_PLAYBACK_SPEED"]
       39 LOADN                            R1 1800
       40 SETTABLEKS                       R1 R0 K36 ["MAX_TIME"]
       42 LOADN                            R1 2400
       43 SETTABLEKS                       R1 R0 K37 ["TICK_FREQUENCY"]
       45 LOADN                            R1 2400
       46 SETTABLEKS                       R1 R0 K38 ["DEFAULT_TICK_FREQUENCY"]
       48 LOADN                            R1 30
       49 SETTABLEKS                       R1 R0 K39 ["MAX_DISPLAYED_TIME"]
       51 LOADN                            R1 30
       52 SETTABLEKS                       R1 R0 K40 ["MIN_TIMELINE_RANGE"]
       54 GETIMPORT                        R1 K43 [Vector2.new]
       56 LOADN                            R2 640
       57 LOADN                            R3 200
       58 CALL                             R1 2 1
       59 SETTABLEKS                       R1 R0 K44 ["MAIN_FLOATING_SIZE"]
       61 GETIMPORT                        R1 K43 [Vector2.new]
       63 LOADN                            R2 1024
       64 LOADN                            R3 200
       65 CALL                             R1 2 1
       66 SETTABLEKS                       R1 R0 K45 ["MAIN_TEST_SIZE"]
       68 LOADN                            R1 20
       69 SETTABLEKS                       R1 R0 K46 ["MAX_WAYPOINT_SIZE"]
       71 LOADN                            R1 8
       72 SETTABLEKS                       R1 R0 K47 ["MIN_SPACE_BETWEEN_KEYS"]
       74 LOADN                            R1 72
       75 SETTABLEKS                       R1 R0 K48 ["TRACK_PADDING_SMALL"]
       77 LOADN                            R1 84
       78 SETTABLEKS                       R1 R0 K49 ["TRACK_PADDING_MEDIUM"]
       80 LOADN                            R1 96
       81 SETTABLEKS                       R1 R0 K50 ["TRACK_PADDING_LARGE"]
       83 LOADN                            R1 22
       84 SETTABLEKS                       R1 R0 K51 ["SUMMARY_TRACK_HEIGHT"]
       86 LOADN                            R1 22
       87 SETTABLEKS                       R1 R0 K52 ["TRACK_HEIGHT"]
       89 GETIMPORT                        R1 K55 [UDim2.fromOffset]
       91 LOADN                            R2 6
       92 LOADN                            R3 20
       93 CALL                             R1 2 1
       94 SETTABLEKS                       R1 R0 K56 ["EVENT_MARKER_SIZE"]
       96 GETIMPORT                        R1 K55 [UDim2.fromOffset]
       98 LOADN                            R2 8
       99 LOADN                            R3 22
      100 CALL                             R1 2 1
      101 SETTABLEKS                       R1 R0 K57 ["EVENT_MARKER_BORDER_SIZE"]
      103 LOADN                            R1 24
      104 SETTABLEKS                       R1 R0 K58 ["TIMELINE_HEIGHT"]
      106 LOADN                            R1 200
      107 SETTABLEKS                       R1 R0 K59 ["CONTROLS_WIDTH"]
      109 LOADN                            R1 100
      110 SETTABLEKS                       R1 R0 K60 ["TIME_DISPLAY_WIDTH"]
      112 LOADN                            R1 17
      113 SETTABLEKS                       R1 R0 K61 ["SCROLL_BAR_SIZE"]
      115 LOADN                            R1 2
      116 SETTABLEKS                       R1 R0 K62 ["SCROLL_BAR_PADDING"]
      118 LOADN                            R1 445
      119 SETTABLEKS                       R1 R0 K63 ["TRACK_LIST_START_WIDTH"]
      121 LOADN                            R1 440
      122 SETTABLEKS                       R1 R0 K64 ["TRACK_LIST_MIN_WIDTH"]
      124 LOADN                            R1 190
      125 SETTABLEKS                       R1 R0 K65 ["TIMELINE_MIN_WIDTH"]
      127 LOADN                            R1 8
      128 SETTABLEKS                       R1 R0 K66 ["INDENT_PADDING"]
      130 LOADN                            R1 10
      131 SETTABLEKS                       R1 R0 K67 ["ARROW_SIZE"]
      133 LOADN                            R1 16
      134 SETTABLEKS                       R1 R0 K68 ["TRACKLIST_BUTTON_SIZE"]
      136 LOADN                            R1 8
      137 SETTABLEKS                       R1 R0 K69 ["TRACKLIST_RIGHT_PADDING"]
      139 LOADN                            R1 80
      140 SETTABLEKS                       R1 R0 K70 ["NUMBERBOX_WIDTH"]
      142 LOADN                            R1 4
      143 SETTABLEKS                       R1 R0 K71 ["NUMBERBOX_PADDING"]
      145 LOADK                            R1 K72 [0.05]
      146 SETTABLEKS                       R1 R0 K73 ["NUMBERBOX_DRAG_MULTIPLIER"]
      148 LOADK                            R1 K33 [0.01]
      149 SETTABLEKS                       R1 R0 K74 ["NUMBERBOX_FACS_DRAG_MULTIPLIER"]
      151 LOADN                            R1 5
      152 SETTABLEKS                       R1 R0 K75 ["NUMBERTRACK_PADDING"]
      154 LOADN                            R1 6
      155 SETTABLEKS                       R1 R0 K76 ["KEYFRAME_WIDTH"]
      157 LOADN                            R1 1
      158 SETTABLEKS                       R1 R0 K77 ["KEYFRAME_BORDER_SIZE"]
      160 LOADN                            R1 2
      161 SETTABLEKS                       R1 R0 K78 ["KEYFRAME_BORDER_SIZE_SELECTED"]
      163 LOADN                            R1 8
      164 SETTABLEKS                       R1 R0 K79 ["SUMMARY_KEYFRAME_WIDTH"]
      166 LOADN                            R1 1000
      167 SETTABLEKS                       R1 R0 K80 ["MAX_VISIBLE_KEYFRAMES"]
      169 LOADN                            R1 1
      170 SETTABLEKS                       R1 R0 K81 ["LENGTH_PADDING"]
      172 LOADN                            R1 5
      173 SETTABLEKS                       R1 R0 K82 ["NUM_TICKS"]
      175 LOADN                            R1 125
      176 SETTABLEKS                       R1 R0 K83 ["TICK_SPACING"]
      178 LOADN                            R1 5
      179 SETTABLEKS                       R1 R0 K84 ["SCALE_NUM_TICKS"]
      181 LOADN                            R1 300
      182 SETTABLEKS                       R1 R0 K85 ["SCALE_TICK_SPACING"]
      184 GETIMPORT                        R1 K55 [UDim2.fromOffset]
      186 LOADN                            R2 320
      187 LOADN                            R3 130
      188 CALL                             R1 2 1
      189 SETTABLEKS                       R1 R0 K86 ["PROMPT_SIZE"]
      191 GETIMPORT                        R1 K43 [Vector2.new]
      193 LOADN                            R2 100
      194 LOADN                            R3 25
      195 CALL                             R1 2 1
      196 SETTABLEKS                       R1 R0 K87 ["PROMPT_BUTTON_SIZE"]
      198 LOADN                            R1 10
      199 SETTABLEKS                       R1 R0 K88 ["PROMPT_BUTTON_PADDING"]
      201 LOADN                            R1 15
      202 SETTABLEKS                       R1 R0 K89 ["PROMPT_VERTICAL_PADDING"]
      204 LOADN                            R1 20
      205 SETTABLEKS                       R1 R0 K90 ["PROMPT_HORIZONTAL_PADDING"]
      207 LOADK                            R1 K91 [0.7]
      208 SETTABLEKS                       R1 R0 K92 ["TRANSLATION_STIFFNESS"]
      210 LOADK                            R1 K91 [0.7]
      211 SETTABLEKS                       R1 R0 K93 ["ROTATION_STIFFNESS"]
      213 LOADK                            R1 K33 [0.01]
      214 SETTABLEKS                       R1 R0 K94 ["MIN_TRANSLATION_STIFFNESS"]
      216 LOADK                            R1 K33 [0.01]
      217 SETTABLEKS                       R1 R0 K95 ["MIN_ROTATION_STIFFNESS"]
      219 LOADN                            R1 10
      220 SETTABLEKS                       R1 R0 K96 ["MIN_EFFECTOR_DISTANCE"]
      222 DUPTABLE                         R1 K100 [{["AnimationConstraint"] = "AnimationConstraint", ["Bone"] = "Bone", ["Motor6D"] = "Motor6D"}]
      223 SETTABLEKS                       R1 R0 K101 ["JOINT_TYPES"]
      225 GETIMPORT                        R1 K104 [Color3.fromRGB]
      227 LOADN                            R2 232
      228 LOADN                            R3 112
      229 LOADN                            R4 240
      230 CALL                             R1 3 1
      231 SETTABLEKS                       R1 R0 K105 ["BONE_NODE_COLOR"]
      233 GETIMPORT                        R1 K104 [Color3.fromRGB]
      235 LOADN                            R2 107
      236 LOADN                            R3 50
      237 LOADN                            R4 124
      238 CALL                             R1 3 1
      239 SETTABLEKS                       R1 R0 K106 ["BONE_LINK_COLOR"]
      241 GETIMPORT                        R1 K104 [Color3.fromRGB]
      243 LOADN                            R2 207
      244 LOADN                            R3 88
      245 LOADN                            R4 224
      246 CALL                             R1 3 1
      247 SETTABLEKS                       R1 R0 K107 ["BONE_CONE_COLOR"]
      249 LOADK                            R1 K108 [0.15]
      250 SETTABLEKS                       R1 R0 K109 ["BONE_NODE_TRANSPARENCY"]
      252 LOADK                            R1 K110 [0.45]
      253 SETTABLEKS                       R1 R0 K111 ["BONE_LINK_TRANSPARENCY"]
      255 LOADK                            R1 K112 [0.3]
      256 SETTABLEKS                       R1 R0 K113 ["BONE_TRANSPARENCY_DEFAULT"]
      258 LOADN                            R1 0
      259 SETTABLEKS                       R1 R0 K114 ["BONE_TRANSPARENCY_HOVER"]
      261 GETIMPORT                        R1 K104 [Color3.fromRGB]
      263 LOADN                            R2 207
      264 LOADN                            R3 88
      265 LOADN                            R4 224
      266 CALL                             R1 3 1
      267 SETTABLEKS                       R1 R0 K115 ["BONE_COLOR_DEFAULT"]
      269 GETIMPORT                        R1 K104 [Color3.fromRGB]
      271 LOADN                            R2 300
      272 LOADN                            R3 88
      273 LOADN                            R4 224
      274 CALL                             R1 3 1
      275 SETTABLEKS                       R1 R0 K116 ["BONE_COLOR_HOVER"]
      277 GETIMPORT                        R1 K104 [Color3.fromRGB]
      279 LOADN                            R2 13
      280 LOADN                            R3 105
      281 LOADN                            R4 172
      282 CALL                             R1 3 1
      283 SETTABLEKS                       R1 R0 K117 ["BONE_COLOR_SELECTED"]
      285 LOADN                            R1 15
      286 SETTABLEKS                       R1 R0 K118 ["LENGTH_TO_RADIUS_RATIO"]
      288 LOADN                            R1 30
      289 SETTABLEKS                       R1 R0 K119 ["SNAP_TO_KEYFRAME_THRESHOLD"]
      291 DUPTABLE                         R1 K123 [{["Keyframes"] = "Keyframes", ["Frames"] = "Frames", ["None"] = "None"}]
      292 SETTABLEKS                       R1 R0 K124 ["SNAP_MODES"]
      294 LOADK                            R1 K125 ["ROBLOX_R15_IK_CONSTRAINTS"]
      295 SETTABLEKS                       R1 R0 K126 ["TEMPORARY_CONSTRAINTS"]
      297 LOADK                            R1 K127 ["RBX_TMP_CONTROL_RIG"]
      298 SETTABLEKS                       R1 R0 K128 ["TEMPORARY_CONTROL_RIG_ANIMATION"]
      300 LOADK                            R1 K129 ["Imported Animation Clip"]
      301 SETTABLEKS                       R1 R0 K130 ["DEFAULT_IMPORTED_NAME"]
      303 LOADK                            R1 K131 ["Automatic Save"]
      304 SETTABLEKS                       R1 R0 K132 ["DEFAULT_AUTOSAVE_NAME"]
      306 LOADK                            R1 K133 ["Keyframe"]
      307 SETTABLEKS                       R1 R0 K134 ["DEFAULT_KEYFRAME_NAME"]
      309 LOADK                            R1 K135 ["FaceControls"]
      310 SETTABLEKS                       R1 R0 K136 ["FACE_CONTROLS_FOLDER"]
      312 DUPTABLE                         R1 K147 [{["CFrame"] = "CFrame", ["Facs"] = "Facs", ["Other"] = "Other", ["Position"] = "Position", ["Number"] = "Number", ["Angle"] = "Angle", ["Quaternion"] = "Quaternion", ["EulerAngles"] = "EulerAngles", ["IkData"] = "IkData", ["IkTarget"] = "IkTarget", ["Folder"] = "Folder"}]
      313 SETTABLEKS                       R1 R0 K148 ["TRACK_TYPES"]
      315 DUPTABLE                         R1 K157 [{["Position"] = "Position", ["Rotation"] = "Rotation", ["X"] = "X", ["Y"] = "Y", ["Z"] = "Z", ["IkData"] = "IkData", ["OffsetPos"] = "OffsetPos", ["OffsetRot"] = "OffsetRot", ["Weight"] = "Weight", ["SurfacePoint"] = "SurfacePoint"}]
      316 SETTABLEKS                       R1 R0 K158 ["PROPERTY_KEYS"]
      318 DUPTABLE                         R1 K161 [{["Edit"] = "Edit", ["Delete"] = "Delete"}]
      319 SETTABLEKS                       R1 R0 K162 ["ACTION_KEYS"]
      321 DUPTABLE                         R1 K166 [{["AddIkTarget"] = "AddIkTarget", ["SetTargetInstance"] = "SetTargetInstance", ["DeleteIkTarget"] = "DeleteIkTarget"}]
      322 SETTABLEKS                       R1 R0 K167 ["TRACK_ACTIONS"]
      324 DUPTABLE                         R1 K172 [{["Clip"] = "Clip", ["NewClip"] = "New Clip", ["Separator"] = "Separator"}]
      325 SETTABLEKS                       R1 R0 K173 ["CLIP_DROPDOWN_TYPES"]
      327 DUPTABLE                         R1 K195 [{["AnimConstraintMissingPart0"] = "AnimConstraintMissingPart0", ["AnimConstraintMissingPart1"] = "AnimConstraintMissingPart1", ["BoneNameCollision"] = "BoneNameCollision", ["CircularRig"] = "CircularRig", ["DoubleJoints"] = "DoubleJoints", ["FaceControlsParent"] = "FaceControlsParent", ["MissingPart0"] = "MissingPart0_Migrated", ["MissingPart1"] = "MissingPart1_Migrated", ["MultipleFaceControls"] = "MultipleFaceControls", ["MultipleMotorsOrAnimConstraints"] = "MultipleMotorsOrAnimConstraints", ["MultipleParents"] = "MultipleParents_Migrated", ["NameCollision"] = "NameCollision", ["NoAnimationController"] = "NoAnimationController", ["NoJoints"] = "NoJoints", ["NoMotors"] = "NoMotors", ["NoRoot"] = "NoRoot", ["PartBoneNameCollision"] = "PartBoneNameCollision", ["PartsAnchored"] = "PartsAnchored"}]
      328 SETTABLEKS                       R1 R0 K196 ["RIG_ERRORS"]
      330 DUPTABLE                         R1 K198 [{["PartsAnchored"] = "PartsAnchoredWarning"}]
      331 SETTABLEKS                       R1 R0 K199 ["RIG_WARNINGS"]
      333 DUPTABLE                         R1 K201 [{["OpenedWhileRunning"] = "OpenedWhileRunning"}]
      334 SETTABLEKS                       R1 R0 K202 ["EDITOR_ERRORS"]
      336 LOADK                            R1 K203 ["EditorErrors"]
      337 SETTABLEKS                       R1 R0 K204 ["EDITOR_ERRORS_KEY"]
      339 LOADK                            R1 K205 ["ErrorsHeader"]
      340 SETTABLEKS                       R1 R0 K206 ["RIG_ERRORS_HEADER_KEY"]
      342 LOADK                            R1 K207 ["RigErrors"]
      343 SETTABLEKS                       R1 R0 K208 ["RIG_ERRORS_KEY"]
      345 LOADK                            R1 K209 ["Dialog"]
      346 SETTABLEKS                       R1 R0 K210 ["DIALOG_KEY"]
      348 DUPTABLE                         R1 K213 [{["SecondsDecimal"] = "SecondsDecimal", ["Seconds"] = "Seconds", ["Frames"] = "Frames"}]
      349 SETTABLEKS                       R1 R0 K214 ["TIMELINE_UNITS"]
      351 NEWTABLE                         R1 0 3
      353 LOADK                            R2 K211 ["SecondsDecimal"]
      354 LOADK                            R3 K212 ["Seconds"]
      355 LOADK                            R4 K121 ["Frames"]
      356 SETLIST                          R1 R2 3 [1]
      358 SETTABLEKS                       R1 R0 K215 ["TIMELINE_UNITS_ORDER"]
      360 DUPTABLE                         R1 K226 [{["FPS_24"] = 24, ["FPS_30"] = 30, ["FPS_60"] = 60, ["FPS_120"] = 120, ["CUSTOM"] = -1}]
      361 SETTABLEKS                       R1 R0 K227 ["FRAMERATES"]
      363 DUPTABLE                         R1 K234 [{["Static"] = 0, ["Default"] = 16, ["FromRig"] = "FromRig", ["Custom"] = "Custom"}]
      364 SETTABLEKS                       R1 R0 K235 ["GRIDSPEEDS"]
      366 DUPTABLE                         R1 K246 [{["PBS_025"] = 0.25, ["PBS_05"] = 0.5, ["PBS_1"] = 1, ["PBS_2"] = 2, ["PBS_4"] = 4, ["CUSTOM"] = -1}]
      367 SETTABLEKS                       R1 R0 K247 ["PLAYBACK_SPEEDS"]
      369 DUPTABLE                         R1 K250 [{["Events"] = "Events", ["Keyframes"] = "Keyframes", ["Channels"] = "Channels"}]
      370 SETTABLEKS                       R1 R0 K251 ["CLIPBOARD_TYPE"]
      372 DUPTABLE                         R1 K254 [{["ShowSeparator"] = True}]
      373 SETTABLEKS                       R1 R0 K255 ["MENU_SEPARATOR"]
      375 NEWTABLE                         R1 8 0
      377 LOADK                            R2 K256 ["Primary"]
      378 SETTABLEKS                       R2 R1 K256 ["Primary"]
      380 LOADK                            R2 K257 ["Error"]
      381 SETTABLEKS                       R2 R1 K257 ["Error"]
      383 LOADK                            R2 K258 ["PrimaryError"]
      384 SETTABLEKS                       R2 R1 K258 ["PrimaryError"]
      386 GETIMPORT                        R2 K262 [Enum.PoseEasingStyle.Bounce]
      388 LOADK                            R3 K261 ["Bounce"]
      389 SETTABLE                         R3 R1 R2
      390 GETIMPORT                        R2 K264 [Enum.PoseEasingStyle.Constant]
      392 LOADK                            R3 K263 ["Constant"]
      393 SETTABLE                         R3 R1 R2
      394 GETIMPORT                        R2 K266 [Enum.PoseEasingStyle.Cubic]
      396 LOADK                            R3 K265 ["Cubic"]
      397 SETTABLE                         R3 R1 R2
      398 GETIMPORT                        R2 K268 [Enum.PoseEasingStyle.Elastic]
      400 LOADK                            R3 K267 ["Elastic"]
      401 SETTABLE                         R3 R1 R2
      402 GETIMPORT                        R2 K270 [Enum.PoseEasingStyle.CubicV2]
      404 LOADK                            R3 K265 ["Cubic"]
      405 SETTABLE                         R3 R1 R2
      406 SETTABLEKS                       R1 R0 K271 ["KEYFRAME_STYLE"]
      408 NEWTABLE                         R1 8 0
      410 GETIMPORT                        R2 K273 [Enum.PoseEasingStyle.Linear]
      412 LOADK                            R3 K274 ["rbxasset://textures/AnimationEditor/image_keyframe_linear_unselected.png"]
      413 SETTABLE                         R3 R1 R2
      414 GETIMPORT                        R2 K262 [Enum.PoseEasingStyle.Bounce]
      416 LOADK                            R3 K275 ["rbxasset://textures/AnimationEditor/image_keyframe_bounce_unselected.png"]
      417 SETTABLE                         R3 R1 R2
      418 GETIMPORT                        R2 K264 [Enum.PoseEasingStyle.Constant]
      420 LOADK                            R3 K276 ["rbxasset://textures/AnimationEditor/image_keyframe_constant_unselected.png"]
      421 SETTABLE                         R3 R1 R2
      422 GETIMPORT                        R2 K266 [Enum.PoseEasingStyle.Cubic]
      424 LOADK                            R3 K277 ["rbxasset://textures/AnimationEditor/image_keyframe_cubic_unselected.png"]
      425 SETTABLE                         R3 R1 R2
      426 GETIMPORT                        R2 K268 [Enum.PoseEasingStyle.Elastic]
      428 LOADK                            R3 K278 ["rbxasset://textures/AnimationEditor/image_keyframe_elastic_unselected.png"]
      429 SETTABLE                         R3 R1 R2
      430 GETIMPORT                        R2 K270 [Enum.PoseEasingStyle.CubicV2]
      432 LOADK                            R3 K277 ["rbxasset://textures/AnimationEditor/image_keyframe_cubic_unselected.png"]
      433 SETTABLE                         R3 R1 R2
      434 SETTABLEKS                       R1 R0 K279 ["MENU_ICONS"]
      436 DUPTABLE                         R1 K282 [{["BodyPart"] = "BodyPart", ["FullBody"] = "FullBody"}]
      437 SETTABLEKS                       R1 R0 K283 ["IK_MODE"]
      439 DUPTABLE                         R1 K286 [{["SelectionChanged"] = "SelectionChanged", ["ScrubberChanged"] = "ScrubberChanged"}]
      440 SETTABLEKS                       R1 R0 K287 ["SIGNAL_KEYS"]
      442 DUPTABLE                         R1 K304 [{["UpperTorso"] = "UpperTorso", ["LowerTorso"] = "LowerTorso", ["LeftFoot"] = "LeftFoot", ["RightFoot"] = "RightFoot", ["HumanoidRootPart"] = "HumanoidRootPart", ["Head"] = "Head", ["RightUpperLeg"] = "RightUpperLeg", ["RightLowerLeg"] = "RightLowerLeg", ["RightHand"] = "RightHand", ["LeftUpperLeg"] = "LeftUpperLeg", ["LeftLowerLeg"] = "LeftLowerLeg", ["LeftHand"] = "LeftHand", ["RightUpperArm"] = "RightUpperArm", ["RightLowerArm"] = "RightLowerArm", ["LeftUpperArm"] = "LeftUpperArm", ["LeftLowerArm"] = "LeftLowerArm"}]
      443 SETTABLEKS                       R1 R0 K305 ["R15_PARTS"]
      445 DUPTABLE                         R1 K314 [{"Ankle", "Knee", "Hip", "Waist", "Shoulder", "Elbow", "Wrist", "Neck"}]
      446 DUPTABLE                         R2 K326 [{["Type"] = "BallSocketConstraint", ["LimitsEnabled"] = False, ["Restitution"] = 0, ["TwistLimitsEnabled"] = False, ["UpperAngle"] = 20, ["TwistLowerAngle"] = -20, ["TwistUpperAngle"] = 20}]
      447 SETTABLEKS                       R2 R1 K306 ["Ankle"]
      449 DUPTABLE                         R2 K331 [{["Type"] = "HingeConstraint", ["LimitsEnabled"] = True, ["LowerAngle"] = -135, ["Restitution"] = 0, ["UpperAngle"] = -10}]
      450 SETTABLEKS                       R2 R1 K307 ["Knee"]
      452 DUPTABLE                         R2 K339 [{["Type"] = "BallSocketConstraint", ["LimitsEnabled"] = True, ["Restitution"] = 0, ["TwistLimitsEnabled"] = True, ["UpperAngle"] = 80, ["TwistLowerAngle"] = -3, ["TwistUpperAngle"] = 3, ["Axis"] = {0, -1, 0}, ["SecondaryAxis"] = {0, 0, 1}}]
      453 SETTABLEKS                       R2 R1 K308 ["Hip"]
      455 DUPTABLE                         R2 K342 [{["Type"] = "HingeConstraint", ["LimitsEnabled"] = True, ["LowerAngle"] = -90, ["Restitution"] = 0, ["UpperAngle"] = 90}]
      456 SETTABLEKS                       R2 R1 K309 ["Waist"]
      458 DUPTABLE                         R2 K345 [{["Type"] = "BallSocketConstraint", ["LimitsEnabled"] = True, ["Restitution"] = 0, ["TwistLimitsEnabled"] = False, ["UpperAngle"] = 170, ["TwistLowerAngle"] = -90, ["TwistUpperAngle"] = 135}]
      459 SETTABLEKS                       R2 R1 K310 ["Shoulder"]
      461 DUPTABLE                         R2 K346 [{["Type"] = "HingeConstraint", ["LimitsEnabled"] = True, ["LowerAngle"] = 0, ["Restitution"] = 0, ["UpperAngle"] = 135}]
      462 SETTABLEKS                       R2 R1 K311 ["Elbow"]
      464 DUPTABLE                         R2 K347 [{["Type"] = "BallSocketConstraint", ["LimitsEnabled"] = True, ["Restitution"] = 0, ["TwistLimitsEnabled"] = True, ["UpperAngle"] = 20, ["TwistLowerAngle"] = 0, ["TwistUpperAngle"] = 0}]
      465 SETTABLEKS                       R2 R1 K312 ["Wrist"]
      467 DUPTABLE                         R2 K350 [{["Type"] = "BallSocketConstraint", ["LimitsEnabled"] = True, ["Restitution"] = 0, ["TwistLimitsEnabled"] = False, ["UpperAngle"] = 30, ["TwistLowerAngle"] = -70, ["TwistUpperAngle"] = 70}]
      468 SETTABLEKS                       R2 R1 K313 ["Neck"]
      470 SETTABLEKS                       R1 R0 K351 ["CONSTRAINTS_CONFIG"]
      472 DUPTABLE                         R1 K357 [{["Mouth"] = "Mouth", ["Jaw"] = "Jaw", ["Brows"] = "Brows", ["Eyes"] = "Eyes", ["Tongue"] = "Tongue", ["Other"] = "Other"}]
      473 SETTABLEKS                       R1 R0 K358 ["FACS_REGIONS"]
      475 NEWTABLE                         R1 8 0
      477 GETIMPORT                        R2 K264 [Enum.PoseEasingStyle.Constant]
      479 GETIMPORT                        R3 K360 [Enum.KeyInterpolationMode.Constant]
      481 SETTABLE                         R3 R1 R2
      482 GETIMPORT                        R2 K273 [Enum.PoseEasingStyle.Linear]
      484 GETIMPORT                        R3 K361 [Enum.KeyInterpolationMode.Linear]
      486 SETTABLE                         R3 R1 R2
      487 GETIMPORT                        R2 K266 [Enum.PoseEasingStyle.Cubic]
      489 GETIMPORT                        R3 K362 [Enum.KeyInterpolationMode.Cubic]
      491 SETTABLE                         R3 R1 R2
      492 GETIMPORT                        R2 K262 [Enum.PoseEasingStyle.Bounce]
      494 GETIMPORT                        R3 K362 [Enum.KeyInterpolationMode.Cubic]
      496 SETTABLE                         R3 R1 R2
      497 GETIMPORT                        R2 K268 [Enum.PoseEasingStyle.Elastic]
      499 GETIMPORT                        R3 K362 [Enum.KeyInterpolationMode.Cubic]
      501 SETTABLE                         R3 R1 R2
      502 GETIMPORT                        R2 K270 [Enum.PoseEasingStyle.CubicV2]
      504 GETIMPORT                        R3 K362 [Enum.KeyInterpolationMode.Cubic]
      506 SETTABLE                         R3 R1 R2
      507 SETTABLEKS                       R1 R0 K363 ["POSE_EASING_STYLE_TO_KEY_INTERPOLATION"]
      509 NEWTABLE                         R1 0 3
      511 GETIMPORT                        R2 K361 [Enum.KeyInterpolationMode.Linear]
      513 GETIMPORT                        R3 K360 [Enum.KeyInterpolationMode.Constant]
      515 GETIMPORT                        R4 K362 [Enum.KeyInterpolationMode.Cubic]
      517 SETLIST                          R1 R2 3 [1]
      519 SETTABLEKS                       R1 R0 K364 ["KEY_INTERPOLATION_MODE_ORDER"]
      521 NEWTABLE                         R1 0 6
      523 GETIMPORT                        R2 K273 [Enum.PoseEasingStyle.Linear]
      525 GETIMPORT                        R3 K264 [Enum.PoseEasingStyle.Constant]
      527 GETIMPORT                        R4 K270 [Enum.PoseEasingStyle.CubicV2]
      529 GETIMPORT                        R5 K268 [Enum.PoseEasingStyle.Elastic]
      531 GETIMPORT                        R6 K262 [Enum.PoseEasingStyle.Bounce]
      533 GETIMPORT                        R7 K266 [Enum.PoseEasingStyle.Cubic]
      535 SETLIST                          R1 R2 6 [1]
      537 SETTABLEKS                       R1 R0 K365 ["EASING_STYLE_ORDER"]
      539 NEWTABLE                         R1 8 0
      541 GETIMPORT                        R2 K273 [Enum.PoseEasingStyle.Linear]
      543 LOADK                            R3 K272 ["Linear"]
      544 SETTABLE                         R3 R1 R2
      545 GETIMPORT                        R2 K264 [Enum.PoseEasingStyle.Constant]
      547 LOADK                            R3 K263 ["Constant"]
      548 SETTABLE                         R3 R1 R2
      549 GETIMPORT                        R2 K266 [Enum.PoseEasingStyle.Cubic]
      551 LOADK                            R3 K366 ["Cubic (deprecated)"]
      552 SETTABLE                         R3 R1 R2
      553 GETIMPORT                        R2 K270 [Enum.PoseEasingStyle.CubicV2]
      555 LOADK                            R3 K269 ["CubicV2"]
      556 SETTABLE                         R3 R1 R2
      557 GETIMPORT                        R2 K268 [Enum.PoseEasingStyle.Elastic]
      559 LOADK                            R3 K267 ["Elastic"]
      560 SETTABLE                         R3 R1 R2
      561 GETIMPORT                        R2 K262 [Enum.PoseEasingStyle.Bounce]
      563 LOADK                            R3 K261 ["Bounce"]
      564 SETTABLE                         R3 R1 R2
      565 SETTABLEKS                       R1 R0 K367 ["EASING_STYLE_DISPLAY_TEXT"]
      567 NEWTABLE                         R1 0 3
      569 GETIMPORT                        R2 K370 [Enum.PoseEasingDirection.In]
      571 GETIMPORT                        R3 K372 [Enum.PoseEasingDirection.Out]
      573 GETIMPORT                        R4 K374 [Enum.PoseEasingDirection.InOut]
      575 SETLIST                          R1 R2 3 [1]
      577 SETTABLEKS                       R1 R0 K375 ["EASING_DIRECTION_ORDER"]
      579 NEWTABLE                         R1 0 6
      581 GETIMPORT                        R2 K378 [Enum.RotationOrder.XYZ]
      583 GETIMPORT                        R3 K380 [Enum.RotationOrder.XZY]
      585 GETIMPORT                        R4 K382 [Enum.RotationOrder.YXZ]
      587 GETIMPORT                        R5 K384 [Enum.RotationOrder.YZX]
      589 GETIMPORT                        R6 K386 [Enum.RotationOrder.ZXY]
      591 GETIMPORT                        R7 K388 [Enum.RotationOrder.ZYX]
      593 SETLIST                          R1 R2 6 [1]
      595 SETTABLEKS                       R1 R0 K389 ["EULER_ANGLES_ORDER"]
      597 DUPTABLE                         R1 K392 [{["Right"] = "Right", ["Left"] = "Left"}]
      598 SETTABLEKS                       R1 R0 K393 ["SLOPES"]
      600 DUPTABLE                         R1 K395 [{["Keyframe"] = "Keyframe", ["Tangent"] = "Tangent"}]
      601 SETTABLEKS                       R1 R0 K396 ["DRAG_MODE"]
      603 DUPTABLE                         R1 K401 [{["Reverse"] = "Reverse", ["Pause"] = "Pause", ["Play"] = "Play", ["Record"] = "Record"}]
      604 SETTABLEKS                       R1 R0 K402 ["PLAY_STATE"]
      606 DUPTABLE                         R1 K405 [{["DopeSheet"] = "DopeSheet", ["CurveCanvas"] = "CurveCanvas"}]
      607 SETTABLEKS                       R1 R0 K406 ["EDITOR_MODE"]
      609 LOADN                            R1 1
      610 SETTABLEKS                       R1 R0 K407 ["CURVE_WIDTH"]
      612 LOADN                            R1 2
      613 SETTABLEKS                       R1 R0 K408 ["CURVE_WIDTH_SELECTED"]
      615 LOADN                            R1 25
      616 SETTABLEKS                       R1 R0 K409 ["CURVE_RESOLUTION"]
      618 LOADN                            R1 5
      619 SETTABLEKS                       R1 R0 K410 ["CURVE_REFINEMENT"]
      621 LOADN                            R1 5
      622 SETTABLEKS                       R1 R0 K411 ["CURVE_INTERVAL"]
      624 LOADK                            R1 K412 [0.1]
      625 SETTABLEKS                       R1 R0 K413 ["CURVE_CANVAS_PADDING"]
      627 LOADK                            R1 K414 [0.2]
      628 SETTABLEKS                       R1 R0 K415 ["CURVE_CANVAS_MIN_RANGE"]
      630 LOADK                            R1 K416 [0.09]
      631 SETTABLEKS                       R1 R0 K417 ["TANGENT_CONTROL_LENGTH"]
      633 LOADN                            R1 1
      634 SETTABLEKS                       R1 R0 K418 ["TANGENT_CONTROL_WIDTH"]
      636 LOADN                            R1 3
      637 SETTABLEKS                       R1 R0 K419 ["SCRUBBER_MARKER_WIDTH"]
      639 LOADN                            R1 1000
      640 SETTABLEKS                       R1 R0 K420 ["NUMBER_PRECISION"]
      642 LOADN                            R1 100
      643 SETTABLEKS                       R1 R0 K421 ["NUMBER_FACS_PRECISION"]
      645 DUPTABLE                         R1 K422 [{["Number"] = "Position", ["Angle"] = "Angle"}]
      646 SETTABLEKS                       R1 R0 K423 ["SCALE_TYPE"]
      648 GETIMPORT                        R1 K55 [UDim2.fromOffset]
      650 LOADN                            R2 25
      651 LOADN                            R3 15
      652 CALL                             R1 2 1
      653 SETTABLEKS                       R1 R0 K424 ["TICK_LABEL_SIZE"]
      655 LOADN                            R1 17
      656 SETTABLEKS                       R1 R0 K425 ["TOGGLE_EDITOR_BUTTON_WIDTH"]
      658 LOADN                            R1 16
      659 SETTABLEKS                       R1 R0 K426 ["TOGGLE_EDITOR_BUTTON_HEIGHT"]
      661 LOADK                            R1 K237 [0.25]
      662 SETTABLEKS                       R1 R0 K427 ["CLAMPED_AUTO_TANGENT_THRESHOLD"]
      664 DUPTABLE                         R1 K452 [{["Initializing"] = 0, ["Pending"] = 1, ["Processing"] = 2, ["RequiresModeration"] = 3, ["Error"] = 4, ["ModerationRejected"] = 5, ["Success"] = 6, ["InputTooLong"] = 7, ["InputHasNoPerson"] = 8, ["InputUnstable"] = 9, ["TimedOut"] = 10, ["Cancelled"] = 11, ["MultiplePeopleInFrame"] = 12, ["UploadingData"] = 1001, ["ErrorUploadingData"] = 2001}]
      665 SETTABLEKS                       R1 R0 K453 ["ANIMATION_FROM_VIDEO_STATUS"]
      667 DUPTABLE                         R1 K456 [{["KeyframeSequence"] = "KeyframeSequence", ["CurveAnimation"] = "CurveAnimation"}]
      668 SETTABLEKS                       R1 R0 K457 ["ANIMATION_TYPE"]
      670 LOADK                            R1 K412 [0.1]
      671 SETTABLEKS                       R1 R0 K458 ["CANVAS_ZOOM_INCREMENT"]
      673 DUPTABLE                         R1 K464 [{["Hidden"] = "Hidden", ["FromImportFBX"] = "FromImportFBX", ["FromImportLiveAnimationCreator"] = "FromImportLiveAnimationCreator", ["FromImportFaceRecorder"] = "FromImportFaceRecorder", ["FromMenu"] = "FromMenu"}]
      674 SETTABLEKS                       R1 R0 K465 ["REDUCE_KEYFRAMES_DIALOG_MODE"]
      676 LOADK                            R1 K466 ["NamedKeyframeEvent"]
      677 SETTABLEKS                       R1 R0 K467 ["NAMED_KEYFRAMES_CHANNEL"]
      679 LOADK                            R1 K468 [0.75]
      680 SETTABLEKS                       R1 R0 K469 ["LEAF_BONE_LENGTH_RATIO"]
      682 DUPTABLE                         R1 K471 [{["Warning"] = 1, ["Error"] = 2}]
      683 SETTABLEKS                       R1 R0 K472 ["SEVERITY"]
      685 GETIMPORT                        R1 K43 [Vector2.new]
      687 GETTABLEKS                       R4 R0 K64 ["TRACK_LIST_MIN_WIDTH"]
      689 GETTABLEKS                       R5 R0 K65 ["TIMELINE_MIN_WIDTH"]
      691 ADD                              R3 R4 R5
      692 LOADN                            R4 10
      693 ADD                              R2 R3 R4
      694 LOADN                            R3 200
      695 CALL                             R1 2 1
      696 SETTABLEKS                       R1 R0 K473 ["MAIN_MINIMUM_SIZE"]
      698 GETTABLEKS                       R2 R0 K36 ["MAX_TIME"]
      700 GETTABLEKS                       R3 R0 K37 ["TICK_FREQUENCY"]
      702 MUL                              R1 R2 R3
      703 SETTABLEKS                       R1 R0 K474 ["MAX_ANIMATION_LENGTH"]
      705 DUPTABLE                         R1 K477 [{["Face"] = "Face", ["Body"] = "Body"}]
      706 SETTABLEKS                       R1 R0 K478 ["TRACKS_SUBSETS_TYPE"]
      708 NEWTABLE                         R1 16 0
      710 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      712 GETTABLEKS                       R2 R2 K288 ["UpperTorso"]
      714 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      716 GETTABLEKS                       R3 R3 K309 ["Waist"]
      718 SETTABLE                         R3 R1 R2
      719 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      721 GETTABLEKS                       R2 R2 K294 ["RightUpperLeg"]
      723 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      725 GETTABLEKS                       R3 R3 K308 ["Hip"]
      727 SETTABLE                         R3 R1 R2
      728 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      730 GETTABLEKS                       R2 R2 K297 ["LeftUpperLeg"]
      732 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      734 GETTABLEKS                       R3 R3 K308 ["Hip"]
      736 SETTABLE                         R3 R1 R2
      737 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      739 GETTABLEKS                       R2 R2 K300 ["RightUpperArm"]
      741 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      743 GETTABLEKS                       R3 R3 K310 ["Shoulder"]
      745 SETTABLE                         R3 R1 R2
      746 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      748 GETTABLEKS                       R2 R2 K302 ["LeftUpperArm"]
      750 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      752 GETTABLEKS                       R3 R3 K310 ["Shoulder"]
      754 SETTABLE                         R3 R1 R2
      755 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      757 GETTABLEKS                       R2 R2 K293 ["Head"]
      759 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      761 GETTABLEKS                       R3 R3 K313 ["Neck"]
      763 SETTABLE                         R3 R1 R2
      764 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      766 GETTABLEKS                       R2 R2 K303 ["LeftLowerArm"]
      768 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      770 GETTABLEKS                       R3 R3 K311 ["Elbow"]
      772 SETTABLE                         R3 R1 R2
      773 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      775 GETTABLEKS                       R2 R2 K299 ["LeftHand"]
      777 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      779 GETTABLEKS                       R3 R3 K312 ["Wrist"]
      781 SETTABLE                         R3 R1 R2
      782 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      784 GETTABLEKS                       R2 R2 K301 ["RightLowerArm"]
      786 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      788 GETTABLEKS                       R3 R3 K311 ["Elbow"]
      790 SETTABLE                         R3 R1 R2
      791 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      793 GETTABLEKS                       R2 R2 K296 ["RightHand"]
      795 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      797 GETTABLEKS                       R3 R3 K312 ["Wrist"]
      799 SETTABLE                         R3 R1 R2
      800 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      802 GETTABLEKS                       R2 R2 K298 ["LeftLowerLeg"]
      804 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      806 GETTABLEKS                       R3 R3 K307 ["Knee"]
      808 SETTABLE                         R3 R1 R2
      809 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      811 GETTABLEKS                       R2 R2 K290 ["LeftFoot"]
      813 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      815 GETTABLEKS                       R3 R3 K306 ["Ankle"]
      817 SETTABLE                         R3 R1 R2
      818 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      820 GETTABLEKS                       R2 R2 K295 ["RightLowerLeg"]
      822 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      824 GETTABLEKS                       R3 R3 K307 ["Knee"]
      826 SETTABLE                         R3 R1 R2
      827 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      829 GETTABLEKS                       R2 R2 K291 ["RightFoot"]
      831 GETTABLEKS                       R3 R0 K351 ["CONSTRAINTS_CONFIG"]
      833 GETTABLEKS                       R3 R3 K306 ["Ankle"]
      835 SETTABLE                         R3 R1 R2
      836 SETTABLEKS                       R1 R0 K479 ["PartToConstraintConfigMap"]
      838 NEWTABLE                         R1 16 0
      840 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      842 GETTABLEKS                       R2 R2 K289 ["LowerTorso"]
      844 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      846 GETTABLEKS                       R3 R3 K292 ["HumanoidRootPart"]
      848 SETTABLE                         R3 R1 R2
      849 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      851 GETTABLEKS                       R2 R2 K288 ["UpperTorso"]
      853 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      855 GETTABLEKS                       R3 R3 K289 ["LowerTorso"]
      857 SETTABLE                         R3 R1 R2
      858 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      860 GETTABLEKS                       R2 R2 K294 ["RightUpperLeg"]
      862 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      864 GETTABLEKS                       R3 R3 K289 ["LowerTorso"]
      866 SETTABLE                         R3 R1 R2
      867 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      869 GETTABLEKS                       R2 R2 K297 ["LeftUpperLeg"]
      871 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      873 GETTABLEKS                       R3 R3 K289 ["LowerTorso"]
      875 SETTABLE                         R3 R1 R2
      876 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      878 GETTABLEKS                       R2 R2 K300 ["RightUpperArm"]
      880 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      882 GETTABLEKS                       R3 R3 K288 ["UpperTorso"]
      884 SETTABLE                         R3 R1 R2
      885 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      887 GETTABLEKS                       R2 R2 K302 ["LeftUpperArm"]
      889 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      891 GETTABLEKS                       R3 R3 K288 ["UpperTorso"]
      893 SETTABLE                         R3 R1 R2
      894 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      896 GETTABLEKS                       R2 R2 K293 ["Head"]
      898 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      900 GETTABLEKS                       R3 R3 K288 ["UpperTorso"]
      902 SETTABLE                         R3 R1 R2
      903 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      905 GETTABLEKS                       R2 R2 K303 ["LeftLowerArm"]
      907 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      909 GETTABLEKS                       R3 R3 K302 ["LeftUpperArm"]
      911 SETTABLE                         R3 R1 R2
      912 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      914 GETTABLEKS                       R2 R2 K299 ["LeftHand"]
      916 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      918 GETTABLEKS                       R3 R3 K303 ["LeftLowerArm"]
      920 SETTABLE                         R3 R1 R2
      921 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      923 GETTABLEKS                       R2 R2 K301 ["RightLowerArm"]
      925 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      927 GETTABLEKS                       R3 R3 K300 ["RightUpperArm"]
      929 SETTABLE                         R3 R1 R2
      930 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      932 GETTABLEKS                       R2 R2 K296 ["RightHand"]
      934 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      936 GETTABLEKS                       R3 R3 K301 ["RightLowerArm"]
      938 SETTABLE                         R3 R1 R2
      939 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      941 GETTABLEKS                       R2 R2 K298 ["LeftLowerLeg"]
      943 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      945 GETTABLEKS                       R3 R3 K297 ["LeftUpperLeg"]
      947 SETTABLE                         R3 R1 R2
      948 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      950 GETTABLEKS                       R2 R2 K290 ["LeftFoot"]
      952 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      954 GETTABLEKS                       R3 R3 K298 ["LeftLowerLeg"]
      956 SETTABLE                         R3 R1 R2
      957 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      959 GETTABLEKS                       R2 R2 K295 ["RightLowerLeg"]
      961 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      963 GETTABLEKS                       R3 R3 K294 ["RightUpperLeg"]
      965 SETTABLE                         R3 R1 R2
      966 GETTABLEKS                       R2 R0 K305 ["R15_PARTS"]
      968 GETTABLEKS                       R2 R2 K291 ["RightFoot"]
      970 GETTABLEKS                       R3 R0 K305 ["R15_PARTS"]
      972 GETTABLEKS                       R3 R3 K295 ["RightLowerLeg"]
      974 SETTABLE                         R3 R1 R2
      975 SETTABLEKS                       R1 R0 K480 ["R15links"]
      977 NEWTABLE                         R1 64 0
      979 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
      981 GETTABLEKS                       R2 R2 K352 ["Mouth"]
      983 SETTABLEKS                       R2 R1 K481 ["ChinRaiserUpperLip"]
      985 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
      987 GETTABLEKS                       R2 R2 K352 ["Mouth"]
      989 SETTABLEKS                       R2 R1 K482 ["ChinRaiser"]
      991 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
      993 GETTABLEKS                       R2 R2 K352 ["Mouth"]
      995 SETTABLEKS                       R2 R1 K483 ["FlatPucker"]
      997 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
      999 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1001 SETTABLEKS                       R2 R1 K484 ["Funneler"]
     1003 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1005 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1007 SETTABLEKS                       R2 R1 K485 ["LowerLipSuck"]
     1009 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1011 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1013 SETTABLEKS                       R2 R1 K486 ["LipPresser"]
     1015 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1017 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1019 SETTABLEKS                       R2 R1 K487 ["LipsTogether"]
     1021 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1023 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1025 SETTABLEKS                       R2 R1 K488 ["MouthLeft"]
     1027 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1029 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1031 SETTABLEKS                       R2 R1 K489 ["MouthRight"]
     1033 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1035 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1037 SETTABLEKS                       R2 R1 K490 ["Pucker"]
     1039 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1041 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1043 SETTABLEKS                       R2 R1 K491 ["UpperLipSuck"]
     1045 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1047 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1049 SETTABLEKS                       R2 R1 K492 ["LeftCheekPuff"]
     1051 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1053 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1055 SETTABLEKS                       R2 R1 K493 ["LeftDimpler"]
     1057 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1059 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1061 SETTABLEKS                       R2 R1 K494 ["LeftLipCornerDown"]
     1063 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1065 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1067 SETTABLEKS                       R2 R1 K495 ["LeftLowerLipDepressor"]
     1069 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1071 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1073 SETTABLEKS                       R2 R1 K496 ["LeftLipCornerPuller"]
     1075 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1077 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1079 SETTABLEKS                       R2 R1 K497 ["LeftLipStretcher"]
     1081 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1083 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1085 SETTABLEKS                       R2 R1 K498 ["LeftUpperLipRaiser"]
     1087 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1089 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1091 SETTABLEKS                       R2 R1 K499 ["RightCheekPuff"]
     1093 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1095 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1097 SETTABLEKS                       R2 R1 K500 ["RightDimpler"]
     1099 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1101 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1103 SETTABLEKS                       R2 R1 K501 ["RightLipCornerDown"]
     1105 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1107 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1109 SETTABLEKS                       R2 R1 K502 ["RightLowerLipDepressor"]
     1111 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1113 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1115 SETTABLEKS                       R2 R1 K503 ["RightLipCornerPuller"]
     1117 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1119 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1121 SETTABLEKS                       R2 R1 K504 ["RightLipStretcher"]
     1123 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1125 GETTABLEKS                       R2 R2 K352 ["Mouth"]
     1127 SETTABLEKS                       R2 R1 K505 ["RightUpperLipRaiser"]
     1129 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1131 GETTABLEKS                       R2 R2 K353 ["Jaw"]
     1133 SETTABLEKS                       R2 R1 K506 ["JawDrop"]
     1135 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1137 GETTABLEKS                       R2 R2 K353 ["Jaw"]
     1139 SETTABLEKS                       R2 R1 K507 ["JawLeft"]
     1141 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1143 GETTABLEKS                       R2 R2 K353 ["Jaw"]
     1145 SETTABLEKS                       R2 R1 K508 ["JawRight"]
     1147 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1149 GETTABLEKS                       R2 R2 K354 ["Brows"]
     1151 SETTABLEKS                       R2 R1 K509 ["Corrugator"]
     1153 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1155 GETTABLEKS                       R2 R2 K354 ["Brows"]
     1157 SETTABLEKS                       R2 R1 K510 ["LeftBrowLowerer"]
     1159 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1161 GETTABLEKS                       R2 R2 K354 ["Brows"]
     1163 SETTABLEKS                       R2 R1 K511 ["LeftOuterBrowRaiser"]
     1165 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1167 GETTABLEKS                       R2 R2 K354 ["Brows"]
     1169 SETTABLEKS                       R2 R1 K512 ["LeftNoseWrinkler"]
     1171 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1173 GETTABLEKS                       R2 R2 K354 ["Brows"]
     1175 SETTABLEKS                       R2 R1 K513 ["LeftInnerBrowRaiser"]
     1177 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1179 GETTABLEKS                       R2 R2 K354 ["Brows"]
     1181 SETTABLEKS                       R2 R1 K514 ["RightBrowLowerer"]
     1183 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1185 GETTABLEKS                       R2 R2 K354 ["Brows"]
     1187 SETTABLEKS                       R2 R1 K515 ["RightOuterBrowRaiser"]
     1189 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1191 GETTABLEKS                       R2 R2 K354 ["Brows"]
     1193 SETTABLEKS                       R2 R1 K516 ["RightInnerBrowRaiser"]
     1195 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1197 GETTABLEKS                       R2 R2 K354 ["Brows"]
     1199 SETTABLEKS                       R2 R1 K517 ["RightNoseWrinkler"]
     1201 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1203 GETTABLEKS                       R2 R2 K355 ["Eyes"]
     1205 SETTABLEKS                       R2 R1 K518 ["EyesLookDown"]
     1207 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1209 GETTABLEKS                       R2 R2 K355 ["Eyes"]
     1211 SETTABLEKS                       R2 R1 K519 ["EyesLookLeft"]
     1213 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1215 GETTABLEKS                       R2 R2 K355 ["Eyes"]
     1217 SETTABLEKS                       R2 R1 K520 ["EyesLookUp"]
     1219 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1221 GETTABLEKS                       R2 R2 K355 ["Eyes"]
     1223 SETTABLEKS                       R2 R1 K521 ["EyesLookRight"]
     1225 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1227 GETTABLEKS                       R2 R2 K355 ["Eyes"]
     1229 SETTABLEKS                       R2 R1 K522 ["LeftCheekRaiser"]
     1231 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1233 GETTABLEKS                       R2 R2 K355 ["Eyes"]
     1235 SETTABLEKS                       R2 R1 K523 ["LeftEyeUpperLidRaiser"]
     1237 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1239 GETTABLEKS                       R2 R2 K355 ["Eyes"]
     1241 SETTABLEKS                       R2 R1 K524 ["LeftEyeClosed"]
     1243 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1245 GETTABLEKS                       R2 R2 K355 ["Eyes"]
     1247 SETTABLEKS                       R2 R1 K525 ["RightCheekRaiser"]
     1249 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1251 GETTABLEKS                       R2 R2 K355 ["Eyes"]
     1253 SETTABLEKS                       R2 R1 K526 ["RightEyeUpperLidRaiser"]
     1255 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1257 GETTABLEKS                       R2 R2 K355 ["Eyes"]
     1259 SETTABLEKS                       R2 R1 K527 ["RightEyeClosed"]
     1261 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1263 GETTABLEKS                       R2 R2 K356 ["Tongue"]
     1265 SETTABLEKS                       R2 R1 K528 ["TongueDown"]
     1267 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1269 GETTABLEKS                       R2 R2 K356 ["Tongue"]
     1271 SETTABLEKS                       R2 R1 K529 ["TongueOut"]
     1273 GETTABLEKS                       R2 R0 K358 ["FACS_REGIONS"]
     1275 GETTABLEKS                       R2 R2 K356 ["Tongue"]
     1277 SETTABLEKS                       R2 R1 K530 ["TongueUp"]
     1279 SETTABLEKS                       R1 R0 K531 ["FacsControlToRegionMap"]
     1281 DUPTABLE                         R1 K545 [{["LowerTorso"] = "Root", ["UpperTorso"] = "Waist", ["LeftFoot"] = "LeftAnkle", ["RightFoot"] = "RightAnkle", ["LeftHand"] = "LeftWrist", ["RightHand"] = "RightWrist", ["LeftLowerArm"] = "LeftElbow", ["RightLowerArm"] = "RightElbow", ["LeftLowerLeg"] = "LeftKnee", ["RightLowerLeg"] = "RightKnee", ["LeftUpperArm"] = "LeftShoulder", ["RightUpperArm"] = "RightShoulder", ["LeftUpperLeg"] = "LeftHip", ["RightUpperLeg"] = "RightHip", ["Head"] = "Neck"}]
     1282 SETTABLEKS                       R1 R0 K546 ["PART1_TO_JOINT"]
     1284 NEWTABLE                         R1 64 0
     1286 LOADK                            R2 K481 ["ChinRaiserUpperLip"]
     1287 SETTABLEKS                       R2 R1 K481 ["ChinRaiserUpperLip"]
     1289 LOADK                            R2 K482 ["ChinRaiser"]
     1290 SETTABLEKS                       R2 R1 K482 ["ChinRaiser"]
     1292 LOADK                            R2 K483 ["FlatPucker"]
     1293 SETTABLEKS                       R2 R1 K483 ["FlatPucker"]
     1295 LOADK                            R2 K484 ["Funneler"]
     1296 SETTABLEKS                       R2 R1 K484 ["Funneler"]
     1298 LOADK                            R2 K485 ["LowerLipSuck"]
     1299 SETTABLEKS                       R2 R1 K485 ["LowerLipSuck"]
     1301 LOADK                            R2 K486 ["LipPresser"]
     1302 SETTABLEKS                       R2 R1 K486 ["LipPresser"]
     1304 LOADK                            R2 K487 ["LipsTogether"]
     1305 SETTABLEKS                       R2 R1 K487 ["LipsTogether"]
     1307 LOADK                            R2 K488 ["MouthLeft"]
     1308 SETTABLEKS                       R2 R1 K488 ["MouthLeft"]
     1310 LOADK                            R2 K489 ["MouthRight"]
     1311 SETTABLEKS                       R2 R1 K489 ["MouthRight"]
     1313 LOADK                            R2 K490 ["Pucker"]
     1314 SETTABLEKS                       R2 R1 K490 ["Pucker"]
     1316 LOADK                            R2 K491 ["UpperLipSuck"]
     1317 SETTABLEKS                       R2 R1 K491 ["UpperLipSuck"]
     1319 LOADK                            R2 K492 ["LeftCheekPuff"]
     1320 SETTABLEKS                       R2 R1 K492 ["LeftCheekPuff"]
     1322 LOADK                            R2 K493 ["LeftDimpler"]
     1323 SETTABLEKS                       R2 R1 K493 ["LeftDimpler"]
     1325 LOADK                            R2 K494 ["LeftLipCornerDown"]
     1326 SETTABLEKS                       R2 R1 K494 ["LeftLipCornerDown"]
     1328 LOADK                            R2 K495 ["LeftLowerLipDepressor"]
     1329 SETTABLEKS                       R2 R1 K495 ["LeftLowerLipDepressor"]
     1331 LOADK                            R2 K496 ["LeftLipCornerPuller"]
     1332 SETTABLEKS                       R2 R1 K496 ["LeftLipCornerPuller"]
     1334 LOADK                            R2 K497 ["LeftLipStretcher"]
     1335 SETTABLEKS                       R2 R1 K497 ["LeftLipStretcher"]
     1337 LOADK                            R2 K498 ["LeftUpperLipRaiser"]
     1338 SETTABLEKS                       R2 R1 K498 ["LeftUpperLipRaiser"]
     1340 LOADK                            R2 K499 ["RightCheekPuff"]
     1341 SETTABLEKS                       R2 R1 K499 ["RightCheekPuff"]
     1343 LOADK                            R2 K500 ["RightDimpler"]
     1344 SETTABLEKS                       R2 R1 K500 ["RightDimpler"]
     1346 LOADK                            R2 K501 ["RightLipCornerDown"]
     1347 SETTABLEKS                       R2 R1 K501 ["RightLipCornerDown"]
     1349 LOADK                            R2 K502 ["RightLowerLipDepressor"]
     1350 SETTABLEKS                       R2 R1 K502 ["RightLowerLipDepressor"]
     1352 LOADK                            R2 K503 ["RightLipCornerPuller"]
     1353 SETTABLEKS                       R2 R1 K503 ["RightLipCornerPuller"]
     1355 LOADK                            R2 K504 ["RightLipStretcher"]
     1356 SETTABLEKS                       R2 R1 K504 ["RightLipStretcher"]
     1358 LOADK                            R2 K505 ["RightUpperLipRaiser"]
     1359 SETTABLEKS                       R2 R1 K505 ["RightUpperLipRaiser"]
     1361 LOADK                            R2 K506 ["JawDrop"]
     1362 SETTABLEKS                       R2 R1 K506 ["JawDrop"]
     1364 LOADK                            R2 K507 ["JawLeft"]
     1365 SETTABLEKS                       R2 R1 K507 ["JawLeft"]
     1367 LOADK                            R2 K508 ["JawRight"]
     1368 SETTABLEKS                       R2 R1 K508 ["JawRight"]
     1370 LOADK                            R2 K509 ["Corrugator"]
     1371 SETTABLEKS                       R2 R1 K509 ["Corrugator"]
     1373 LOADK                            R2 K510 ["LeftBrowLowerer"]
     1374 SETTABLEKS                       R2 R1 K510 ["LeftBrowLowerer"]
     1376 LOADK                            R2 K511 ["LeftOuterBrowRaiser"]
     1377 SETTABLEKS                       R2 R1 K511 ["LeftOuterBrowRaiser"]
     1379 LOADK                            R2 K512 ["LeftNoseWrinkler"]
     1380 SETTABLEKS                       R2 R1 K512 ["LeftNoseWrinkler"]
     1382 LOADK                            R2 K513 ["LeftInnerBrowRaiser"]
     1383 SETTABLEKS                       R2 R1 K513 ["LeftInnerBrowRaiser"]
     1385 LOADK                            R2 K514 ["RightBrowLowerer"]
     1386 SETTABLEKS                       R2 R1 K514 ["RightBrowLowerer"]
     1388 LOADK                            R2 K515 ["RightOuterBrowRaiser"]
     1389 SETTABLEKS                       R2 R1 K515 ["RightOuterBrowRaiser"]
     1391 LOADK                            R2 K516 ["RightInnerBrowRaiser"]
     1392 SETTABLEKS                       R2 R1 K516 ["RightInnerBrowRaiser"]
     1394 LOADK                            R2 K517 ["RightNoseWrinkler"]
     1395 SETTABLEKS                       R2 R1 K517 ["RightNoseWrinkler"]
     1397 LOADK                            R2 K518 ["EyesLookDown"]
     1398 SETTABLEKS                       R2 R1 K518 ["EyesLookDown"]
     1400 LOADK                            R2 K519 ["EyesLookLeft"]
     1401 SETTABLEKS                       R2 R1 K519 ["EyesLookLeft"]
     1403 LOADK                            R2 K520 ["EyesLookUp"]
     1404 SETTABLEKS                       R2 R1 K520 ["EyesLookUp"]
     1406 LOADK                            R2 K521 ["EyesLookRight"]
     1407 SETTABLEKS                       R2 R1 K521 ["EyesLookRight"]
     1409 LOADK                            R2 K522 ["LeftCheekRaiser"]
     1410 SETTABLEKS                       R2 R1 K522 ["LeftCheekRaiser"]
     1412 LOADK                            R2 K523 ["LeftEyeUpperLidRaiser"]
     1413 SETTABLEKS                       R2 R1 K523 ["LeftEyeUpperLidRaiser"]
     1415 LOADK                            R2 K524 ["LeftEyeClosed"]
     1416 SETTABLEKS                       R2 R1 K524 ["LeftEyeClosed"]
     1418 LOADK                            R2 K525 ["RightCheekRaiser"]
     1419 SETTABLEKS                       R2 R1 K525 ["RightCheekRaiser"]
     1421 LOADK                            R2 K526 ["RightEyeUpperLidRaiser"]
     1422 SETTABLEKS                       R2 R1 K526 ["RightEyeUpperLidRaiser"]
     1424 LOADK                            R2 K527 ["RightEyeClosed"]
     1425 SETTABLEKS                       R2 R1 K527 ["RightEyeClosed"]
     1427 LOADK                            R2 K528 ["TongueDown"]
     1428 SETTABLEKS                       R2 R1 K528 ["TongueDown"]
     1430 LOADK                            R2 K529 ["TongueOut"]
     1431 SETTABLEKS                       R2 R1 K529 ["TongueOut"]
     1433 LOADK                            R2 K530 ["TongueUp"]
     1434 SETTABLEKS                       R2 R1 K530 ["TongueUp"]
     1436 SETTABLEKS                       R1 R0 K547 ["FacsNames"]
     1438 NEWTABLE                         R1 64 0
     1440 NEWTABLE                         R2 0 0
     1442 SETTABLEKS                       R2 R1 K481 ["ChinRaiserUpperLip"]
     1444 NEWTABLE                         R2 0 0
     1446 SETTABLEKS                       R2 R1 K482 ["ChinRaiser"]
     1448 NEWTABLE                         R2 0 0
     1450 SETTABLEKS                       R2 R1 K483 ["FlatPucker"]
     1452 NEWTABLE                         R2 0 0
     1454 SETTABLEKS                       R2 R1 K484 ["Funneler"]
     1456 NEWTABLE                         R2 0 0
     1458 SETTABLEKS                       R2 R1 K485 ["LowerLipSuck"]
     1460 NEWTABLE                         R2 0 0
     1462 SETTABLEKS                       R2 R1 K486 ["LipPresser"]
     1464 NEWTABLE                         R2 0 0
     1466 SETTABLEKS                       R2 R1 K487 ["LipsTogether"]
     1468 DUPTABLE                         R2 K550 [{["sliderGroup"], ["indexInGroup"] = 2}]
     1469 NEWTABLE                         R3 0 2
     1471 GETTABLEKS                       R4 R0 K547 ["FacsNames"]
     1473 GETTABLEKS                       R4 R4 K489 ["MouthRight"]
     1475 GETTABLEKS                       R5 R0 K547 ["FacsNames"]
     1477 GETTABLEKS                       R5 R5 K488 ["MouthLeft"]
     1479 SETLIST                          R3 R4 2 [1]
     1481 SETTABLEKS                       R3 R2 K548 ["sliderGroup"]
     1483 SETTABLEKS                       R2 R1 K488 ["MouthLeft"]
     1485 DUPTABLE                         R2 K551 [{["sliderGroup"], ["indexInGroup"] = 1}]
     1486 NEWTABLE                         R3 0 2
     1488 GETTABLEKS                       R4 R0 K547 ["FacsNames"]
     1490 GETTABLEKS                       R4 R4 K489 ["MouthRight"]
     1492 GETTABLEKS                       R5 R0 K547 ["FacsNames"]
     1494 GETTABLEKS                       R5 R5 K488 ["MouthLeft"]
     1496 SETLIST                          R3 R4 2 [1]
     1498 SETTABLEKS                       R3 R2 K548 ["sliderGroup"]
     1500 SETTABLEKS                       R2 R1 K489 ["MouthRight"]
     1502 NEWTABLE                         R2 0 0
     1504 SETTABLEKS                       R2 R1 K490 ["Pucker"]
     1506 NEWTABLE                         R2 0 0
     1508 SETTABLEKS                       R2 R1 K491 ["UpperLipSuck"]
     1510 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1511 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1513 GETTABLEKS                       R3 R3 K499 ["RightCheekPuff"]
     1515 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1517 SETTABLEKS                       R2 R1 K492 ["LeftCheekPuff"]
     1519 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1520 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1522 GETTABLEKS                       R3 R3 K500 ["RightDimpler"]
     1524 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1526 SETTABLEKS                       R2 R1 K493 ["LeftDimpler"]
     1528 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1529 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1531 GETTABLEKS                       R3 R3 K501 ["RightLipCornerDown"]
     1533 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1535 SETTABLEKS                       R2 R1 K494 ["LeftLipCornerDown"]
     1537 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1538 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1540 GETTABLEKS                       R3 R3 K502 ["RightLowerLipDepressor"]
     1542 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1544 SETTABLEKS                       R2 R1 K495 ["LeftLowerLipDepressor"]
     1546 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1547 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1549 GETTABLEKS                       R3 R3 K503 ["RightLipCornerPuller"]
     1551 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1553 SETTABLEKS                       R2 R1 K496 ["LeftLipCornerPuller"]
     1555 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1556 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1558 GETTABLEKS                       R3 R3 K504 ["RightLipStretcher"]
     1560 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1562 SETTABLEKS                       R2 R1 K497 ["LeftLipStretcher"]
     1564 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1565 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1567 GETTABLEKS                       R3 R3 K505 ["RightUpperLipRaiser"]
     1569 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1571 SETTABLEKS                       R2 R1 K498 ["LeftUpperLipRaiser"]
     1573 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1574 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1576 GETTABLEKS                       R3 R3 K492 ["LeftCheekPuff"]
     1578 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1580 SETTABLEKS                       R2 R1 K499 ["RightCheekPuff"]
     1582 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1583 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1585 GETTABLEKS                       R3 R3 K493 ["LeftDimpler"]
     1587 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1589 SETTABLEKS                       R2 R1 K500 ["RightDimpler"]
     1591 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1592 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1594 GETTABLEKS                       R3 R3 K494 ["LeftLipCornerDown"]
     1596 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1598 SETTABLEKS                       R2 R1 K501 ["RightLipCornerDown"]
     1600 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1601 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1603 GETTABLEKS                       R3 R3 K495 ["LeftLowerLipDepressor"]
     1605 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1607 SETTABLEKS                       R2 R1 K502 ["RightLowerLipDepressor"]
     1609 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1610 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1612 GETTABLEKS                       R3 R3 K496 ["LeftLipCornerPuller"]
     1614 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1616 SETTABLEKS                       R2 R1 K503 ["RightLipCornerPuller"]
     1618 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1619 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1621 GETTABLEKS                       R3 R3 K497 ["LeftLipStretcher"]
     1623 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1625 SETTABLEKS                       R2 R1 K504 ["RightLipStretcher"]
     1627 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1628 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1630 GETTABLEKS                       R3 R3 K498 ["LeftUpperLipRaiser"]
     1632 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1634 SETTABLEKS                       R2 R1 K505 ["RightUpperLipRaiser"]
     1636 NEWTABLE                         R2 0 0
     1638 SETTABLEKS                       R2 R1 K506 ["JawDrop"]
     1640 DUPTABLE                         R2 K550 [{["sliderGroup"], ["indexInGroup"] = 2}]
     1641 NEWTABLE                         R3 0 2
     1643 GETTABLEKS                       R4 R0 K547 ["FacsNames"]
     1645 GETTABLEKS                       R4 R4 K508 ["JawRight"]
     1647 GETTABLEKS                       R5 R0 K547 ["FacsNames"]
     1649 GETTABLEKS                       R5 R5 K507 ["JawLeft"]
     1651 SETLIST                          R3 R4 2 [1]
     1653 SETTABLEKS                       R3 R2 K548 ["sliderGroup"]
     1655 SETTABLEKS                       R2 R1 K507 ["JawLeft"]
     1657 DUPTABLE                         R2 K551 [{["sliderGroup"], ["indexInGroup"] = 1}]
     1658 NEWTABLE                         R3 0 2
     1660 GETTABLEKS                       R4 R0 K547 ["FacsNames"]
     1662 GETTABLEKS                       R4 R4 K508 ["JawRight"]
     1664 GETTABLEKS                       R5 R0 K547 ["FacsNames"]
     1666 GETTABLEKS                       R5 R5 K507 ["JawLeft"]
     1668 SETLIST                          R3 R4 2 [1]
     1670 SETTABLEKS                       R3 R2 K548 ["sliderGroup"]
     1672 SETTABLEKS                       R2 R1 K508 ["JawRight"]
     1674 NEWTABLE                         R2 0 0
     1676 SETTABLEKS                       R2 R1 K509 ["Corrugator"]
     1678 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1679 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1681 GETTABLEKS                       R3 R3 K514 ["RightBrowLowerer"]
     1683 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1685 SETTABLEKS                       R2 R1 K510 ["LeftBrowLowerer"]
     1687 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1688 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1690 GETTABLEKS                       R3 R3 K515 ["RightOuterBrowRaiser"]
     1692 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1694 SETTABLEKS                       R2 R1 K511 ["LeftOuterBrowRaiser"]
     1696 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1697 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1699 GETTABLEKS                       R3 R3 K517 ["RightNoseWrinkler"]
     1701 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1703 SETTABLEKS                       R2 R1 K512 ["LeftNoseWrinkler"]
     1705 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1706 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1708 GETTABLEKS                       R3 R3 K516 ["RightInnerBrowRaiser"]
     1710 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1712 SETTABLEKS                       R2 R1 K513 ["LeftInnerBrowRaiser"]
     1714 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1715 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1717 GETTABLEKS                       R3 R3 K510 ["LeftBrowLowerer"]
     1719 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1721 SETTABLEKS                       R2 R1 K514 ["RightBrowLowerer"]
     1723 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1724 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1726 GETTABLEKS                       R3 R3 K511 ["LeftOuterBrowRaiser"]
     1728 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1730 SETTABLEKS                       R2 R1 K515 ["RightOuterBrowRaiser"]
     1732 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1733 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1735 GETTABLEKS                       R3 R3 K513 ["LeftInnerBrowRaiser"]
     1737 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1739 SETTABLEKS                       R2 R1 K516 ["RightInnerBrowRaiser"]
     1741 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1742 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1744 GETTABLEKS                       R3 R3 K512 ["LeftNoseWrinkler"]
     1746 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1748 SETTABLEKS                       R2 R1 K517 ["RightNoseWrinkler"]
     1750 NEWTABLE                         R2 0 0
     1752 SETTABLEKS                       R2 R1 K518 ["EyesLookDown"]
     1754 NEWTABLE                         R2 0 0
     1756 SETTABLEKS                       R2 R1 K519 ["EyesLookLeft"]
     1758 NEWTABLE                         R2 0 0
     1760 SETTABLEKS                       R2 R1 K520 ["EyesLookUp"]
     1762 NEWTABLE                         R2 0 0
     1764 SETTABLEKS                       R2 R1 K521 ["EyesLookRight"]
     1766 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1767 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1769 GETTABLEKS                       R3 R3 K525 ["RightCheekRaiser"]
     1771 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1773 SETTABLEKS                       R2 R1 K522 ["LeftCheekRaiser"]
     1775 DUPTABLE                         R2 K554 [{["sliderGroup"], ["indexInGroup"] = 2, ["symmetryPartner"]}]
     1776 NEWTABLE                         R3 0 2
     1778 GETTABLEKS                       R4 R0 K547 ["FacsNames"]
     1780 GETTABLEKS                       R4 R4 K524 ["LeftEyeClosed"]
     1782 GETTABLEKS                       R5 R0 K547 ["FacsNames"]
     1784 GETTABLEKS                       R5 R5 K523 ["LeftEyeUpperLidRaiser"]
     1786 SETLIST                          R3 R4 2 [1]
     1788 SETTABLEKS                       R3 R2 K548 ["sliderGroup"]
     1790 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1792 GETTABLEKS                       R3 R3 K526 ["RightEyeUpperLidRaiser"]
     1794 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1796 SETTABLEKS                       R2 R1 K523 ["LeftEyeUpperLidRaiser"]
     1798 DUPTABLE                         R2 K555 [{["sliderGroup"], ["indexInGroup"] = 1, ["symmetryPartner"]}]
     1799 NEWTABLE                         R3 0 2
     1801 GETTABLEKS                       R4 R0 K547 ["FacsNames"]
     1803 GETTABLEKS                       R4 R4 K524 ["LeftEyeClosed"]
     1805 GETTABLEKS                       R5 R0 K547 ["FacsNames"]
     1807 GETTABLEKS                       R5 R5 K523 ["LeftEyeUpperLidRaiser"]
     1809 SETLIST                          R3 R4 2 [1]
     1811 SETTABLEKS                       R3 R2 K548 ["sliderGroup"]
     1813 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1815 GETTABLEKS                       R3 R3 K527 ["RightEyeClosed"]
     1817 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1819 SETTABLEKS                       R2 R1 K524 ["LeftEyeClosed"]
     1821 DUPTABLE                         R2 K553 [{"symmetryPartner"}]
     1822 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1824 GETTABLEKS                       R3 R3 K522 ["LeftCheekRaiser"]
     1826 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1828 SETTABLEKS                       R2 R1 K525 ["RightCheekRaiser"]
     1830 DUPTABLE                         R2 K554 [{["sliderGroup"], ["indexInGroup"] = 2, ["symmetryPartner"]}]
     1831 NEWTABLE                         R3 0 2
     1833 GETTABLEKS                       R4 R0 K547 ["FacsNames"]
     1835 GETTABLEKS                       R4 R4 K527 ["RightEyeClosed"]
     1837 GETTABLEKS                       R5 R0 K547 ["FacsNames"]
     1839 GETTABLEKS                       R5 R5 K526 ["RightEyeUpperLidRaiser"]
     1841 SETLIST                          R3 R4 2 [1]
     1843 SETTABLEKS                       R3 R2 K548 ["sliderGroup"]
     1845 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1847 GETTABLEKS                       R3 R3 K523 ["LeftEyeUpperLidRaiser"]
     1849 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1851 SETTABLEKS                       R2 R1 K526 ["RightEyeUpperLidRaiser"]
     1853 DUPTABLE                         R2 K555 [{["sliderGroup"], ["indexInGroup"] = 1, ["symmetryPartner"]}]
     1854 NEWTABLE                         R3 0 2
     1856 GETTABLEKS                       R4 R0 K547 ["FacsNames"]
     1858 GETTABLEKS                       R4 R4 K527 ["RightEyeClosed"]
     1860 GETTABLEKS                       R5 R0 K547 ["FacsNames"]
     1862 GETTABLEKS                       R5 R5 K526 ["RightEyeUpperLidRaiser"]
     1864 SETLIST                          R3 R4 2 [1]
     1866 SETTABLEKS                       R3 R2 K548 ["sliderGroup"]
     1868 GETTABLEKS                       R3 R0 K547 ["FacsNames"]
     1870 GETTABLEKS                       R3 R3 K524 ["LeftEyeClosed"]
     1872 SETTABLEKS                       R3 R2 K552 ["symmetryPartner"]
     1874 SETTABLEKS                       R2 R1 K527 ["RightEyeClosed"]
     1876 DUPTABLE                         R2 K550 [{["sliderGroup"], ["indexInGroup"] = 2}]
     1877 NEWTABLE                         R3 0 2
     1879 GETTABLEKS                       R4 R0 K547 ["FacsNames"]
     1881 GETTABLEKS                       R4 R4 K530 ["TongueUp"]
     1883 GETTABLEKS                       R5 R0 K547 ["FacsNames"]
     1885 GETTABLEKS                       R5 R5 K528 ["TongueDown"]
     1887 SETLIST                          R3 R4 2 [1]
     1889 SETTABLEKS                       R3 R2 K548 ["sliderGroup"]
     1891 SETTABLEKS                       R2 R1 K528 ["TongueDown"]
     1893 DUPTABLE                         R2 K551 [{["sliderGroup"], ["indexInGroup"] = 1}]
     1894 NEWTABLE                         R3 0 2
     1896 GETTABLEKS                       R4 R0 K547 ["FacsNames"]
     1898 GETTABLEKS                       R4 R4 K530 ["TongueUp"]
     1900 GETTABLEKS                       R5 R0 K547 ["FacsNames"]
     1902 GETTABLEKS                       R5 R5 K528 ["TongueDown"]
     1904 SETLIST                          R3 R4 2 [1]
     1906 SETTABLEKS                       R3 R2 K548 ["sliderGroup"]
     1908 SETTABLEKS                       R2 R1 K530 ["TongueUp"]
     1910 NEWTABLE                         R2 0 0
     1912 SETTABLEKS                       R2 R1 K529 ["TongueOut"]
     1914 SETTABLEKS                       R1 R0 K556 ["FacsCrossMappings"]
     1916 LOADN                            R1 240
     1917 SETTABLEKS                       R1 R0 K557 ["faceControlsEditorOriginalWidth"]
     1919 LOADN                            R1 220
     1920 SETTABLEKS                       R1 R0 K558 ["faceControlsEditorFaceFrontDiagramWidth"]
     1922 LOADN                            R1 310
     1923 SETTABLEKS                       R1 R0 K559 ["faceControlsEditorFaceFrontDiagramHeight"]
     1925 LOADN                            R1 220
     1926 SETTABLEKS                       R1 R0 K560 ["faceControlsEditorFaceSideDiagramWidth"]
     1928 LOADN                            R1 190
     1929 SETTABLEKS                       R1 R0 K561 ["faceControlsEditorFaceSideDiagramHeight"]
     1931 LOADN                            R1 10
     1932 SETTABLEKS                       R1 R0 K562 ["faceControlsEditorDiagramPadding"]
     1934 LOADN                            R1 40
     1935 SETTABLEKS                       R1 R0 K563 ["faceControlsEditoSpacingBetweenDiagrams"]
     1937 LOADN                            R1 95
     1938 SETTABLEKS                       R1 R0 K564 ["faceControlsEditorTogglesContainerHeight"]
     1940 NEWTABLE                         R1 4 0
     1942 GETTABLEKS                       R2 R0 K148 ["TRACK_TYPES"]
     1944 GETTABLEKS                       R2 R2 K137 ["CFrame"]
     1946 NEWTABLE                         R3 8 0
     1948 NEWTABLE                         R4 0 2
     1950 GETTABLEKS                       R5 R0 K158 ["PROPERTY_KEYS"]
     1952 GETTABLEKS                       R5 R5 K140 ["Position"]
     1954 GETTABLEKS                       R6 R0 K158 ["PROPERTY_KEYS"]
     1956 GETTABLEKS                       R6 R6 K149 ["Rotation"]
     1958 SETLIST                          R4 R5 2 [1]
     1960 SETTABLEKS                       R4 R3 K565 ["_Order"]
     1962 NEWTABLE                         R4 0 1
     1964 GETTABLEKS                       R5 R0 K158 ["PROPERTY_KEYS"]
     1966 GETTABLEKS                       R5 R5 K22 ["IkData"]
     1968 SETLIST                          R4 R5 1 [1]
     1970 SETTABLEKS                       R4 R3 K566 ["_OptionalOrder"]
     1972 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     1974 GETTABLEKS                       R4 R4 K140 ["Position"]
     1976 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     1978 GETTABLEKS                       R5 R5 K140 ["Position"]
     1980 SETTABLE                         R5 R3 R4
     1981 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     1983 GETTABLEKS                       R4 R4 K149 ["Rotation"]
     1985 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     1987 GETTABLEKS                       R5 R5 K144 ["EulerAngles"]
     1989 SETTABLE                         R5 R3 R4
     1990 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     1992 GETTABLEKS                       R4 R4 K22 ["IkData"]
     1994 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     1996 GETTABLEKS                       R5 R5 K22 ["IkData"]
     1998 SETTABLE                         R5 R3 R4
     1999 SETTABLE                         R3 R1 R2
     2000 GETTABLEKS                       R2 R0 K148 ["TRACK_TYPES"]
     2002 GETTABLEKS                       R2 R2 K140 ["Position"]
     2004 NEWTABLE                         R3 4 0
     2006 NEWTABLE                         R4 0 3
     2008 GETTABLEKS                       R5 R0 K158 ["PROPERTY_KEYS"]
     2010 GETTABLEKS                       R5 R5 K150 ["X"]
     2012 GETTABLEKS                       R6 R0 K158 ["PROPERTY_KEYS"]
     2014 GETTABLEKS                       R6 R6 K151 ["Y"]
     2016 GETTABLEKS                       R7 R0 K158 ["PROPERTY_KEYS"]
     2018 GETTABLEKS                       R7 R7 K152 ["Z"]
     2020 SETLIST                          R4 R5 3 [1]
     2022 SETTABLEKS                       R4 R3 K565 ["_Order"]
     2024 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2026 GETTABLEKS                       R4 R4 K150 ["X"]
     2028 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     2030 GETTABLEKS                       R5 R5 K141 ["Number"]
     2032 SETTABLE                         R5 R3 R4
     2033 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2035 GETTABLEKS                       R4 R4 K151 ["Y"]
     2037 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     2039 GETTABLEKS                       R5 R5 K141 ["Number"]
     2041 SETTABLE                         R5 R3 R4
     2042 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2044 GETTABLEKS                       R4 R4 K152 ["Z"]
     2046 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     2048 GETTABLEKS                       R5 R5 K141 ["Number"]
     2050 SETTABLE                         R5 R3 R4
     2051 SETTABLE                         R3 R1 R2
     2052 GETTABLEKS                       R2 R0 K148 ["TRACK_TYPES"]
     2054 GETTABLEKS                       R2 R2 K144 ["EulerAngles"]
     2056 NEWTABLE                         R3 4 0
     2058 NEWTABLE                         R4 0 3
     2060 GETTABLEKS                       R5 R0 K158 ["PROPERTY_KEYS"]
     2062 GETTABLEKS                       R5 R5 K150 ["X"]
     2064 GETTABLEKS                       R6 R0 K158 ["PROPERTY_KEYS"]
     2066 GETTABLEKS                       R6 R6 K151 ["Y"]
     2068 GETTABLEKS                       R7 R0 K158 ["PROPERTY_KEYS"]
     2070 GETTABLEKS                       R7 R7 K152 ["Z"]
     2072 SETLIST                          R4 R5 3 [1]
     2074 SETTABLEKS                       R4 R3 K565 ["_Order"]
     2076 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2078 GETTABLEKS                       R4 R4 K150 ["X"]
     2080 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     2082 GETTABLEKS                       R5 R5 K142 ["Angle"]
     2084 SETTABLE                         R5 R3 R4
     2085 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2087 GETTABLEKS                       R4 R4 K151 ["Y"]
     2089 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     2091 GETTABLEKS                       R5 R5 K142 ["Angle"]
     2093 SETTABLE                         R5 R3 R4
     2094 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2096 GETTABLEKS                       R4 R4 K152 ["Z"]
     2098 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     2100 GETTABLEKS                       R5 R5 K142 ["Angle"]
     2102 SETTABLE                         R5 R3 R4
     2103 SETTABLE                         R3 R1 R2
     2104 GETTABLEKS                       R2 R0 K148 ["TRACK_TYPES"]
     2106 GETTABLEKS                       R2 R2 K145 ["IkTarget"]
     2108 NEWTABLE                         R3 8 0
     2110 NEWTABLE                         R4 0 4
     2112 GETTABLEKS                       R5 R0 K158 ["PROPERTY_KEYS"]
     2114 GETTABLEKS                       R5 R5 K153 ["OffsetPos"]
     2116 GETTABLEKS                       R6 R0 K158 ["PROPERTY_KEYS"]
     2118 GETTABLEKS                       R6 R6 K154 ["OffsetRot"]
     2120 GETTABLEKS                       R7 R0 K158 ["PROPERTY_KEYS"]
     2122 GETTABLEKS                       R7 R7 K155 ["Weight"]
     2124 GETTABLEKS                       R8 R0 K158 ["PROPERTY_KEYS"]
     2126 GETTABLEKS                       R8 R8 K156 ["SurfacePoint"]
     2128 SETLIST                          R4 R5 4 [1]
     2130 SETTABLEKS                       R4 R3 K565 ["_Order"]
     2132 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2134 GETTABLEKS                       R4 R4 K153 ["OffsetPos"]
     2136 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     2138 GETTABLEKS                       R5 R5 K140 ["Position"]
     2140 SETTABLE                         R5 R3 R4
     2141 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2143 GETTABLEKS                       R4 R4 K154 ["OffsetRot"]
     2145 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     2147 GETTABLEKS                       R5 R5 K143 ["Quaternion"]
     2149 SETTABLE                         R5 R3 R4
     2150 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2152 GETTABLEKS                       R4 R4 K155 ["Weight"]
     2154 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     2156 GETTABLEKS                       R5 R5 K141 ["Number"]
     2158 SETTABLE                         R5 R3 R4
     2159 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2161 GETTABLEKS                       R4 R4 K156 ["SurfacePoint"]
     2163 GETTABLEKS                       R5 R0 K148 ["TRACK_TYPES"]
     2165 GETTABLEKS                       R5 R5 K140 ["Position"]
     2167 SETTABLE                         R5 R3 R4
     2168 SETTABLE                         R3 R1 R2
     2169 SETTABLEKS                       R1 R0 K567 ["COMPONENT_TRACK_TYPES"]
     2171 NEWTABLE                         R1 16 0
     2173 GETTABLEKS                       R2 R0 K158 ["PROPERTY_KEYS"]
     2175 GETTABLEKS                       R2 R2 K140 ["Position"]
     2177 LOADN                            R3 1
     2178 SETTABLE                         R3 R1 R2
     2179 GETTABLEKS                       R2 R0 K158 ["PROPERTY_KEYS"]
     2181 GETTABLEKS                       R2 R2 K149 ["Rotation"]
     2183 LOADN                            R3 2
     2184 SETTABLE                         R3 R1 R2
     2185 GETTABLEKS                       R2 R0 K158 ["PROPERTY_KEYS"]
     2187 GETTABLEKS                       R2 R2 K22 ["IkData"]
     2189 LOADN                            R3 3
     2190 SETTABLE                         R3 R1 R2
     2191 GETTABLEKS                       R2 R0 K158 ["PROPERTY_KEYS"]
     2193 GETTABLEKS                       R2 R2 K150 ["X"]
     2195 LOADN                            R3 1
     2196 SETTABLE                         R3 R1 R2
     2197 GETTABLEKS                       R2 R0 K158 ["PROPERTY_KEYS"]
     2199 GETTABLEKS                       R2 R2 K151 ["Y"]
     2201 LOADN                            R3 2
     2202 SETTABLE                         R3 R1 R2
     2203 GETTABLEKS                       R2 R0 K158 ["PROPERTY_KEYS"]
     2205 GETTABLEKS                       R2 R2 K152 ["Z"]
     2207 LOADN                            R3 3
     2208 SETTABLE                         R3 R1 R2
     2209 GETTABLEKS                       R2 R0 K158 ["PROPERTY_KEYS"]
     2211 GETTABLEKS                       R2 R2 K153 ["OffsetPos"]
     2213 LOADN                            R3 1
     2214 SETTABLE                         R3 R1 R2
     2215 GETTABLEKS                       R2 R0 K158 ["PROPERTY_KEYS"]
     2217 GETTABLEKS                       R2 R2 K154 ["OffsetRot"]
     2219 LOADN                            R3 2
     2220 SETTABLE                         R3 R1 R2
     2221 GETTABLEKS                       R2 R0 K158 ["PROPERTY_KEYS"]
     2223 GETTABLEKS                       R2 R2 K155 ["Weight"]
     2225 LOADN                            R3 3
     2226 SETTABLE                         R3 R1 R2
     2227 GETTABLEKS                       R2 R0 K158 ["PROPERTY_KEYS"]
     2229 GETTABLEKS                       R2 R2 K156 ["SurfacePoint"]
     2231 LOADN                            R3 4
     2232 SETTABLE                         R3 R1 R2
     2233 SETTABLEKS                       R1 R0 K568 ["COMPONENT_PATH_VALUE"]
     2235 LOADK                            R1 K412 [0.1]
     2236 SETTABLEKS                       R1 R0 K569 ["COMPONENT_PATH_BASE_SCALE"]
     2238 GETTABLEKS                       R1 R0 K271 ["KEYFRAME_STYLE"]
     2240 GETIMPORT                        R2 K360 [Enum.KeyInterpolationMode.Constant]
     2242 LOADK                            R3 K263 ["Constant"]
     2243 SETTABLE                         R3 R1 R2
     2244 GETTABLEKS                       R1 R0 K271 ["KEYFRAME_STYLE"]
     2246 GETIMPORT                        R2 K362 [Enum.KeyInterpolationMode.Cubic]
     2248 LOADK                            R3 K265 ["Cubic"]
     2249 SETTABLE                         R3 R1 R2
     2250 NEWTABLE                         R1 2 0
     2252 GETTABLEKS                       R2 R0 K148 ["TRACK_TYPES"]
     2254 GETTABLEKS                       R2 R2 K141 ["Number"]
     2256 NEWTABLE                         R3 4 0
     2258 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2260 GETTABLEKS                       R4 R4 K150 ["X"]
     2262 LOADK                            R5 K570 ["positionX"]
     2263 SETTABLE                         R5 R3 R4
     2264 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2266 GETTABLEKS                       R4 R4 K151 ["Y"]
     2268 LOADK                            R5 K571 ["positionY"]
     2269 SETTABLE                         R5 R3 R4
     2270 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2272 GETTABLEKS                       R4 R4 K152 ["Z"]
     2274 LOADK                            R5 K572 ["positionZ"]
     2275 SETTABLE                         R5 R3 R4
     2276 SETTABLE                         R3 R1 R2
     2277 GETTABLEKS                       R2 R0 K148 ["TRACK_TYPES"]
     2279 GETTABLEKS                       R2 R2 K142 ["Angle"]
     2281 NEWTABLE                         R3 4 0
     2283 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2285 GETTABLEKS                       R4 R4 K150 ["X"]
     2287 LOADK                            R5 K573 ["rotationX"]
     2288 SETTABLE                         R5 R3 R4
     2289 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2291 GETTABLEKS                       R4 R4 K151 ["Y"]
     2293 LOADK                            R5 K574 ["rotationY"]
     2294 SETTABLE                         R5 R3 R4
     2295 GETTABLEKS                       R4 R0 K158 ["PROPERTY_KEYS"]
     2297 GETTABLEKS                       R4 R4 K152 ["Z"]
     2299 LOADK                            R5 K575 ["rotationZ"]
     2300 SETTABLE                         R5 R3 R4
     2301 SETTABLE                         R3 R1 R2
     2302 SETTABLEKS                       R1 R0 K576 ["TRACK_THEME_MAPPING"]
     2304 NEWTABLE                         R1 2 0
     2306 GETTABLEKS                       R2 R0 K423 ["SCALE_TYPE"]
     2308 GETTABLEKS                       R2 R2 K141 ["Number"]
     2310 GETIMPORT                        R3 K578 [UDim2.fromScale]
     2312 LOADK                            R4 K112 [0.3]
     2313 LOADK                            R5 K239 [0.5]
     2314 CALL                             R3 2 1
     2315 SETTABLE                         R3 R1 R2
     2316 GETTABLEKS                       R2 R0 K423 ["SCALE_TYPE"]
     2318 GETTABLEKS                       R2 R2 K142 ["Angle"]
     2320 GETIMPORT                        R3 K578 [UDim2.fromScale]
     2322 LOADK                            R4 K91 [0.7]
     2323 LOADK                            R5 K239 [0.5]
     2324 CALL                             R3 2 1
     2325 SETTABLE                         R3 R1 R2
     2326 SETTABLEKS                       R1 R0 K579 ["TICK_LABEL_POSITION"]
     2328 GETTABLEKS                       R1 R0 K148 ["TRACK_TYPES"]
     2330 GETTABLEKS                       R1 R1 K144 ["EulerAngles"]
     2332 SETTABLEKS                       R1 R0 K580 ["DEFAULT_ROTATION_TYPE"]
     2334 RETURN                           R0 1
