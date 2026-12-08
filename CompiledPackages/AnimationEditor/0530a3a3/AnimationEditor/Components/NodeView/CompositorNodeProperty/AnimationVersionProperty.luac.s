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
       43 DUPTABLE                         R7 K18 [{"contentId", "isLatest", "onChanged", "isDisabled", "size", "width"}]
       44 GETTABLEKS                       R8 R0 K19 ["ContentId"]
       46 SETTABLEKS                       R8 R7 K12 ["contentId"]
       48 GETTABLEKS                       R9 R0 K20 ["Value"]
       50 JUMPIFEQKB                       R9 TRUE ; [+2]
       52 LOADB                            R8 0 +1
       53 LOADB                            R8 1
       54 SETTABLEKS                       R8 R7 K13 ["isLatest"]
       56 SETTABLEKS                       R4 R7 K14 ["onChanged"]
       58 SETTABLEKS                       R3 R7 K15 ["isDisabled"]
       60 GETUPVAL                         R8 0
       61 GETTABLEKS                       R8 R8 K21 ["Enums"]
       63 GETTABLEKS                       R8 R8 K22 ["InputSize"]
       65 GETTABLEKS                       R8 R8 K23 ["XSmall"]
       67 SETTABLEKS                       R8 R7 K16 ["size"]
       69 GETUPVAL                         R9 1
       70 CALL                             R9 0 1
       71 JUMPIFNOT                        R9 ; [+6]
       72 GETIMPORT                        R8 K26 [UDim.new]
       74 LOADN                            R9 1
       75 LOADN                            R10 0
       76 CALL                             R8 2 1
       77 JUMP                             ; [+10]
       78 GETTABLEKS                       R9 R0 K27 ["IsParameterOverridden"]
       80 JUMPIFNOT                        R9 ; [+4]
       81 GETUPVAL                         R8 4
       82 GETTABLEKS                       R8 R8 K28 ["PROPERTY_PARAMETER_OVERRIDDEN_WIDTH_UDIM"]
       84 JUMP                             ; [+3]
       85 GETUPVAL                         R8 4
       86 GETTABLEKS                       R8 R8 K29 ["PROPERTY_WIDTH_UDIM"]
       88 SETTABLEKS                       R8 R7 K17 ["width"]
       90 CALL                             R5 2 1
       91 GETUPVAL                         R6 2
       92 GETTABLEKS                       R6 R6 K10 ["createElement"]
       94 GETUPVAL                         R7 0
       95 GETTABLEKS                       R7 R7 K30 ["View"]
       97 DUPTABLE                         R8 K34 [{["tag"] = "size-full-0 auto-y", ["padding"]}]
       98 DUPTABLE                         R9 K36 [{"top"}]
       99 GETIMPORT                        R10 K26 [UDim.new]
      101 LOADN                            R11 0
      102 GETTABLEKS                       R14 R1 K38 ["Size"]
      104 GETTABLEKS                       R14 R14 K39 ["Size_700"]
      106 GETTABLEKS                       R15 R1 K38 ["Size"]
      108 GETTABLEKS                       R15 R15 K40 ["Size_600"]
      110 SUB                              R13 R14 R15
      111 DIVK                             R12 R13 K37 [2]
      112 CALL                             R10 2 1
      113 SETTABLEKS                       R10 R9 K35 ["top"]
      115 SETTABLEKS                       R9 R8 K33 ["padding"]
      117 DUPTABLE                         R9 K42 [{"Dropdown"}]
      118 SETTABLEKS                       R5 R9 K41 ["Dropdown"]
      120 CALL                             R6 3 1
      121 MOVE                             R5 R6
      122 GETUPVAL                         R6 2
      123 GETTABLEKS                       R6 R6 K10 ["createElement"]
      125 GETUPVAL                         R7 0
      126 GETTABLEKS                       R7 R7 K30 ["View"]
      128 DUPTABLE                         R8 K45 [{"tag", "LayoutOrder", "testId"}]
      129 SETTABLEKS                       R2 R8 K31 ["tag"]
      131 GETTABLEKS                       R9 R0 K43 ["LayoutOrder"]
      133 SETTABLEKS                       R9 R8 K43 ["LayoutOrder"]
      135 GETTABLEKS                       R9 R0 K44 ["testId"]
      137 SETTABLEKS                       R9 R8 K44 ["testId"]
      139 DUPTABLE                         R9 K49 [{"CompositorNodeInputLabel", "InputField", "PinChildren"}]
      140 GETUPVAL                         R10 2
      141 GETTABLEKS                       R10 R10 K10 ["createElement"]
      143 GETUPVAL                         R11 5
      144 DUPTABLE                         R12 K52 [{["tag"], ["Text"], ["LayoutOrder"] = 1, ["isDisabled"]}]
      145 NEWTABLE                         R13 4 0
      147 LOADB                            R14 1
      148 SETTABLEKS                       R14 R13 K53 ["size-0-700 text-body-small text-align-x-left text-align-y-center text-truncate-split"]
      150 GETUPVAL                         R14 1
      151 CALL                             R14 0 1
      152 SETTABLEKS                       R14 R13 K54 ["fill"]
      154 GETUPVAL                         R15 1
      155 CALL                             R15 0 1
      156 NOT                              R14 R15
      157 SETTABLEKS                       R14 R13 K55 ["auto-x"]
      159 SETTABLEKS                       R13 R12 K31 ["tag"]
      161 GETTABLEKS                       R13 R0 K56 ["Label"]
      163 SETTABLEKS                       R13 R12 K50 ["Text"]
      165 SETTABLEKS                       R3 R12 K15 ["isDisabled"]
      167 CALL                             R10 2 1
      168 SETTABLEKS                       R10 R9 K46 ["CompositorNodeInputLabel"]
      170 GETUPVAL                         R10 2
      171 GETTABLEKS                       R10 R10 K10 ["createElement"]
      173 GETUPVAL                         R11 6
      174 DUPTABLE                         R12 K58 [{["LayoutOrder"] = 2, ["IsParameterOverridden"], ["OnParameterOverrideRevert"]}]
      175 GETTABLEKS                       R13 R0 K27 ["IsParameterOverridden"]
      177 SETTABLEKS                       R13 R12 K27 ["IsParameterOverridden"]
      179 GETTABLEKS                       R13 R0 K57 ["OnParameterOverrideRevert"]
      181 SETTABLEKS                       R13 R12 K57 ["OnParameterOverrideRevert"]
      183 GETUPVAL                         R14 1
      184 CALL                             R14 0 1
      185 JUMPIFNOT                        R14 ; [+12]
      186 GETUPVAL                         R13 2
      187 GETTABLEKS                       R13 R13 K10 ["createElement"]
      189 GETUPVAL                         R14 0
      190 GETTABLEKS                       R14 R14 K30 ["View"]
      192 DUPTABLE                         R15 K60 [{["tag"] = "row align-y-center items-stretch fill auto-y"}]
      193 DUPTABLE                         R16 K42 [{"Dropdown"}]
      194 SETTABLEKS                       R5 R16 K41 ["Dropdown"]
      196 CALL                             R13 3 1
      197 JUMP                             ; [+1]
      198 MOVE                             R13 R5
      199 CALL                             R10 3 1
      200 SETTABLEKS                       R10 R9 K47 ["InputField"]
      202 GETUPVAL                         R10 2
      203 GETTABLEKS                       R10 R10 K10 ["createElement"]
      205 LOADK                            R11 K61 ["Folder"]
      206 NEWTABLE                         R12 0 0
      208 GETTABLEKS                       R13 R0 K62 ["children"]
      210 CALL                             R10 3 1
      211 SETTABLEKS                       R10 R9 K48 ["PinChildren"]
      213 CALL                             R6 3 -1
      214 RETURN                           R6 -1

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
       62 GETTABLEKS                       R9 R5 K17 ["getFFlagAnimGraphUINodeFieldLayout"]
       64 DUPCLOSURE                       R10 K18 [PROTO_1]
       65 CAPTURE                          VAL R3
       66 CAPTURE                          VAL R9
       67 CAPTURE                          VAL R8
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R7
       71 CAPTURE                          VAL R4
       72 RETURN                           R10 1
