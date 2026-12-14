PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["Value"]
        5 CALL                             R1 1 -1
        6 CALL                             R0 -1 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["getValue"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K1 ["Value"]
        8 CALL                             R1 1 1
        9 JUMPIFNOTEQ                      R0 R1 ; [+2]
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 3
       13 MOVE                             R2 R0
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K2 ["Type"]
       17 CALL                             R1 2 1
       18 JUMPIFEQKNIL                     R1 ; [+12]
       20 GETUPVAL                         R2 2
       21 GETTABLEKS                       R2 R2 K3 ["OnChanged"]
       23 JUMPIFEQKNIL                     R2 ; [+7]
       25 GETUPVAL                         R2 2
       26 GETTABLEKS                       R2 R2 K3 ["OnChanged"]
       28 MOVE                             R3 R1
       29 CALL                             R2 1 0
       30 RETURN                           R0 0
       31 GETUPVAL                         R2 4
       32 GETUPVAL                         R3 1
       33 GETUPVAL                         R4 2
       34 GETTABLEKS                       R4 R4 K1 ["Value"]
       36 CALL                             R3 1 -1
       37 CALL                             R2 -1 0
       38 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useBinding"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R3 R0 K1 ["Value"]
        6 CALL                             R2 1 -1
        7 CALL                             R1 -1 2
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["useProvided"]
       11 CALL                             R3 0 1
       12 GETUPVAL                         R5 3
       13 CALL                             R5 0 1
       14 AND                              R4 R5 R3
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K3 ["useEffect"]
       18 NEWCLOSURE                       R6 P0
       19 CAPTURE                          VAL R2
       20 CAPTURE                          UPVAL U1
       21 CAPTURE                          VAL R0
       22 NEWTABLE                         R7 0 1
       24 GETTABLEKS                       R8 R0 K1 ["Value"]
       26 SETLIST                          R7 R8 1 [1]
       28 CALL                             R5 2 0
       29 GETUPVAL                         R5 4
       30 GETTABLEKS                       R5 R5 K4 ["Hooks"]
       32 GETTABLEKS                       R5 R5 K5 ["useDefaultTags"]
       34 GETTABLEKS                       R6 R0 K6 ["tags"]
       36 GETUPVAL                         R8 5
       37 CALL                             R8 0 1
       38 JUMPIFNOT                        R8 ; [+2]
       39 LOADK                            R7 K7 ["row auto-y gap-small size-full-700 align-y-center"]
       40 JUMP                             ; [+1]
       41 LOADK                            R7 K8 ["row auto-y gap-small size-full-700 align-y-center flex-x-between"]
       42 CALL                             R5 2 1
       43 GETUPVAL                         R6 0
       44 GETTABLEKS                       R6 R6 K9 ["useCallback"]
       46 NEWCLOSURE                       R7 P1
       47 CAPTURE                          VAL R1
       48 CAPTURE                          UPVAL U1
       49 CAPTURE                          VAL R0
       50 CAPTURE                          UPVAL U6
       51 CAPTURE                          VAL R2
       52 NEWTABLE                         R8 0 4
       54 GETTABLEKS                       R9 R0 K10 ["OnChanged"]
       56 GETTABLEKS                       R10 R0 K11 ["Type"]
       58 GETTABLEKS                       R11 R0 K1 ["Value"]
       60 MOVE                             R12 R1
       61 SETLIST                          R8 R9 4 [1]
       63 CALL                             R6 2 1
       64 GETUPVAL                         R7 0
       65 GETTABLEKS                       R7 R7 K12 ["createElement"]
       67 GETUPVAL                         R8 4
       68 GETTABLEKS                       R8 R8 K13 ["TextInput"]
       70 DUPTABLE                         R9 K25 [{["tag"], ["size"], ["variant"], ["width"], ["label"] = "", ["text"], ["isDisabled"], ["LayoutOrder"], ["onChanged"], ["onFocusLost"]}]
       71 NEWTABLE                         R10 1 0
       73 GETUPVAL                         R12 5
       74 CALL                             R12 0 1
       75 NOT                              R11 R12
       76 SETTABLEKS                       R11 R10 K26 ["shrink"]
       78 SETTABLEKS                       R10 R9 K14 ["tag"]
       80 GETUPVAL                         R10 4
       81 GETTABLEKS                       R10 R10 K27 ["Enums"]
       83 GETTABLEKS                       R10 R10 K28 ["InputSize"]
       85 GETTABLEKS                       R10 R10 K29 ["XSmall"]
       87 SETTABLEKS                       R10 R9 K15 ["size"]
       89 GETUPVAL                         R11 7
       90 JUMPIFNOT                        R11 ; [+8]
       91 GETUPVAL                         R10 4
       92 GETTABLEKS                       R10 R10 K27 ["Enums"]
       94 GETTABLEKS                       R10 R10 K30 ["InputVariant"]
       96 GETTABLEKS                       R10 R10 K31 ["Contrast"]
       98 JUMP                             ; [+1]
       99 LOADNIL                          R10
      100 SETTABLEKS                       R10 R9 K16 ["variant"]
      102 GETUPVAL                         R11 5
      103 CALL                             R11 0 1
      104 JUMPIFNOT                        R11 ; [+6]
      105 GETIMPORT                        R10 K34 [UDim.new]
      107 LOADN                            R11 1
      108 LOADN                            R12 0
      109 CALL                             R10 2 1
      110 JUMP                             ; [+5]
      111 GETIMPORT                        R10 K34 [UDim.new]
      113 LOADN                            R11 0
      114 LOADN                            R12 120
      115 CALL                             R10 2 1
      116 SETTABLEKS                       R10 R9 K17 ["width"]
      118 SETTABLEKS                       R1 R9 K20 ["text"]
      120 GETTABLEKS                       R10 R0 K35 ["IsDisabled"]
      122 SETTABLEKS                       R10 R9 K21 ["isDisabled"]
      124 GETUPVAL                         R11 5
      125 CALL                             R11 0 1
      126 JUMPIFNOT                        R11 ; [+2]
      127 LOADNIL                          R10
      128 JUMP                             ; [+1]
      129 LOADN                            R10 2
      130 SETTABLEKS                       R10 R9 K22 ["LayoutOrder"]
      132 SETTABLEKS                       R2 R9 K23 ["onChanged"]
      134 SETTABLEKS                       R6 R9 K24 ["onFocusLost"]
      136 CALL                             R7 2 1
      137 GETUPVAL                         R8 5
      138 CALL                             R8 0 1
      139 JUMPIFNOT                        R8 ; [+18]
      140 GETUPVAL                         R8 0
      141 GETTABLEKS                       R8 R8 K12 ["createElement"]
      143 GETUPVAL                         R9 4
      144 GETTABLEKS                       R9 R9 K36 ["View"]
      146 DUPTABLE                         R10 K40 [{["tag"] = "row align-y-center items-stretch fill auto-y", ["testId"], ["LayoutOrder"] = 2}]
      147 JUMPIFNOT                        R4 ; [+2]
      148 LOADNIL                          R11
      149 JUMP                             ; [+1]
      150 LOADK                            R11 K41 ["property-field-cell"]
      151 SETTABLEKS                       R11 R10 K38 ["testId"]
      153 DUPTABLE                         R11 K43 [{"Control"}]
      154 SETTABLEKS                       R7 R11 K42 ["Control"]
      156 CALL                             R8 3 1
      157 MOVE                             R7 R8
      158 JUMPIFNOT                        R4 ; [+16]
      159 GETUPVAL                         R8 0
      160 GETTABLEKS                       R8 R8 K12 ["createElement"]
      162 GETUPVAL                         R9 8
      163 DUPTABLE                         R10 K46 [{"IsParameterOverridden", "OnParameterOverrideRevert"}]
      164 GETTABLEKS                       R11 R0 K44 ["IsParameterOverridden"]
      166 SETTABLEKS                       R11 R10 K44 ["IsParameterOverridden"]
      168 GETTABLEKS                       R11 R0 K45 ["OnParameterOverrideRevert"]
      170 SETTABLEKS                       R11 R10 K45 ["OnParameterOverrideRevert"]
      172 MOVE                             R11 R7
      173 CALL                             R8 3 1
      174 MOVE                             R7 R8
      175 GETUPVAL                         R8 0
      176 GETTABLEKS                       R8 R8 K12 ["createElement"]
      178 GETUPVAL                         R9 4
      179 GETTABLEKS                       R9 R9 K36 ["View"]
      181 DUPTABLE                         R10 K47 [{"tag", "LayoutOrder", "testId"}]
      182 SETTABLEKS                       R5 R10 K14 ["tag"]
      184 GETTABLEKS                       R11 R0 K22 ["LayoutOrder"]
      186 SETTABLEKS                       R11 R10 K22 ["LayoutOrder"]
      188 GETTABLEKS                       R11 R0 K38 ["testId"]
      190 SETTABLEKS                       R11 R10 K38 ["testId"]
      192 DUPTABLE                         R11 K51 [{"CompositorNodeInputLabel", "Input", "PinChildren"}]
      193 GETUPVAL                         R12 0
      194 GETTABLEKS                       R12 R12 K12 ["createElement"]
      196 GETUPVAL                         R13 9
      197 DUPTABLE                         R14 K54 [{["tag"], ["Text"], ["LayoutOrder"] = 1, ["isDisabled"]}]
      198 NEWTABLE                         R15 4 0
      200 LOADB                            R16 1
      201 SETTABLEKS                       R16 R15 K55 ["fill text-body-small text-align-x-left text-truncate-split"]
      203 GETUPVAL                         R16 5
      204 CALL                             R16 0 1
      205 SETTABLEKS                       R16 R15 K56 ["auto-y"]
      207 GETUPVAL                         R17 5
      208 CALL                             R17 0 1
      209 NOT                              R16 R17
      210 SETTABLEKS                       R16 R15 K57 ["auto-xy"]
      212 SETTABLEKS                       R15 R14 K14 ["tag"]
      214 GETTABLEKS                       R15 R0 K58 ["Label"]
      216 SETTABLEKS                       R15 R14 K52 ["Text"]
      218 GETTABLEKS                       R16 R0 K35 ["IsDisabled"]
      220 ORK                              R15 R16 K59 [False]
      221 SETTABLEKS                       R15 R14 K21 ["isDisabled"]
      223 CALL                             R12 2 1
      224 SETTABLEKS                       R12 R11 K48 ["CompositorNodeInputLabel"]
      226 SETTABLEKS                       R7 R11 K49 ["Input"]
      228 GETUPVAL                         R12 0
      229 GETTABLEKS                       R12 R12 K12 ["createElement"]
      231 LOADK                            R13 K60 ["Folder"]
      232 NEWTABLE                         R14 0 0
      234 GETTABLEKS                       R15 R0 K61 ["children"]
      236 CALL                             R12 3 1
      237 SETTABLEKS                       R12 R11 K50 ["PinChildren"]
      239 CALL                             R8 3 -1
      240 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Components"]
       18 GETTABLEKS                       R3 R3 K9 ["NodeView"]
       20 GETTABLEKS                       R3 R3 K10 ["CompositorNodeProperty"]
       22 GETTABLEKS                       R3 R3 K11 ["InputPropertyField"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Parent"]
       29 GETTABLEKS                       R4 R4 K12 ["NodeGraphing"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Components"]
       36 GETTABLEKS                       R5 R5 K9 ["NodeView"]
       38 GETTABLEKS                       R5 R5 K10 ["CompositorNodeProperty"]
       40 GETTABLEKS                       R5 R5 K13 ["PropertyLabel"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K6 ["Parent"]
       47 GETTABLEKS                       R6 R6 K14 ["React"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K8 ["Components"]
       54 GETTABLEKS                       R7 R7 K9 ["NodeView"]
       56 GETTABLEKS                       R7 R7 K10 ["CompositorNodeProperty"]
       58 GETTABLEKS                       R7 R7 K15 ["VectorPropertyUtils"]
       60 CALL                             R6 1 1
       61 GETTABLEKS                       R7 R3 K16 ["PropertyRowContext"]
       63 GETTABLEKS                       R8 R3 K17 ["FFlagAnimGraphUI_StyleTouches"]
       65 GETTABLEKS                       R9 R3 K18 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       67 GETTABLEKS                       R10 R3 K19 ["getFFlagAnimGraphUINodeFieldLayout"]
       69 GETTABLEKS                       R11 R6 K20 ["formatVector"]
       71 GETTABLEKS                       R12 R6 K21 ["parseVector"]
       73 DUPCLOSURE                       R13 K22 [PROTO_2]
       74 CAPTURE                          VAL R5
       75 CAPTURE                          VAL R11
       76 CAPTURE                          VAL R7
       77 CAPTURE                          VAL R9
       78 CAPTURE                          VAL R1
       79 CAPTURE                          VAL R10
       80 CAPTURE                          VAL R12
       81 CAPTURE                          VAL R8
       82 CAPTURE                          VAL R2
       83 CAPTURE                          VAL R4
       84 RETURN                           R13 1
