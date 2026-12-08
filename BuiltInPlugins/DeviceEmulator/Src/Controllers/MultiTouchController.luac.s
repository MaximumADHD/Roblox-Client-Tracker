PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_studioDeviceEmulatorService"]
        3 NAMECALL                         R0 R0 K1 ["asService"]
        5 CALL                             R0 1 1
        6 GETTABLEKS                       R0 R0 K2 ["IsMultiTouchEnabled"]
        8 JUMPIFNOT                        R0 ; [+61]
        9 GETUPVAL                         R0 0
       10 GETTABLEKS                       R0 R0 K3 ["_screenGui"]
       12 LOADB                            R1 1
       13 SETTABLEKS                       R1 R0 K4 ["Enabled"]
       15 GETUPVAL                         R0 0
       16 GETTABLEKS                       R0 R0 K0 ["_studioDeviceEmulatorService"]
       18 NAMECALL                         R0 R0 K1 ["asService"]
       20 CALL                             R0 1 1
       21 GETTABLEKS                       R0 R0 K5 ["PivotPosition"]
       23 GETUPVAL                         R1 0
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R3 R3 K6 ["_pivot"]
       27 MOVE                             R4 R0
       28 NAMECALL                         R1 R1 K7 ["updateControlCirclePos"]
       30 CALL                             R1 3 0
       31 LOADN                            R3 1
       32 GETUPVAL                         R4 0
       33 GETTABLEKS                       R4 R4 K8 ["_touches"]
       35 LENGTH                           R1 R4
       36 LOADN                            R2 1
       37 FORNPREP                         R1
       38 GETUPVAL                         R4 0
       39 GETUPVAL                         R7 0
       40 GETTABLEKS                       R7 R7 K8 ["_touches"]
       42 GETTABLE                         R6 R7 R3
       43 GETUPVAL                         R7 0
       44 GETTABLEKS                       R7 R7 K0 ["_studioDeviceEmulatorService"]
       46 NAMECALL                         R7 R7 K1 ["asService"]
       48 CALL                             R7 1 1
       49 SUBK                             R9 R3 K9 [1]
       50 NAMECALL                         R7 R7 K10 ["GetTouchPosition"]
       52 CALL                             R7 2 -1
       53 NAMECALL                         R4 R4 K7 ["updateControlCirclePos"]
       55 CALL                             R4 -1 0
       56 GETUPVAL                         R4 0
       57 GETUPVAL                         R7 0
       58 GETTABLEKS                       R7 R7 K11 ["_connectingLines"]
       60 GETTABLE                         R6 R7 R3
       61 GETUPVAL                         R8 0
       62 GETTABLEKS                       R8 R8 K8 ["_touches"]
       64 GETTABLE                         R7 R8 R3
       65 NAMECALL                         R4 R4 K12 ["updateConnectingLine"]
       67 CALL                             R4 3 0
       68 FORNLOOP                         R1
       69 RETURN                           R0 0
       70 GETUPVAL                         R0 0
       71 GETTABLEKS                       R0 R0 K3 ["_screenGui"]
       73 LOADB                            R1 0
       74 SETTABLEKS                       R1 R0 K4 ["Enabled"]
       76 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_studioDeviceEmulatorService"]
        3 NAMECALL                         R0 R0 K1 ["asService"]
        5 CALL                             R0 1 1
        6 GETTABLEKS                       R0 R0 K2 ["PivotPosition"]
        8 GETUPVAL                         R1 0
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K3 ["_pivot"]
       12 MOVE                             R4 R0
       13 NAMECALL                         R1 R1 K4 ["updateControlCirclePos"]
       15 CALL                             R1 3 0
       16 LOADN                            R3 1
       17 GETUPVAL                         R4 0
       18 GETTABLEKS                       R4 R4 K5 ["_touches"]
       20 LENGTH                           R1 R4
       21 LOADN                            R2 1
       22 FORNPREP                         R1
       23 GETUPVAL                         R4 0
       24 GETUPVAL                         R7 0
       25 GETTABLEKS                       R7 R7 K6 ["_connectingLines"]
       27 GETTABLE                         R6 R7 R3
       28 GETUPVAL                         R8 0
       29 GETTABLEKS                       R8 R8 K5 ["_touches"]
       31 GETTABLE                         R7 R8 R3
       32 NAMECALL                         R4 R4 K7 ["updateConnectingLine"]
       34 CALL                             R4 3 0
       35 FORNLOOP                         R1
       36 RETURN                           R0 0

