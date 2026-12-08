PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["value"]
        5 JUMPIFEQ                         R2 R1 ; [+9]
        7 GETUPVAL                         R2 2
        8 LOADK                            R4 K1 ["AvatarTypeSelected"]
        9 DUPTABLE                         R5 K3 [{"avatarType"}]
       10 SETTABLEKS                       R0 R5 K2 ["avatarType"]
       12 NAMECALL                         R2 R2 K4 ["logCounter"]
       14 CALL                             R2 3 0
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K5 ["set"]
       18 MOVE                             R3 R1
       19 CALL                             R2 1 0
       20 GETUPVAL                         R2 3
       21 GETTABLEKS                       R2 R2 K6 ["close"]
       23 CALL                             R2 0 0
       24 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 NEWTABLE                         R4 4 0
        4 GETUPVAL                         R5 2
        5 GETTABLEKS                       R5 R5 K0 ["Tag"]
        7 LOADK                            R6 K1 ["AvatarTypeDropdownItem X-Column X-Middle X-Left X-PadS"]
        8 SETTABLE                         R6 R4 R5
        9 GETUPVAL                         R5 3
       10 CALL                             R5 0 1
       11 SETTABLEKS                       R5 R4 K2 ["LayoutOrder"]
       13 LOADN                            R5 0
       14 SETTABLEKS                       R5 R4 K3 ["BackgroundTransparency"]
       16 DUPTABLE                         R5 K5 [{"Selector"}]
       17 GETUPVAL                         R6 0
       18 GETUPVAL                         R7 4
       19 DUPTABLE                         R8 K16 [{["TextWrapped"] = True, ["TextXAlignment"], ["AutomaticSize"], ["Selected"], ["Key"], ["Text"], ["Description"], ["Disabled"], ["OnClick"]}]
       20 GETIMPORT                        R9 K19 [Enum.TextXAlignment.Left]
       22 SETTABLEKS                       R9 R8 K8 ["TextXAlignment"]
       24 GETIMPORT                        R9 K21 [Enum.AutomaticSize.XY]
       26 SETTABLEKS                       R9 R8 K9 ["AutomaticSize"]
       28 GETUPVAL                         R10 5
       29 GETTABLEKS                       R10 R10 K22 ["value"]
       31 JUMPIFEQ                         R10 R0 ; [+2]
       33 LOADB                            R9 0 +1
       34 LOADB                            R9 1
       35 SETTABLEKS                       R9 R8 K10 ["Selected"]
       37 GETTABLEKS                       R9 R0 K23 ["Name"]
       39 SETTABLEKS                       R9 R8 K11 ["Key"]
       41 GETUPVAL                         R9 6
       42 LOADK                            R11 K24 ["AvatarTypeSelector"]
       43 MOVE                             R12 R1
       44 NAMECALL                         R9 R9 K25 ["getText"]
       46 CALL                             R9 3 1
       47 SETTABLEKS                       R9 R8 K12 ["Text"]
       49 GETUPVAL                         R9 6
       50 LOADK                            R11 K24 ["AvatarTypeSelector"]
       51 MOVE                             R13 R1
       52 LOADK                            R14 K13 ["Description"]
       53 CONCAT                           R12 R13 R14
       54 NAMECALL                         R9 R9 K25 ["getText"]
       56 CALL                             R9 3 1
       57 SETTABLEKS                       R9 R8 K13 ["Description"]
       59 GETUPVAL                         R9 7
       60 JUMPIFNOT                        R9 ; [+6]
       61 GETIMPORT                        R10 K28 [Enum.GameAvatarType.R15]
       63 JUMPIFNOTEQ                      R0 R10 ; [+2]
       65 LOADB                            R9 0 +1
       66 LOADB                            R9 1
       67 SETTABLEKS                       R9 R8 K14 ["Disabled"]
       69 NEWCLOSURE                       R9 P0
       70 CAPTURE                          UPVAL U8
       71 CAPTURE                          UPVAL U5
       72 CAPTURE                          UPVAL U9
       73 CAPTURE                          UPVAL U10
       74 SETTABLEKS                       R9 R8 K15 ["OnClick"]
       76 CALL                             R6 2 1
       77 SETTABLEKS                       R6 R5 K4 ["Selector"]
       79 CALL                             R2 3 -1
       80 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K0 ["use"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 CALL                             R3 0 1
       10 GETUPVAL                         R4 3
       11 GETTABLEKS                       R4 R4 K1 ["useContext"]
       13 GETUPVAL                         R5 4
       14 CALL                             R4 1 1
       15 GETTABLEKS                       R7 R4 K2 ["settings"]
       17 JUMPIFNOTEQKNIL                  R7 ; [+2]
       19 LOADB                            R6 0 +1
       20 LOADB                            R6 1
       21 FASTCALL2K                       ASSERT R6 K3 ; [+4]
       23 LOADK                            R7 K3 ["Settings must not be nil in AvatarSettingsContext"]
       24 GETIMPORT                        R5 K5 [assert]
       26 CALL                             R5 2 0
       27 GETTABLEKS                       R5 R4 K2 ["settings"]
       29 GETTABLEKS                       R5 R5 K6 ["navigationBarSettings"]
       31 GETTABLEKS                       R5 R5 K7 ["avatarType"]
       33 GETUPVAL                         R6 5
       34 GETTABLEKS                       R6 R6 K8 ["requiresR15"]
       36 CALL                             R6 0 1
       37 JUMPIFNOT                        R6 ; [+8]
       38 GETUPVAL                         R6 5
       39 GETTABLEKS                       R6 R6 K9 ["isEnabled"]
       41 GETTABLEKS                       R7 R4 K2 ["settings"]
       43 GETTABLEKS                       R7 R7 K10 ["movementSettings"]
       45 CALL                             R6 1 1
       46 NEWCLOSURE                       R7 P0
       47 CAPTURE                          UPVAL U6
       48 CAPTURE                          UPVAL U7
       49 CAPTURE                          UPVAL U3
       50 CAPTURE                          VAL R3
       51 CAPTURE                          UPVAL U8
       52 CAPTURE                          VAL R5
       53 CAPTURE                          VAL R1
       54 CAPTURE                          VAL R6
       55 CAPTURE                          UPVAL U9
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R0
       58 GETUPVAL                         R8 6
       59 GETUPVAL                         R9 10
       60 DUPTABLE                         R10 K12 [{"OnFocusLost"}]
       61 GETTABLEKS                       R11 R0 K13 ["close"]
       63 SETTABLEKS                       R11 R10 K11 ["OnFocusLost"]
       65 GETUPVAL                         R11 6
       66 GETUPVAL                         R12 7
       67 NEWTABLE                         R13 8 0
       69 GETUPVAL                         R14 3
       70 GETTABLEKS                       R14 R14 K14 ["Tag"]
       72 LOADK                            R15 K15 ["RadioButtonContainer X-Column AvatarTypeDropdownList"]
       73 SETTABLE                         R15 R13 R14
       74 GETIMPORT                        R14 K18 [Vector2.new]
       76 LOADN                            R15 1
       77 LOADN                            R16 0
       78 CALL                             R14 2 1
       79 SETTABLEKS                       R14 R13 K19 ["AnchorPoint"]
       81 GETIMPORT                        R14 K22 [UDim2.fromOffset]
       83 LOADN                            R15 200
       84 LOADN                            R16 0
       85 CALL                             R14 2 1
       86 SETTABLEKS                       R14 R13 K23 ["Size"]
       88 GETIMPORT                        R14 K27 [Enum.AutomaticSize.Y]
       90 SETTABLEKS                       R14 R13 K25 ["AutomaticSize"]
       92 GETIMPORT                        R14 K28 [UDim2.new]
       94 LOADN                            R15 1
       95 LOADN                            R16 -48
       96 LOADN                            R17 0
       97 LOADN                            R18 36
       98 CALL                             R14 4 1
       99 SETTABLEKS                       R14 R13 K29 ["Position"]
      101 DUPTABLE                         R14 K34 [{"R15Only", "R6Only", "R15AndR6", "LockedNote"}]
      102 MOVE                             R15 R7
      103 GETIMPORT                        R16 K37 [Enum.GameAvatarType.R15]
      105 LOADK                            R17 K30 ["R15Only"]
      106 CALL                             R15 2 1
      107 SETTABLEKS                       R15 R14 K30 ["R15Only"]
      109 MOVE                             R15 R7
      110 GETIMPORT                        R16 K39 [Enum.GameAvatarType.R6]
      112 LOADK                            R17 K31 ["R6Only"]
      113 CALL                             R15 2 1
      114 SETTABLEKS                       R15 R14 K31 ["R6Only"]
      116 MOVE                             R15 R7
      117 GETIMPORT                        R16 K41 [Enum.GameAvatarType.PlayerChoice]
      119 LOADK                            R17 K32 ["R15AndR6"]
      120 CALL                             R15 2 1
      121 SETTABLEKS                       R15 R14 K32 ["R15AndR6"]
      123 MOVE                             R15 R6
      124 JUMPIFNOT                        R15 ; [+15]
      125 GETUPVAL                         R15 6
      126 GETUPVAL                         R16 11
      127 DUPTABLE                         R17 K44 [{"layoutOrder", "reason"}]
      128 MOVE                             R18 R3
      129 CALL                             R18 0 1
      130 SETTABLEKS                       R18 R17 K42 ["layoutOrder"]
      132 LOADK                            R20 K45 ["MovementSettings"]
      133 LOADK                            R21 K46 ["LockedByHighFidelityMotion"]
      134 NAMECALL                         R18 R1 K47 ["getText"]
      136 CALL                             R18 3 1
      137 SETTABLEKS                       R18 R17 K43 ["reason"]
      139 CALL                             R15 2 1
      140 SETTABLEKS                       R15 R14 K33 ["LockedNote"]
      142 CALL                             R11 3 -1
      143 CALL                             R8 -1 -1
      144 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["Contexts"]
       15 GETTABLEKS                       R2 R2 K9 ["AvatarSettingsContext"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K10 ["Packages"]
       22 GETTABLEKS                       R3 R3 K11 ["Framework"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K7 ["Components"]
       31 GETTABLEKS                       R4 R4 K12 ["LockedNote"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K10 ["Packages"]
       38 GETTABLEKS                       R5 R5 K13 ["React"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K10 ["Packages"]
       45 GETTABLEKS                       R6 R6 K14 ["ReactUtils"]
       47 CALL                             R5 1 1
       48 GETTABLEKS                       R6 R5 K15 ["createNextOrder"]
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R0 K6 ["Src"]
       54 GETTABLEKS                       R8 R8 K16 ["Util"]
       56 GETTABLEKS                       R8 R8 K17 ["motionSystemUtil"]
       58 CALL                             R7 1 1
       59 GETTABLEKS                       R8 R2 K18 ["ContextServices"]
       61 GETTABLEKS                       R9 R8 K19 ["Localization"]
       63 GETIMPORT                        R10 K5 [require]
       65 GETTABLEKS                       R11 R0 K6 ["Src"]
       67 GETTABLEKS                       R11 R11 K16 ["Util"]
       69 GETTABLEKS                       R11 R11 K20 ["Telemetry"]
       71 GETTABLEKS                       R11 R11 K21 ["TelemetryContext"]
       73 CALL                             R10 1 1
       74 GETTABLEKS                       R11 R2 K22 ["UI"]
       76 GETTABLEKS                       R12 R11 K23 ["Pane"]
       78 GETTABLEKS                       R13 R11 K24 ["RadioButton"]
       80 GETTABLEKS                       R14 R11 K25 ["CaptureFocus"]
       82 GETTABLEKS                       R15 R4 K26 ["createElement"]
       84 NEWTABLE                         R16 4 0
       86 GETIMPORT                        R17 K30 [Enum.GameAvatarType.R15]
       88 GETTABLEKS                       R17 R17 K31 ["Name"]
       90 GETIMPORT                        R18 K30 [Enum.GameAvatarType.R15]
       92 SETTABLE                         R18 R16 R17
       93 GETIMPORT                        R17 K33 [Enum.GameAvatarType.R6]
       95 GETTABLEKS                       R17 R17 K31 ["Name"]
       97 GETIMPORT                        R18 K33 [Enum.GameAvatarType.R6]
       99 SETTABLE                         R18 R16 R17
      100 GETIMPORT                        R17 K35 [Enum.GameAvatarType.PlayerChoice]
      102 GETTABLEKS                       R17 R17 K31 ["Name"]
      104 GETIMPORT                        R18 K35 [Enum.GameAvatarType.PlayerChoice]
      106 SETTABLE                         R18 R16 R17
      107 DUPCLOSURE                       R17 K36 [PROTO_2]
      108 CAPTURE                          VAL R9
      109 CAPTURE                          VAL R10
      110 CAPTURE                          VAL R6
      111 CAPTURE                          VAL R4
      112 CAPTURE                          VAL R1
      113 CAPTURE                          VAL R7
      114 CAPTURE                          VAL R15
      115 CAPTURE                          VAL R12
      116 CAPTURE                          VAL R13
      117 CAPTURE                          VAL R16
      118 CAPTURE                          VAL R14
      119 CAPTURE                          VAL R3
      120 RETURN                           R17 1
