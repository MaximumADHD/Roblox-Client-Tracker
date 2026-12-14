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
       26 GETTABLEKS                       R9 R0 K5 ["status"]
       28 JUMPIFNOTEQKS                    R9 K9 ["running"] ; [+52]
       30 GETUPVAL                         R8 1
       31 GETTABLEKS                       R8 R8 K10 ["createElement"]
       33 GETUPVAL                         R9 5
       34 DUPTABLE                         R10 K15 [{["LayoutOrder"], ["Size"], ["tag"] = "row align-x-center align-y-center"}]
       35 MOVE                             R11 R5
       36 CALL                             R11 0 1
       37 SETTABLEKS                       R11 R10 K11 ["LayoutOrder"]
       39 GETIMPORT                        R11 K18 [UDim2.fromOffset]
       41 GETTABLEKS                       R12 R1 K12 ["Size"]
       43 GETTABLEKS                       R12 R12 K19 ["Size_500"]
       45 GETTABLEKS                       R13 R1 K12 ["Size"]
       47 GETTABLEKS                       R13 R13 K19 ["Size_500"]
       49 CALL                             R11 2 1
       50 SETTABLEKS                       R11 R10 K12 ["Size"]
       52 DUPTABLE                         R11 K21 [{"Spinner"}]
       53 GETUPVAL                         R12 1
       54 GETTABLEKS                       R12 R12 K10 ["createElement"]
       56 GETUPVAL                         R13 0
       57 GETTABLEKS                       R13 R13 K22 ["Loading"]
       59 DUPTABLE                         R14 K25 [{"testId", "size"}]
       60 GETUPVAL                         R15 6
       61 GETTABLEKS                       R15 R15 K26 ["StatusCallout"]
       63 GETTABLEKS                       R15 R15 K20 ["Spinner"]
       65 SETTABLEKS                       R15 R14 K23 ["testId"]
       67 GETUPVAL                         R15 0
       68 GETTABLEKS                       R15 R15 K27 ["Enums"]
       70 GETTABLEKS                       R15 R15 K28 ["IconSize"]
       72 GETTABLEKS                       R15 R15 K29 ["Small"]
       74 SETTABLEKS                       R15 R14 K24 ["size"]
       76 CALL                             R12 2 1
       77 SETTABLEKS                       R12 R11 K20 ["Spinner"]
       79 CALL                             R8 3 1
       80 JUMP                             ; [+38]
       81 MOVE                             R8 R6
       82 JUMPIFNOT                        R8 ; [+36]
       83 GETUPVAL                         R8 1
       84 GETTABLEKS                       R8 R8 K10 ["createElement"]
       86 GETUPVAL                         R9 7
       87 DUPTABLE                         R10 K32 [{"LayoutOrder", "testId", "name", "size", "style"}]
       88 MOVE                             R11 R5
       89 CALL                             R11 0 1
       90 SETTABLEKS                       R11 R10 K11 ["LayoutOrder"]
       92 GETUPVAL                         R11 6
       93 GETTABLEKS                       R11 R11 K26 ["StatusCallout"]
       95 GETTABLEKS                       R11 R11 K6 ["Icon"]
       97 SETTABLEKS                       R11 R10 K23 ["testId"]
       99 SETTABLEKS                       R6 R10 K30 ["name"]
      101 GETUPVAL                         R11 0
      102 GETTABLEKS                       R11 R11 K27 ["Enums"]
      104 GETTABLEKS                       R11 R11 K28 ["IconSize"]
      106 GETTABLEKS                       R11 R11 K33 ["Medium"]
      108 SETTABLEKS                       R11 R10 K24 ["size"]
      110 GETTABLEKS                       R11 R1 K34 ["Color"]
      112 GETTABLEKS                       R11 R11 K35 ["Content"]
      114 GETTABLEKS                       R11 R11 K36 ["Emphasis"]
      116 SETTABLEKS                       R11 R10 K31 ["style"]
      118 CALL                             R8 2 1
      119 SETTABLEKS                       R8 R7 K6 ["Icon"]
      121 GETUPVAL                         R8 1
      122 GETTABLEKS                       R8 R8 K10 ["createElement"]
      124 GETUPVAL                         R9 8
      125 DUPTABLE                         R10 K41 [{["LayoutOrder"], ["testId"], ["Text"], ["TextWrapped"] = False, ["tag"] = "size-0 auto-xy text-body-large content-emphasis"}]
      126 MOVE                             R11 R5
      127 CALL                             R11 0 1
      128 SETTABLEKS                       R11 R10 K11 ["LayoutOrder"]
      130 GETUPVAL                         R11 6
      131 GETTABLEKS                       R11 R11 K26 ["StatusCallout"]
      133 GETTABLEKS                       R11 R11 K7 ["Message"]
      135 SETTABLEKS                       R11 R10 K23 ["testId"]
      137 GETTABLEKS                       R11 R0 K42 ["message"]
      139 SETTABLEKS                       R11 R10 K37 ["Text"]
      141 CALL                             R8 2 1
      142 SETTABLEKS                       R8 R7 K7 ["Message"]
      144 GETTABLEKS                       R8 R0 K43 ["actions"]
      146 JUMPIFNOT                        R8 ; [+51]
      147 GETTABLEKS                       R9 R0 K43 ["actions"]
      149 LENGTH                           R8 R9
      150 LOADN                            R9 0
      151 JUMPIFNOTLT                      R9 R8 ; [+46]
      153 NEWTABLE                         R8 0 0
      155 GETTABLEKS                       R9 R0 K43 ["actions"]
      157 LOADNIL                          R10
      158 LOADNIL                          R11
      159 FORGPREP                         R9
      160 LOADK                            R14 K44 ["Action%*"]
      161 MOVE                             R16 R12
      162 NAMECALL                         R14 R14 K45 ["format"]
      164 CALL                             R14 2 1
      165 GETUPVAL                         R15 1
      166 GETTABLEKS                       R15 R15 K10 ["createElement"]
      168 GETUPVAL                         R16 9
      169 DUPTABLE                         R17 K47 [{"LayoutOrder", "action"}]
      170 SETTABLEKS                       R12 R17 K11 ["LayoutOrder"]
      172 SETTABLEKS                       R13 R17 K46 ["action"]
      174 CALL                             R15 2 1
      175 SETTABLE                         R15 R8 R14
      176 FORGLOOP                         R9 2 ; [-17]
      178 GETUPVAL                         R9 1
      179 GETTABLEKS                       R9 R9 K10 ["createElement"]
      181 GETUPVAL                         R10 5
      182 DUPTABLE                         R11 K49 [{["LayoutOrder"], ["testId"], ["tag"] = "row align-y-center gap-xsmall size-0 auto-xy"}]
      183 MOVE                             R12 R5
      184 CALL                             R12 0 1
      185 SETTABLEKS                       R12 R11 K11 ["LayoutOrder"]
      187 GETUPVAL                         R12 6
      188 GETTABLEKS                       R12 R12 K26 ["StatusCallout"]
      190 GETTABLEKS                       R12 R12 K50 ["Actions"]
      192 SETTABLEKS                       R12 R11 K23 ["testId"]
      194 MOVE                             R12 R8
      195 CALL                             R9 3 1
      196 SETTABLEKS                       R9 R7 K50 ["Actions"]
      198 GETUPVAL                         R8 1
      199 GETTABLEKS                       R8 R8 K10 ["createElement"]
      201 GETUPVAL                         R9 5
      202 DUPTABLE                         R10 K52 [{["tag"] = "col align-x-center size-0 auto-xy"}]
      203 DUPTABLE                         R11 K55 [{"CaretSlot", "Body"}]
      204 GETUPVAL                         R12 1
      205 GETTABLEKS                       R12 R12 K10 ["createElement"]
      207 GETUPVAL                         R13 5
      208 DUPTABLE                         R14 K56 [{"LayoutOrder", "Size"}]
      209 MOVE                             R15 R4
      210 CALL                             R15 0 1
      211 SETTABLEKS                       R15 R14 K11 ["LayoutOrder"]
      213 GETIMPORT                        R15 K18 [UDim2.fromOffset]
      215 LOADN                            R16 14
      216 LOADN                            R17 7
      217 CALL                             R15 2 1
      218 SETTABLEKS                       R15 R14 K12 ["Size"]
      220 DUPTABLE                         R15 K58 [{"Caret"}]
      221 GETUPVAL                         R16 1
      222 GETTABLEKS                       R16 R16 K10 ["createElement"]
      224 GETUPVAL                         R17 5
      225 DUPTABLE                         R18 K63 [{["testId"], ["Size"], ["Rotation"] = 45, ["backgroundStyle"], ["tag"] = "position-bottom-center anchor-center-center"}]
      226 GETUPVAL                         R19 6
      227 GETTABLEKS                       R19 R19 K26 ["StatusCallout"]
      229 GETTABLEKS                       R19 R19 K57 ["Caret"]
      231 SETTABLEKS                       R19 R18 K23 ["testId"]
      233 GETIMPORT                        R19 K18 [UDim2.fromOffset]
      235 LOADN                            R20 9
      236 LOADN                            R21 9
      237 CALL                             R19 2 1
      238 SETTABLEKS                       R19 R18 K12 ["Size"]
      240 GETUPVAL                         R19 10
      241 MOVE                             R20 R1
      242 MOVE                             R21 R2
      243 CALL                             R19 2 1
      244 SETTABLEKS                       R19 R18 K61 ["backgroundStyle"]
      246 CALL                             R16 2 1
      247 SETTABLEKS                       R16 R15 K57 ["Caret"]
      249 CALL                             R12 3 1
      250 SETTABLEKS                       R12 R11 K53 ["CaretSlot"]
      252 GETUPVAL                         R12 1
      253 GETTABLEKS                       R12 R12 K10 ["createElement"]
      255 GETUPVAL                         R13 5
      256 DUPTABLE                         R14 K67 [{["LayoutOrder"], ["testId"], ["onActivated"], ["onStateChanged"], ["tag"] = "row align-y-center gap-small size-0-1000 auto-x padding-x-medium radius-medium bg-surface-100"}]
      257 MOVE                             R15 R4
      258 CALL                             R15 0 1
      259 SETTABLEKS                       R15 R14 K11 ["LayoutOrder"]
      261 GETUPVAL                         R15 6
      262 GETTABLEKS                       R15 R15 K26 ["StatusCallout"]
      264 GETTABLEKS                       R15 R15 K68 ["Container"]
      266 SETTABLEKS                       R15 R14 K23 ["testId"]
      268 GETTABLEKS                       R15 R0 K64 ["onActivated"]
      270 SETTABLEKS                       R15 R14 K64 ["onActivated"]
      272 GETTABLEKS                       R16 R0 K64 ["onActivated"]
      274 JUMPIFNOT                        R16 ; [+2]
      275 MOVE                             R15 R3
      276 JUMP                             ; [+1]
      277 LOADNIL                          R15
      278 SETTABLEKS                       R15 R14 K65 ["onStateChanged"]
      280 MOVE                             R15 R7
      281 CALL                             R12 3 1
      282 SETTABLEKS                       R12 R11 K54 ["Body"]
      284 CALL                             R8 3 -1
      285 RETURN                           R8 -1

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
       87 CAPTURE                          VAL R7
       88 CAPTURE                          VAL R5
       89 CAPTURE                          VAL R9
       90 CAPTURE                          VAL R8
       91 CAPTURE                          VAL R4
       92 CAPTURE                          VAL R12
       93 RETURN                           R13 1