PROTO_2:
        0 LOADN                            R2 1
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K0 ["_touches"]
        4 LENGTH                           R0 R3
        5 LOADN                            R1 1
        6 FORNPREP                         R0
        7 GETUPVAL                         R3 0
        8 GETUPVAL                         R6 0
        9 GETTABLEKS                       R6 R6 K0 ["_touches"]
       11 GETTABLE                         R5 R6 R2
       12 GETUPVAL                         R6 0
       13 GETTABLEKS                       R6 R6 K1 ["_studioDeviceEmulatorService"]
       15 NAMECALL                         R6 R6 K2 ["asService"]
       17 CALL                             R6 1 1
       18 SUBK                             R8 R2 K3 [1]
       19 NAMECALL                         R6 R6 K4 ["GetTouchPosition"]
       21 CALL                             R6 2 -1
       22 NAMECALL                         R3 R3 K5 ["updateControlCirclePos"]
       24 CALL                             R3 -1 0
       25 GETUPVAL                         R3 0
       26 GETUPVAL                         R6 0
       27 GETTABLEKS                       R6 R6 K6 ["_connectingLines"]
       29 GETTABLE                         R5 R6 R2
       30 GETUPVAL                         R7 0
       31 GETTABLEKS                       R7 R7 K0 ["_touches"]
       33 GETTABLE                         R6 R7 R2
       34 NAMECALL                         R3 R3 K7 ["updateConnectingLine"]
       36 CALL                             R3 3 0
       37 FORNLOOP                         R0
       38 RETURN                           R0 0

