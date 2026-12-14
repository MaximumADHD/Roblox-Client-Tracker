PROTO_0:
        0 GETIMPORT                        R3 K3 [Enum.UserInputState.Begin]
        2 JUMPIFNOTEQ                      R1 R3 ; [+4]
        4 GETUPVAL                         R3 0
        5 MOVE                             R4 R2
        6 CALL                             R3 1 0
        7 GETIMPORT                        R3 K6 [Enum.ContextActionResult.Sink]
        9 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["UnbindAction"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 LOADK                            R2 K0 ["AnnotationsPointerPress%*"]
        1 GETUPVAL                         R4 0
        2 LOADB                            R6 0
        3 NAMECALL                         R4 R4 K1 ["GenerateGUID"]
        5 CALL                             R4 2 1
        6 NAMECALL                         R2 R2 K2 ["format"]
        8 CALL                             R2 2 1
        9 MOVE                             R5 R2
       10 NEWCLOSURE                       R6 P0
       11 CAPTURE                          VAL R1
       12 LOADB                            R7 0
       13 LOADK                            R8 K3 [100000]
       14 GETIMPORT                        R9 K7 [Enum.UserInputType.MouseButton1]
       16 NAMECALL                         R3 R0 K8 ["BindActionAtPriority"]
       18 CALL                             R3 6 0
       19 NEWCLOSURE                       R3 P1
       20 CAPTURE                          VAL R0
       21 CAPTURE                          VAL R2
       22 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["LocalPlayer"]
        3 JUMPIFNOT                        R1 ; [+5]
        4 LOADK                            R4 K1 ["PlayerGui"]
        5 NAMECALL                         R2 R1 K2 ["FindFirstChildOfClass"]
        7 CALL                             R2 2 1
        8 JUMP                             ; [+1]
        9 LOADNIL                          R2
       10 JUMPIF                           R2 ; [+2]
       11 LOADB                            R3 0
       12 RETURN                           R3 1
       13 GETTABLEKS                       R5 R0 K3 ["X"]
       15 GETTABLEKS                       R6 R0 K4 ["Y"]
       17 NAMECALL                         R3 R2 K5 ["GetGuiObjectsAtPosition"]
       19 CALL                             R3 3 3
       20 FORGPREP                         R3
       21 LOADK                            R10 K6 ["GuiObject"]
       22 NAMECALL                         R8 R7 K7 ["IsA"]
       24 CALL                             R8 2 1
       25 JUMPIFNOT                        R8 ; [+5]
       26 GETTABLEKS                       R8 R7 K8 ["Active"]
       28 JUMPIFNOT                        R8 ; [+2]
       29 LOADB                            R8 1
       30 RETURN                           R8 1
       31 FORGLOOP                         R3 2 ; [-11]
       33 LOADB                            R3 0
       34 RETURN                           R3 1

PROTO_4:
        0 GETIMPORT                        R3 K2 [Instance.new]
        2 LOADK                            R4 K3 ["TextButton"]
        3 CALL                             R3 1 1
        4 SETTABLEKS                       R0 R3 K4 ["Name"]
        6 SETTABLEKS                       R1 R3 K5 ["Size"]
        8 LOADN                            R4 1
        9 SETTABLEKS                       R4 R3 K6 ["BackgroundTransparency"]
       11 LOADK                            R4 K7 [""]
       12 SETTABLEKS                       R4 R3 K8 ["Text"]
       14 LOADB                            R4 0
       15 SETTABLEKS                       R4 R3 K9 ["AutoButtonColor"]
       17 SETTABLEKS                       R2 R3 K10 ["Parent"]
       19 RETURN                           R3 1

PROTO_5:
        0 GETIMPORT                        R2 K2 [UDim2.fromScale]
        2 LOADN                            R3 1
        3 LOADN                            R4 1
        4 CALL                             R2 2 1
        5 GETIMPORT                        R3 K5 [Instance.new]
        7 LOADK                            R4 K6 ["TextButton"]
        8 CALL                             R3 1 1
        9 MOVE                             R1 R3
       10 LOADK                            R3 K7 ["Blocker"]
       11 SETTABLEKS                       R3 R1 K8 ["Name"]
       13 SETTABLEKS                       R2 R1 K9 ["Size"]
       15 LOADN                            R3 1
       16 SETTABLEKS                       R3 R1 K10 ["BackgroundTransparency"]
       18 LOADK                            R3 K11 [""]
       19 SETTABLEKS                       R3 R1 K12 ["Text"]
       21 LOADB                            R3 0
       22 SETTABLEKS                       R3 R1 K13 ["AutoButtonColor"]
       24 SETTABLEKS                       R0 R1 K14 ["Parent"]
       26 LOADB                            R2 0
       27 SETTABLEKS                       R2 R1 K15 ["Visible"]
       29 RETURN                           R1 1

PROTO_6:
        0 GETIMPORT                        R2 K2 [UDim2.fromOffset]
        2 LOADN                            R3 1
        3 LOADN                            R4 1
        4 CALL                             R2 2 1
        5 GETIMPORT                        R3 K5 [Instance.new]
        7 LOADK                            R4 K6 ["TextButton"]
        8 CALL                             R3 1 1
        9 MOVE                             R1 R3
       10 LOADK                            R3 K7 ["CursorRelease"]
       11 SETTABLEKS                       R3 R1 K8 ["Name"]
       13 SETTABLEKS                       R2 R1 K9 ["Size"]
       15 LOADN                            R3 1
       16 SETTABLEKS                       R3 R1 K10 ["BackgroundTransparency"]
       18 LOADK                            R3 K11 [""]
       19 SETTABLEKS                       R3 R1 K12 ["Text"]
       21 LOADB                            R3 0
       22 SETTABLEKS                       R3 R1 K13 ["AutoButtonColor"]
       24 SETTABLEKS                       R0 R1 K14 ["Parent"]
       26 LOADB                            R2 1
       27 SETTABLEKS                       R2 R1 K15 ["Modal"]
       29 RETURN                           R0 0

PROTO_7:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["ScreenGui"]
        3 CALL                             R0 1 1
        4 LOADK                            R1 K4 ["AnnotationsInputSink"]
        5 SETTABLEKS                       R1 R0 K5 ["Name"]
        7 LOADB                            R1 1
        8 SETTABLEKS                       R1 R0 K6 ["IgnoreGuiInset"]
       10 LOADN                            R1 -1
       11 SETTABLEKS                       R1 R0 K7 ["DisplayOrder"]
       13 LOADB                            R1 0
       14 SETTABLEKS                       R1 R0 K8 ["ResetOnSpawn"]
       16 LOADB                            R1 0
       17 SETTABLEKS                       R1 R0 K9 ["Archivable"]
       19 GETIMPORT                        R2 K12 [UDim2.fromScale]
       21 LOADN                            R3 1
       22 LOADN                            R4 1
       23 CALL                             R2 2 1
       24 GETIMPORT                        R3 K2 [Instance.new]
       26 LOADK                            R4 K13 ["TextButton"]
       27 CALL                             R3 1 1
       28 MOVE                             R1 R3
       29 LOADK                            R3 K14 ["Blocker"]
       30 SETTABLEKS                       R3 R1 K5 ["Name"]
       32 SETTABLEKS                       R2 R1 K15 ["Size"]
       34 LOADN                            R3 1
       35 SETTABLEKS                       R3 R1 K16 ["BackgroundTransparency"]
       37 LOADK                            R3 K17 [""]
       38 SETTABLEKS                       R3 R1 K18 ["Text"]
       40 LOADB                            R3 0
       41 SETTABLEKS                       R3 R1 K19 ["AutoButtonColor"]
       43 SETTABLEKS                       R0 R1 K20 ["Parent"]
       45 LOADB                            R2 0
       46 SETTABLEKS                       R2 R1 K21 ["Visible"]
       48 GETIMPORT                        R3 K23 [UDim2.fromOffset]
       50 LOADN                            R4 1
       51 LOADN                            R5 1
       52 CALL                             R3 2 1
       53 GETIMPORT                        R4 K2 [Instance.new]
       55 LOADK                            R5 K13 ["TextButton"]
       56 CALL                             R4 1 1
       57 MOVE                             R2 R4
       58 LOADK                            R4 K24 ["CursorRelease"]
       59 SETTABLEKS                       R4 R2 K5 ["Name"]
       61 SETTABLEKS                       R3 R2 K15 ["Size"]
       63 LOADN                            R4 1
       64 SETTABLEKS                       R4 R2 K16 ["BackgroundTransparency"]
       66 LOADK                            R4 K17 [""]
       67 SETTABLEKS                       R4 R2 K18 ["Text"]
       69 LOADB                            R4 0
       70 SETTABLEKS                       R4 R2 K19 ["AutoButtonColor"]
       72 SETTABLEKS                       R0 R2 K20 ["Parent"]
       74 LOADB                            R3 1
       75 SETTABLEKS                       R3 R2 K25 ["Modal"]
       77 RETURN                           R0 2

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 1
        4 RETURN                           R1 1

PROTO_9:
        0 DUPTABLE                         R1 K7 [{"bindLeftButton", "blockerInputBegan", "inputChanged", "inputEnded", "frameRendered", "isOverGameUi", "getGuiInset"}]
        1 DUPCLOSURE                       R2 K8 [PROTO_8]
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 SETTABLEKS                       R2 R1 K0 ["bindLeftButton"]
        6 GETTABLEKS                       R2 R0 K9 ["InputBegan"]
        8 SETTABLEKS                       R2 R1 K1 ["blockerInputBegan"]
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K10 ["InputChanged"]
       13 SETTABLEKS                       R2 R1 K2 ["inputChanged"]
       15 GETUPVAL                         R2 2
       16 GETTABLEKS                       R2 R2 K11 ["InputEnded"]
       18 SETTABLEKS                       R2 R1 K3 ["inputEnded"]
       20 GETUPVAL                         R2 3
       21 GETTABLEKS                       R2 R2 K12 ["RenderStepped"]
       23 SETTABLEKS                       R2 R1 K4 ["frameRendered"]
       25 GETUPVAL                         R2 4
       26 SETTABLEKS                       R2 R1 K5 ["isOverGameUi"]
       28 GETUPVAL                         R2 5
       29 GETTABLEKS                       R2 R2 K13 ["topLeft"]
       31 SETTABLEKS                       R2 R1 K6 ["getGuiInset"]
       33 RETURN                           R1 1

PROTO_10:
        0 GETTABLEKS                       R2 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFEQ                         R2 R3 ; [+2]
        6 LOADB                            R1 0 +1
        7 LOADB                            R1 1
        8 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["toGui"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["getGuiInset"]
        7 CALL                             R3 0 -1
        8 CALL                             R1 -1 -1
        9 RETURN                           R1 -1

PROTO_12:
        0 GETIMPORT                        R1 K2 [Vector2.new]
        2 GETTABLEKS                       R2 R0 K3 ["Position"]
        4 GETTABLEKS                       R2 R2 K4 ["X"]
        6 GETTABLEKS                       R3 R0 K3 ["Position"]
        8 GETTABLEKS                       R3 R3 K5 ["Y"]
       10 CALL                             R1 2 1
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K6 ["toViewport"]
       14 MOVE                             R3 R1
       15 GETUPVAL                         R4 2
       16 GETTABLEKS                       R4 R4 K7 ["getGuiInset"]
       18 CALL                             R4 0 -1
       19 CALL                             R2 -1 1
       20 SETUPVAL                         R2 0
       21 GETUPVAL                         R2 0
       22 RETURN                           R2 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["isOverGameUi"]
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 CALL                             R2 1 -1
        7 CALL                             R1 -1 1
        8 SETTABLEKS                       R1 R0 K1 ["Visible"]
       10 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 LOADNIL                          R0
        5 SETUPVAL                         R0 0
        6 GETUPVAL                         R0 1
        7 LOADNIL                          R1
        8 LOADNIL                          R2
        9 FORGPREP                         R0
       10 NAMECALL                         R5 R4 K0 ["Disconnect"]
       12 CALL                             R5 1 0
       13 FORGLOOP                         R0 2 ; [-4]
       15 GETIMPORT                        R0 K3 [table.clear]
       17 GETUPVAL                         R1 1
       18 CALL                             R0 1 0
       19 GETUPVAL                         R0 2
       20 NAMECALL                         R0 R0 K4 ["Destroy"]
       22 CALL                             R0 1 0
       23 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["onDeactivated"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onPress"]
        3 GETIMPORT                        R3 K3 [Vector2.new]
        5 GETTABLEKS                       R4 R0 K4 ["Position"]
        7 GETTABLEKS                       R4 R4 K5 ["X"]
        9 GETTABLEKS                       R5 R0 K4 ["Position"]
       11 GETTABLEKS                       R5 R5 K6 ["Y"]
       13 CALL                             R3 2 1
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K7 ["toViewport"]
       17 MOVE                             R5 R3
       18 GETUPVAL                         R6 3
       19 GETTABLEKS                       R6 R6 K8 ["getGuiInset"]
       21 CALL                             R6 0 -1
       22 CALL                             R4 -1 1
       23 SETUPVAL                         R4 1
       24 GETUPVAL                         R2 1
       25 CALL                             R1 1 0
       26 RETURN                           R0 0

PROTO_17:
        0 GETTABLEKS                       R2 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFEQ                         R2 R3 ; [+2]
        6 LOADB                            R1 0 +1
        7 LOADB                            R1 1
        8 JUMPIFNOT                        R1 ; [+26]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K4 ["onPress"]
       12 GETIMPORT                        R3 K7 [Vector2.new]
       14 GETTABLEKS                       R4 R0 K8 ["Position"]
       16 GETTABLEKS                       R4 R4 K9 ["X"]
       18 GETTABLEKS                       R5 R0 K8 ["Position"]
       20 GETTABLEKS                       R5 R5 K10 ["Y"]
       22 CALL                             R3 2 1
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K11 ["toViewport"]
       26 MOVE                             R5 R3
       27 GETUPVAL                         R6 3
       28 GETTABLEKS                       R6 R6 K12 ["getGuiInset"]
       30 CALL                             R6 0 -1
       31 CALL                             R4 -1 1
       32 SETUPVAL                         R4 1
       33 GETUPVAL                         R2 1
       34 CALL                             R1 1 0
       35 RETURN                           R0 0

PROTO_18:
        0 GETTABLEKS                       R1 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R2 K3 [Enum.UserInputType.MouseMovement]
        4 JUMPIFNOTEQ                      R1 R2 ; [+42]
        6 GETIMPORT                        R2 K6 [Vector2.new]
        8 GETTABLEKS                       R3 R0 K7 ["Position"]
       10 GETTABLEKS                       R3 R3 K8 ["X"]
       12 GETTABLEKS                       R4 R0 K7 ["Position"]
       14 GETTABLEKS                       R4 R4 K9 ["Y"]
       16 CALL                             R2 2 1
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K10 ["toViewport"]
       20 MOVE                             R4 R2
       21 GETUPVAL                         R5 2
       22 GETTABLEKS                       R5 R5 K11 ["getGuiInset"]
       24 CALL                             R5 0 -1
       25 CALL                             R3 -1 1
       26 SETUPVAL                         R3 0
       27 GETUPVAL                         R1 0
       28 GETUPVAL                         R2 3
       29 GETTABLEKS                       R2 R2 K12 ["onMove"]
       31 JUMPIFNOT                        R2 ; [+5]
       32 GETUPVAL                         R2 3
       33 GETTABLEKS                       R2 R2 K12 ["onMove"]
       35 MOVE                             R3 R1
       36 CALL                             R2 1 0
       37 GETUPVAL                         R2 4
       38 GETUPVAL                         R3 2
       39 GETTABLEKS                       R3 R3 K13 ["isOverGameUi"]
       41 GETUPVAL                         R4 5
       42 GETUPVAL                         R5 0
       43 CALL                             R4 1 -1
       44 CALL                             R3 -1 1
       45 SETTABLEKS                       R3 R2 K14 ["Visible"]
       47 RETURN                           R0 0

PROTO_19:
        0 GETTABLEKS                       R2 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFEQ                         R2 R3 ; [+2]
        6 LOADB                            R1 0 +1
        7 LOADB                            R1 1
        8 JUMPIFNOT                        R1 ; [+31]
        9 GETIMPORT                        R2 K6 [Vector2.new]
       11 GETTABLEKS                       R3 R0 K7 ["Position"]
       13 GETTABLEKS                       R3 R3 K8 ["X"]
       15 GETTABLEKS                       R4 R0 K7 ["Position"]
       17 GETTABLEKS                       R4 R4 K9 ["Y"]
       19 CALL                             R2 2 1
       20 GETUPVAL                         R3 1
       21 GETTABLEKS                       R3 R3 K10 ["toViewport"]
       23 MOVE                             R4 R2
       24 GETUPVAL                         R5 2
       25 GETTABLEKS                       R5 R5 K11 ["getGuiInset"]
       27 CALL                             R5 0 -1
       28 CALL                             R3 -1 1
       29 SETUPVAL                         R3 0
       30 GETUPVAL                         R1 0
       31 GETUPVAL                         R2 3
       32 GETTABLEKS                       R2 R2 K12 ["onRelease"]
       34 JUMPIFNOT                        R2 ; [+5]
       35 GETUPVAL                         R2 3
       36 GETTABLEKS                       R2 R2 K12 ["onRelease"]
       38 MOVE                             R3 R1
       39 CALL                             R2 1 0
       40 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_21:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["isOverGuiObjects"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["toGui"]
        6 MOVE                             R4 R0
        7 GETUPVAL                         R5 2
        8 GETTABLEKS                       R5 R5 K2 ["getGuiInset"]
       10 CALL                             R5 0 -1
       11 CALL                             R3 -1 1
       12 MOVE                             R4 R1
       13 CALL                             R2 2 -1
       14 RETURN                           R2 -1

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isOverActiveCoreGui"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["toGui"]
        6 MOVE                             R3 R0
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K2 ["getGuiInset"]
       10 CALL                             R4 0 -1
       11 CALL                             R2 -1 1
       12 GETUPVAL                         R3 3
       13 CALL                             R1 2 -1
       14 RETURN                           R1 -1

PROTO_23:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["release"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_24:
        0 GETIMPORT                        R6 K2 [Instance.new]
        2 LOADK                            R7 K3 ["ScreenGui"]
        3 CALL                             R6 1 1
        4 LOADK                            R7 K4 ["AnnotationsInputSink"]
        5 SETTABLEKS                       R7 R6 K5 ["Name"]
        7 LOADB                            R7 1
        8 SETTABLEKS                       R7 R6 K6 ["IgnoreGuiInset"]
       10 LOADN                            R7 -1
       11 SETTABLEKS                       R7 R6 K7 ["DisplayOrder"]
       13 LOADB                            R7 0
       14 SETTABLEKS                       R7 R6 K8 ["ResetOnSpawn"]
       16 LOADB                            R7 0
       17 SETTABLEKS                       R7 R6 K9 ["Archivable"]
       19 GETIMPORT                        R8 K12 [UDim2.fromScale]
       21 LOADN                            R9 1
       22 LOADN                            R10 1
       23 CALL                             R8 2 1
       24 GETIMPORT                        R9 K2 [Instance.new]
       26 LOADK                            R10 K13 ["TextButton"]
       27 CALL                             R9 1 1
       28 MOVE                             R7 R9
       29 LOADK                            R9 K14 ["Blocker"]
       30 SETTABLEKS                       R9 R7 K5 ["Name"]
       32 SETTABLEKS                       R8 R7 K15 ["Size"]
       34 LOADN                            R9 1
       35 SETTABLEKS                       R9 R7 K16 ["BackgroundTransparency"]
       37 LOADK                            R9 K17 [""]
       38 SETTABLEKS                       R9 R7 K18 ["Text"]
       40 LOADB                            R9 0
       41 SETTABLEKS                       R9 R7 K19 ["AutoButtonColor"]
       43 SETTABLEKS                       R6 R7 K20 ["Parent"]
       45 LOADB                            R8 0
       46 SETTABLEKS                       R8 R7 K21 ["Visible"]
       48 GETIMPORT                        R9 K23 [UDim2.fromOffset]
       50 LOADN                            R10 1
       51 LOADN                            R11 1
       52 CALL                             R9 2 1
       53 GETIMPORT                        R10 K2 [Instance.new]
       55 LOADK                            R11 K13 ["TextButton"]
       56 CALL                             R10 1 1
       57 MOVE                             R8 R10
       58 LOADK                            R10 K24 ["CursorRelease"]
       59 SETTABLEKS                       R10 R8 K5 ["Name"]
       61 SETTABLEKS                       R9 R8 K15 ["Size"]
       63 LOADN                            R10 1
       64 SETTABLEKS                       R10 R8 K16 ["BackgroundTransparency"]
       66 LOADK                            R10 K17 [""]
       67 SETTABLEKS                       R10 R8 K18 ["Text"]
       69 LOADB                            R10 0
       70 SETTABLEKS                       R10 R8 K19 ["AutoButtonColor"]
       72 SETTABLEKS                       R6 R8 K20 ["Parent"]
       74 LOADB                            R9 1
       75 SETTABLEKS                       R9 R8 K25 ["Modal"]
       77 MOVE                             R4 R6
       78 MOVE                             R5 R7
       79 MOVE                             R6 R3
       80 JUMPIF                           R6 ; [+3]
       81 GETUPVAL                         R6 0
       82 MOVE                             R7 R5
       83 CALL                             R6 1 1
       84 GETUPVAL                         R7 1
       85 NAMECALL                         R7 R7 K26 ["GetMouseLocation"]
       87 CALL                             R7 1 1
       88 NEWCLOSURE                       R8 P0
       89 CAPTURE                          UPVAL U2
       90 CAPTURE                          VAL R6
       91 NEWCLOSURE                       R9 P1
       92 CAPTURE                          REF R7
       93 CAPTURE                          UPVAL U2
       94 CAPTURE                          VAL R6
       95 NEWCLOSURE                       R10 P2
       96 CAPTURE                          VAL R5
       97 CAPTURE                          VAL R6
       98 CAPTURE                          VAL R8
       99 CAPTURE                          REF R7
      100 LOADNIL                          R11
      101 NEWTABLE                         R12 0 0
      103 NEWCLOSURE                       R13 P3
      104 CAPTURE                          REF R11
      105 CAPTURE                          VAL R12
      106 CAPTURE                          VAL R4
      107 GETUPVAL                         R14 3
      108 GETTABLEKS                       R14 R14 K27 ["acquire"]
      110 MOVE                             R15 R0
      111 MOVE                             R16 R1
      112 NEWCLOSURE                       R17 P4
      113 CAPTURE                          VAL R13
      114 CAPTURE                          VAL R2
      115 CALL                             R14 3 1
      116 NEWCLOSURE                       R15 P5
      117 CAPTURE                          VAL R2
      118 CAPTURE                          REF R7
      119 CAPTURE                          UPVAL U2
      120 CAPTURE                          VAL R6
      121 GETTABLEKS                       R16 R6 K28 ["bindLeftButton"]
      123 MOVE                             R17 R15
      124 CALL                             R16 1 1
      125 MOVE                             R11 R16
      126 MOVE                             R17 R12
      127 GETTABLEKS                       R18 R6 K29 ["blockerInputBegan"]
      129 NEWCLOSURE                       R20 P6
      130 CAPTURE                          VAL R2
      131 CAPTURE                          REF R7
      132 CAPTURE                          UPVAL U2
      133 CAPTURE                          VAL R6
      134 NAMECALL                         R18 R18 K30 ["Connect"]
      136 CALL                             R18 2 -1
      137 FASTCALL                         TABLE_INSERT ; [+2]
      138 GETIMPORT                        R16 K33 [table.insert]
      140 CALL                             R16 -1 0
      141 MOVE                             R17 R12
      142 GETTABLEKS                       R18 R6 K34 ["inputChanged"]
      144 NEWCLOSURE                       R20 P7
      145 CAPTURE                          REF R7
      146 CAPTURE                          UPVAL U2
      147 CAPTURE                          VAL R6
      148 CAPTURE                          VAL R2
      149 CAPTURE                          VAL R5
      150 CAPTURE                          VAL R8
      151 NAMECALL                         R18 R18 K30 ["Connect"]
      153 CALL                             R18 2 -1
      154 FASTCALL                         TABLE_INSERT ; [+2]
      155 GETIMPORT                        R16 K33 [table.insert]
      157 CALL                             R16 -1 0
      158 MOVE                             R17 R12
      159 GETTABLEKS                       R18 R6 K35 ["inputEnded"]
      161 NEWCLOSURE                       R20 P8
      162 CAPTURE                          REF R7
      163 CAPTURE                          UPVAL U2
      164 CAPTURE                          VAL R6
      165 CAPTURE                          VAL R2
      166 NAMECALL                         R18 R18 K30 ["Connect"]
      168 CALL                             R18 2 -1
      169 FASTCALL                         TABLE_INSERT ; [+2]
      170 GETIMPORT                        R16 K33 [table.insert]
      172 CALL                             R16 -1 0
      173 MOVE                             R17 R12
      174 GETTABLEKS                       R18 R6 K36 ["frameRendered"]
      176 MOVE                             R20 R10
      177 NAMECALL                         R18 R18 K30 ["Connect"]
      179 CALL                             R18 2 -1
      180 FASTCALL                         TABLE_INSERT ; [+2]
      181 GETIMPORT                        R16 K33 [table.insert]
      183 CALL                             R16 -1 0
      184 GETTABLEKS                       R16 R6 K37 ["isOverGameUi"]
      186 MOVE                             R17 R8
      187 MOVE                             R18 R7
      188 CALL                             R17 1 -1
      189 CALL                             R16 -1 1
      190 SETTABLEKS                       R16 R5 K21 ["Visible"]
      192 GETUPVAL                         R16 4
      193 SETTABLEKS                       R16 R4 K20 ["Parent"]
      195 DUPTABLE                         R16 K43 [{"getViewportPosition", "ownsInput", "isOverGuiObjects", "isOverActiveCoreGui", "release"}]
      196 NEWCLOSURE                       R17 P9
      197 CAPTURE                          REF R7
      198 SETTABLEKS                       R17 R16 K38 ["getViewportPosition"]
      200 GETTABLEKS                       R17 R14 K39 ["ownsInput"]
      202 SETTABLEKS                       R17 R16 K39 ["ownsInput"]
      204 NEWCLOSURE                       R17 P10
      205 CAPTURE                          UPVAL U5
      206 CAPTURE                          UPVAL U2
      207 CAPTURE                          VAL R6
      208 SETTABLEKS                       R17 R16 K40 ["isOverGuiObjects"]
      210 NEWCLOSURE                       R17 P11
      211 CAPTURE                          UPVAL U5
      212 CAPTURE                          UPVAL U2
      213 CAPTURE                          VAL R6
      214 CAPTURE                          VAL R4
      215 SETTABLEKS                       R17 R16 K41 ["isOverActiveCoreGui"]
      217 NEWCLOSURE                       R17 P12
      218 CAPTURE                          VAL R13
      219 CAPTURE                          VAL R14
      220 SETTABLEKS                       R17 R16 K42 ["release"]
      222 CLOSEUPVALS                      R7
      223 RETURN                           R16 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ContextActionService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["CoreGui"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["HttpService"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K1 [game]
       21 LOADK                            R5 K6 ["Players"]
       22 NAMECALL                         R3 R3 K3 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K1 [game]
       27 LOADK                            R6 K7 ["RunService"]
       28 NAMECALL                         R4 R4 K3 ["GetService"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K1 [game]
       33 LOADK                            R7 K8 ["UserInputService"]
       34 NAMECALL                         R5 R5 K3 ["GetService"]
       36 CALL                             R5 2 1
       37 GETIMPORT                        R6 K10 [script]
       39 LOADK                            R8 K11 ["Annotations"]
       40 NAMECALL                         R6 R6 K12 ["FindFirstAncestor"]
       42 CALL                             R6 2 1
       43 GETIMPORT                        R7 K14 [require]
       45 GETTABLEKS                       R8 R6 K15 ["Tools"]
       47 GETTABLEKS                       R8 R8 K16 ["Types"]
       49 CALL                             R7 1 1
       50 GETIMPORT                        R8 K14 [require]
       52 GETTABLEKS                       R9 R6 K17 ["Adapters"]
       54 GETTABLEKS                       R9 R9 K18 ["Pointer"]
       56 GETTABLEKS                       R9 R9 K19 ["PluginActivation"]
       58 CALL                             R8 1 1
       59 GETIMPORT                        R9 K14 [require]
       61 GETTABLEKS                       R10 R6 K20 ["Viewport"]
       63 GETTABLEKS                       R10 R10 K21 ["GuiInset"]
       65 CALL                             R9 1 1
       66 GETIMPORT                        R10 K14 [require]
       68 GETTABLEKS                       R11 R6 K20 ["Viewport"]
       70 GETTABLEKS                       R11 R11 K22 ["HitTest"]
       72 CALL                             R10 1 1
       73 DUPCLOSURE                       R11 K23 [PROTO_2]
       74 CAPTURE                          VAL R2
       75 DUPCLOSURE                       R12 K24 [PROTO_3]
       76 CAPTURE                          VAL R3
       77 DUPCLOSURE                       R13 K25 [PROTO_4]
       78 DUPCLOSURE                       R14 K26 [PROTO_5]
       79 DUPCLOSURE                       R15 K27 [PROTO_6]
       80 DUPCLOSURE                       R16 K28 [PROTO_7]
       81 DUPCLOSURE                       R17 K29 [PROTO_9]
       82 CAPTURE                          VAL R11
       83 CAPTURE                          VAL R0
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R4
       86 CAPTURE                          VAL R12
       87 CAPTURE                          VAL R9
       88 DUPCLOSURE                       R18 K30 [PROTO_10]
       89 DUPCLOSURE                       R19 K31 [PROTO_24]
       90 CAPTURE                          VAL R17
       91 CAPTURE                          VAL R5
       92 CAPTURE                          VAL R9
       93 CAPTURE                          VAL R8
       94 CAPTURE                          VAL R1
       95 CAPTURE                          VAL R10
       96 DUPTABLE                         R20 K34 [{"acquire", "bindLeftButton"}]
       97 SETTABLEKS                       R19 R20 K32 ["acquire"]
       99 SETTABLEKS                       R11 R20 K33 ["bindLeftButton"]
      101 RETURN                           R20 1
