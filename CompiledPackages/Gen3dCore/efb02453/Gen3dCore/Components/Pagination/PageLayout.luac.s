PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onActivated"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R2 K4 [{"text", "isDisabled", "testId", "onActivated"}]
        1 GETTABLEKS                       R3 R0 K0 ["text"]
        3 SETTABLEKS                       R3 R2 K0 ["text"]
        5 GETTABLEKS                       R3 R0 K1 ["isDisabled"]
        7 SETTABLEKS                       R3 R2 K1 ["isDisabled"]
        9 GETTABLEKS                       R3 R0 K2 ["testId"]
       11 SETTABLEKS                       R3 R2 K2 ["testId"]
       13 NEWCLOSURE                       R3 P0
       14 CAPTURE                          VAL R0
       15 CAPTURE                          VAL R1
       16 SETTABLEKS                       R3 R2 K3 ["onActivated"]
       18 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["IconButton"]
        6 DUPTABLE                         R3 K10 [{["LayoutOrder"], ["icon"], ["onActivated"], ["size"], ["variant"], ["isCircular"] = True, ["testId"]}]
        7 GETTABLEKS                       R4 R0 K2 ["LayoutOrder"]
        9 SETTABLEKS                       R4 R3 K2 ["LayoutOrder"]
       11 DUPTABLE                         R4 K12 [{"name"}]
       12 GETUPVAL                         R5 1
       13 GETTABLEKS                       R5 R5 K13 ["Enums"]
       15 GETTABLEKS                       R5 R5 K14 ["IconName"]
       17 GETTABLEKS                       R5 R5 K15 ["X"]
       19 SETTABLEKS                       R5 R4 K11 ["name"]
       21 SETTABLEKS                       R4 R3 K3 ["icon"]
       23 GETTABLEKS                       R4 R0 K16 ["onClose"]
       25 SETTABLEKS                       R4 R3 K4 ["onActivated"]
       27 GETUPVAL                         R4 1
       28 GETTABLEKS                       R4 R4 K13 ["Enums"]
       30 GETTABLEKS                       R4 R4 K17 ["InputSize"]
       32 GETTABLEKS                       R4 R4 K18 ["XSmall"]
       34 SETTABLEKS                       R4 R3 K5 ["size"]
       36 GETUPVAL                         R4 1
       37 GETTABLEKS                       R4 R4 K13 ["Enums"]
       39 GETTABLEKS                       R4 R4 K19 ["ButtonVariant"]
       41 GETTABLEKS                       R4 R4 K20 ["Utility"]
       43 SETTABLEKS                       R4 R3 K6 ["variant"]
       45 GETTABLEKS                       R4 R0 K9 ["testId"]
       47 SETTABLEKS                       R4 R3 K9 ["testId"]
       49 CALL                             R1 2 -1
       50 RETURN                           R1 -1

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["name"]
        2 GETUPVAL                         R3 0
        3 JUMPIFEQ                         R2 R3 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+7]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["pages"]
        5 GETUPVAL                         R3 0
        6 ADDK                             R2 R3 K1 [1]
        7 GETTABLE                         R0 R1 R2
        8 JUMP                             ; [+1]
        9 LOADNIL                          R0
       10 JUMPIFNOT                        R0 ; [+4]
       11 GETUPVAL                         R1 2
       12 GETTABLEKS                       R2 R0 K2 ["name"]
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+7]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["pages"]
        5 GETUPVAL                         R3 0
        6 SUBK                             R2 R3 K1 [1]
        7 GETTABLE                         R0 R1 R2
        8 JUMP                             ; [+1]
        9 LOADNIL                          R0
       10 JUMPIFNOT                        R0 ; [+4]
       11 GETUPVAL                         R1 2
       12 GETTABLEKS                       R2 R0 K2 ["name"]
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["pages"]
        2 GETTABLEN                        R1 R2 1
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["useState"]
        6 GETTABLEKS                       R4 R0 K2 ["initialPageName"]
        8 JUMPIFEQKNIL                     R4 ; [+4]
       10 GETTABLEKS                       R3 R0 K2 ["initialPageName"]
       12 JUMP                             ; [+4]
       13 MOVE                             R3 R1
       14 JUMPIFNOT                        R3 ; [+2]
       15 GETTABLEKS                       R3 R1 K3 ["name"]
       17 CALL                             R2 1 2
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K4 ["findIndex"]
       21 GETTABLEKS                       R5 R0 K0 ["pages"]
       23 NEWCLOSURE                       R6 P0
       24 CAPTURE                          VAL R2
       25 CALL                             R4 2 1
       26 JUMPIFNOT                        R4 ; [+4]
       27 GETTABLEKS                       R6 R0 K0 ["pages"]
       29 GETTABLE                         R5 R6 R4
       30 JUMP                             ; [+1]
       31 LOADNIL                          R5
       32 JUMPIFNOT                        R5 ; [+6]
       33 GETTABLEKS                       R7 R5 K5 ["key"]
       35 JUMPIFNOT                        R7 ; [+3]
       36 GETTABLEKS                       R6 R5 K5 ["key"]
       38 JUMP                             ; [+9]
       39 JUMPIFNOT                        R5 ; [+7]
       40 GETTABLEKS                       R7 R5 K3 ["name"]
       42 FASTCALL1                        TOSTRING R7 ; [+2]
       43 GETIMPORT                        R6 K7 [tostring]
       45 CALL                             R6 1 1
       46 JUMP                             ; [+1]
       47 LOADK                            R6 K8 [""]
       48 NEWCLOSURE                       R7 P1
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R0
       51 CAPTURE                          VAL R3
       52 NEWCLOSURE                       R8 P2
       53 CAPTURE                          VAL R4
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R3
       56 JUMPIFNOT                        R5 ; [+24]
       57 GETTABLEKS                       R10 R5 K9 ["primaryAction"]
       59 JUMPIFNOT                        R10 ; [+21]
       60 GETTABLEKS                       R10 R5 K9 ["primaryAction"]
       62 DUPTABLE                         R9 K14 [{"text", "isDisabled", "testId", "onActivated"}]
       63 GETTABLEKS                       R11 R10 K10 ["text"]
       65 SETTABLEKS                       R11 R9 K10 ["text"]
       67 GETTABLEKS                       R11 R10 K11 ["isDisabled"]
       69 SETTABLEKS                       R11 R9 K11 ["isDisabled"]
       71 GETTABLEKS                       R11 R10 K12 ["testId"]
       73 SETTABLEKS                       R11 R9 K12 ["testId"]
       75 NEWCLOSURE                       R11 P3
       76 CAPTURE                          VAL R10
       77 CAPTURE                          VAL R7
       78 SETTABLEKS                       R11 R9 K13 ["onActivated"]
       80 JUMP                             ; [+1]
       81 LOADNIL                          R9
       82 GETUPVAL                         R10 2
       83 GETTABLEKS                       R10 R10 K15 ["createNextOrder"]
       85 CALL                             R10 0 1
       86 GETUPVAL                         R11 2
       87 GETTABLEKS                       R11 R11 K15 ["createNextOrder"]
       89 CALL                             R11 0 1
       90 JUMPIFNOT                        R5 ; [+3]
       91 GETTABLEKS                       R12 R5 K16 ["header"]
       93 JUMP                             ; [+1]
       94 LOADNIL                          R12
       95 LOADB                            R13 0
       96 JUMPIFEQKNIL                     R5 ; [+3]
       98 GETTABLEKS                       R13 R5 K17 ["hasCloseButton"]
      100 GETUPVAL                         R14 0
      101 GETTABLEKS                       R14 R14 K18 ["createElement"]
      103 GETUPVAL                         R15 3
      104 GETTABLEKS                       R15 R15 K19 ["View"]
      106 DUPTABLE                         R16 K23 [{["tag"] = "size-full-0 auto-y", ["LayoutOrder"]}]
      107 GETTABLEKS                       R17 R0 K22 ["LayoutOrder"]
      109 SETTABLEKS                       R17 R16 K22 ["LayoutOrder"]
      111 DUPTABLE                         R17 K26 [{"Card", "Close"}]
      112 GETUPVAL                         R18 0
      113 GETTABLEKS                       R18 R18 K18 ["createElement"]
      115 GETUPVAL                         R19 3
      116 GETTABLEKS                       R19 R19 K19 ["View"]
      118 DUPTABLE                         R20 K29 [{["tag"] = "col align-y-top gap-small size-full-0 auto-y padding-medium stroke-standard stroke-emphasis radius-large bg-surface-100", ["ZIndex"]}]
      119 MOVE                             R21 R10
      120 CALL                             R21 0 1
      121 SETTABLEKS                       R21 R20 K28 ["ZIndex"]
      123 NEWTABLE                         R21 2 0
      125 JUMPIFNOT                        R12 ; [+68]
      126 GETUPVAL                         R22 4
      127 GETUPVAL                         R23 0
      128 GETTABLEKS                       R23 R23 K18 ["createElement"]
      130 GETUPVAL                         R24 3
      131 GETTABLEKS                       R24 R24 K19 ["View"]
      133 DUPTABLE                         R25 K31 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      134 MOVE                             R26 R11
      135 CALL                             R26 0 1
      136 SETTABLEKS                       R26 R25 K22 ["LayoutOrder"]
      138 DUPTABLE                         R26 K34 [{"Leading", "Spacer", "Close"}]
      139 GETUPVAL                         R27 0
      140 GETTABLEKS                       R27 R27 K18 ["createElement"]
      142 GETUPVAL                         R28 3
      143 GETTABLEKS                       R28 R28 K19 ["View"]
      145 DUPTABLE                         R29 K36 [{["tag"] = "row align-y-center gap-small auto-xy", ["LayoutOrder"]}]
      146 MOVE                             R30 R11
      147 CALL                             R30 0 1
      148 SETTABLEKS                       R30 R29 K22 ["LayoutOrder"]
      150 MOVE                             R30 R12
      151 CALL                             R27 3 1
      152 SETTABLEKS                       R27 R26 K32 ["Leading"]
      154 GETUPVAL                         R27 0
      155 GETTABLEKS                       R27 R27 K18 ["createElement"]
      157 GETUPVAL                         R28 3
      158 GETTABLEKS                       R28 R28 K19 ["View"]
      160 DUPTABLE                         R29 K38 [{["tag"] = "fill", ["LayoutOrder"]}]
      161 MOVE                             R30 R11
      162 CALL                             R30 0 1
      163 SETTABLEKS                       R30 R29 K22 ["LayoutOrder"]
      165 CALL                             R27 2 1
      166 SETTABLEKS                       R27 R26 K33 ["Spacer"]
      168 JUMPIFNOT                        R13 ; [+19]
      169 GETUPVAL                         R27 0
      170 GETTABLEKS                       R27 R27 K18 ["createElement"]
      172 GETUPVAL                         R28 5
      173 DUPTABLE                         R29 K40 [{"onClose", "testId", "LayoutOrder"}]
      174 GETTABLEKS                       R30 R0 K39 ["onClose"]
      176 SETTABLEKS                       R30 R29 K39 ["onClose"]
      178 GETTABLEKS                       R30 R0 K41 ["closeTestId"]
      180 SETTABLEKS                       R30 R29 K12 ["testId"]
      182 MOVE                             R30 R11
      183 CALL                             R30 0 1
      184 SETTABLEKS                       R30 R29 K22 ["LayoutOrder"]
      186 CALL                             R27 2 1
      187 JUMP                             ; [+1]
      188 LOADNIL                          R27
      189 SETTABLEKS                       R27 R26 K25 ["Close"]
      191 CALL                             R23 3 -1
      192 CALL                             R22 -1 1
      193 JUMP                             ; [+1]
      194 LOADNIL                          R22
      195 SETTABLEKS                       R22 R21 K42 ["Header"]
      197 MOVE                             R22 R5
      198 JUMPIFNOT                        R22 ; [+66]
      199 GETUPVAL                         R22 4
      200 GETUPVAL                         R23 0
      201 GETTABLEKS                       R23 R23 K18 ["createElement"]
      203 GETUPVAL                         R24 6
      204 GETTABLEKS                       R24 R24 K43 ["Provider"]
      206 DUPTABLE                         R25 K45 [{"value"}]
      207 JUMPIFNOT                        R9 ; [+6]
      208 GETTABLEKS                       R27 R9 K11 ["isDisabled"]
      210 JUMPIF                           R27 ; [+3]
      211 GETTABLEKS                       R26 R9 K13 ["onActivated"]
      213 JUMP                             ; [+1]
      214 LOADNIL                          R26
      215 SETTABLEKS                       R26 R25 K44 ["value"]
      217 DUPTABLE                         R26 K47 [{"Page"}]
      218 GETUPVAL                         R27 0
      219 GETTABLEKS                       R27 R27 K18 ["createElement"]
      221 GETUPVAL                         R28 7
      222 DUPTABLE                         R29 K54 [{"LayoutOrder", "content", "onBack", "backTestId", "leadingActions", "secondaryAction", "primaryAction", "actionsTestId"}]
      223 MOVE                             R30 R11
      224 CALL                             R30 0 1
      225 SETTABLEKS                       R30 R29 K22 ["LayoutOrder"]
      227 GETTABLEKS                       R30 R5 K48 ["content"]
      229 SETTABLEKS                       R30 R29 K48 ["content"]
      231 JUMPIFEQKN                       R4 K55 [1] ; [+7]
      233 GETTABLEKS                       R31 R5 K56 ["hasBackButton"]
      235 JUMPIFEQKB                       R31 FALSE ; [+3]
      237 MOVE                             R30 R8
      238 JUMP                             ; [+1]
      239 LOADNIL                          R30
      240 SETTABLEKS                       R30 R29 K49 ["onBack"]
      242 GETTABLEKS                       R30 R0 K50 ["backTestId"]
      244 SETTABLEKS                       R30 R29 K50 ["backTestId"]
      246 GETTABLEKS                       R30 R5 K51 ["leadingActions"]
      248 SETTABLEKS                       R30 R29 K51 ["leadingActions"]
      250 GETTABLEKS                       R30 R5 K52 ["secondaryAction"]
      252 SETTABLEKS                       R30 R29 K52 ["secondaryAction"]
      254 SETTABLEKS                       R9 R29 K9 ["primaryAction"]
      256 GETTABLEKS                       R30 R5 K53 ["actionsTestId"]
      258 SETTABLEKS                       R30 R29 K53 ["actionsTestId"]
      260 CALL                             R27 2 1
      261 SETTABLEKS                       R27 R26 K46 ["Page"]
      263 CALL                             R23 3 -1
      264 CALL                             R22 -1 1
      265 SETTABLE                         R22 R21 R6
      266 CALL                             R18 3 1
      267 SETTABLEKS                       R18 R17 K24 ["Card"]
      269 JUMPIFNOT                        R13 ; [+41]
      270 JUMPIFNOTEQKNIL                  R12 ; [+40]
      272 GETUPVAL                         R18 0
      273 GETTABLEKS                       R18 R18 K18 ["createElement"]
      275 GETUPVAL                         R19 3
      276 GETTABLEKS                       R19 R19 K19 ["View"]
      278 DUPTABLE                         R20 K59 [{["tag"] = "anchor-top-right auto-xy", ["Position"], ["ZIndex"]}]
      279 GETIMPORT                        R21 K62 [UDim2.new]
      281 LOADN                            R22 1
      282 LOADN                            R23 -8
      283 LOADN                            R24 0
      284 LOADN                            R25 8
      285 CALL                             R21 4 1
      286 SETTABLEKS                       R21 R20 K58 ["Position"]
      288 MOVE                             R21 R10
      289 CALL                             R21 0 1
      290 SETTABLEKS                       R21 R20 K28 ["ZIndex"]
      292 DUPTABLE                         R21 K64 [{"Button"}]
      293 GETUPVAL                         R22 0
      294 GETTABLEKS                       R22 R22 K18 ["createElement"]
      296 GETUPVAL                         R23 5
      297 DUPTABLE                         R24 K65 [{"onClose", "testId"}]
      298 GETTABLEKS                       R25 R0 K39 ["onClose"]
      300 SETTABLEKS                       R25 R24 K39 ["onClose"]
      302 GETTABLEKS                       R25 R0 K41 ["closeTestId"]
      304 SETTABLEKS                       R25 R24 K12 ["testId"]
      306 CALL                             R22 2 1
      307 SETTABLEKS                       R22 R21 K63 ["Button"]
      309 CALL                             R18 3 1
      310 JUMP                             ; [+1]
      311 LOADNIL                          R18
      312 SETTABLEKS                       R18 R17 K25 ["Close"]
      314 CALL                             R14 3 -1
      315 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Dash"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Foundation"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R0 K9 ["Components"]
       23 GETTABLEKS                       R5 R5 K10 ["Pagination"]
       25 GETTABLEKS                       R5 R5 K11 ["Page"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K6 [require]
       30 GETTABLEKS                       R6 R0 K9 ["Components"]
       32 GETTABLEKS                       R6 R6 K10 ["Pagination"]
       34 GETTABLEKS                       R6 R6 K12 ["PagePrimaryActionContext"]
       36 CALL                             R5 1 1
       37 GETIMPORT                        R6 K6 [require]
       39 GETTABLEKS                       R7 R1 K13 ["React"]
       41 CALL                             R6 1 1
       42 GETIMPORT                        R7 K6 [require]
       44 GETTABLEKS                       R8 R1 K14 ["ReactUtils"]
       46 CALL                             R7 1 1
       47 GETIMPORT                        R8 K6 [require]
       49 GETTABLEKS                       R9 R0 K15 ["Util"]
       51 GETTABLEKS                       R9 R9 K16 ["as"]
       53 CALL                             R8 1 1
       54 DUPCLOSURE                       R9 K17 [PROTO_1]
       55 DUPCLOSURE                       R10 K18 [PROTO_2]
       56 CAPTURE                          VAL R6
       57 CAPTURE                          VAL R3
       58 DUPCLOSURE                       R11 K19 [PROTO_6]
       59 CAPTURE                          VAL R6
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R7
       62 CAPTURE                          VAL R3
       63 CAPTURE                          VAL R8
       64 CAPTURE                          VAL R10
       65 CAPTURE                          VAL R5
       66 CAPTURE                          VAL R4
       67 RETURN                           R11 1
