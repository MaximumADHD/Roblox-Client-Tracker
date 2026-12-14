PROTO_0:
        0 LOADN                            R3 1
        1 JUMPIFNOTLE                      R3 R2 ; [+7]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K0 ["current"]
        6 NAMECALL                         R3 R3 K1 ["Fire"]
        8 CALL                             R3 1 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R1 K2 [UDim2.new]
        2 LOADN                            R2 0
        3 GETUPVAL                         R6 0
        4 GETTABLEKS                       R6 R6 K3 ["IndentWidth"]
        6 SUB                              R5 R0 R6
        7 GETUPVAL                         R7 1
        8 GETTABLEKS                       R7 R7 K4 ["isSubRow"]
       10 JUMPIFNOT                        R7 ; [+2]
       11 LOADN                            R6 12
       12 JUMP                             ; [+1]
       13 LOADN                            R6 0
       14 SUB                              R4 R5 R6
       15 FASTCALL2K                       MATH_MAX R4 K5 ; [+4]
       17 LOADK                            R5 K5 [0]
       18 GETIMPORT                        R3 K8 [math.max]
       20 CALL                             R3 2 1
       21 LOADN                            R4 1
       22 LOADN                            R5 0
       23 CALL                             R1 4 -1
       24 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useRef"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["new"]
        6 CALL                             R2 0 -1
        7 CALL                             R1 -1 1
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K2 ["useCallback"]
       11 NEWCLOSURE                       R3 P0
       12 CAPTURE                          VAL R1
       13 NEWTABLE                         R4 0 0
       15 CALL                             R2 2 1
       16 GETUPVAL                         R3 2
       17 GETTABLEKS                       R3 R3 K3 ["createNextOrder"]
       19 CALL                             R3 0 1
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K3 ["createNextOrder"]
       23 CALL                             R4 0 1
       24 GETUPVAL                         R5 3
       25 CALL                             R5 0 1
       26 GETTABLEKS                       R6 R5 K4 ["PropertyRow"]
       28 GETTABLEKS                       R6 R6 K5 ["Label"]
       30 GETUPVAL                         R7 4
       31 GETUPVAL                         R8 5
       32 DUPTABLE                         R9 K13 [{["tag"] = "row size-full-0 auto-y padding-y-xxsmall", ["onSecondaryActivated"], ["stateLayer"], ["selection"], ["LayoutOrder"], ["Visible"]}]
       33 GETTABLEKS                       R10 R0 K8 ["onSecondaryActivated"]
       35 SETTABLEKS                       R10 R9 K8 ["onSecondaryActivated"]
       37 DUPTABLE                         R10 K15 [{"affordance"}]
       38 GETUPVAL                         R11 6
       39 GETTABLEKS                       R11 R11 K16 ["None"]
       41 SETTABLEKS                       R11 R10 K14 ["affordance"]
       43 SETTABLEKS                       R10 R9 K9 ["stateLayer"]
       45 DUPTABLE                         R10 K19 [{["Selectable"] = False}]
       46 SETTABLEKS                       R10 R9 K10 ["selection"]
       48 GETTABLEKS                       R10 R0 K11 ["LayoutOrder"]
       50 SETTABLEKS                       R10 R9 K11 ["LayoutOrder"]
       52 GETTABLEKS                       R10 R0 K12 ["Visible"]
       54 SETTABLEKS                       R10 R9 K12 ["Visible"]
       56 DUPTABLE                         R10 K23 [{"PropertyName", "PropertyValue", "SizeConstraint"}]
       57 GETUPVAL                         R11 4
       58 GETUPVAL                         R12 5
       59 DUPTABLE                         R13 K27 [{["tag"] = "auto-x", ["onActivated"], ["stateLayer"], ["selection"], ["LayoutOrder"], ["Size"]}]
       60 SETTABLEKS                       R2 R13 K25 ["onActivated"]
       62 DUPTABLE                         R14 K15 [{"affordance"}]
       63 GETUPVAL                         R15 7
       64 GETTABLEKS                       R15 R15 K28 ["Enums"]
       66 GETTABLEKS                       R15 R15 K29 ["StateLayerAffordance"]
       68 GETTABLEKS                       R15 R15 K16 ["None"]
       70 SETTABLEKS                       R15 R14 K14 ["affordance"]
       72 SETTABLEKS                       R14 R13 K9 ["stateLayer"]
       74 DUPTABLE                         R14 K19 [{["Selectable"] = False}]
       75 SETTABLEKS                       R14 R13 K10 ["selection"]
       77 MOVE                             R14 R3
       78 CALL                             R14 0 1
       79 SETTABLEKS                       R14 R13 K11 ["LayoutOrder"]
       81 GETIMPORT                        R14 K32 [UDim2.fromOffset]
       83 LOADN                            R15 0
       84 GETTABLEKS                       R16 R5 K4 ["PropertyRow"]
       86 GETTABLEKS                       R16 R16 K33 ["MinHeight"]
       88 CALL                             R14 2 1
       89 SETTABLEKS                       R14 R13 K26 ["Size"]
       91 DUPTABLE                         R14 K35 [{"Text"}]
       92 GETUPVAL                         R15 4
       93 GETUPVAL                         R16 8
       94 DUPTABLE                         R17 K40 [{["tag"] = "text-body-small text-no-wrap text-align-x-left text-align-y-center clip", ["LayoutOrder"], ["Text"], ["Position"], ["Size"], ["textStyle"], ["ZIndex"]}]
       95 MOVE                             R18 R3
       96 CALL                             R18 0 1
       97 SETTABLEKS                       R18 R17 K11 ["LayoutOrder"]
       99 GETTABLEKS                       R18 R0 K41 ["label"]
      101 SETTABLEKS                       R18 R17 K34 ["Text"]
      103 GETIMPORT                        R18 K32 [UDim2.fromOffset]
      105 GETTABLEKS                       R21 R0 K42 ["isSubRow"]
      107 JUMPIFNOT                        R21 ; [+2]
      108 LOADN                            R20 12
      109 JUMP                             ; [+1]
      110 LOADN                            R20 0
      111 GETTABLEKS                       R21 R5 K4 ["PropertyRow"]
      113 GETTABLEKS                       R21 R21 K5 ["Label"]
      115 GETTABLEKS                       R21 R21 K43 ["IndentWidth"]
      117 ADD                              R19 R20 R21
      118 LOADN                            R20 0
      119 CALL                             R18 2 1
      120 SETTABLEKS                       R18 R17 K37 ["Position"]
      122 GETTABLEKS                       R18 R0 K44 ["labelWidthBinding"]
      124 NEWCLOSURE                       R20 P1
      125 CAPTURE                          VAL R6
      126 CAPTURE                          VAL R0
      127 NAMECALL                         R18 R18 K45 ["map"]
      129 CALL                             R18 2 1
      130 SETTABLEKS                       R18 R17 K26 ["Size"]
      132 DUPTABLE                         R18 K48 [{"Color3", "Transparency"}]
      133 GETTABLEKS                       R20 R0 K49 ["isUnimplemented"]
      135 JUMPIFNOT                        R20 ; [+5]
      136 GETTABLEKS                       R19 R6 K50 ["Unimplemented"]
      138 GETTABLEKS                       R19 R19 K51 ["Color"]
      140 JUMP                             ; [+2]
      141 GETTABLEKS                       R19 R6 K51 ["Color"]
      143 SETTABLEKS                       R19 R18 K46 ["Color3"]
      145 GETTABLEKS                       R20 R0 K52 ["isReadonly"]
      147 JUMPIFNOT                        R20 ; [+5]
      148 GETTABLEKS                       R19 R6 K53 ["ReadOnly"]
      150 GETTABLEKS                       R19 R19 K47 ["Transparency"]
      152 JUMP                             ; [+2]
      153 GETTABLEKS                       R19 R6 K47 ["Transparency"]
      155 SETTABLEKS                       R19 R18 K47 ["Transparency"]
      157 SETTABLEKS                       R18 R17 K38 ["textStyle"]
      159 MOVE                             R18 R4
      160 CALL                             R18 0 1
      161 SETTABLEKS                       R18 R17 K39 ["ZIndex"]
      163 DUPTABLE                         R18 K55 [{"CoolFade"}]
      164 GETUPVAL                         R19 4
      165 GETUPVAL                         R20 9
      166 DUPTABLE                         R21 K58 [{["alignment"] = "Right", ["ZIndex"]}]
      167 MOVE                             R22 R4
      168 CALL                             R22 0 1
      169 SETTABLEKS                       R22 R21 K39 ["ZIndex"]
      171 CALL                             R19 2 1
      172 SETTABLEKS                       R19 R18 K54 ["CoolFade"]
      174 CALL                             R15 3 1
      175 SETTABLEKS                       R15 R14 K34 ["Text"]
      177 CALL                             R11 3 1
      178 SETTABLEKS                       R11 R10 K20 ["PropertyName"]
      180 GETUPVAL                         R11 4
      181 GETUPVAL                         R12 10
      182 DUPTABLE                         R13 K64 [{["getInfo"], ["editProperty"], ["specializedEditingUtils"], ["labelPressedSignal"], ["labelWidthBinding"], ["LayoutOrder"], ["ZIndex"] = 2}]
      183 GETTABLEKS                       R14 R0 K59 ["getInfo"]
      185 SETTABLEKS                       R14 R13 K59 ["getInfo"]
      187 GETTABLEKS                       R14 R0 K60 ["editProperty"]
      189 SETTABLEKS                       R14 R13 K60 ["editProperty"]
      191 GETTABLEKS                       R14 R0 K61 ["specializedEditingUtils"]
      193 SETTABLEKS                       R14 R13 K61 ["specializedEditingUtils"]
      195 GETTABLEKS                       R14 R1 K65 ["current"]
      197 SETTABLEKS                       R14 R13 K62 ["labelPressedSignal"]
      199 GETTABLEKS                       R14 R0 K44 ["labelWidthBinding"]
      201 SETTABLEKS                       R14 R13 K44 ["labelWidthBinding"]
      203 MOVE                             R14 R3
      204 CALL                             R14 0 1
      205 SETTABLEKS                       R14 R13 K11 ["LayoutOrder"]
      207 CALL                             R11 2 1
      208 SETTABLEKS                       R11 R10 K21 ["PropertyValue"]
      210 GETUPVAL                         R11 4
      211 LOADK                            R12 K66 ["UISizeConstraint"]
      212 DUPTABLE                         R13 K68 [{"MinSize"}]
      213 GETIMPORT                        R14 K70 [Vector2.new]
      215 LOADN                            R15 0
      216 GETTABLEKS                       R16 R5 K4 ["PropertyRow"]
      218 GETTABLEKS                       R16 R16 K33 ["MinHeight"]
      220 CALL                             R14 2 1
      221 SETTABLEKS                       R14 R13 K67 ["MinSize"]
      223 CALL                             R11 2 1
      224 SETTABLEKS                       R11 R10 K22 ["SizeConstraint"]
      226 CALL                             R7 3 -1
      227 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Properties"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R0 K7 ["Components"]
       13 GETTABLEKS                       R3 R3 K8 ["Util"]
       15 GETTABLEKS                       R3 R3 K9 ["CoolFade"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K6 [require]
       20 GETTABLEKS                       R4 R1 K10 ["Foundation"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K6 [require]
       25 GETTABLEKS                       R5 R0 K11 ["PropertyEditorTypes"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K6 [require]
       30 GETTABLEKS                       R6 R0 K7 ["Components"]
       32 GETTABLEKS                       R6 R6 K12 ["PropertyEntries"]
       34 GETTABLEKS                       R6 R6 K13 ["PropertyView"]
       36 CALL                             R5 1 1
       37 GETIMPORT                        R6 K6 [require]
       39 GETTABLEKS                       R7 R1 K14 ["React"]
       41 CALL                             R6 1 1
       42 GETIMPORT                        R7 K6 [require]
       44 GETTABLEKS                       R8 R1 K15 ["ReactUtils"]
       46 CALL                             R7 1 1
       47 GETIMPORT                        R8 K6 [require]
       49 GETTABLEKS                       R9 R1 K16 ["Signal"]
       51 CALL                             R8 1 1
       52 GETIMPORT                        R9 K6 [require]
       54 GETTABLEKS                       R10 R0 K8 ["Util"]
       56 GETTABLEKS                       R10 R10 K17 ["getVisualValues"]
       58 CALL                             R9 1 1
       59 GETIMPORT                        R10 K6 [require]
       61 GETTABLEKS                       R11 R0 K18 ["Hooks"]
       63 GETTABLEKS                       R11 R11 K19 ["useVisualValues"]
       65 CALL                             R10 1 1
       66 GETTABLEKS                       R11 R3 K20 ["Enums"]
       68 GETTABLEKS                       R11 R11 K21 ["StateLayerAffordance"]
       70 GETTABLEKS                       R12 R3 K22 ["Text"]
       72 GETTABLEKS                       R13 R3 K23 ["View"]
       74 GETTABLEKS                       R14 R6 K24 ["createElement"]
       76 DUPCLOSURE                       R15 K25 [PROTO_2]
       77 CAPTURE                          VAL R6
       78 CAPTURE                          VAL R8
       79 CAPTURE                          VAL R7
       80 CAPTURE                          VAL R10
       81 CAPTURE                          VAL R14
       82 CAPTURE                          VAL R13
       83 CAPTURE                          VAL R11
       84 CAPTURE                          VAL R3
       85 CAPTURE                          VAL R12
       86 CAPTURE                          VAL R2
       87 CAPTURE                          VAL R5
       88 RETURN                           R15 1
