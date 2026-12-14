PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["OnChanged"]
        3 JUMPIFNOT                        R2 ; [+9]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["OnChanged"]
        7 DUPTABLE                         R3 K3 [{"isLatest", "contentId"}]
        8 SETTABLEKS                       R0 R3 K1 ["isLatest"]
       10 SETTABLEKS                       R1 R3 K2 ["contentId"]
       12 CALL                             R2 1 0
       13 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["Hooks"]
        9 GETTABLEKS                       R2 R2 K2 ["useDefaultTags"]
       11 GETTABLEKS                       R3 R0 K3 ["tags"]
       13 GETUPVAL                         R5 1
       14 CALL                             R5 0 1
       15 JUMPIFNOT                        R5 ; [+2]
       16 LOADK                            R4 K4 ["row auto-y gap-small size-full-700 align-y-top"]
       17 JUMP                             ; [+1]
       18 LOADK                            R4 K5 ["row auto-y gap-small size-full-700 align-y-top flex-x-between"]
       19 CALL                             R2 2 1
       20 GETTABLEKS                       R3 R0 K6 ["IsParameterized"]
       22 JUMPIF                           R3 ; [+2]
       23 GETTABLEKS                       R3 R0 K7 ["IsDisabled"]
       25 GETUPVAL                         R4 2
       26 GETTABLEKS                       R4 R4 K8 ["useCallback"]
       28 NEWCLOSURE                       R5 P0
       29 CAPTURE                          VAL R0
       30 NEWTABLE                         R6 0 1
       32 GETTABLEKS                       R7 R0 K9 ["OnChanged"]
       34 SETLIST                          R6 R7 1 [1]
       36 CALL                             R4 2 1
       37 GETUPVAL                         R5 2
       38 GETTABLEKS                       R5 R5 K10 ["createElement"]
       40 GETUPVAL                         R6 3
       41 GETTABLEKS                       R6 R6 K11 ["AssetVersionDropdown"]
       43 DUPTABLE                         R7 K19 [{"contentId", "isLatest", "onChanged", "onReloaded", "isDisabled", "size", "width"}]
       44 GETTABLEKS                       R8 R0 K20 ["ContentId"]
       46 SETTABLEKS                       R8 R7 K12 ["contentId"]
       48 GETTABLEKS                       R9 R0 K21 ["Value"]
       50 JUMPIFEQKB                       R9 TRUE ; [+2]
       52 LOADB                            R8 0 +1
       53 LOADB                            R8 1
       54 SETTABLEKS                       R8 R7 K13 ["isLatest"]
       56 SETTABLEKS                       R4 R7 K14 ["onChanged"]
       58 GETUPVAL                         R9 4
       59 CALL                             R9 0 1
       60 JUMPIFNOT                        R9 ; [+3]
       61 GETTABLEKS                       R8 R0 K22 ["OnVersionsReloaded"]
       63 JUMP                             ; [+1]
       64 LOADNIL                          R8
       65 SETTABLEKS                       R8 R7 K15 ["onReloaded"]
       67 SETTABLEKS                       R3 R7 K16 ["isDisabled"]
       69 GETUPVAL                         R8 0
       70 GETTABLEKS                       R8 R8 K23 ["Enums"]
       72 GETTABLEKS                       R8 R8 K24 ["InputSize"]
       74 GETTABLEKS                       R8 R8 K25 ["XSmall"]
       76 SETTABLEKS                       R8 R7 K17 ["size"]
       78 GETUPVAL                         R9 1
       79 CALL                             R9 0 1
       80 JUMPIFNOT                        R9 ; [+6]
       81 GETIMPORT                        R8 K28 [UDim.new]
       83 LOADN                            R9 1
       84 LOADN                            R10 0
       85 CALL                             R8 2 1
       86 JUMP                             ; [+10]
       87 GETTABLEKS                       R9 R0 K29 ["IsParameterOverridden"]
       89 JUMPIFNOT                        R9 ; [+4]
       90 GETUPVAL                         R8 5
       91 GETTABLEKS                       R8 R8 K30 ["PROPERTY_PARAMETER_OVERRIDDEN_WIDTH_UDIM"]
       93 JUMP                             ; [+3]
       94 GETUPVAL                         R8 5
       95 GETTABLEKS                       R8 R8 K31 ["PROPERTY_WIDTH_UDIM"]
       97 SETTABLEKS                       R8 R7 K18 ["width"]
       99 CALL                             R5 2 1
      100 GETUPVAL                         R6 2
      101 GETTABLEKS                       R6 R6 K10 ["createElement"]
      103 GETUPVAL                         R7 0
      104 GETTABLEKS                       R7 R7 K32 ["View"]
      106 DUPTABLE                         R8 K36 [{["tag"] = "size-full-0 auto-y", ["padding"]}]
      107 DUPTABLE                         R9 K38 [{"top"}]
      108 GETIMPORT                        R10 K28 [UDim.new]
      110 LOADN                            R11 0
      111 GETTABLEKS                       R14 R1 K40 ["Size"]
      113 GETTABLEKS                       R14 R14 K41 ["Size_700"]
      115 GETTABLEKS                       R15 R1 K40 ["Size"]
      117 GETTABLEKS                       R15 R15 K42 ["Size_600"]
      119 SUB                              R13 R14 R15
      120 DIVK                             R12 R13 K39 [2]
      121 CALL                             R10 2 1
      122 SETTABLEKS                       R10 R9 K37 ["top"]
      124 SETTABLEKS                       R9 R8 K35 ["padding"]
      126 DUPTABLE                         R9 K44 [{"Dropdown"}]
      127 SETTABLEKS                       R5 R9 K43 ["Dropdown"]
      129 CALL                             R6 3 1
      130 MOVE                             R5 R6
      131 GETUPVAL                         R6 2
      132 GETTABLEKS                       R6 R6 K10 ["createElement"]
      134 GETUPVAL                         R7 0
      135 GETTABLEKS                       R7 R7 K32 ["View"]
      137 DUPTABLE                         R8 K47 [{"tag", "LayoutOrder", "testId"}]
      138 SETTABLEKS                       R2 R8 K33 ["tag"]
      140 GETTABLEKS                       R9 R0 K45 ["LayoutOrder"]
      142 SETTABLEKS                       R9 R8 K45 ["LayoutOrder"]
      144 GETTABLEKS                       R9 R0 K46 ["testId"]
      146 SETTABLEKS                       R9 R8 K46 ["testId"]
      148 DUPTABLE                         R9 K51 [{"CompositorNodeInputLabel", "InputField", "PinChildren"}]
      149 GETUPVAL                         R10 2
      150 GETTABLEKS                       R10 R10 K10 ["createElement"]
      152 GETUPVAL                         R11 6
      153 DUPTABLE                         R12 K54 [{["tag"], ["Text"], ["LayoutOrder"] = 1, ["isDisabled"]}]
      154 NEWTABLE                         R13 4 0
      156 LOADB                            R14 1
      157 SETTABLEKS                       R14 R13 K55 ["size-0-700 text-body-small text-align-x-left text-align-y-center text-truncate-split"]
      159 GETUPVAL                         R14 1
      160 CALL                             R14 0 1
      161 SETTABLEKS                       R14 R13 K56 ["fill"]
      163 GETUPVAL                         R15 1
      164 CALL                             R15 0 1
      165 NOT                              R14 R15
      166 SETTABLEKS                       R14 R13 K57 ["auto-x"]
      168 SETTABLEKS                       R13 R12 K33 ["tag"]
      170 GETTABLEKS                       R13 R0 K58 ["Label"]
      172 SETTABLEKS                       R13 R12 K52 ["Text"]
      174 SETTABLEKS                       R3 R12 K16 ["isDisabled"]
      176 CALL                             R10 2 1
      177 SETTABLEKS                       R10 R9 K48 ["CompositorNodeInputLabel"]
      179 GETUPVAL                         R10 2
      180 GETTABLEKS                       R10 R10 K10 ["createElement"]
      182 GETUPVAL                         R11 7
      183 DUPTABLE                         R12 K60 [{["LayoutOrder"] = 2, ["IsParameterOverridden"], ["OnParameterOverrideRevert"]}]
      184 GETTABLEKS                       R13 R0 K29 ["IsParameterOverridden"]
      186 SETTABLEKS                       R13 R12 K29 ["IsParameterOverridden"]
      188 GETTABLEKS                       R13 R0 K59 ["OnParameterOverrideRevert"]
      190 SETTABLEKS                       R13 R12 K59 ["OnParameterOverrideRevert"]
      192 GETUPVAL                         R14 1
      193 CALL                             R14 0 1
      194 JUMPIFNOT                        R14 ; [+12]
      195 GETUPVAL                         R13 2
      196 GETTABLEKS                       R13 R13 K10 ["createElement"]
      198 GETUPVAL                         R14 0
      199 GETTABLEKS                       R14 R14 K32 ["View"]
      201 DUPTABLE                         R15 K62 [{["tag"] = "row align-y-center items-stretch fill auto-y"}]
      202 DUPTABLE                         R16 K44 [{"Dropdown"}]
      203 SETTABLEKS                       R5 R16 K43 ["Dropdown"]
      205 CALL                             R13 3 1
      206 JUMP                             ; [+1]
      207 MOVE                             R13 R5
      208 CALL                             R10 3 1
      209 SETTABLEKS                       R10 R9 K49 ["InputField"]
      211 GETUPVAL                         R10 2
      212 GETTABLEKS                       R10 R10 K10 ["createElement"]
      214 LOADK                            R11 K63 ["Folder"]
      215 NEWTABLE                         R12 0 0
      217 GETTABLEKS                       R13 R0 K64 ["children"]
      219 CALL                             R10 3 1
      220 SETTABLEKS                       R10 R9 K50 ["PinChildren"]
      222 CALL                             R6 3 -1
      223 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["AssetVersions"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Foundation"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R0 K9 ["Components"]
       23 GETTABLEKS                       R5 R5 K10 ["NodeView"]
       25 GETTABLEKS                       R5 R5 K11 ["CompositorNodeProperty"]
       27 GETTABLEKS                       R5 R5 K12 ["InputPropertyField"]
       29 CALL                             R4 1 1
       30 GETIMPORT                        R5 K6 [require]
       32 GETTABLEKS                       R6 R1 K13 ["NodeGraphing"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K6 [require]
       37 GETTABLEKS                       R7 R0 K9 ["Components"]
       39 GETTABLEKS                       R7 R7 K10 ["NodeView"]
       41 GETTABLEKS                       R7 R7 K11 ["CompositorNodeProperty"]
       43 GETTABLEKS                       R7 R7 K14 ["PropertyConstants"]
       45 CALL                             R6 1 1
       46 GETIMPORT                        R7 K6 [require]
       48 GETTABLEKS                       R8 R0 K9 ["Components"]
       50 GETTABLEKS                       R8 R8 K10 ["NodeView"]
       52 GETTABLEKS                       R8 R8 K11 ["CompositorNodeProperty"]
       54 GETTABLEKS                       R8 R8 K15 ["PropertyLabel"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K6 [require]
       59 GETTABLEKS                       R9 R1 K16 ["React"]
       61 CALL                             R8 1 1
       62 GETIMPORT                        R9 K6 [require]
       64 GETTABLEKS                       R10 R0 K17 ["Flags"]
       66 GETTABLEKS                       R10 R10 K18 ["getFFlagAnimGraphUI_ClipVersionSelection"]
       68 CALL                             R9 1 1
       69 GETTABLEKS                       R10 R5 K19 ["getFFlagAnimGraphUINodeFieldLayout"]
       71 DUPCLOSURE                       R11 K20 [PROTO_1]
       72 CAPTURE                          VAL R3
       73 CAPTURE                          VAL R10
       74 CAPTURE                          VAL R8
       75 CAPTURE                          VAL R2
       76 CAPTURE                          VAL R9
       77 CAPTURE                          VAL R6
       78 CAPTURE                          VAL R7
       79 CAPTURE                          VAL R4
       80 RETURN                           R11 1
