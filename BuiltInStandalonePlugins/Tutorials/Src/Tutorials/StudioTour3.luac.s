PROTO_0:
        0 DUPTABLE                         R1 K8 [{[1] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"]}]
        1 SETTABLEKS                       R0 R1 K7 ["ItemId"]
        3 RETURN                           R1 1

PROTO_1:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["rbxassetid://%*"]
        3 LOADK                            R4 K3 [17274156146]
        4 NAMECALL                         R2 R2 K4 ["format"]
        6 CALL                             R2 2 1
        7 NAMECALL                         R0 R0 K5 ["GetObjects"]
        9 CALL                             R0 2 1
       10 GETTABLEN                        R1 R0 1
       11 GETIMPORT                        R4 K8 [CFrame.new]
       13 LOADK                            R5 K9 [{-363.583, 18.009, 74.073}]
       14 CALL                             R4 1 -1
       15 NAMECALL                         R2 R1 K10 ["SetPrimaryPartCFrame"]
       17 CALL                             R2 -1 0
       18 GETUPVAL                         R2 0
       19 SETTABLEKS                       R2 R1 K11 ["Parent"]
       21 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Ball"]
        2 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        4 CALL                             R0 2 1
        5 JUMPIFNOT                        R0 ; [+1]
        6 RETURN                           R0 1
        7 DUPCLOSURE                       R2 K2 [PROTO_1]
        8 CAPTURE                          UPVAL U0
        9 FASTPCALL                        pcall 1 ; [+2]
       10 GETIMPORT                        R1 K4 [pcall]
       12 CALL                             R1 1 2
       13 JUMPIFNOT                        R1 ; [+2]
       14 JUMPIFNOT                        R2 ; [+1]
       15 RETURN                           R2 1
       16 GETIMPORT                        R3 K6 [warn]
       18 LOADK                            R4 K7 ["Could not insert ball:"]
       19 MOVE                             R5 R2
       20 CALL                             R3 2 0
       21 LOADNIL                          R3
       22 RETURN                           R3 1

PROTO_3:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 NAMECALL                         R2 R2 K0 ["GetChildren"]
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 LOADK                            R9 K1 ["Part"]
        7 NAMECALL                         R7 R6 K2 ["IsA"]
        9 CALL                             R7 2 1
       10 JUMPIFNOT                        R7 ; [+8]
       11 GETTABLEKS                       R7 R6 K3 ["Shape"]
       13 GETIMPORT                        R8 K7 [Enum.PartType.Wedge]
       15 JUMPIFNOTEQ                      R7 R8 ; [+3]
       17 MOVE                             R1 R6
       18 JUMP                             ; [+2]
       19 FORGLOOP                         R2 2 ; [-14]
       21 JUMPIFNOT                        R1 ; [+16]
       22 LOADK                            R4 K1 ["Part"]
       23 NAMECALL                         R2 R1 K2 ["IsA"]
       25 CALL                             R2 2 1
       26 JUMPIFNOT                        R2 ; [+11]
       27 GETTABLEKS                       R2 R1 K3 ["Shape"]
       29 GETIMPORT                        R3 K7 [Enum.PartType.Wedge]
       31 JUMPIFNOTEQ                      R2 R3 ; [+6]
       33 GETTABLEKS                       R2 R0 K8 ["instances"]
       35 SETTABLEKS                       R1 R2 K9 ["wedge"]
       37 RETURN                           R1 1
       38 GETIMPORT                        R2 K12 [Instance.new]
       40 LOADK                            R3 K1 ["Part"]
       41 CALL                             R2 1 1
       42 GETIMPORT                        R3 K7 [Enum.PartType.Wedge]
       44 SETTABLEKS                       R3 R2 K3 ["Shape"]
       46 LOADK                            R3 K13 [{0, -90, 0}]
       47 SETTABLEKS                       R3 R2 K14 ["Rotation"]
       49 LOADK                            R3 K15 [{40, 15, 25}]
       50 SETTABLEKS                       R3 R2 K16 ["Size"]
       52 LOADK                            R3 K17 [{-846.491, -185.828, 67.012}]
       53 SETTABLEKS                       R3 R2 K18 ["Position"]
       55 GETUPVAL                         R3 0
       56 SETTABLEKS                       R3 R2 K19 ["Parent"]
       58 GETTABLEKS                       R3 R0 K8 ["instances"]
       60 SETTABLEKS                       R2 R3 K9 ["wedge"]
       62 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["TutorialService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 LOADB                            R3 1
        7 NAMECALL                         R1 R0 K4 ["SetTutorialCompletionStatus"]
        9 CALL                             R1 2 0
       10 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADK                            R2 K0 [{-843.991, -192.828, 68.512}]
        4 SETTABLEKS                       R2 R1 K1 ["Position"]
        6 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADK                            R2 K0 [{0, -90, 0}]
        4 SETTABLEKS                       R2 R1 K1 ["Rotation"]
        6 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADK                            R2 K0 [{-846.491, -185.828, 67.012}]
        4 SETTABLEKS                       R2 R1 K1 ["Position"]
        6 LOADK                            R2 K2 [{40, 15, 25}]
        7 SETTABLEKS                       R2 R1 K3 ["Size"]
        9 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETIMPORT                        R2 K2 [Color3.fromRGB]
        5 LOADN                            R3 129
        6 LOADN                            R4 246
        7 LOADN                            R5 136
        8 CALL                             R2 3 1
        9 SETTABLEKS                       R2 R1 K3 ["Color"]
       11 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADB                            R2 1
        4 SETTABLEKS                       R2 R1 K0 ["Anchored"]
        6 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+9]
        3 GETUPVAL                         R1 1
        4 NEWTABLE                         R3 0 1
        6 MOVE                             R4 R0
        7 SETLIST                          R3 R4 1 [1]
        9 NAMECALL                         R1 R1 K0 ["Set"]
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+9]
        3 GETUPVAL                         R1 1
        4 NEWTABLE                         R3 0 1
        6 MOVE                             R4 R0
        7 SETLIST                          R3 R4 1 [1]
        9 NAMECALL                         R1 R1 K0 ["Set"]
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+5]
        3 LOADK                            R3 K0 ["Speed"]
        4 LOADN                            R4 250
        5 NAMECALL                         R1 R0 K1 ["SetAttribute"]
        7 CALL                             R1 3 0
        8 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["instances"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["CurrentCamera"]
        5 SETTABLEKS                       R2 R1 K2 ["camera"]
        7 GETUPVAL                         R1 0
        8 NAMECALL                         R1 R1 K3 ["GetDescendants"]
       10 CALL                             R1 1 3
       11 FORGPREP                         R1
       12 LOADK                            R8 K4 ["BasePart"]
       13 NAMECALL                         R6 R5 K5 ["IsA"]
       15 CALL                             R6 2 1
       16 JUMPIFNOT                        R6 ; [+3]
       17 LOADB                            R6 1
       18 SETTABLEKS                       R6 R5 K6 ["Locked"]
       20 FORGLOOP                         R1 2 ; [-9]
       22 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetDescendants"]
        3 CALL                             R0 1 3
        4 FORGPREP                         R0
        5 LOADK                            R7 K1 ["BasePart"]
        6 NAMECALL                         R5 R4 K2 ["IsA"]
        8 CALL                             R5 2 1
        9 JUMPIFNOT                        R5 ; [+3]
       10 LOADB                            R5 0
       11 SETTABLEKS                       R5 R4 K3 ["Locked"]
       13 FORGLOOP                         R0 2 ; [-9]
       15 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Flags"]
       15 GETTABLEKS                       R2 R2 K7 ["getFFlagTutorialsFixUnsupportedRibbonHomeWidget"]
       17 CALL                             R1 1 1
       18 CALL                             R1 0 1
       19 JUMPIFNOT                        R1 ; [+2]
       20 LOADNIL                          R2
       21 JUMP                             ; [+1]
       22 LOADK                            R2 K8 ["Ribbon-Home"]
       23 JUMPIFNOT                        R1 ; [+2]
       24 LOADK                            R3 K9 ["Explorer"]
       25 JUMP                             ; [+1]
       26 LOADK                            R3 K10 ["Ribbon-Home,Explorer"]
       27 JUMPIFNOT                        R1 ; [+2]
       28 LOADK                            R4 K11 ["Explorer,Properties"]
       29 JUMP                             ; [+1]
       30 LOADK                            R4 K12 ["Ribbon-Home,Explorer,Properties"]
       31 GETIMPORT                        R5 K14 [game]
       33 LOADK                            R7 K15 ["Workspace"]
       34 NAMECALL                         R5 R5 K16 ["GetService"]
       36 CALL                             R5 2 1
       37 GETIMPORT                        R6 K14 [game]
       39 LOADK                            R8 K17 ["Selection"]
       40 NAMECALL                         R6 R6 K16 ["GetService"]
       42 CALL                             R6 2 1
       43 DUPTABLE                         R7 K23 [{["assetIds"], ["positionOverride"] = {-363.583, 18.009, 74.073}, ["scriptWarningOverride"] = True}]
       44 NEWTABLE                         R8 0 1
       46 LOADK                            R9 K24 [17274156146]
       47 SETLIST                          R8 R9 1 [1]
       49 SETTABLEKS                       R8 R7 K18 ["assetIds"]
       51 DUPCLOSURE                       R8 K25 [PROTO_0]
       52 DUPTABLE                         R9 K34 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "ExplorerPlugin", ["Category"] = "Widgets", ["ItemId"] = "ExplorerPlugin"}]
       53 DUPTABLE                         R10 K37 [{["PluginId"] = "Properties", ["Category"] = "Widgets", ["ItemId"] = "Main"}]
       54 DUPTABLE                         R11 K41 [{["DataModel"] = "Edit", ["PluginType"] = "Asset", ["PluginId"] = "Toolbox", ["Category"] = "Widgets", ["ItemId"] = "Toolbox"}]
       55 DUPCLOSURE                       R12 K42 [PROTO_2]
       56 CAPTURE                          VAL R5
       57 DUPCLOSURE                       R13 K43 [PROTO_3]
       58 CAPTURE                          VAL R5
       59 NEWTABLE                         R14 0 26
       61 DUPTABLE                         R15 K54 [{["id"] = "intro1", ["topic"] = "introduction", ["showNext"] = True, ["cameraFocus"] = {-363.583, 18.009, 74.073}, ["cameraOffset"] = {80, 30, -20}, ["cameraMoveDuration"] = 0}]
       62 DUPTABLE                         R16 K56 [{["id"] = "intro2", ["topic"] = "introduction", ["showNext"] = True}]
       63 DUPTABLE                         R17 K63 [{["id"] = "rotateCamera", ["kind"] = "Rotate", ["topic"] = "navigation", ["instanceId"] = "camera"}]
       64 DUPTABLE                         R18 K67 [{["id"] = "moveCamera", ["kind"] = "Input", ["keys"], ["topic"] = "navigation"}]
       65 NEWTABLE                         R19 0 4
       67 GETIMPORT                        R20 K71 [Enum.KeyCode.W]
       69 GETIMPORT                        R21 K73 [Enum.KeyCode.A]
       71 GETIMPORT                        R22 K75 [Enum.KeyCode.S]
       73 GETIMPORT                        R23 K77 [Enum.KeyCode.D]
       75 SETLIST                          R19 R20 4 [1]
       77 SETTABLEKS                       R19 R18 K66 ["keys"]
       79 DUPTABLE                         R19 K79 [{["id"] = "panCamera", ["kind"] = "Input", ["keys"], ["topic"] = "navigation"}]
       80 NEWTABLE                         R20 0 2
       82 GETIMPORT                        R21 K81 [Enum.KeyCode.E]
       84 GETIMPORT                        R22 K83 [Enum.KeyCode.Q]
       86 SETLIST                          R20 R21 2 [1]
       88 SETTABLEKS                       R20 R19 K66 ["keys"]
       90 DUPTABLE                         R20 K86 [{["id"] = "zoomCamera", ["kind"] = "Input", ["inputs"], ["topic"] = "navigation"}]
       91 NEWTABLE                         R21 0 1
       93 GETIMPORT                        R22 K89 [Enum.UserInputType.MouseWheel]
       95 SETLIST                          R21 R22 1 [1]
       97 SETTABLEKS                       R21 R20 K85 ["inputs"]
       99 DUPTABLE                         R21 K94 [{["id"] = "marketplace", ["topic"] = "marketplace", ["widgets"] = "Toolbox", ["showNext"] = True, ["spotlight"], ["toolboxLimits"]}]
      100 DUPTABLE                         R22 K99 [{["TargetWidgetUri"], ["ShowBox"] = True, ["ShowHighlight"] = True, ["ShowShadows"] = True}]
      101 SETTABLEKS                       R11 R22 K95 ["TargetWidgetUri"]
      103 SETTABLEKS                       R22 R21 K92 ["spotlight"]
      105 SETTABLEKS                       R7 R21 K93 ["toolboxLimits"]
      107 DUPTABLE                         R22 K104 [{["id"] = "searchMarketplace", ["kind"] = "ToolboxSearch", ["search"] = "ball", ["toolboxLimits"], ["topic"] = "marketplace", ["widgets"] = "Toolbox"}]
      108 SETTABLEKS                       R7 R22 K93 ["toolboxLimits"]
      110 DUPTABLE                         R23 K108 [{["id"] = "insertMarketplace", ["kind"] = "ToolboxInsert", ["toolboxLimits"], ["topic"] = "marketplace", ["onSkip"], ["widgets"] = "Toolbox"}]
      111 SETTABLEKS                       R7 R23 K93 ["toolboxLimits"]
      113 DUPCLOSURE                       R24 K109 [PROTO_4]
      114 CAPTURE                          VAL R12
      115 SETTABLEKS                       R24 R23 K107 ["onSkip"]
      117 DUPTABLE                         R24 K113 [{["id"] = "playtest", ["topic"] = "playtest", ["kind"] = "StartPlaytest", ["widgets"], ["hideWidgets"] = "Toolbox"}]
      118 SETTABLEKS                       R2 R24 K91 ["widgets"]
      120 DUPTABLE                         R25 K117 [{["id"] = "avatar", ["topic"] = "playtest", ["kind"] = "Avatar", ["state"], ["widgets"]}]
      121 GETIMPORT                        R26 K120 [Enum.HumanoidStateType.Seated]
      123 SETTABLEKS                       R26 R25 K116 ["state"]
      125 SETTABLEKS                       R2 R25 K91 ["widgets"]
      127 DUPTABLE                         R26 K123 [{["id"] = "stopPlaytest", ["topic"] = "playtest", ["kind"] = "StopPlaytest", ["widgets"]}]
      128 SETTABLEKS                       R2 R26 K91 ["widgets"]
      130 DUPTABLE                         R27 K135 [{["id"] = "wedge", ["kind"] = "Insert", ["topic"] = "parts", ["callout"], ["spotlight"], ["cameraFocus"] = {-843.991, -192.828, 68.512}, ["cameraOffset"] = {20, 20, 5}, ["instanceId"] = "wedge", ["className"] = "Part", ["properties"], ["onBind"], ["onSkip"], ["onUnbind"], ["widgets"]}]
      131 DUPTABLE                         R28 K137 [{"TargetWidgetUri", "Offset"}]
      132 DUPTABLE                         R29 K140 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Part"}]
      133 SETTABLEKS                       R29 R28 K95 ["TargetWidgetUri"]
      135 GETIMPORT                        R29 K143 [Vector2.new]
      137 LOADN                            R30 5
      138 LOADN                            R31 20
      139 CALL                             R29 2 1
      140 SETTABLEKS                       R29 R28 K136 ["Offset"]
      142 SETTABLEKS                       R28 R27 K127 ["callout"]
      144 DUPTABLE                         R28 K144 [{["TargetWidgetUri"], ["ShowHighlight"] = True}]
      145 DUPTABLE                         R29 K140 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Part"}]
      146 SETTABLEKS                       R29 R28 K95 ["TargetWidgetUri"]
      148 SETTABLEKS                       R28 R27 K92 ["spotlight"]
      150 DUPTABLE                         R28 K146 [{"Shape"}]
      151 GETIMPORT                        R29 K149 [Enum.PartType.Wedge]
      153 SETTABLEKS                       R29 R28 K145 ["Shape"]
      155 SETTABLEKS                       R28 R27 K132 ["properties"]
      157 DUPCLOSURE                       R28 K150 [PROTO_5]
      158 SETTABLEKS                       R28 R27 K133 ["onBind"]
      160 DUPCLOSURE                       R28 K151 [PROTO_6]
      161 CAPTURE                          VAL R13
      162 SETTABLEKS                       R28 R27 K107 ["onSkip"]
      164 DUPCLOSURE                       R28 K152 [PROTO_7]
      165 CAPTURE                          VAL R13
      166 SETTABLEKS                       R28 R27 K134 ["onUnbind"]
      168 SETTABLEKS                       R2 R27 K91 ["widgets"]
      170 DUPTABLE                         R28 K159 [{["id"] = "move", ["kind"] = "Move", ["topic"] = "parts", ["callout"], ["spotlight"], ["position"] = {-851.33, -193.045, 60.764}, ["distance"] = 80, ["instanceId"] = "wedge", ["onSkip"], ["widgets"]}]
      171 DUPTABLE                         R29 K162 [{"TargetWidgetUri", "TargetAnchorPoint", "SubjectAnchorPoint", "Offset"}]
      172 DUPTABLE                         R30 K164 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Move"}]
      173 SETTABLEKS                       R30 R29 K95 ["TargetWidgetUri"]
      175 GETIMPORT                        R30 K143 [Vector2.new]
      177 LOADN                            R31 0
      178 LOADN                            R32 1
      179 CALL                             R30 2 1
      180 SETTABLEKS                       R30 R29 K160 ["TargetAnchorPoint"]
      182 GETIMPORT                        R30 K143 [Vector2.new]
      184 LOADN                            R31 0
      185 LOADN                            R32 0
      186 CALL                             R30 2 1
      187 SETTABLEKS                       R30 R29 K161 ["SubjectAnchorPoint"]
      189 GETIMPORT                        R30 K143 [Vector2.new]
      191 LOADN                            R31 0
      192 LOADN                            R32 20
      193 CALL                             R30 2 1
      194 SETTABLEKS                       R30 R29 K136 ["Offset"]
      196 SETTABLEKS                       R29 R28 K127 ["callout"]
      198 DUPTABLE                         R29 K165 [{["TargetWidgetUri"], ["TargetAnchorPoint"], ["SubjectAnchorPoint"], ["ShowHighlight"] = True}]
      199 DUPTABLE                         R30 K164 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Move"}]
      200 SETTABLEKS                       R30 R29 K95 ["TargetWidgetUri"]
      202 GETIMPORT                        R30 K143 [Vector2.new]
      204 LOADN                            R31 0
      205 LOADN                            R32 1
      206 CALL                             R30 2 1
      207 SETTABLEKS                       R30 R29 K160 ["TargetAnchorPoint"]
      209 GETIMPORT                        R30 K143 [Vector2.new]
      211 LOADN                            R31 0
      212 LOADN                            R32 0
      213 CALL                             R30 2 1
      214 SETTABLEKS                       R30 R29 K161 ["SubjectAnchorPoint"]
      216 SETTABLEKS                       R29 R28 K92 ["spotlight"]
      218 DUPCLOSURE                       R29 K166 [PROTO_8]
      219 CAPTURE                          VAL R13
      220 SETTABLEKS                       R29 R28 K107 ["onSkip"]
      222 SETTABLEKS                       R2 R28 K91 ["widgets"]
      224 DUPTABLE                         R29 K171 [{["id"] = "rotate", ["kind"] = "Rotate", ["topic"] = "parts", ["callout"], ["spotlight"], ["rotation"] = {0, -90, 0}, ["distance"] = 30, ["instanceId"] = "wedge", ["onSkip"], ["widgets"]}]
      225 DUPTABLE                         R30 K162 [{"TargetWidgetUri", "TargetAnchorPoint", "SubjectAnchorPoint", "Offset"}]
      226 DUPTABLE                         R31 K173 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Rotate"}]
      227 SETTABLEKS                       R31 R30 K95 ["TargetWidgetUri"]
      229 GETIMPORT                        R31 K143 [Vector2.new]
      231 LOADN                            R32 0
      232 LOADN                            R33 1
      233 CALL                             R31 2 1
      234 SETTABLEKS                       R31 R30 K160 ["TargetAnchorPoint"]
      236 GETIMPORT                        R31 K143 [Vector2.new]
      238 LOADN                            R32 0
      239 LOADN                            R33 0
      240 CALL                             R31 2 1
      241 SETTABLEKS                       R31 R30 K161 ["SubjectAnchorPoint"]
      243 GETIMPORT                        R31 K143 [Vector2.new]
      245 LOADN                            R32 0
      246 LOADN                            R33 20
      247 CALL                             R31 2 1
      248 SETTABLEKS                       R31 R30 K136 ["Offset"]
      250 SETTABLEKS                       R30 R29 K127 ["callout"]
      252 DUPTABLE                         R30 K144 [{["TargetWidgetUri"], ["ShowHighlight"] = True}]
      253 DUPTABLE                         R31 K173 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Rotate"}]
      254 SETTABLEKS                       R31 R30 K95 ["TargetWidgetUri"]
      256 SETTABLEKS                       R30 R29 K92 ["spotlight"]
      258 DUPCLOSURE                       R30 K174 [PROTO_9]
      259 CAPTURE                          VAL R13
      260 SETTABLEKS                       R30 R29 K107 ["onSkip"]
      262 SETTABLEKS                       R2 R29 K91 ["widgets"]
      264 DUPTABLE                         R30 K179 [{["id"] = "scale", ["kind"] = "Scale", ["topic"] = "parts", ["callout"], ["spotlight"], ["minSize"] = {15, 5, 10}, ["instanceId"] = "wedge", ["onSkip"], ["widgets"]}]
      265 DUPTABLE                         R31 K162 [{"TargetWidgetUri", "TargetAnchorPoint", "SubjectAnchorPoint", "Offset"}]
      266 DUPTABLE                         R32 K181 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Scale"}]
      267 SETTABLEKS                       R32 R31 K95 ["TargetWidgetUri"]
      269 GETIMPORT                        R32 K143 [Vector2.new]
      271 LOADN                            R33 0
      272 LOADN                            R34 1
      273 CALL                             R32 2 1
      274 SETTABLEKS                       R32 R31 K160 ["TargetAnchorPoint"]
      276 GETIMPORT                        R32 K143 [Vector2.new]
      278 LOADN                            R33 0
      279 LOADN                            R34 0
      280 CALL                             R32 2 1
      281 SETTABLEKS                       R32 R31 K161 ["SubjectAnchorPoint"]
      283 GETIMPORT                        R32 K143 [Vector2.new]
      285 LOADN                            R33 0
      286 LOADN                            R34 20
      287 CALL                             R32 2 1
      288 SETTABLEKS                       R32 R31 K136 ["Offset"]
      290 SETTABLEKS                       R31 R30 K127 ["callout"]
      292 DUPTABLE                         R31 K144 [{["TargetWidgetUri"], ["ShowHighlight"] = True}]
      293 DUPTABLE                         R32 K181 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Scale"}]
      294 SETTABLEKS                       R32 R31 K95 ["TargetWidgetUri"]
      296 SETTABLEKS                       R31 R30 K92 ["spotlight"]
      298 DUPCLOSURE                       R31 K182 [PROTO_10]
      299 CAPTURE                          VAL R13
      300 SETTABLEKS                       R31 R30 K107 ["onSkip"]
      302 SETTABLEKS                       R2 R30 K91 ["widgets"]
      304 SETLIST                          R14 R15 16 [1]
      306 DUPTABLE                         R15 K185 [{["id"] = "color", ["kind"] = "Edit", ["topic"] = "properties", ["callout"], ["spotlight"], ["className"] = "Part", ["changes"], ["onSkip"], ["widgets"]}]
      307 DUPTABLE                         R16 K137 [{"TargetWidgetUri", "Offset"}]
      308 DUPTABLE                         R17 K187 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Color"}]
      309 SETTABLEKS                       R17 R16 K95 ["TargetWidgetUri"]
      311 GETIMPORT                        R17 K143 [Vector2.new]
      313 LOADN                            R18 5
      314 LOADN                            R19 20
      315 CALL                             R17 2 1
      316 SETTABLEKS                       R17 R16 K136 ["Offset"]
      318 SETTABLEKS                       R16 R15 K127 ["callout"]
      320 DUPTABLE                         R16 K144 [{["TargetWidgetUri"], ["ShowHighlight"] = True}]
      321 DUPTABLE                         R17 K187 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Color"}]
      322 SETTABLEKS                       R17 R16 K95 ["TargetWidgetUri"]
      324 SETTABLEKS                       R16 R15 K92 ["spotlight"]
      326 DUPTABLE                         R16 K189 [{["Color"] = True}]
      327 SETTABLEKS                       R16 R15 K184 ["changes"]
      329 DUPCLOSURE                       R16 K190 [PROTO_11]
      330 CAPTURE                          VAL R13
      331 SETTABLEKS                       R16 R15 K107 ["onSkip"]
      333 SETTABLEKS                       R2 R15 K91 ["widgets"]
      335 DUPTABLE                         R16 K192 [{["id"] = "anchor", ["kind"] = "Edit", ["topic"] = "properties", ["callout"], ["spotlight"], ["className"] = "Part", ["changes"], ["onSkip"], ["widgets"]}]
      336 DUPTABLE                         R17 K137 [{"TargetWidgetUri", "Offset"}]
      337 DUPTABLE                         R18 K194 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Anchor"}]
      338 SETTABLEKS                       R18 R17 K95 ["TargetWidgetUri"]
      340 GETIMPORT                        R18 K143 [Vector2.new]
      342 LOADN                            R19 0
      343 LOADN                            R20 20
      344 CALL                             R18 2 1
      345 SETTABLEKS                       R18 R17 K136 ["Offset"]
      347 SETTABLEKS                       R17 R16 K127 ["callout"]
      349 DUPTABLE                         R17 K144 [{["TargetWidgetUri"], ["ShowHighlight"] = True}]
      350 DUPTABLE                         R18 K194 [{["DataModel"] = "Standalone", ["PluginType"] = "Standalone", ["PluginId"] = "Ribbon", ["Category"] = "Widgets", ["ItemId"] = "Tabs/BuiltIn_HomeTab/Anchor"}]
      351 SETTABLEKS                       R18 R17 K95 ["TargetWidgetUri"]
      353 SETTABLEKS                       R17 R16 K92 ["spotlight"]
      355 DUPTABLE                         R17 K196 [{["Anchored"] = True}]
      356 SETTABLEKS                       R17 R16 K184 ["changes"]
      358 DUPCLOSURE                       R17 K197 [PROTO_12]
      359 CAPTURE                          VAL R13
      360 SETTABLEKS                       R17 R16 K107 ["onSkip"]
      362 SETTABLEKS                       R2 R16 K91 ["widgets"]
      364 DUPTABLE                         R17 K199 [{["id"] = "explorer", ["callout"], ["spotlight"], ["topic"] = "properties", ["showNext"] = True, ["widgets"]}]
      365 DUPTABLE                         R18 K200 [{"TargetWidgetUri", "SubjectAnchorPoint", "TargetAnchorPoint", "Offset"}]
      366 SETTABLEKS                       R9 R18 K95 ["TargetWidgetUri"]
      368 GETIMPORT                        R19 K143 [Vector2.new]
      370 LOADN                            R20 1
      371 LOADN                            R21 0
      372 CALL                             R19 2 1
      373 SETTABLEKS                       R19 R18 K161 ["SubjectAnchorPoint"]
      375 GETIMPORT                        R19 K143 [Vector2.new]
      377 LOADN                            R20 0
      378 LOADN                            R21 0
      379 CALL                             R19 2 1
      380 SETTABLEKS                       R19 R18 K160 ["TargetAnchorPoint"]
      382 GETIMPORT                        R19 K143 [Vector2.new]
      384 LOADN                            R20 -10
      385 LOADN                            R21 20
      386 CALL                             R19 2 1
      387 SETTABLEKS                       R19 R18 K136 ["Offset"]
      389 SETTABLEKS                       R18 R17 K127 ["callout"]
      391 DUPTABLE                         R18 K99 [{["TargetWidgetUri"], ["ShowBox"] = True, ["ShowHighlight"] = True, ["ShowShadows"] = True}]
      392 SETTABLEKS                       R9 R18 K95 ["TargetWidgetUri"]
      394 SETTABLEKS                       R18 R17 K92 ["spotlight"]
      396 SETTABLEKS                       R3 R17 K91 ["widgets"]
      398 DUPTABLE                         R18 K205 [{["id"] = "select", ["kind"] = "Select", ["path"] = "Ball", ["topic"] = "properties", ["callout"], ["onSkip"], ["widgets"]}]
      399 DUPTABLE                         R19 K200 [{"TargetWidgetUri", "SubjectAnchorPoint", "TargetAnchorPoint", "Offset"}]
      400 SETTABLEKS                       R9 R19 K95 ["TargetWidgetUri"]
      402 GETIMPORT                        R20 K143 [Vector2.new]
      404 LOADN                            R21 1
      405 LOADN                            R22 0
      406 CALL                             R20 2 1
      407 SETTABLEKS                       R20 R19 K161 ["SubjectAnchorPoint"]
      409 GETIMPORT                        R20 K143 [Vector2.new]
      411 LOADN                            R21 0
      412 LOADN                            R22 0
      413 CALL                             R20 2 1
      414 SETTABLEKS                       R20 R19 K160 ["TargetAnchorPoint"]
      416 GETIMPORT                        R20 K143 [Vector2.new]
      418 LOADN                            R21 -10
      419 LOADN                            R22 20
      420 CALL                             R20 2 1
      421 SETTABLEKS                       R20 R19 K136 ["Offset"]
      423 SETTABLEKS                       R19 R18 K127 ["callout"]
      425 DUPCLOSURE                       R19 K206 [PROTO_13]
      426 CAPTURE                          VAL R12
      427 CAPTURE                          VAL R6
      428 SETTABLEKS                       R19 R18 K107 ["onSkip"]
      430 SETTABLEKS                       R3 R18 K91 ["widgets"]
      432 DUPTABLE                         R19 K209 [{["id"] = "focus", ["topic"] = "properties", ["kind"] = "Focus", ["onSkip"], ["widgets"]}]
      433 DUPCLOSURE                       R20 K210 [PROTO_14]
      434 CAPTURE                          VAL R12
      435 CAPTURE                          VAL R6
      436 SETTABLEKS                       R20 R19 K107 ["onSkip"]
      438 SETTABLEKS                       R2 R19 K91 ["widgets"]
      440 DUPTABLE                         R20 K211 [{["id"] = "properties", ["topic"] = "properties", ["callout"], ["spotlight"], ["showNext"] = True, ["widgets"]}]
      441 DUPTABLE                         R21 K200 [{"TargetWidgetUri", "SubjectAnchorPoint", "TargetAnchorPoint", "Offset"}]
      442 SETTABLEKS                       R10 R21 K95 ["TargetWidgetUri"]
      444 GETIMPORT                        R22 K143 [Vector2.new]
      446 LOADN                            R23 1
      447 LOADN                            R24 1
      448 CALL                             R22 2 1
      449 SETTABLEKS                       R22 R21 K161 ["SubjectAnchorPoint"]
      451 GETIMPORT                        R22 K143 [Vector2.new]
      453 LOADN                            R23 0
      454 LOADN                            R24 1
      455 CALL                             R22 2 1
      456 SETTABLEKS                       R22 R21 K160 ["TargetAnchorPoint"]
      458 GETIMPORT                        R22 K143 [Vector2.new]
      460 LOADN                            R23 -10
      461 LOADN                            R24 0
      462 CALL                             R22 2 1
      463 SETTABLEKS                       R22 R21 K136 ["Offset"]
      465 SETTABLEKS                       R21 R20 K127 ["callout"]
      467 DUPTABLE                         R21 K99 [{["TargetWidgetUri"], ["ShowBox"] = True, ["ShowHighlight"] = True, ["ShowShadows"] = True}]
      468 SETTABLEKS                       R10 R21 K95 ["TargetWidgetUri"]
      470 SETTABLEKS                       R21 R20 K92 ["spotlight"]
      472 SETTABLEKS                       R4 R20 K91 ["widgets"]
      474 DUPTABLE                         R21 K214 [{["id"] = "speed", ["topic"] = "properties", ["kind"] = "Edit", ["callout"], ["className"] = "Model", ["changes"], ["onSkip"], ["widgets"]}]
      475 DUPTABLE                         R22 K200 [{"TargetWidgetUri", "SubjectAnchorPoint", "TargetAnchorPoint", "Offset"}]
      476 SETTABLEKS                       R10 R22 K95 ["TargetWidgetUri"]
      478 GETIMPORT                        R23 K143 [Vector2.new]
      480 LOADN                            R24 1
      481 LOADN                            R25 1
      482 CALL                             R23 2 1
      483 SETTABLEKS                       R23 R22 K161 ["SubjectAnchorPoint"]
      485 GETIMPORT                        R23 K143 [Vector2.new]
      487 LOADN                            R24 0
      488 LOADN                            R25 1
      489 CALL                             R23 2 1
      490 SETTABLEKS                       R23 R22 K160 ["TargetAnchorPoint"]
      492 GETIMPORT                        R23 K143 [Vector2.new]
      494 LOADN                            R24 -10
      495 LOADN                            R25 0
      496 CALL                             R23 2 1
      497 SETTABLEKS                       R23 R22 K136 ["Offset"]
      499 SETTABLEKS                       R22 R21 K127 ["callout"]
      501 DUPTABLE                         R22 K216 [{"Attributes"}]
      502 DUPTABLE                         R23 K218 [{["Speed"] = True}]
      503 SETTABLEKS                       R23 R22 K215 ["Attributes"]
      505 SETTABLEKS                       R22 R21 K184 ["changes"]
      507 DUPCLOSURE                       R22 K219 [PROTO_15]
      508 CAPTURE                          VAL R12
      509 SETTABLEKS                       R22 R21 K107 ["onSkip"]
      511 SETTABLEKS                       R4 R21 K91 ["widgets"]
      513 DUPTABLE                         R22 K222 [{["id"] = "playtest2", ["topic"] = "summary", ["kind"] = "StartPlaytest", ["widgets"]}]
      514 SETTABLEKS                       R4 R22 K91 ["widgets"]
      516 DUPTABLE                         R23 K224 [{["id"] = "stopPlaytest2", ["topic"] = "summary", ["kind"] = "StopPlaytest", ["widgets"]}]
      517 SETTABLEKS                       R4 R23 K91 ["widgets"]
      519 DUPTABLE                         R24 K226 [{["id"] = "complete", ["topic"] = "summary", ["widgets"]}]
      520 SETTABLEKS                       R4 R24 K91 ["widgets"]
      522 SETLIST                          R14 R15 10 [17]
      524 DUPTABLE                         R15 K232 [{["id"] = "StudioTour3", ["allowedPlaceIds"], ["onStart"], ["onComplete"], ["steps"]}]
      525 NEWTABLE                         R16 0 2
      527 LOADK                            R17 K233 [81362103443151]
      528 LOADK                            R18 K234 [88926143951080]
      529 SETLIST                          R16 R17 2 [1]
      531 SETTABLEKS                       R16 R15 K228 ["allowedPlaceIds"]
      533 DUPCLOSURE                       R16 K235 [PROTO_16]
      534 CAPTURE                          VAL R5
      535 SETTABLEKS                       R16 R15 K229 ["onStart"]
      537 DUPCLOSURE                       R16 K236 [PROTO_17]
      538 CAPTURE                          VAL R5
      539 SETTABLEKS                       R16 R15 K230 ["onComplete"]
      541 SETTABLEKS                       R14 R15 K231 ["steps"]
      543 RETURN                           R15 1
