PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["frameRef"]
        3 GETTABLEKS                       R0 R0 K1 ["current"]
        5 JUMPIFNOT                        R0 ; [+22]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["state"]
        9 GETTABLEKS                       R1 R1 K3 ["frameWidth"]
       11 GETTABLEKS                       R2 R0 K4 ["AbsoluteSize"]
       13 GETTABLEKS                       R2 R2 K5 ["X"]
       15 JUMPIFEQ                         R1 R2 ; [+12]
       17 GETUPVAL                         R1 0
       18 DUPTABLE                         R3 K6 [{"frameWidth"}]
       19 GETTABLEKS                       R4 R0 K4 ["AbsoluteSize"]
       21 GETTABLEKS                       R4 R4 K5 ["X"]
       23 SETTABLEKS                       R4 R3 K3 ["frameWidth"]
       25 NAMECALL                         R1 R1 K7 ["setState"]
       27 CALL                             R1 2 0
       28 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["assetId"]
        5 NOT                              R1 R2
        6 JUMPIFNOT                        R1 ; [+10]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K2 ["fileAccessGrants"]
       12 LENGTH                           R2 R3
       13 JUMPIFEQKN                       R2 K3 [1] ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K0 ["props"]
       20 GETTABLEKS                       R2 R2 K4 ["Navigation"]
       22 NAMECALL                         R2 R2 K5 ["get"]
       24 CALL                             R2 1 1
       25 GETTABLEKS                       R2 R2 K6 ["navigation"]
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K0 ["props"]
       30 GETTABLEKS                       R3 R3 K7 ["removeFileAccessGrant"]
       32 GETUPVAL                         R4 0
       33 GETTABLEKS                       R4 R4 K0 ["props"]
       35 GETTABLEKS                       R4 R4 K8 ["PluginManagementApi"]
       37 GETTABLEKS                       R5 R0 K9 ["PluginId"]
       39 GETTABLEKS                       R6 R0 K10 ["Path"]
       41 CALL                             R3 3 1
       42 JUMPIFNOT                        R3 ; [+4]
       43 JUMPIFNOT                        R1 ; [+3]
       44 GETTABLEKS                       R4 R2 K11 ["goBack"]
       46 CALL                             R4 0 0
       47 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createRef"]
        3 CALL                             R1 0 1
        4 SETTABLEKS                       R1 R0 K1 ["frameRef"]
        6 DUPTABLE                         R1 K4 [{["frameWidth"] = 0}]
        7 SETTABLEKS                       R1 R0 K5 ["state"]
        9 NEWCLOSURE                       R1 P0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K6 ["resizeFrame"]
       13 NEWCLOSURE                       R1 P1
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R1 R0 K7 ["removeGrant"]
       17 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["resizeFrame"]
        2 CALL                             R1 0 0
        3 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R7 R0 K3 ["state"]
        2 GETTABLEKS                       R7 R7 K4 ["frameWidth"]
        4 SUBK                             R6 R7 K2 [24]
        5 SUBK                             R5 R6 K1 [90]
        6 SUBK                             R4 R5 K0 [16]
        7 GETUPVAL                         R5 0
        8 GETTABLEKS                       R5 R5 K5 ["SCROLLBAR_WIDTH_ADJUSTMENT"]
       10 SUB                              R3 R4 R5
       11 LOADN                            R4 0
       12 JUMPIFNOTLE                      R3 R4 ; [+4]
       14 MOVE                             R4 R1
       15 LOADB                            R5 0
       16 RETURN                           R4 2
       17 GETUPVAL                         R4 1
       18 MOVE                             R5 R1
       19 LOADN                            R6 16
       20 GETTABLEKS                       R7 R2 K6 ["Font"]
       22 MOVE                             R8 R3
       23 CALL                             R4 4 1
       24 MOVE                             R5 R4
       25 JUMPIFNOTEQ                      R4 R1 ; [+2]
       27 LOADB                            R6 0 +1
       28 LOADB                            R6 1
       29 RETURN                           R5 2

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["removeGrant"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R7 R4 K0 ["RealPath"]
        2 MOVE                             R8 R1
        3 NAMECALL                         R5 R0 K1 ["getTruncatedPath"]
        5 CALL                             R5 3 2
        6 GETUPVAL                         R8 0
        7 GETTABLEKS                       R9 R4 K2 ["AccessMode"]
        9 GETTABLE                         R7 R8 R9
       10 JUMPIFNOT                        R7 ; [+6]
       11 LOADK                            R10 K3 ["Details"]
       12 MOVE                             R11 R7
       13 NAMECALL                         R8 R2 K4 ["getText"]
       15 CALL                             R8 3 1
       16 JUMP                             ; [+4]
       17 GETTABLEKS                       R8 R4 K2 ["AccessMode"]
       19 GETTABLEKS                       R8 R8 K5 ["Name"]
       21 GETUPVAL                         R9 1
       22 GETTABLEKS                       R9 R9 K6 ["createElement"]
       24 LOADK                            R10 K7 ["Frame"]
       25 DUPTABLE                         R11 K12 [{["BackgroundTransparency"] = 1, ["LayoutOrder"], ["Size"]}]
       26 SETTABLEKS                       R3 R11 K10 ["LayoutOrder"]
       28 GETIMPORT                        R12 K15 [UDim2.new]
       30 LOADN                            R13 1
       31 LOADN                            R14 0
       32 LOADN                            R15 0
       33 LOADN                            R16 30
       34 CALL                             R12 4 1
       35 SETTABLEKS                       R12 R11 K11 ["Size"]
       37 DUPTABLE                         R12 K18 [{"Path", "AccessMode", "RemoveButton"}]
       38 GETUPVAL                         R13 1
       39 GETTABLEKS                       R13 R13 K6 ["createElement"]
       41 LOADK                            R14 K19 ["TextLabel"]
       42 DUPTABLE                         R15 K27 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"], ["TextColor3"], ["TextSize"] = 16, ["TextXAlignment"]}]
       43 GETTABLEKS                       R16 R1 K20 ["Font"]
       45 SETTABLEKS                       R16 R15 K20 ["Font"]
       47 GETIMPORT                        R16 K15 [UDim2.new]
       49 LOADN                            R17 0
       50 LOADN                            R18 32
       51 LOADN                            R19 0
       52 LOADN                            R20 0
       53 CALL                             R16 4 1
       54 SETTABLEKS                       R16 R15 K21 ["Position"]
       56 GETIMPORT                        R16 K15 [UDim2.new]
       58 LOADN                            R17 1
       59 LOADN                            R18 -130
       60 LOADN                            R19 1
       61 LOADN                            R20 0
       62 CALL                             R16 4 1
       63 SETTABLEKS                       R16 R15 K11 ["Size"]
       65 SETTABLEKS                       R5 R15 K22 ["Text"]
       67 GETTABLEKS                       R16 R1 K28 ["TextColor"]
       69 SETTABLEKS                       R16 R15 K23 ["TextColor3"]
       71 GETIMPORT                        R16 K31 [Enum.TextXAlignment.Left]
       73 SETTABLEKS                       R16 R15 K26 ["TextXAlignment"]
       75 DUPTABLE                         R16 K33 [{"FullPathTooltip"}]
       76 MOVE                             R17 R6
       77 JUMPIFNOT                        R17 ; [+14]
       78 GETUPVAL                         R17 1
       79 GETTABLEKS                       R17 R17 K6 ["createElement"]
       81 GETUPVAL                         R18 2
       82 DUPTABLE                         R19 K34 [{"Text", "TextXAlignment"}]
       83 GETTABLEKS                       R20 R4 K0 ["RealPath"]
       85 SETTABLEKS                       R20 R19 K22 ["Text"]
       87 GETIMPORT                        R20 K31 [Enum.TextXAlignment.Left]
       89 SETTABLEKS                       R20 R19 K26 ["TextXAlignment"]
       91 CALL                             R17 2 1
       92 SETTABLEKS                       R17 R16 K32 ["FullPathTooltip"]
       94 CALL                             R13 3 1
       95 SETTABLEKS                       R13 R12 K16 ["Path"]
       97 GETUPVAL                         R13 1
       98 GETTABLEKS                       R13 R13 K6 ["createElement"]
      100 LOADK                            R14 K19 ["TextLabel"]
      101 DUPTABLE                         R15 K27 [{["BackgroundTransparency"] = 1, ["Font"], ["Position"], ["Size"], ["Text"], ["TextColor3"], ["TextSize"] = 16, ["TextXAlignment"]}]
      102 GETTABLEKS                       R16 R1 K20 ["Font"]
      104 SETTABLEKS                       R16 R15 K20 ["Font"]
      106 GETIMPORT                        R16 K15 [UDim2.new]
      108 LOADN                            R17 1
      109 LOADN                            R18 -90
      110 LOADN                            R19 0
      111 LOADN                            R20 0
      112 CALL                             R16 4 1
      113 SETTABLEKS                       R16 R15 K21 ["Position"]
      115 GETIMPORT                        R16 K15 [UDim2.new]
      117 LOADN                            R17 0
      118 LOADN                            R18 90
      119 LOADN                            R19 1
      120 LOADN                            R20 0
      121 CALL                             R16 4 1
      122 SETTABLEKS                       R16 R15 K11 ["Size"]
      124 SETTABLEKS                       R8 R15 K22 ["Text"]
      126 GETTABLEKS                       R16 R1 K28 ["TextColor"]
      128 SETTABLEKS                       R16 R15 K23 ["TextColor3"]
      130 GETIMPORT                        R16 K31 [Enum.TextXAlignment.Left]
      132 SETTABLEKS                       R16 R15 K26 ["TextXAlignment"]
      134 CALL                             R13 2 1
      135 SETTABLEKS                       R13 R12 K2 ["AccessMode"]
      137 GETUPVAL                         R13 1
      138 GETTABLEKS                       R13 R13 K6 ["createElement"]
      140 GETUPVAL                         R14 3
      141 DUPTABLE                         R15 K39 [{["AnchorPoint"], ["OnClick"], ["Position"], ["Size"], ["Style"] = "Round"}]
      142 GETIMPORT                        R16 K41 [Vector2.new]
      144 LOADN                            R17 0
      145 LOADK                            R18 K42 [0.5]
      146 CALL                             R16 2 1
      147 SETTABLEKS                       R16 R15 K35 ["AnchorPoint"]
      149 NEWCLOSURE                       R16 P0
      150 CAPTURE                          VAL R0
      151 CAPTURE                          VAL R4
      152 SETTABLEKS                       R16 R15 K36 ["OnClick"]
      154 GETIMPORT                        R16 K15 [UDim2.new]
      156 LOADN                            R17 0
      157 LOADN                            R18 0
      158 LOADK                            R19 K42 [0.5]
      159 LOADN                            R20 0
      160 CALL                             R16 4 1
      161 SETTABLEKS                       R16 R15 K21 ["Position"]
      163 GETIMPORT                        R16 K15 [UDim2.new]
      165 LOADN                            R17 0
      166 LOADN                            R18 24
      167 LOADN                            R19 0
      168 LOADN                            R20 24
      169 CALL                             R16 4 1
      170 SETTABLEKS                       R16 R15 K11 ["Size"]
      172 DUPTABLE                         R16 K44 [{"Icon"}]
      173 GETUPVAL                         R17 1
      174 GETTABLEKS                       R17 R17 K6 ["createElement"]
      176 LOADK                            R18 K45 ["ImageLabel"]
      177 DUPTABLE                         R19 K49 [{["AnchorPoint"], ["BackgroundTransparency"] = 1, ["Image"] = "rbxasset://textures/StudioSharedUI/preview_clear.png", ["ImageColor3"], ["Position"], ["Size"]}]
      178 GETIMPORT                        R20 K41 [Vector2.new]
      180 LOADK                            R21 K42 [0.5]
      181 LOADK                            R22 K42 [0.5]
      182 CALL                             R20 2 1
      183 SETTABLEKS                       R20 R19 K35 ["AnchorPoint"]
      185 GETTABLEKS                       R20 R1 K28 ["TextColor"]
      187 SETTABLEKS                       R20 R19 K48 ["ImageColor3"]
      189 GETIMPORT                        R20 K51 [UDim2.fromScale]
      191 LOADK                            R21 K42 [0.5]
      192 LOADK                            R22 K42 [0.5]
      193 CALL                             R20 2 1
      194 SETTABLEKS                       R20 R19 K21 ["Position"]
      196 GETIMPORT                        R20 K53 [UDim2.fromOffset]
      198 LOADN                            R21 16
      199 LOADN                            R22 16
      200 CALL                             R20 2 1
      201 SETTABLEKS                       R20 R19 K11 ["Size"]
      203 CALL                             R17 2 1
      204 SETTABLEKS                       R17 R16 K43 ["Icon"]
      206 CALL                             R13 3 1
      207 SETTABLEKS                       R13 R12 K17 ["RemoveButton"]
      209 CALL                             R9 3 -1
      210 RETURN                           R9 -1

PROTO_7:
        0 GETIMPORT                        R3 K2 [string.lower]
        2 GETTABLEKS                       R4 R0 K3 ["RealPath"]
        4 CALL                             R3 1 1
        5 GETIMPORT                        R4 K2 [string.lower]
        7 GETTABLEKS                       R5 R1 K3 ["RealPath"]
        9 CALL                             R4 1 1
       10 JUMPIFLT                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_8:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETTABLEKS                       R2 R0 K3 ["props"]
        4 GETTABLEKS                       R2 R2 K4 ["fileAccessGrants"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R2 R0 K3 ["props"]
        9 GETTABLEKS                       R2 R2 K5 ["Localization"]
       11 GETTABLEKS                       R3 R0 K3 ["props"]
       13 GETTABLEKS                       R3 R3 K6 ["Stylizer"]
       15 GETIMPORT                        R4 K8 [table.sort]
       17 MOVE                             R5 R1
       18 DUPCLOSURE                       R6 K9 [PROTO_7]
       19 CALL                             R4 2 0
       20 NEWTABLE                         R4 0 0
       22 MOVE                             R5 R1
       23 LOADNIL                          R6
       24 LOADNIL                          R7
       25 FORGPREP                         R5
       26 MOVE                             R11 R4
       27 MOVE                             R14 R3
       28 MOVE                             R15 R2
       29 MOVE                             R16 R8
       30 MOVE                             R17 R9
       31 NAMECALL                         R12 R0 K10 ["renderGrant"]
       33 CALL                             R12 5 -1
       34 FASTCALL                         TABLE_INSERT ; [+2]
       35 GETIMPORT                        R10 K12 [table.insert]
       37 CALL                             R10 -1 0
       38 FORGLOOP                         R5 2 ; [-13]
       40 GETUPVAL                         R5 0
       41 GETTABLEKS                       R5 R5 K13 ["createElement"]
       43 GETUPVAL                         R6 1
       44 NEWTABLE                         R7 8 0
       46 LOADN                            R8 1
       47 SETTABLEKS                       R8 R7 K14 ["BackgroundTransparency"]
       49 GETIMPORT                        R8 K17 [UDim.new]
       51 LOADN                            R9 0
       52 LOADN                            R10 20
       53 CALL                             R8 2 1
       54 SETTABLEKS                       R8 R7 K18 ["contentPadding"]
       56 GETTABLEKS                       R8 R0 K3 ["props"]
       58 GETTABLEKS                       R8 R8 K19 ["LayoutOrder"]
       60 SETTABLEKS                       R8 R7 K19 ["LayoutOrder"]
       62 GETIMPORT                        R8 K17 [UDim.new]
       64 LOADN                            R9 1
       65 LOADN                            R10 0
       66 CALL                             R8 2 1
       67 SETTABLEKS                       R8 R7 K20 ["width"]
       69 GETUPVAL                         R8 0
       70 GETTABLEKS                       R8 R8 K21 ["Ref"]
       72 GETTABLEKS                       R9 R0 K22 ["frameRef"]
       74 SETTABLE                         R9 R7 R8
       75 GETUPVAL                         R8 0
       76 GETTABLEKS                       R8 R8 K23 ["Change"]
       78 GETTABLEKS                       R8 R8 K24 ["AbsoluteSize"]
       80 GETTABLEKS                       R9 R0 K25 ["resizeFrame"]
       82 SETTABLE                         R9 R7 R8
       83 DUPTABLE                         R8 K28 [{"Grants", "InfoText"}]
       84 GETUPVAL                         R9 0
       85 GETTABLEKS                       R9 R9 K13 ["createElement"]
       87 GETUPVAL                         R10 1
       88 DUPTABLE                         R11 K31 [{["BackgroundTransparency"] = 1, ["contentPadding"], ["LayoutOrder"] = 0, ["width"]}]
       89 GETIMPORT                        R12 K17 [UDim.new]
       91 LOADN                            R13 0
       92 LOADN                            R14 8
       93 CALL                             R12 2 1
       94 SETTABLEKS                       R12 R11 K18 ["contentPadding"]
       96 GETIMPORT                        R12 K17 [UDim.new]
       98 LOADN                            R13 1
       99 LOADN                            R14 0
      100 CALL                             R12 2 1
      101 SETTABLEKS                       R12 R11 K20 ["width"]
      103 MOVE                             R12 R4
      104 CALL                             R9 3 1
      105 SETTABLEKS                       R9 R8 K26 ["Grants"]
      107 GETUPVAL                         R9 0
      108 GETTABLEKS                       R9 R9 K13 ["createElement"]
      110 GETUPVAL                         R10 2
      111 DUPTABLE                         R11 K38 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"] = 1, ["Text"], ["TextColor3"], ["TextSize"] = 16, ["TextXAlignment"]}]
      112 GETTABLEKS                       R12 R3 K32 ["Font"]
      114 SETTABLEKS                       R12 R11 K32 ["Font"]
      116 LOADK                            R14 K39 ["Details"]
      117 LOADK                            R15 K40 ["FileAccessInfo"]
      118 NAMECALL                         R12 R2 K41 ["getText"]
      120 CALL                             R12 3 1
      121 SETTABLEKS                       R12 R11 K33 ["Text"]
      123 GETTABLEKS                       R12 R3 K42 ["InfoTextColor"]
      125 SETTABLEKS                       R12 R11 K34 ["TextColor3"]
      127 GETIMPORT                        R12 K45 [Enum.TextXAlignment.Left]
      129 SETTABLEKS                       R12 R11 K37 ["TextXAlignment"]
      131 CALL                             R9 2 1
      132 SETTABLEKS                       R9 R8 K27 ["InfoText"]
      134 CALL                             R5 3 -1
      135 RETURN                           R5 -1

PROTO_9:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 -1
        7 RETURN                           R3 -1

PROTO_10:
        0 DUPTABLE                         R1 K1 [{"removeFileAccessGrant"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["removeFileAccessGrant"]
        6 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Roact"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["RoactRodux"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K5 ["Packages"]
       29 GETTABLEKS                       R4 R4 K8 ["FitFrame"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETTABLEKS                       R5 R0 K5 ["Packages"]
       36 GETTABLEKS                       R5 R5 K9 ["Framework"]
       38 CALL                             R4 1 1
       39 GETTABLEKS                       R4 R4 K10 ["ContextServices"]
       41 GETIMPORT                        R5 K4 [require]
       43 GETTABLEKS                       R6 R0 K5 ["Packages"]
       45 GETTABLEKS                       R6 R6 K9 ["Framework"]
       47 CALL                             R5 1 1
       48 GETTABLEKS                       R5 R5 K11 ["UI"]
       50 GETTABLEKS                       R6 R4 K12 ["withContext"]
       52 GETIMPORT                        R7 K4 [require]
       54 GETTABLEKS                       R8 R0 K13 ["Src"]
       56 GETTABLEKS                       R8 R8 K14 ["Components"]
       58 GETTABLEKS                       R8 R8 K15 ["FluidFitTextLabel"]
       60 CALL                             R7 1 1
       61 GETIMPORT                        R8 K4 [require]
       63 GETTABLEKS                       R9 R0 K13 ["Src"]
       65 GETTABLEKS                       R9 R9 K10 ["ContextServices"]
       67 GETTABLEKS                       R9 R9 K16 ["Navigation"]
       69 CALL                             R8 1 1
       70 GETIMPORT                        R9 K4 [require]
       72 GETTABLEKS                       R10 R0 K13 ["Src"]
       74 GETTABLEKS                       R10 R10 K17 ["Thunks"]
       76 GETTABLEKS                       R10 R10 K18 ["RemoveFileAccessGrant"]
       78 CALL                             R9 1 1
       79 GETIMPORT                        R10 K4 [require]
       81 GETTABLEKS                       R11 R0 K13 ["Src"]
       83 GETTABLEKS                       R11 R11 K19 ["Util"]
       85 GETTABLEKS                       R11 R11 K20 ["Constants"]
       87 CALL                             R10 1 1
       88 GETIMPORT                        R11 K4 [require]
       90 GETTABLEKS                       R12 R0 K13 ["Src"]
       92 GETTABLEKS                       R12 R12 K19 ["Util"]
       94 GETTABLEKS                       R12 R12 K21 ["PluginManagementApi"]
       96 CALL                             R11 1 1
       97 GETIMPORT                        R12 K4 [require]
       99 GETTABLEKS                       R13 R0 K13 ["Src"]
      101 GETTABLEKS                       R13 R13 K19 ["Util"]
      103 GETTABLEKS                       R13 R13 K22 ["truncateMiddleText"]
      105 CALL                             R12 1 1
      106 GETTABLEKS                       R13 R5 K23 ["Button"]
      108 GETTABLEKS                       R14 R3 K24 ["FitFrameVertical"]
      110 GETTABLEKS                       R15 R5 K25 ["Tooltip"]
      112 GETTABLEKS                       R16 R1 K26 ["Component"]
      114 LOADK                            R18 K27 ["FileAccessHolder"]
      115 NAMECALL                         R16 R16 K28 ["extend"]
      117 CALL                             R16 2 1
      118 NEWTABLE                         R17 2 0
      120 GETIMPORT                        R18 K32 [Enum.VirtualFileAccessMode.Read]
      122 LOADK                            R19 K33 ["AccessModeRead"]
      123 SETTABLE                         R19 R17 R18
      124 GETIMPORT                        R18 K35 [Enum.VirtualFileAccessMode.ReadWrite]
      126 LOADK                            R19 K36 ["AccessModeReadWrite"]
      127 SETTABLE                         R19 R17 R18
      128 DUPTABLE                         R18 K38 [{"fileAccessGrants"}]
      129 NEWTABLE                         R19 0 0
      131 SETTABLEKS                       R19 R18 K37 ["fileAccessGrants"]
      133 SETTABLEKS                       R18 R16 K39 ["defaultProps"]
      135 DUPCLOSURE                       R18 K40 [PROTO_2]
      136 CAPTURE                          VAL R1
      137 SETTABLEKS                       R18 R16 K41 ["init"]
      139 DUPCLOSURE                       R18 K42 [PROTO_3]
      140 SETTABLEKS                       R18 R16 K43 ["didMount"]
      142 DUPCLOSURE                       R18 K44 [PROTO_4]
      143 CAPTURE                          VAL R10
      144 CAPTURE                          VAL R12
      145 SETTABLEKS                       R18 R16 K45 ["getTruncatedPath"]
      147 DUPCLOSURE                       R18 K46 [PROTO_6]
      148 CAPTURE                          VAL R17
      149 CAPTURE                          VAL R1
      150 CAPTURE                          VAL R15
      151 CAPTURE                          VAL R13
      152 SETTABLEKS                       R18 R16 K47 ["renderGrant"]
      154 DUPCLOSURE                       R18 K48 [PROTO_8]
      155 CAPTURE                          VAL R1
      156 CAPTURE                          VAL R14
      157 CAPTURE                          VAL R7
      158 SETTABLEKS                       R18 R16 K49 ["render"]
      160 MOVE                             R18 R6
      161 DUPTABLE                         R19 K52 [{"Localization", "Navigation", "PluginManagementApi", "Stylizer"}]
      162 GETTABLEKS                       R20 R4 K50 ["Localization"]
      164 SETTABLEKS                       R20 R19 K50 ["Localization"]
      166 SETTABLEKS                       R8 R19 K16 ["Navigation"]
      168 SETTABLEKS                       R11 R19 K21 ["PluginManagementApi"]
      170 GETTABLEKS                       R20 R4 K51 ["Stylizer"]
      172 SETTABLEKS                       R20 R19 K51 ["Stylizer"]
      174 CALL                             R18 1 1
      175 MOVE                             R19 R16
      176 CALL                             R18 1 1
      177 MOVE                             R16 R18
      178 DUPCLOSURE                       R18 K53 [PROTO_10]
      179 CAPTURE                          VAL R9
      180 GETTABLEKS                       R19 R2 K54 ["connect"]
      182 LOADNIL                          R20
      183 MOVE                             R21 R18
      184 CALL                             R19 2 1
      185 MOVE                             R20 R16
      186 CALL                             R19 1 -1
      187 RETURN                           R19 -1