PROTO_3:
        0 LOADN                            R2 1
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K0 ["_touches"]
        4 LENGTH                           R0 R3
        5 LOADN                            R1 1
        6 FORNPREP                         R0
        7 GETUPVAL                         R3 0
        8 GETUPVAL                         R6 0
        9 GETTABLEKS                       R6 R6 K0 ["_touches"]
       11 GETTABLE                         R5 R6 R2
       12 GETUPVAL                         R6 0
       13 GETTABLEKS                       R6 R6 K1 ["_studioDeviceEmulatorService"]
       15 NAMECALL                         R6 R6 K2 ["asService"]
       17 CALL                             R6 1 1
       18 SUBK                             R8 R2 K3 [1]
       19 NAMECALL                         R6 R6 K4 ["GetTouchInBounds"]
       21 CALL                             R6 2 -1
       22 NAMECALL                         R3 R3 K5 ["updateControlCircleColor"]
       24 CALL                             R3 -1 0
       25 FORNLOOP                         R0
       26 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R2 K7 [{[1], ["_screenGui"] = , ["_pivot"] = , ["_touches"], ["_connectingLines"], ["_mock"]}]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K8 ["new"]
        4 LOADK                            R4 K9 ["StudioDeviceEmulatorService"]
        5 MOVE                             R5 R0
        6 CALL                             R3 2 1
        7 SETTABLEKS                       R3 R2 K0 ["_studioDeviceEmulatorService"]
        9 NEWTABLE                         R3 0 0
       11 SETTABLEKS                       R3 R2 K4 ["_touches"]
       13 NEWTABLE                         R3 0 0
       15 SETTABLEKS                       R3 R2 K5 ["_connectingLines"]
       17 SETTABLEKS                       R0 R2 K6 ["_mock"]
       19 GETUPVAL                         R3 1
       20 FASTCALL2                        SETMETATABLE R2 R3 ; [+3]
       22 GETIMPORT                        R1 K11 [setmetatable]
       24 CALL                             R1 2 1
       25 NAMECALL                         R2 R1 K12 ["initScreenGui"]
       27 CALL                             R2 1 1
       28 SETTABLEKS                       R2 R1 K1 ["_screenGui"]
       30 NAMECALL                         R2 R1 K13 ["makeNewPivotCircle"]
       32 CALL                             R2 1 1
       33 SETTABLEKS                       R2 R1 K3 ["_pivot"]
       35 LOADN                            R4 1
       36 GETTABLEKS                       R5 R1 K0 ["_studioDeviceEmulatorService"]
       38 NAMECALL                         R5 R5 K14 ["asService"]
       40 CALL                             R5 1 1
       41 NAMECALL                         R5 R5 K15 ["GetMaxNumTouches"]
       43 CALL                             R5 1 1
       44 MOVE                             R2 R5
       45 LOADN                            R3 1
       46 FORNPREP                         R2
       47 GETTABLEKS                       R5 R1 K4 ["_touches"]
       49 NAMECALL                         R6 R1 K16 ["makeNewControlCircle"]
       51 CALL                             R6 1 1
       52 SETTABLE                         R6 R5 R4
       53 GETTABLEKS                       R5 R1 K5 ["_connectingLines"]
       55 NAMECALL                         R6 R1 K17 ["makeNewConnectingLine"]
       57 CALL                             R6 1 1
       58 SETTABLE                         R6 R5 R4
       59 FORNLOOP                         R2
       60 JUMPIF                           R0 ; [+60]
       61 GETTABLEKS                       R2 R1 K0 ["_studioDeviceEmulatorService"]
       63 NAMECALL                         R2 R2 K18 ["asInstance"]
       65 CALL                             R2 1 1
       66 LOADK                            R4 K19 ["IsMultiTouchEnabled"]
       67 NAMECALL                         R2 R2 K20 ["GetPropertyChangedSignal"]
       69 CALL                             R2 2 1
       70 NEWCLOSURE                       R4 P0
       71 CAPTURE                          VAL R1
       72 NAMECALL                         R2 R2 K21 ["Connect"]
       74 CALL                             R2 2 1
       75 SETTABLEKS                       R2 R1 K22 ["_isMultiTouchEnabledChanged"]
       77 GETTABLEKS                       R2 R1 K0 ["_studioDeviceEmulatorService"]
       79 NAMECALL                         R2 R2 K18 ["asInstance"]
       81 CALL                             R2 1 1
       82 LOADK                            R4 K23 ["PivotPosition"]
       83 NAMECALL                         R2 R2 K20 ["GetPropertyChangedSignal"]
       85 CALL                             R2 2 1
       86 NEWCLOSURE                       R4 P1
       87 CAPTURE                          VAL R1
       88 NAMECALL                         R2 R2 K21 ["Connect"]
       90 CALL                             R2 2 1
       91 SETTABLEKS                       R2 R1 K24 ["_pivotPositionChanged"]
       93 GETTABLEKS                       R2 R1 K0 ["_studioDeviceEmulatorService"]
       95 NAMECALL                         R2 R2 K14 ["asService"]
       97 CALL                             R2 1 1
       98 GETTABLEKS                       R2 R2 K25 ["TouchPositionsChanged"]
      100 NEWCLOSURE                       R4 P2
      101 CAPTURE                          VAL R1
      102 NAMECALL                         R2 R2 K21 ["Connect"]
      104 CALL                             R2 2 1
      105 SETTABLEKS                       R2 R1 K26 ["_touchPositionsChanged"]
      107 GETTABLEKS                       R2 R1 K0 ["_studioDeviceEmulatorService"]
      109 NAMECALL                         R2 R2 K14 ["asService"]
      111 CALL                             R2 1 1
      112 GETTABLEKS                       R2 R2 K27 ["TouchInBoundsChanged"]
      114 NEWCLOSURE                       R4 P3
      115 CAPTURE                          VAL R1
      116 NAMECALL                         R2 R2 K21 ["Connect"]
      118 CALL                             R2 2 1
      119 SETTABLEKS                       R2 R1 K28 ["_touchInBoundsChanged"]
      121 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 LOADB                            R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["_mock"]
        2 JUMPIF                           R1 ; [+20]
        3 GETTABLEKS                       R1 R0 K1 ["_isMultiTouchEnabledChanged"]
        5 NAMECALL                         R1 R1 K2 ["Disconnect"]
        7 CALL                             R1 1 0
        8 GETTABLEKS                       R1 R0 K3 ["_pivotPositionChanged"]
       10 NAMECALL                         R1 R1 K2 ["Disconnect"]
       12 CALL                             R1 1 0
       13 GETTABLEKS                       R1 R0 K4 ["_touchPositionsChanged"]
       15 NAMECALL                         R1 R1 K2 ["Disconnect"]
       17 CALL                             R1 1 0
       18 GETTABLEKS                       R1 R0 K5 ["_touchInBoundsChanged"]
       20 NAMECALL                         R1 R1 K2 ["Disconnect"]
       22 CALL                             R1 1 0
       23 GETTABLEKS                       R1 R0 K6 ["_screenGui"]
       25 JUMPIFNOT                        R1 ; [+5]
       26 GETTABLEKS                       R1 R0 K6 ["_screenGui"]
       28 NAMECALL                         R1 R1 K7 ["Destroy"]
       30 CALL                             R1 1 0
       31 GETTABLEKS                       R1 R0 K8 ["_studioDeviceEmulatorService"]
       33 NAMECALL                         R1 R1 K9 ["destroy"]
       35 CALL                             R1 1 0
       36 RETURN                           R0 0

