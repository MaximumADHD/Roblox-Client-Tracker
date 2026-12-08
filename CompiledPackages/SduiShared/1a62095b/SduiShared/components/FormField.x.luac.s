PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["emptyValue"]
        3 JUMPIFEQKNIL                     R1 ; [+9]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["emptyValue"]
        9 CALL                             R1 1 1
       10 JUMPIFNOTEQ                      R0 R1 ; [+2]
       12 LOADK                            R0 K1 [""]
       13 GETUPVAL                         R1 1
       14 GETUPVAL                         R2 2
       15 CALL                             R1 1 1
       16 JUMPIFNOTEQKS                    R1 K2 ["robux"] ; [+22]
       18 FASTCALL1                        TYPE R0 ; [+3]
       19 MOVE                             R2 R0
       20 GETIMPORT                        R1 K4 [type]
       22 CALL                             R1 1 1
       23 JUMPIFEQKS                       R1 K5 ["number"] ; [+15]
       25 GETUPVAL                         R1 3
       26 GETTABLEKS                       R1 R1 K6 ["setInputError"]
       28 JUMPIFEQKNIL                     R1 ; [+9]
       30 GETUPVAL                         R1 3
       31 GETTABLEKS                       R1 R1 K6 ["setInputError"]
       33 GETUPVAL                         R2 1
       34 GETUPVAL                         R3 4
       35 CALL                             R2 1 1
       36 LOADB                            R3 1
       37 CALL                             R1 2 0
       38 RETURN                           R0 0
       39 GETUPVAL                         R1 0
       40 GETTABLEKS                       R1 R1 K7 ["onValueChanged"]
       42 JUMPIFEQKNIL                     R1 ; [+7]
       44 GETUPVAL                         R1 0
       45 GETTABLEKS                       R1 R1 K7 ["onValueChanged"]
       47 MOVE                             R2 R0
       48 CALL                             R1 1 0
       49 RETURN                           R0 0
       50 GETUPVAL                         R1 3
       51 GETTABLEKS                       R1 R1 K8 ["set"]
       53 GETUPVAL                         R2 1
       54 GETUPVAL                         R3 4
       55 CALL                             R2 1 1
       56 MOVE                             R3 R0
       57 CALL                             R1 2 0
       58 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setInputError"]
        3 JUMPIFEQKNIL                     R1 ; [+17]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["setInputError"]
        8 GETUPVAL                         R2 1
        9 GETUPVAL                         R3 2
       10 CALL                             R2 1 1
       11 GETIMPORT                        R4 K3 [string.match]
       13 MOVE                             R5 R0
       14 LOADK                            R6 K4 ["^%d+$"]
       15 CALL                             R4 2 1
       16 JUMPIFEQKNIL                     R4 ; [+2]
       18 LOADB                            R3 0 +1
       19 LOADB                            R3 1
       20 CALL                             R1 2 0
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onActivated"]
        3 JUMPIFEQKNIL                     R0 ; [+6]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K0 ["onActivated"]
        8 CALL                             R0 0 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R0 1
       11 GETTABLEKS                       R0 R0 K1 ["invoke"]
       13 GETUPVAL                         R1 2
       14 GETUPVAL                         R2 3
       15 CALL                             R1 1 -1
       16 CALL                             R0 -1 0
       17 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onAction"]
        3 JUMPIFEQKNIL                     R0 ; [+6]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K0 ["onAction"]
        8 CALL                             R0 0 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R0 0
       11 GETTABLEKS                       R0 R0 K1 ["onActivated"]
       13 JUMPIFEQKNIL                     R0 ; [+6]
       15 GETUPVAL                         R0 0
       16 GETTABLEKS                       R0 R0 K1 ["onActivated"]
       18 CALL                             R0 0 0
       19 RETURN                           R0 0
       20 GETUPVAL                         R0 1
       21 GETTABLEKS                       R0 R0 K2 ["invoke"]
       23 GETUPVAL                         R1 2
       24 GETUPVAL                         R2 3
       25 CALL                             R1 1 -1
       26 CALL                             R0 -1 0
       27 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K0 ["set"]
        8 GETUPVAL                         R3 0
        9 GETUPVAL                         R4 3
       10 CALL                             R3 1 1
       11 GETUPVAL                         R4 4
       12 GETTABLEKS                       R4 R4 K1 ["toggleSelection"]
       14 GETUPVAL                         R5 0
       15 GETUPVAL                         R6 5
       16 GETTABLEKS                       R6 R6 K2 ["value"]
       18 CALL                             R5 1 1
       19 GETUPVAL                         R6 0
       20 GETUPVAL                         R7 6
       21 CALL                             R6 1 1
       22 GETTABLEKS                       R6 R6 K3 ["items"]
       24 MOVE                             R7 R0
       25 MOVE                             R8 R1
       26 CALL                             R4 4 -1
       27 CALL                             R2 -1 0
       28 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K11 [{[1], ["selected"], ["summary"], ["label"], ["accessibilityLabel"], ["width"], ["size"] = "Small", ["isDisabled"], ["overlayTarget"], ["onItemToggled"]}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K0 ["items"]
        6 SETTABLEKS                       R3 R2 K0 ["items"]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K1 ["selected"]
       11 SETTABLEKS                       R3 R2 K1 ["selected"]
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K2 ["summary"]
       16 SETTABLEKS                       R3 R2 K2 ["summary"]
       18 GETUPVAL                         R3 3
       19 SETTABLEKS                       R3 R2 K3 ["label"]
       21 GETUPVAL                         R3 4
       22 SETTABLEKS                       R3 R2 K4 ["accessibilityLabel"]
       24 GETIMPORT                        R3 K14 [UDim.new]
       26 LOADN                            R4 1
       27 LOADN                            R5 0
       28 CALL                             R3 2 1
       29 SETTABLEKS                       R3 R2 K5 ["width"]
       31 GETUPVAL                         R3 5
       32 SETTABLEKS                       R3 R2 K8 ["isDisabled"]
       34 GETUPVAL                         R3 6
       35 GETTABLEKS                       R3 R3 K9 ["overlayTarget"]
       37 SETTABLEKS                       R3 R2 K9 ["overlayTarget"]
       39 NEWCLOSURE                       R3 P0
       40 CAPTURE                          UPVAL U7
       41 CAPTURE                          UPVAL U5
       42 CAPTURE                          UPVAL U6
       43 CAPTURE                          UPVAL U8
       44 CAPTURE                          UPVAL U9
       45 CAPTURE                          UPVAL U10
       46 CAPTURE                          UPVAL U2
       47 SETTABLEKS                       R3 R2 K10 ["onItemToggled"]
       49 CALL                             R1 1 -1
       50 CALL                             R0 -1 -1
       51 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Put"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R1 1 -1
        6 CALL                             R0 -1 -1
        7 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 -1
        5 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 1 2
        4 LOADK                            R5 K0 ["col gap-small size-full-0 auto-y"]
        5 SETTABLEKS                       R5 R2 K1 ["tag"]
        7 GETUPVAL                         R3 2
        8 DUPTABLE                         R4 K3 [{"Text", "tag"}]
        9 GETUPVAL                         R5 3
       10 SETTABLEKS                       R5 R4 K2 ["Text"]
       12 GETUPVAL                         R5 4
       13 SETTABLEKS                       R5 R4 K1 ["tag"]
       15 CALL                             R3 1 1
       16 GETUPVAL                         R4 5
       17 SETLIST                          R2 R3 2 [1]
       19 CALL                             R1 1 -1
       20 CALL                             R0 -1 -1
       21 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 1 2
        4 LOADK                            R5 K0 ["col gap-small size-full-0 auto-y"]
        5 SETTABLEKS                       R5 R2 K1 ["tag"]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["Put"]
       10 GETUPVAL                         R4 2
       11 DUPTABLE                         R5 K5 [{"text", "linkCallback"}]
       12 GETUPVAL                         R6 3
       13 SETTABLEKS                       R6 R5 K3 ["text"]
       15 GETUPVAL                         R6 4
       16 SETTABLEKS                       R6 R5 K4 ["linkCallback"]
       18 CALL                             R4 1 -1
       19 CALL                             R3 -1 1
       20 GETUPVAL                         R4 5
       21 SETLIST                          R2 R3 2 [1]
       23 CALL                             R1 1 -1
       24 CALL                             R0 -1 -1
       25 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["provide"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 CALL                             R1 0 1
        8 GETTABLEKS                       R1 R1 K2 ["translate"]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K0 ["provide"]
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K1 ["Context"]
       16 CALL                             R2 1 1
       17 CALL                             R2 0 1
       18 GETUPVAL                         R3 3
       19 GETTABLEKS                       R3 R3 K3 ["live"]
       21 MOVE                             R4 R0
       22 CALL                             R3 1 1
       23 GETUPVAL                         R4 4
       24 GETUPVAL                         R5 1
       25 GETTABLEKS                       R5 R5 K4 ["resolve"]
       27 MOVE                             R6 R1
       28 GETTABLEKS                       R7 R3 K5 ["label"]
       30 CALL                             R5 2 -1
       31 CALL                             R4 -1 1
       32 GETUPVAL                         R5 4
       33 GETUPVAL                         R6 1
       34 GETTABLEKS                       R6 R6 K4 ["resolve"]
       36 MOVE                             R7 R1
       37 GETTABLEKS                       R8 R3 K6 ["description"]
       39 CALL                             R6 2 -1
       40 CALL                             R5 -1 1
       41 GETUPVAL                         R6 4
       42 GETUPVAL                         R7 1
       43 GETTABLEKS                       R7 R7 K4 ["resolve"]
       45 MOVE                             R8 R1
       46 GETTABLEKS                       R9 R3 K7 ["hint"]
       48 CALL                             R7 2 -1
       49 CALL                             R6 -1 1
       50 GETUPVAL                         R7 4
       51 GETTABLEKS                       R9 R3 K8 ["hasError"]
       53 JUMPIFNOTEQKB                    R9 TRUE ; [+4]
       55 GETTABLEKS                       R8 R3 K9 ["errorText"]
       57 JUMP                             ; [+1]
       58 MOVE                             R8 R6
       59 CALL                             R7 1 1
       60 GETUPVAL                         R8 4
       61 GETTABLEKS                       R10 R3 K10 ["hideHint"]
       63 JUMPIFNOT                        R10 ; [+6]
       64 GETTABLEKS                       R10 R3 K8 ["hasError"]
       66 JUMPIFEQKB                       R10 TRUE ; [+3]
       68 LOADNIL                          R9
       69 JUMP                             ; [+1]
       70 MOVE                             R9 R7
       71 CALL                             R8 1 1
       72 GETUPVAL                         R9 4
       73 GETUPVAL                         R10 1
       74 GETTABLEKS                       R10 R10 K4 ["resolve"]
       76 MOVE                             R11 R1
       77 GETTABLEKS                       R12 R3 K11 ["emptyText"]
       79 CALL                             R10 2 -1
       80 CALL                             R9 -1 1
       81 GETUPVAL                         R10 4
       82 GETUPVAL                         R11 1
       83 GETTABLEKS                       R11 R11 K4 ["resolve"]
       85 MOVE                             R12 R1
       86 GETTABLEKS                       R13 R3 K12 ["name"]
       88 CALL                             R11 2 -1
       89 CALL                             R10 -1 1
       90 GETUPVAL                         R11 4
       91 GETUPVAL                         R12 1
       92 GETTABLEKS                       R12 R12 K4 ["resolve"]
       94 MOVE                             R13 R1
       95 GETTABLEKS                       R14 R3 K13 ["subtitle"]
       97 CALL                             R12 2 -1
       98 CALL                             R11 -1 1
       99 GETUPVAL                         R12 4
      100 GETUPVAL                         R13 1
      101 GETTABLEKS                       R13 R13 K4 ["resolve"]
      103 MOVE                             R14 R1
      104 GETTABLEKS                       R15 R3 K14 ["actionText"]
      106 CALL                             R13 2 -1
      107 CALL                             R12 -1 1
      108 GETUPVAL                         R13 4
      109 GETUPVAL                         R14 1
      110 GETTABLEKS                       R14 R14 K4 ["resolve"]
      112 MOVE                             R15 R1
      113 GETTABLEKS                       R16 R3 K15 ["actionDisabledReason"]
      115 CALL                             R14 2 -1
      116 CALL                             R13 -1 1
      117 GETUPVAL                         R14 4
      118 GETUPVAL                         R15 1
      119 GETTABLEKS                       R15 R15 K16 ["resolveOptions"]
      121 MOVE                             R16 R1
      122 GETTABLEKS                       R17 R3 K17 ["options"]
      124 JUMPIF                           R17 ; [+2]
      125 NEWTABLE                         R17 0 0
      127 CALL                             R15 2 -1
      128 CALL                             R14 -1 1
      129 GETUPVAL                         R15 4
      130 GETTABLEKS                       R17 R3 K18 ["emptyValue"]
      132 JUMPIFEQKNIL                     R17 ; [+8]
      134 GETTABLEKS                       R17 R3 K19 ["value"]
      136 JUMPIFNOTEQKS                    R17 K20 [""] ; [+4]
      138 GETTABLEKS                       R16 R3 K18 ["emptyValue"]
      140 JUMP                             ; [+2]
      141 GETTABLEKS                       R16 R3 K19 ["value"]
      143 CALL                             R15 1 1
      144 GETTABLEKS                       R16 R2 K21 ["components"]
      146 GETTABLEKS                       R16 R16 K22 ["Markdown"]
      148 JUMPIFNOTEQKNIL                  R16 ; [+2]
      150 LOADB                            R17 0 +1
      151 LOADB                            R17 1
      152 GETUPVAL                         R18 4
      153 LOADB                            R19 0
      154 GETTABLEKS                       R20 R3 K23 ["textFormat"]
      156 JUMPIFNOTEQKS                    R20 K24 ["markdown"] ; [+2]
      158 MOVE                             R19 R17
      159 CALL                             R18 1 1
      160 GETTABLEKS                       R19 R2 K25 ["openLink"]
      162 GETUPVAL                         R20 4
      163 JUMPIFNOT                        R18 ; [+2]
      164 LOADK                            R21 K20 [""]
      165 JUMP                             ; [+1]
      166 MOVE                             R21 R4
      167 CALL                             R20 1 1
      168 GETUPVAL                         R21 4
      169 GETTABLEKS                       R23 R3 K26 ["id"]
      171 ORK                              R22 R23 K20 [""]
      172 CALL                             R21 1 1
      173 GETUPVAL                         R22 4
      174 GETTABLEKS                       R24 R3 K28 ["type"]
      176 ORK                              R23 R24 K27 ["text"]
      177 CALL                             R22 1 1
      178 GETUPVAL                         R23 4
      179 LOADB                            R24 0
      180 GETTABLEKS                       R25 R3 K29 ["labelTag"]
      182 JUMPIFEQKNIL                     R25 ; [+11]
      184 LOADB                            R24 1
      185 JUMPIFEQKS                       R22 K30 ["textbox"] ; [+8]
      187 LOADB                            R24 1
      188 JUMPIFEQKS                       R22 K31 ["textarea"] ; [+5]
      190 JUMPIFEQKS                       R22 K32 ["select"] ; [+2]
      192 LOADB                            R24 0 +1
      193 LOADB                            R24 1
      194 CALL                             R23 1 1
      195 GETUPVAL                         R24 4
      196 JUMPIFEQKS                       R22 K30 ["textbox"] ; [+3]
      198 JUMPIFNOTEQKS                    R22 K31 ["textarea"] ; [+13]
      200 GETTABLEKS                       R26 R3 K33 ["required"]
      202 JUMPIFNOTEQKB                    R26 TRUE ; [+7]
      204 LOADK                            R25 K34 ["%* *"]
      205 MOVE                             R27 R4
      206 NAMECALL                         R25 R25 K35 ["format"]
      208 CALL                             R25 2 1
      209 JUMP                             ; [+3]
      210 MOVE                             R25 R4
      211 JUMP                             ; [+1]
      212 MOVE                             R25 R4
      213 CALL                             R24 1 1
      214 GETUPVAL                         R25 4
      215 JUMPIF                           R23 ; [+3]
      216 GETTABLEKS                       R27 R3 K36 ["hideLabel"]
      218 JUMPIFNOT                        R27 ; [+2]
      219 LOADK                            R26 K20 [""]
      220 JUMP                             ; [+1]
      221 MOVE                             R26 R20
      222 CALL                             R25 1 1
      223 GETUPVAL                         R26 4
      224 GETTABLEKS                       R28 R2 K21 ["components"]
      226 GETTABLE                         R27 R28 R22
      227 CALL                             R26 1 1
      228 GETUPVAL                         R27 4
      229 JUMPIFNOTEQKNIL                  R26 ; [+2]
      231 LOADB                            R28 0 +1
      232 LOADB                            R28 1
      233 CALL                             R27 1 1
      234 GETUPVAL                         R28 4
      235 LOADB                            R29 1
      236 GETTABLEKS                       R30 R3 K37 ["isDisabled"]
      238 JUMPIFEQKB                       R30 TRUE ; [+17]
      240 LOADB                            R29 1
      241 GETTABLEKS                       R30 R3 K38 ["disabled"]
      243 JUMPIFEQKB                       R30 TRUE ; [+12]
      245 LOADB                            R29 1
      246 GETTABLEKS                       R30 R3 K39 ["isEditable"]
      248 JUMPIFEQKB                       R30 FALSE ; [+7]
      250 GETTABLEKS                       R30 R2 K40 ["canEdit"]
      252 NOT                              R29 R30
      253 JUMPIF                           R29 ; [+2]
      254 GETTABLEKS                       R29 R2 K41 ["isSaving"]
      256 CALL                             R28 1 1
      257 GETUPVAL                         R29 4
      258 LOADB                            R30 1
      259 GETTABLEKS                       R31 R3 K42 ["actionDisabled"]
      261 JUMPIFEQKB                       R31 TRUE ; [+2]
      263 MOVE                             R30 R28
      264 CALL                             R29 1 1
      265 GETUPVAL                         R30 4
      266 JUMPIFNOT                        R28 ; [+6]
      267 GETTABLEKS                       R31 R3 K43 ["disabledLabelTag"]
      269 JUMPIF                           R31 ; [+5]
      270 GETTABLEKS                       R31 R3 K29 ["labelTag"]
      272 JUMP                             ; [+2]
      273 GETTABLEKS                       R31 R3 K29 ["labelTag"]
      275 CALL                             R30 1 1
      276 GETUPVAL                         R31 4
      277 GETTABLEKS                       R32 R3 K44 ["action"]
      279 JUMPIF                           R32 ; [+4]
      280 GETTABLEKS                       R32 R3 K26 ["id"]
      282 JUMPIF                           R32 ; [+1]
      283 LOADK                            R32 K20 [""]
      284 CALL                             R31 1 1
      285 GETUPVAL                         R32 4
      286 JUMPIFNOTEQKS                    R22 K45 ["radio"] ; [+3]
      288 LOADK                            R33 K32 ["select"]
      289 JUMP                             ; [+5]
      290 JUMPIFNOTEQKS                    R22 K46 ["checkbox"] ; [+3]
      292 LOADK                            R33 K47 ["checkboxGroup"]
      293 JUMP                             ; [+1]
      294 MOVE                             R33 R22
      295 CALL                             R32 1 1
      296 GETUPVAL                         R33 4
      297 JUMPIFNOTEQKS                    R22 K45 ["radio"] ; [+3]
      299 LOADK                            R34 K45 ["radio"]
      300 JUMP                             ; [+2]
      301 GETTABLEKS                       R34 R3 K48 ["variant"]
      303 CALL                             R33 1 1
      304 GETIMPORT                        R34 K51 [table.clone]
      306 MOVE                             R35 R3
      307 CALL                             R34 1 1
      308 DUPTABLE                         R35 K52 [{"label", "description", "hint", "emptyText", "name", "subtitle", "actionText", "actionDisabledReason"}]
      309 SETTABLEKS                       R4 R35 K5 ["label"]
      311 SETTABLEKS                       R5 R35 K6 ["description"]
      313 SETTABLEKS                       R6 R35 K7 ["hint"]
      315 SETTABLEKS                       R9 R35 K11 ["emptyText"]
      317 SETTABLEKS                       R10 R35 K12 ["name"]
      319 SETTABLEKS                       R11 R35 K13 ["subtitle"]
      321 SETTABLEKS                       R12 R35 K14 ["actionText"]
      323 SETTABLEKS                       R13 R35 K15 ["actionDisabledReason"]
      325 MOVE                             R36 R35
      326 LOADNIL                          R37
      327 LOADNIL                          R38
      328 FORGPREP                         R36
      329 GETTABLE                         R41 R3 R39
      330 JUMPIFEQKNIL                     R41 ; [+2]
      332 SETTABLE                         R40 R34 R39
      333 FORGLOOP                         R36 2 ; [-5]
      335 SETTABLEKS                       R14 R34 K17 ["options"]
      337 SETTABLEKS                       R15 R34 K19 ["value"]
      339 SETTABLEKS                       R25 R34 K5 ["label"]
      341 SETTABLEKS                       R4 R34 K53 ["accessibilityLabel"]
      343 GETTABLEKS                       R36 R3 K54 ["fieldTag"]
      345 SETTABLEKS                       R36 R34 K55 ["tag"]
      347 SETTABLEKS                       R32 R34 K28 ["type"]
      349 SETTABLEKS                       R33 R34 K48 ["variant"]
      351 GETTABLEKS                       R37 R3 K57 ["size"]
      353 ORK                              R36 R37 K56 ["XSmall"]
      354 SETTABLEKS                       R36 R34 K57 ["size"]
      356 SETTABLEKS                       R8 R34 K7 ["hint"]
      358 SETTABLEKS                       R28 R34 K37 ["isDisabled"]
      360 GETTABLEKS                       R36 R2 K58 ["overlayTarget"]
      362 SETTABLEKS                       R36 R34 K58 ["overlayTarget"]
      364 NEWCLOSURE                       R36 P0
      365 CAPTURE                          VAL R3
      366 CAPTURE                          UPVAL U5
      367 CAPTURE                          VAL R22
      368 CAPTURE                          VAL R2
      369 CAPTURE                          VAL R21
      370 SETTABLEKS                       R36 R34 K59 ["onValueChanged"]
      372 NEWCLOSURE                       R36 P1
      373 CAPTURE                          VAL R2
      374 CAPTURE                          UPVAL U5
      375 CAPTURE                          VAL R21
      376 SETTABLEKS                       R36 R34 K60 ["onTextChanged"]
      378 NEWCLOSURE                       R36 P2
      379 CAPTURE                          VAL R3
      380 CAPTURE                          VAL R2
      381 CAPTURE                          UPVAL U5
      382 CAPTURE                          VAL R31
      383 NEWCLOSURE                       R37 P3
      384 CAPTURE                          VAL R3
      385 CAPTURE                          VAL R2
      386 CAPTURE                          UPVAL U5
      387 CAPTURE                          VAL R31
      388 SETTABLEKS                       R29 R34 K42 ["actionDisabled"]
      390 SETTABLEKS                       R36 R34 K61 ["onActivated"]
      392 SETTABLEKS                       R37 R34 K62 ["onAction"]
      394 GETUPVAL                         R38 4
      395 GETUPVAL                         R39 3
      396 GETTABLEKS                       R39 R39 K63 ["multiSelection"]
      398 MOVE                             R40 R14
      399 JUMPIFNOTEQKS                    R22 K64 ["multiselect"] ; [+4]
      401 GETTABLEKS                       R41 R3 K19 ["value"]
      403 JUMP                             ; [+2]
      404 NEWTABLE                         R41 0 0
      406 GETTABLEKS                       R42 R3 K65 ["hiddenOptions"]
      408 GETTABLEKS                       R43 R3 K66 ["lockedOptions"]
      410 GETTABLEKS                       R44 R3 K67 ["disabledOptions"]
      412 OR                               R45 R9 R4
      413 CALL                             R39 6 -1
      414 CALL                             R38 -1 1
      415 GETUPVAL                         R39 4
      416 GETTABLEKS                       R39 R39 K68 ["If"]
      418 DUPTABLE                         R40 K71 [{"when", "Then"}]
      419 JUMPIFEQKS                       R22 K64 ["multiselect"] ; [+2]
      421 LOADB                            R41 0 +1
      422 LOADB                            R41 1
      423 SETTABLEKS                       R41 R40 K69 ["when"]
      425 NEWCLOSURE                       R41 P4
      426 CAPTURE                          UPVAL U4
      427 CAPTURE                          UPVAL U6
      428 CAPTURE                          VAL R38
      429 CAPTURE                          VAL R25
      430 CAPTURE                          VAL R4
      431 CAPTURE                          VAL R28
      432 CAPTURE                          VAL R2
      433 CAPTURE                          UPVAL U5
      434 CAPTURE                          VAL R21
      435 CAPTURE                          UPVAL U3
      436 CAPTURE                          VAL R3
      437 SETTABLEKS                       R41 R40 K70 ["Then"]
      439 DUPTABLE                         R41 K73 [{"when", "Then", "Else"}]
      440 SETTABLEKS                       R27 R41 K69 ["when"]
      442 NEWCLOSURE                       R42 P5
      443 CAPTURE                          UPVAL U4
      444 CAPTURE                          VAL R26
      445 CAPTURE                          VAL R34
      446 SETTABLEKS                       R42 R41 K70 ["Then"]
      448 NEWCLOSURE                       R42 P6
      449 CAPTURE                          UPVAL U4
      450 CAPTURE                          UPVAL U7
      451 CAPTURE                          VAL R34
      452 SETTABLEKS                       R42 R41 K72 ["Else"]
      454 CALL                             R39 2 1
      455 GETUPVAL                         R40 4
      456 GETTABLEKS                       R40 R40 K68 ["If"]
      458 DUPTABLE                         R41 K71 [{"when", "Then"}]
      459 SETTABLEKS                       R23 R41 K69 ["when"]
      461 NEWCLOSURE                       R42 P7
      462 CAPTURE                          UPVAL U4
      463 CAPTURE                          UPVAL U8
      464 CAPTURE                          UPVAL U9
      465 CAPTURE                          VAL R24
      466 CAPTURE                          VAL R30
      467 CAPTURE                          VAL R39
      468 SETTABLEKS                       R42 R41 K70 ["Then"]
      470 DUPTABLE                         R42 K73 [{"when", "Then", "Else"}]
      471 SETTABLEKS                       R18 R42 K69 ["when"]
      473 NEWCLOSURE                       R43 P8
      474 CAPTURE                          UPVAL U4
      475 CAPTURE                          UPVAL U8
      476 CAPTURE                          VAL R16
      477 CAPTURE                          VAL R4
      478 CAPTURE                          VAL R19
      479 CAPTURE                          VAL R39
      480 SETTABLEKS                       R43 R42 K70 ["Then"]
      482 NEWCLOSURE                       R43 P9
      483 CAPTURE                          VAL R39
      484 SETTABLEKS                       R43 R42 K72 ["Else"]
      486 CALL                             R40 2 -1
      487 RETURN                           R40 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["BloxAdapter"]
       11 CALL                             R1 1 1
       12 GETTABLEKS                       R2 R1 K7 ["X"]
       14 GETTABLEKS                       R3 R1 K8 ["peek"]
       16 GETIMPORT                        R4 K5 [require]
       18 GETIMPORT                        R5 K1 [script]
       20 GETTABLEKS                       R5 R5 K9 ["Parent"]
       22 GETTABLEKS                       R5 R5 K10 ["FormContext"]
       24 CALL                             R4 1 1
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K11 ["form"]
       29 GETTABLEKS                       R6 R6 K12 ["FormLocalization"]
       31 CALL                             R5 1 1
       32 GETIMPORT                        R6 K5 [require]
       34 GETIMPORT                        R7 K1 [script]
       36 GETTABLEKS                       R7 R7 K9 ["Parent"]
       38 GETTABLEKS                       R7 R7 K13 ["FormNodeProps"]
       40 CALL                             R6 1 1
       41 GETIMPORT                        R7 K5 [require]
       43 GETIMPORT                        R8 K1 [script]
       45 GETTABLEKS                       R8 R8 K9 ["Parent"]
       47 GETTABLEKS                       R8 R8 K14 ["Registry"]
       49 CALL                             R7 1 1
       50 GETTABLEKS                       R7 R7 K15 ["MultiSelect"]
       52 GETIMPORT                        R8 K5 [require]
       54 GETIMPORT                        R9 K1 [script]
       56 GETTABLEKS                       R9 R9 K9 ["Parent"]
       58 GETTABLEKS                       R9 R9 K14 ["Registry"]
       60 CALL                             R8 1 1
       61 GETTABLEKS                       R8 R8 K16 ["Field"]
       63 GETIMPORT                        R9 K5 [require]
       65 GETIMPORT                        R10 K1 [script]
       67 GETTABLEKS                       R10 R10 K9 ["Parent"]
       69 GETTABLEKS                       R10 R10 K14 ["Registry"]
       71 CALL                             R9 1 1
       72 GETTABLEKS                       R9 R9 K17 ["Text"]
       74 GETIMPORT                        R10 K5 [require]
       76 GETIMPORT                        R11 K1 [script]
       78 GETTABLEKS                       R11 R11 K9 ["Parent"]
       80 GETTABLEKS                       R11 R11 K14 ["Registry"]
       82 CALL                             R10 1 1
       83 GETTABLEKS                       R10 R10 K18 ["View"]
       85 DUPCLOSURE                       R11 K19 [PROTO_11]
       86 CAPTURE                          VAL R1
       87 CAPTURE                          VAL R5
       88 CAPTURE                          VAL R4
       89 CAPTURE                          VAL R6
       90 CAPTURE                          VAL R2
       91 CAPTURE                          VAL R3
       92 CAPTURE                          VAL R7
       93 CAPTURE                          VAL R8
       94 CAPTURE                          VAL R10
       95 CAPTURE                          VAL R9
       96 RETURN                           R11 1
