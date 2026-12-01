PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["Color"]
        2 GETTABLEKS                       R2 R2 K1 ["Surface"]
        4 GETTABLEKS                       R2 R2 K2 ["Surface_100"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["Pressed"]
        9 JUMPIFEQ                         R1 R4 ; [+6]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K4 ["SelectedPressed"]
       14 JUMPIFNOTEQ                      R1 R4 ; [+8]
       16 GETTABLEKS                       R3 R0 K0 ["Color"]
       18 GETTABLEKS                       R3 R3 K5 ["State"]
       20 GETTABLEKS                       R3 R3 K6 ["Press"]
       22 JUMP                             ; [+13]
       23 GETUPVAL                         R4 0
       24 GETTABLEKS                       R4 R4 K7 ["Hover"]
       26 JUMPIFNOTEQ                      R1 R4 ; [+8]
       28 GETTABLEKS                       R3 R0 K0 ["Color"]
       30 GETTABLEKS                       R3 R3 K5 ["State"]
       32 GETTABLEKS                       R3 R3 K7 ["Hover"]
       34 JUMP                             ; [+1]
       35 LOADNIL                          R3
       36 JUMPIFNOT                        R3 ; [+9]
       37 GETUPVAL                         R4 1
       38 GETTABLEKS                       R4 R4 K8 ["Utility"]
       40 GETTABLEKS                       R4 R4 K9 ["blendColors"]
       42 MOVE                             R5 R2
       43 MOVE                             R6 R3
       44 CALL                             R4 2 1
       45 RETURN                           R4 1
       46 MOVE                             R4 R2
       47 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["useState"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K3 ["Default"]
       12 CALL                             R2 1 2
       13 GETUPVAL                         R4 3
       14 GETTABLEKS                       R4 R4 K4 ["createNextOrder"]
       16 CALL                             R4 0 1
       17 GETUPVAL                         R5 3
       18 GETTABLEKS                       R5 R5 K4 ["createNextOrder"]
       20 CALL                             R5 0 1
       21 GETUPVAL                         R7 4
       22 GETTABLEKS                       R8 R0 K5 ["status"]
       24 GETTABLE                         R6 R7 R8
       25 DUPTABLE                         R7 K8 [{"Icon", "Message"}]
       26 MOVE                             R8 R6
       27 JUMPIFNOT                        R8 ; [+36]
       28 GETUPVAL                         R8 1
       29 GETTABLEKS                       R8 R8 K9 ["createElement"]
       31 GETUPVAL                         R9 5
       32 DUPTABLE                         R10 K15 [{"LayoutOrder", "testId", "name", "size", "style"}]
       33 MOVE                             R11 R5
       34 CALL                             R11 0 1
       35 SETTABLEKS                       R11 R10 K10 ["LayoutOrder"]
       37 GETUPVAL                         R11 6
       38 GETTABLEKS                       R11 R11 K16 ["StatusCallout"]
       40 GETTABLEKS                       R11 R11 K6 ["Icon"]
       42 SETTABLEKS                       R11 R10 K11 ["testId"]
       44 SETTABLEKS                       R6 R10 K12 ["name"]
       46 GETUPVAL                         R11 0
       47 GETTABLEKS                       R11 R11 K17 ["Enums"]
       49 GETTABLEKS                       R11 R11 K18 ["IconSize"]
       51 GETTABLEKS                       R11 R11 K19 ["Medium"]
       53 SETTABLEKS                       R11 R10 K13 ["size"]
       55 GETTABLEKS                       R11 R1 K20 ["Color"]
       57 GETTABLEKS                       R11 R11 K21 ["Content"]
       59 GETTABLEKS                       R11 R11 K22 ["Emphasis"]
       61 SETTABLEKS                       R11 R10 K14 ["style"]
       63 CALL                             R8 2 1
       64 SETTABLEKS                       R8 R7 K6 ["Icon"]
       66 GETUPVAL                         R8 1
       67 GETTABLEKS                       R8 R8 K9 ["createElement"]
       69 GETUPVAL                         R9 7
       70 DUPTABLE                         R10 K28 [{["LayoutOrder"], ["testId"], ["Text"], ["TextWrapped"] = False, ["tag"] = "size-0 auto-xy text-body-large content-emphasis"}]
       71 MOVE                             R11 R5
       72 CALL                             R11 0 1
       73 SETTABLEKS                       R11 R10 K10 ["LayoutOrder"]
       75 GETUPVAL                         R11 6
       76 GETTABLEKS                       R11 R11 K16 ["StatusCallout"]
       78 GETTABLEKS                       R11 R11 K7 ["Message"]
       80 SETTABLEKS                       R11 R10 K11 ["testId"]
       82 GETTABLEKS                       R11 R0 K29 ["message"]
       84 SETTABLEKS                       R11 R10 K23 ["Text"]
       86 CALL                             R8 2 1
       87 SETTABLEKS                       R8 R7 K7 ["Message"]
       89 GETTABLEKS                       R8 R0 K30 ["actions"]
       91 JUMPIFNOT                        R8 ; [+25]
       92 GETTABLEKS                       R8 R0 K30 ["actions"]
       94 LOADNIL                          R9
       95 LOADNIL                          R10
       96 FORGPREP                         R8
       97 LOADK                            R13 K31 ["Action%*"]
       98 MOVE                             R15 R11
       99 NAMECALL                         R13 R13 K32 ["format"]
      101 CALL                             R13 2 1
      102 GETUPVAL                         R14 1
      103 GETTABLEKS                       R14 R14 K9 ["createElement"]
      105 GETUPVAL                         R15 8
      106 DUPTABLE                         R16 K34 [{"LayoutOrder", "action"}]
      107 MOVE                             R17 R5
      108 CALL                             R17 0 1
      109 SETTABLEKS                       R17 R16 K10 ["LayoutOrder"]
      111 SETTABLEKS                       R12 R16 K33 ["action"]
      113 CALL                             R14 2 1
      114 SETTABLE                         R14 R7 R13
      115 FORGLOOP                         R8 2 ; [-19]
      117 GETUPVAL                         R8 1
      118 GETTABLEKS                       R8 R8 K9 ["createElement"]
      120 GETUPVAL                         R9 9
      121 DUPTABLE                         R10 K36 [{["tag"] = "col align-x-center size-0 auto-xy"}]
      122 DUPTABLE                         R11 K39 [{"CaretSlot", "Body"}]
      123 GETUPVAL                         R12 1
      124 GETTABLEKS                       R12 R12 K9 ["createElement"]
      126 GETUPVAL                         R13 9
      127 DUPTABLE                         R14 K41 [{"LayoutOrder", "Size"}]
      128 MOVE                             R15 R4
      129 CALL                             R15 0 1
      130 SETTABLEKS                       R15 R14 K10 ["LayoutOrder"]
      132 GETIMPORT                        R15 K44 [UDim2.fromOffset]
      134 LOADN                            R16 14
      135 LOADN                            R17 7
      136 CALL                             R15 2 1
      137 SETTABLEKS                       R15 R14 K40 ["Size"]
      139 DUPTABLE                         R15 K46 [{"Caret"}]
      140 GETUPVAL                         R16 1
      141 GETTABLEKS                       R16 R16 K9 ["createElement"]
      143 GETUPVAL                         R17 9
      144 DUPTABLE                         R18 K51 [{["testId"], ["Size"], ["Rotation"] = 45, ["backgroundStyle"], ["tag"] = "position-bottom-center anchor-center-center"}]
      145 GETUPVAL                         R19 6
      146 GETTABLEKS                       R19 R19 K16 ["StatusCallout"]
      148 GETTABLEKS                       R19 R19 K45 ["Caret"]
      150 SETTABLEKS                       R19 R18 K11 ["testId"]
      152 GETIMPORT                        R19 K44 [UDim2.fromOffset]
      154 LOADN                            R20 9
      155 LOADN                            R21 9
      156 CALL                             R19 2 1
      157 SETTABLEKS                       R19 R18 K40 ["Size"]
      159 GETUPVAL                         R19 10
      160 MOVE                             R20 R1
      161 MOVE                             R21 R2
      162 CALL                             R19 2 1
      163 SETTABLEKS                       R19 R18 K49 ["backgroundStyle"]
      165 CALL                             R16 2 1
      166 SETTABLEKS                       R16 R15 K45 ["Caret"]
      168 CALL                             R12 3 1
      169 SETTABLEKS                       R12 R11 K37 ["CaretSlot"]
      171 GETUPVAL                         R12 1
      172 GETTABLEKS                       R12 R12 K9 ["createElement"]
      174 GETUPVAL                         R13 9
      175 DUPTABLE                         R14 K55 [{["LayoutOrder"], ["testId"], ["onActivated"], ["onStateChanged"], ["tag"] = "row align-y-center gap-small size-0 auto-xy padding-x-medium padding-y-small radius-medium bg-surface-100"}]
      176 MOVE                             R15 R4
      177 CALL                             R15 0 1
      178 SETTABLEKS                       R15 R14 K10 ["LayoutOrder"]
      180 GETUPVAL                         R15 6
      181 GETTABLEKS                       R15 R15 K16 ["StatusCallout"]
      183 GETTABLEKS                       R15 R15 K56 ["Container"]
      185 SETTABLEKS                       R15 R14 K11 ["testId"]
      187 GETTABLEKS                       R15 R0 K52 ["onActivated"]
      189 SETTABLEKS                       R15 R14 K52 ["onActivated"]
      191 GETTABLEKS                       R16 R0 K52 ["onActivated"]
      193 JUMPIFNOT                        R16 ; [+2]
      194 MOVE                             R15 R3
      195 JUMP                             ; [+1]
      196 LOADNIL                          R15
      197 SETTABLEKS                       R15 R14 K53 ["onStateChanged"]
      199 MOVE                             R15 R7
      200 CALL                             R12 3 1
      201 SETTABLEKS                       R12 R11 K38 ["Body"]
      203 CALL                             R8 3 -1
      204 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["LoadingSkeleton3D"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["StatusCalloutAction"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K11 ["TestIds"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K5 [require]
       40 GETTABLEKS                       R7 R0 K12 ["Types"]
       42 CALL                             R6 1 1
       43 GETTABLEKS                       R7 R1 K13 ["View"]
       45 GETTABLEKS                       R8 R1 K14 ["Text"]
       47 GETTABLEKS                       R9 R1 K15 ["Icon"]
       49 GETTABLEKS                       R10 R1 K16 ["Enums"]
       51 GETTABLEKS                       R10 R10 K17 ["ControlState"]
       53 DUPTABLE                         R11 K21 [{"pending", "succeeded", "failed"}]
       54 GETTABLEKS                       R12 R1 K16 ["Enums"]
       56 GETTABLEKS                       R12 R12 K22 ["IconName"]
       58 GETTABLEKS                       R12 R12 K23 ["Nebula"]
       60 SETTABLEKS                       R12 R11 K18 ["pending"]
       62 GETTABLEKS                       R12 R1 K16 ["Enums"]
       64 GETTABLEKS                       R12 R12 K22 ["IconName"]
       66 GETTABLEKS                       R12 R12 K24 ["Check"]
       68 SETTABLEKS                       R12 R11 K19 ["succeeded"]
       70 GETTABLEKS                       R12 R1 K16 ["Enums"]
       72 GETTABLEKS                       R12 R12 K22 ["IconName"]
       74 GETTABLEKS                       R12 R12 K25 ["TriangleExclamation"]
       76 SETTABLEKS                       R12 R11 K20 ["failed"]
       78 DUPCLOSURE                       R12 K26 [PROTO_0]
       79 CAPTURE                          VAL R10
       80 CAPTURE                          VAL R1
       81 DUPCLOSURE                       R13 K27 [PROTO_1]
       82 CAPTURE                          VAL R1
       83 CAPTURE                          VAL R2
       84 CAPTURE                          VAL R10
       85 CAPTURE                          VAL R3
       86 CAPTURE                          VAL R11
       87 CAPTURE                          VAL R9
       88 CAPTURE                          VAL R5
       89 CAPTURE                          VAL R8
       90 CAPTURE                          VAL R4
       91 CAPTURE                          VAL R7
       92 CAPTURE                          VAL R12
       93 RETURN                           R13 1