PROTO_7:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["CoreGui"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 LOADK                            R3 K4 ["MultiTouchScreenGui"]
        7 NAMECALL                         R1 R1 K5 ["FindFirstChild"]
        9 CALL                             R1 2 1
       10 JUMPIFNOT                        R1 ; [+4]
       11 NAMECALL                         R2 R1 K6 ["ClearAllChildren"]
       13 CALL                             R2 1 0
       14 RETURN                           R1 1
       15 GETIMPORT                        R2 K9 [Instance.new]
       17 LOADK                            R3 K10 ["ScreenGui"]
       18 CALL                             R2 1 1
       19 MOVE                             R1 R2
       20 LOADK                            R2 K4 ["MultiTouchScreenGui"]
       21 SETTABLEKS                       R2 R1 K11 ["Name"]
       23 LOADB                            R2 1
       24 SETTABLEKS                       R2 R1 K12 ["IgnoreGuiInset"]
       26 LOADB                            R2 0
       27 SETTABLEKS                       R2 R1 K13 ["Enabled"]
       29 GETIMPORT                        R2 K1 [game]
       31 LOADK                            R4 K2 ["CoreGui"]
       32 NAMECALL                         R2 R2 K3 ["GetService"]
       34 CALL                             R2 2 1
       35 SETTABLEKS                       R2 R1 K14 ["Parent"]
       37 RETURN                           R1 1

PROTO_8:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Frame"]
        3 CALL                             R1 1 1
        4 GETIMPORT                        R2 K6 [UDim2.fromScale]
        6 LOADK                            R3 K7 [0.05]
        7 LOADK                            R4 K7 [0.05]
        8 CALL                             R2 2 1
        9 SETTABLEKS                       R2 R1 K8 ["Size"]
       11 GETIMPORT                        R2 K10 [Vector2.new]
       13 LOADK                            R3 K11 [0.5]
       14 LOADK                            R4 K11 [0.5]
       15 CALL                             R2 2 1
       16 SETTABLEKS                       R2 R1 K12 ["AnchorPoint"]
       18 GETIMPORT                        R2 K15 [Color3.fromRGB]
       20 LOADN                            R3 0
       21 LOADN                            R4 0
       22 LOADN                            R5 0
       23 CALL                             R2 3 1
       24 SETTABLEKS                       R2 R1 K16 ["BackgroundColor3"]
       26 LOADK                            R2 K11 [0.5]
       27 SETTABLEKS                       R2 R1 K17 ["BackgroundTransparency"]
       29 GETTABLEKS                       R2 R0 K18 ["_screenGui"]
       31 SETTABLEKS                       R2 R1 K19 ["Parent"]
       33 GETIMPORT                        R2 K2 [Instance.new]
       35 LOADK                            R3 K20 ["UIAspectRatioConstraint"]
       36 CALL                             R2 1 1
       37 LOADN                            R3 1
       38 SETTABLEKS                       R3 R2 K21 ["AspectRatio"]
       40 SETTABLEKS                       R1 R2 K19 ["Parent"]
       42 GETIMPORT                        R3 K2 [Instance.new]
       44 LOADK                            R4 K22 ["UICorner"]
       45 CALL                             R3 1 1
       46 GETIMPORT                        R4 K24 [UDim.new]
       48 LOADN                            R5 1
       49 LOADN                            R6 0
       50 CALL                             R4 2 1
       51 SETTABLEKS                       R4 R3 K25 ["CornerRadius"]
       53 SETTABLEKS                       R1 R3 K19 ["Parent"]
       55 GETIMPORT                        R4 K2 [Instance.new]
       57 LOADK                            R5 K26 ["UIStroke"]
       58 CALL                             R4 1 1
       59 LOADK                            R5 K11 [0.5]
       60 SETTABLEKS                       R5 R4 K27 ["Transparency"]
       62 SETTABLEKS                       R1 R4 K19 ["Parent"]
       64 RETURN                           R1 1

PROTO_9:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Frame"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K4 ["_screenGui"]
        6 SETTABLEKS                       R2 R1 K5 ["Parent"]
        8 GETIMPORT                        R2 K8 [UDim2.fromScale]
       10 LOADK                            R3 K9 [0.01]
       11 LOADK                            R4 K9 [0.01]
       12 CALL                             R2 2 1
       13 SETTABLEKS                       R2 R1 K10 ["Size"]
       15 GETIMPORT                        R2 K12 [Vector2.new]
       17 LOADK                            R3 K13 [0.5]
       18 LOADK                            R4 K13 [0.5]
       19 CALL                             R2 2 1
       20 SETTABLEKS                       R2 R1 K14 ["AnchorPoint"]
       22 GETIMPORT                        R2 K17 [Color3.fromRGB]
       24 LOADN                            R3 0
       25 LOADN                            R4 0
       26 LOADN                            R5 0
       27 CALL                             R2 3 1
       28 SETTABLEKS                       R2 R1 K18 ["BackgroundColor3"]
       30 LOADK                            R2 K13 [0.5]
       31 SETTABLEKS                       R2 R1 K19 ["BackgroundTransparency"]
       33 GETIMPORT                        R2 K2 [Instance.new]
       35 LOADK                            R3 K20 ["UIAspectRatioConstraint"]
       36 CALL                             R2 1 1
       37 LOADN                            R3 1
       38 SETTABLEKS                       R3 R2 K21 ["AspectRatio"]
       40 SETTABLEKS                       R1 R2 K5 ["Parent"]
       42 GETIMPORT                        R3 K2 [Instance.new]
       44 LOADK                            R4 K22 ["UICorner"]
       45 CALL                             R3 1 1
       46 GETIMPORT                        R4 K24 [UDim.new]
       48 LOADN                            R5 1
       49 LOADN                            R6 0
       50 CALL                             R4 2 1
       51 SETTABLEKS                       R4 R3 K25 ["CornerRadius"]
       53 SETTABLEKS                       R1 R3 K5 ["Parent"]
       55 RETURN                           R1 1

PROTO_10:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Frame"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K4 ["_screenGui"]
        6 SETTABLEKS                       R2 R1 K5 ["Parent"]
        8 GETIMPORT                        R2 K7 [Vector2.new]
       10 LOADK                            R3 K8 [0.5]
       11 LOADK                            R4 K8 [0.5]
       12 CALL                             R2 2 1
       13 SETTABLEKS                       R2 R1 K9 ["AnchorPoint"]
       15 GETIMPORT                        R2 K12 [Color3.fromRGB]
       17 LOADN                            R3 0
       18 LOADN                            R4 0
       19 LOADN                            R5 0
       20 CALL                             R2 3 1
       21 SETTABLEKS                       R2 R1 K13 ["BackgroundColor3"]
       23 RETURN                           R1 1

PROTO_11:
        0 GETIMPORT                        R3 K2 [UDim2.fromOffset]
        2 GETTABLEKS                       R4 R2 K3 ["x"]
        4 GETTABLEKS                       R5 R2 K4 ["y"]
        6 CALL                             R3 2 1
        7 SETTABLEKS                       R3 R1 K5 ["Position"]
        9 RETURN                           R0 0

PROTO_12:
        0 JUMPIFNOT                        R2 ; [+9]
        1 GETIMPORT                        R3 K2 [Color3.fromRGB]
        3 LOADN                            R4 0
        4 LOADN                            R5 0
        5 LOADN                            R6 0
        6 CALL                             R3 3 1
        7 SETTABLEKS                       R3 R1 K3 ["BackgroundColor3"]
        9 RETURN                           R0 0
       10 GETIMPORT                        R3 K2 [Color3.fromRGB]
       12 LOADN                            R4 255
       13 LOADN                            R5 0
       14 LOADN                            R6 0
       15 CALL                             R3 3 1
       16 SETTABLEKS                       R3 R1 K3 ["BackgroundColor3"]
       18 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R3 R0 K0 ["_pivot"]
        2 GETTABLEKS                       R3 R3 K1 ["Position"]
        4 GETTABLEKS                       R3 R3 K2 ["X"]
        6 GETTABLEKS                       R3 R3 K3 ["Offset"]
        8 GETTABLEKS                       R4 R0 K0 ["_pivot"]
       10 GETTABLEKS                       R4 R4 K1 ["Position"]
       12 GETTABLEKS                       R4 R4 K4 ["Y"]
       14 GETTABLEKS                       R4 R4 K3 ["Offset"]
       16 GETTABLEKS                       R5 R2 K1 ["Position"]
       18 GETTABLEKS                       R5 R5 K2 ["X"]
       20 GETTABLEKS                       R5 R5 K3 ["Offset"]
       22 GETTABLEKS                       R6 R2 K1 ["Position"]
       24 GETTABLEKS                       R6 R6 K4 ["Y"]
       26 GETTABLEKS                       R6 R6 K3 ["Offset"]
       28 GETIMPORT                        R7 K7 [UDim2.fromOffset]
       30 SUB                              R11 R5 R3
       31 POWK                             R10 R11 K8 [2]
       32 SUB                              R12 R6 R4
       33 POWK                             R11 R12 K8 [2]
       34 ADD                              R9 R10 R11
       35 FASTCALL1                        MATH_SQRT R9 ; [+2]
       36 GETIMPORT                        R8 K11 [math.sqrt]
       38 CALL                             R8 1 1
       39 LOADK                            R9 K12 [0.5]
       40 CALL                             R7 2 1
       41 SETTABLEKS                       R7 R1 K13 ["Size"]
       43 GETIMPORT                        R7 K7 [UDim2.fromOffset]
       45 ADD                              R9 R3 R5
       46 DIVK                             R8 R9 K8 [2]
       47 ADD                              R10 R4 R6
       48 DIVK                             R9 R10 K8 [2]
       49 CALL                             R7 2 1
       50 SETTABLEKS                       R7 R1 K1 ["Position"]
       52 SUB                              R9 R6 R4
       53 SUB                              R10 R5 R3
       54 FASTCALL2                        MATH_ATAN2 R9 R10 ; [+3]
       56 GETIMPORT                        R8 K15 [math.atan2]
       58 CALL                             R8 2 1
       59 FASTCALL1                        MATH_DEG R8 ; [+2]
       60 GETIMPORT                        R7 K17 [math.deg]
       62 CALL                             R7 1 1
       63 SETTABLEKS                       R7 R1 K18 ["Rotation"]
       65 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Framework"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K7 ["TestHelpers"]
       18 GETTABLEKS                       R2 R2 K8 ["ServiceWrapper"]
       20 GETTABLEKS                       R3 R1 K9 ["ContextServices"]
       22 GETTABLEKS                       R3 R3 K10 ["ContextItem"]
       24 LOADK                            R6 K11 ["MultiTouchController"]
       25 NAMECALL                         R4 R3 K12 ["extend"]
       27 CALL                             R4 2 1
       28 DUPCLOSURE                       R5 K13 [PROTO_4]
       29 CAPTURE                          VAL R2
       30 CAPTURE                          VAL R4
       31 SETTABLEKS                       R5 R4 K14 ["new"]
       33 DUPCLOSURE                       R5 K15 [PROTO_5]
       34 CAPTURE                          VAL R4
       35 SETTABLEKS                       R5 R4 K16 ["mock"]
       37 DUPCLOSURE                       R5 K17 [PROTO_6]
       38 SETTABLEKS                       R5 R4 K18 ["destroy"]
       40 DUPCLOSURE                       R5 K19 [PROTO_7]
       41 SETTABLEKS                       R5 R4 K20 ["initScreenGui"]
       43 DUPCLOSURE                       R5 K21 [PROTO_8]
       44 SETTABLEKS                       R5 R4 K22 ["makeNewControlCircle"]
       46 DUPCLOSURE                       R5 K23 [PROTO_9]
       47 SETTABLEKS                       R5 R4 K24 ["makeNewPivotCircle"]
       49 DUPCLOSURE                       R5 K25 [PROTO_10]
       50 SETTABLEKS                       R5 R4 K26 ["makeNewConnectingLine"]
       52 DUPCLOSURE                       R5 K27 [PROTO_11]
       53 SETTABLEKS                       R5 R4 K28 ["updateControlCirclePos"]
       55 DUPCLOSURE                       R5 K29 [PROTO_12]
       56 SETTABLEKS                       R5 R4 K30 ["updateControlCircleColor"]
       58 DUPCLOSURE                       R5 K31 [PROTO_13]
       59 SETTABLEKS                       R5 R4 K32 ["updateConnectingLine"]
       61 RETURN                           R4 1
