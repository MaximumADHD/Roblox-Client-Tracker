PROTO_0:
        0 LOADK                            R1 K0 [""]
        1 GETIMPORT                        R2 K2 [ipairs]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 3
        5 FORGPREP_INEXT                   R2
        6 LOADN                            R7 1
        7 JUMPIFNOTLT                      R7 R5 ; [+4]
        9 MOVE                             R7 R1
       10 LOADK                            R8 K3 [", "]
       11 CONCAT                           R1 R7 R8
       12 MOVE                             R7 R1
       13 MOVE                             R8 R6
       14 CONCAT                           R1 R7 R8
       15 FORGLOOP                         R2 2 [inext] ; [-10]
       17 RETURN                           R1 1

PROTO_1:
        0 LOADN                            R4 0
        1 GETTABLEKS                       R5 R1 K0 ["current"]
        3 JUMPIFNOT                        R5 ; [+6]
        4 GETTABLEKS                       R5 R1 K0 ["current"]
        6 GETTABLEKS                       R5 R5 K1 ["AbsoluteSize"]
        8 GETTABLEKS                       R4 R5 K2 ["X"]
       10 GETTABLEKS                       R5 R2 K0 ["current"]
       12 JUMPIFNOT                        R5 ; [+13]
       13 GETTABLEKS                       R7 R2 K0 ["current"]
       15 GETTABLEKS                       R7 R7 K1 ["AbsoluteSize"]
       17 GETTABLEKS                       R7 R7 K2 ["X"]
       19 FASTCALL2                        MATH_MAX R4 R7 ; [+4]
       21 MOVE                             R6 R4
       22 GETIMPORT                        R5 K5 [math.max]
       24 CALL                             R5 2 1
       25 MOVE                             R4 R5
       26 JUMPIFNOT                        R3 ; [+1]
       27 ADDK                             R4 R4 K6 [24]
       28 GETIMPORT                        R5 K9 [Vector2.new]
       30 GETTABLEKS                       R9 R0 K2 ["X"]
       32 FASTCALL2                        MATH_MIN R9 R4 ; [+4]
       34 MOVE                             R10 R4
       35 GETIMPORT                        R8 K13 [math.min]
       37 CALL                             R8 2 1
       38 ADDK                             R7 R8 K11 [12]
       39 ADDK                             R6 R7 K10 [6]
       40 GETTABLEKS                       R8 R0 K14 ["Y"]
       42 ADDK                             R7 R8 K10 [6]
       43 CALL                             R5 2 1
       44 MOVE                             R0 R5
       45 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+64]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 GETTABLEKS                       R0 R0 K1 ["AbsoluteSize"]
        9 GETUPVAL                         R1 1
       10 GETUPVAL                         R2 2
       11 GETUPVAL                         R4 3
       12 GETTABLEKS                       R4 R4 K2 ["Icon"]
       14 JUMPIFNOTEQKNIL                  R4 ; [+2]
       16 LOADB                            R3 0 +1
       17 LOADB                            R3 1
       18 LOADN                            R4 0
       19 GETTABLEKS                       R5 R1 K0 ["current"]
       21 JUMPIFNOT                        R5 ; [+6]
       22 GETTABLEKS                       R5 R1 K0 ["current"]
       24 GETTABLEKS                       R5 R5 K1 ["AbsoluteSize"]
       26 GETTABLEKS                       R4 R5 K3 ["X"]
       28 GETTABLEKS                       R5 R2 K0 ["current"]
       30 JUMPIFNOT                        R5 ; [+13]
       31 GETTABLEKS                       R7 R2 K0 ["current"]
       33 GETTABLEKS                       R7 R7 K1 ["AbsoluteSize"]
       35 GETTABLEKS                       R7 R7 K3 ["X"]
       37 FASTCALL2                        MATH_MAX R4 R7 ; [+4]
       39 MOVE                             R6 R4
       40 GETIMPORT                        R5 K6 [math.max]
       42 CALL                             R5 2 1
       43 MOVE                             R4 R5
       44 JUMPIFNOT                        R3 ; [+1]
       45 ADDK                             R4 R4 K7 [24]
       46 GETIMPORT                        R5 K10 [Vector2.new]
       48 GETTABLEKS                       R9 R0 K3 ["X"]
       50 FASTCALL2                        MATH_MIN R9 R4 ; [+4]
       52 MOVE                             R10 R4
       53 GETIMPORT                        R8 K14 [math.min]
       55 CALL                             R8 2 1
       56 ADDK                             R7 R8 K12 [12]
       57 ADDK                             R6 R7 K11 [6]
       58 GETTABLEKS                       R8 R0 K15 ["Y"]
       60 ADDK                             R7 R8 K11 [6]
       61 CALL                             R5 2 1
       62 MOVE                             R0 R5
       63 GETUPVAL                         R1 3
       64 GETTABLEKS                       R1 R1 K16 ["OnResize"]
       66 MOVE                             R2 R0
       67 CALL                             R1 1 0
       68 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["AbsoluteSize"]
        2 GETUPVAL                         R2 0
        3 GETUPVAL                         R3 1
        4 GETUPVAL                         R5 2
        5 GETTABLEKS                       R5 R5 K1 ["Icon"]
        7 JUMPIFNOTEQKNIL                  R5 ; [+2]
        9 LOADB                            R4 0 +1
       10 LOADB                            R4 1
       11 LOADN                            R5 0
       12 GETTABLEKS                       R6 R2 K2 ["current"]
       14 JUMPIFNOT                        R6 ; [+6]
       15 GETTABLEKS                       R6 R2 K2 ["current"]
       17 GETTABLEKS                       R6 R6 K0 ["AbsoluteSize"]
       19 GETTABLEKS                       R5 R6 K3 ["X"]
       21 GETTABLEKS                       R6 R3 K2 ["current"]
       23 JUMPIFNOT                        R6 ; [+13]
       24 GETTABLEKS                       R8 R3 K2 ["current"]
       26 GETTABLEKS                       R8 R8 K0 ["AbsoluteSize"]
       28 GETTABLEKS                       R8 R8 K3 ["X"]
       30 FASTCALL2                        MATH_MAX R5 R8 ; [+4]
       32 MOVE                             R7 R5
       33 GETIMPORT                        R6 K6 [math.max]
       35 CALL                             R6 2 1
       36 MOVE                             R5 R6
       37 JUMPIFNOT                        R4 ; [+1]
       38 ADDK                             R5 R5 K7 [24]
       39 GETIMPORT                        R6 K10 [Vector2.new]
       41 GETTABLEKS                       R10 R1 K3 ["X"]
       43 FASTCALL2                        MATH_MIN R10 R5 ; [+4]
       45 MOVE                             R11 R5
       46 GETIMPORT                        R9 K14 [math.min]
       48 CALL                             R9 2 1
       49 ADDK                             R8 R9 K12 [12]
       50 ADDK                             R7 R8 K11 [6]
       51 GETTABLEKS                       R9 R1 K15 ["Y"]
       53 ADDK                             R8 R9 K11 [6]
       54 CALL                             R6 2 1
       55 MOVE                             R1 R6
       56 GETUPVAL                         R2 2
       57 GETTABLEKS                       R2 R2 K16 ["OnResize"]
       59 MOVE                             R3 R1
       60 CALL                             R2 1 0
       61 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 0
        4 LOADNIL                          R3
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 0
        7 LOADNIL                          R4
        8 CALL                             R3 1 1
        9 GETUPVAL                         R4 1
       10 CALL                             R4 0 1
       11 GETUPVAL                         R5 2
       12 NEWCLOSURE                       R6 P0
       13 CAPTURE                          VAL R1
       14 CAPTURE                          VAL R2
       15 CAPTURE                          VAL R3
       16 CAPTURE                          VAL R0
       17 NEWTABLE                         R7 0 3
       19 GETTABLEKS                       R8 R0 K0 ["Title"]
       21 GETTABLEKS                       R9 R0 K1 ["Text"]
       23 GETTABLEKS                       R10 R0 K2 ["Icon"]
       25 SETLIST                          R7 R8 3 [1]
       27 CALL                             R5 2 0
       28 GETUPVAL                         R5 3
       29 GETTABLEKS                       R5 R5 K3 ["createElement"]
       31 LOADK                            R6 K4 ["Frame"]
       32 NEWTABLE                         R7 4 0
       34 SETTABLEKS                       R1 R7 K5 ["ref"]
       36 GETUPVAL                         R8 3
       37 GETTABLEKS                       R8 R8 K6 ["Change"]
       39 GETTABLEKS                       R8 R8 K7 ["AbsoluteSize"]
       41 NEWCLOSURE                       R9 P1
       42 CAPTURE                          VAL R2
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R0
       45 SETTABLE                         R9 R7 R8
       46 GETUPVAL                         R8 3
       47 GETTABLEKS                       R8 R8 K8 ["Tag"]
       49 LOADK                            R9 K9 ["Role-Surface X-FitY X-Middle data-testid=%*"]
       50 GETUPVAL                         R11 4
       51 GETTABLEKS                       R12 R0 K10 ["Uri"]
       53 CALL                             R11 1 1
       54 NAMECALL                         R9 R9 K11 ["format"]
       56 CALL                             R9 2 1
       57 SETTABLE                         R9 R7 R8
       58 DUPTABLE                         R8 K13 [{"Icon", "Content"}]
       59 GETTABLEKS                       R10 R0 K2 ["Icon"]
       61 JUMPIFNOT                        R10 ; [+22]
       62 GETUPVAL                         R9 3
       63 GETTABLEKS                       R9 R9 K3 ["createElement"]
       65 LOADK                            R10 K14 ["ImageLabel"]
       66 DUPTABLE                         R11 K20 [{["Image"], ["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"]}]
       67 GETTABLEKS                       R12 R0 K2 ["Icon"]
       69 SETTABLEKS                       R12 R11 K15 ["Image"]
       71 GETIMPORT                        R12 K23 [UDim2.fromOffset]
       73 LOADN                            R13 24
       74 LOADN                            R14 24
       75 CALL                             R12 2 1
       76 SETTABLEKS                       R12 R11 K18 ["Size"]
       78 MOVE                             R12 R4
       79 CALL                             R12 0 1
       80 SETTABLEKS                       R12 R11 K19 ["LayoutOrder"]
       82 CALL                             R9 2 1
       83 JUMP                             ; [+1]
       84 LOADNIL                          R9
       85 SETTABLEKS                       R9 R8 K2 ["Icon"]
       87 GETUPVAL                         R9 3
       88 GETTABLEKS                       R9 R9 K3 ["createElement"]
       90 LOADK                            R10 K4 ["Frame"]
       91 NEWTABLE                         R11 2 0
       93 MOVE                             R12 R4
       94 CALL                             R12 0 1
       95 SETTABLEKS                       R12 R11 K19 ["LayoutOrder"]
       97 GETUPVAL                         R12 3
       98 GETTABLEKS                       R12 R12 K8 ["Tag"]
      100 LOADK                            R13 K24 ["Role-Surface X-Fit X-Middle"]
      101 SETTABLE                         R13 R11 R12
      102 DUPTABLE                         R12 K26 [{"TitleFrame", "Text"}]
      103 GETUPVAL                         R13 3
      104 GETTABLEKS                       R13 R13 K3 ["createElement"]
      106 LOADK                            R14 K4 ["Frame"]
      107 NEWTABLE                         R15 4 0
      109 SETTABLEKS                       R3 R15 K5 ["ref"]
      111 MOVE                             R16 R4
      112 CALL                             R16 0 1
      113 SETTABLEKS                       R16 R15 K19 ["LayoutOrder"]
      115 GETUPVAL                         R16 3
      116 GETTABLEKS                       R16 R16 K8 ["Tag"]
      118 LOADK                            R17 K27 ["Role-Surface X-Fit"]
      119 SETTABLE                         R17 R15 R16
      120 DUPTABLE                         R16 K30 [{"Title", "Spacer", "Shortcuts"}]
      121 GETTABLEKS                       R18 R0 K0 ["Title"]
      123 JUMPIFNOT                        R18 ; [+24]
      124 GETUPVAL                         R17 3
      125 GETTABLEKS                       R17 R17 K3 ["createElement"]
      127 LOADK                            R18 K31 ["TextLabel"]
      128 NEWTABLE                         R19 4 0
      130 MOVE                             R20 R4
      131 CALL                             R20 0 1
      132 SETTABLEKS                       R20 R19 K19 ["LayoutOrder"]
      134 LOADB                            R20 1
      135 SETTABLEKS                       R20 R19 K32 ["RichText"]
      137 GETTABLEKS                       R20 R0 K0 ["Title"]
      139 SETTABLEKS                       R20 R19 K1 ["Text"]
      141 GETUPVAL                         R20 3
      142 GETTABLEKS                       R20 R20 K8 ["Tag"]
      144 LOADK                            R21 K33 ["X-Fit"]
      145 SETTABLE                         R21 R19 R20
      146 CALL                             R17 2 1
      147 JUMP                             ; [+1]
      148 LOADNIL                          R17
      149 SETTABLEKS                       R17 R16 K0 ["Title"]
      151 GETUPVAL                         R17 3
      152 GETTABLEKS                       R17 R17 K3 ["createElement"]
      154 LOADK                            R18 K4 ["Frame"]
      155 NEWTABLE                         R19 2 0
      157 MOVE                             R20 R4
      158 CALL                             R20 0 1
      159 SETTABLEKS                       R20 R19 K19 ["LayoutOrder"]
      161 GETUPVAL                         R20 3
      162 GETTABLEKS                       R20 R20 K8 ["Tag"]
      164 LOADK                            R21 K34 ["Role-Surface X-FitY"]
      165 SETTABLE                         R21 R19 R20
      166 CALL                             R17 2 1
      167 SETTABLEKS                       R17 R16 K28 ["Spacer"]
      169 GETTABLEKS                       R18 R0 K29 ["Shortcuts"]
      171 JUMPIFNOT                        R18 ; [+41]
      172 GETUPVAL                         R17 3
      173 GETTABLEKS                       R17 R17 K3 ["createElement"]
      175 LOADK                            R18 K31 ["TextLabel"]
      176 NEWTABLE                         R19 4 0
      178 MOVE                             R20 R4
      179 CALL                             R20 0 1
      180 SETTABLEKS                       R20 R19 K19 ["LayoutOrder"]
      182 LOADB                            R20 1
      183 SETTABLEKS                       R20 R19 K32 ["RichText"]
      185 GETTABLEKS                       R21 R0 K29 ["Shortcuts"]
      187 LOADK                            R20 K35 [""]
      188 GETIMPORT                        R22 K37 [ipairs]
      190 MOVE                             R23 R21
      191 CALL                             R22 1 3
      192 FORGPREP_INEXT                   R22
      193 LOADN                            R27 1
      194 JUMPIFNOTLT                      R27 R25 ; [+4]
      196 MOVE                             R27 R20
      197 LOADK                            R28 K38 [", "]
      198 CONCAT                           R20 R27 R28
      199 MOVE                             R27 R20
      200 MOVE                             R28 R26
      201 CONCAT                           R20 R27 R28
      202 FORGLOOP                         R22 2 [inext] ; [-10]
      204 SETTABLEKS                       R20 R19 K1 ["Text"]
      206 GETUPVAL                         R20 3
      207 GETTABLEKS                       R20 R20 K8 ["Tag"]
      209 LOADK                            R21 K33 ["X-Fit"]
      210 SETTABLE                         R21 R19 R20
      211 CALL                             R17 2 1
      212 JUMP                             ; [+1]
      213 LOADNIL                          R17
      214 SETTABLEKS                       R17 R16 K29 ["Shortcuts"]
      216 CALL                             R13 3 1
      217 SETTABLEKS                       R13 R12 K25 ["TitleFrame"]
      219 GETTABLEKS                       R14 R0 K1 ["Text"]
      221 JUMPIFNOT                        R14 ; [+26]
      222 GETUPVAL                         R13 3
      223 GETTABLEKS                       R13 R13 K3 ["createElement"]
      225 LOADK                            R14 K31 ["TextLabel"]
      226 NEWTABLE                         R15 8 0
      228 SETTABLEKS                       R2 R15 K5 ["ref"]
      230 MOVE                             R16 R4
      231 CALL                             R16 0 1
      232 SETTABLEKS                       R16 R15 K19 ["LayoutOrder"]
      234 LOADB                            R16 1
      235 SETTABLEKS                       R16 R15 K32 ["RichText"]
      237 GETTABLEKS                       R16 R0 K1 ["Text"]
      239 SETTABLEKS                       R16 R15 K1 ["Text"]
      241 GETUPVAL                         R16 3
      242 GETTABLEKS                       R16 R16 K8 ["Tag"]
      244 LOADK                            R17 K33 ["X-Fit"]
      245 SETTABLE                         R17 R15 R16
      246 CALL                             R13 2 1
      247 JUMP                             ; [+1]
      248 LOADNIL                          R13
      249 SETTABLEKS                       R13 R12 K1 ["Text"]
      251 CALL                             R9 3 1
      252 SETTABLEKS                       R9 R8 K12 ["Content"]
      254 CALL                             R5 3 1
      255 GETUPVAL                         R6 3
      256 GETTABLEKS                       R6 R6 K3 ["createElement"]
      258 LOADK                            R7 K4 ["Frame"]
      259 NEWTABLE                         R8 1 0
      261 GETUPVAL                         R9 3
      262 GETTABLEKS                       R9 R9 K8 ["Tag"]
      264 LOADK                            R10 K39 ["Role-Tooltip X-Fill"]
      265 SETTABLE                         R10 R8 R9
      266 DUPTABLE                         R9 K42 [{"Wrapper", "StyleLink"}]
      267 SETTABLEKS                       R5 R9 K40 ["Wrapper"]
      269 GETUPVAL                         R10 3
      270 GETTABLEKS                       R10 R10 K3 ["createElement"]
      272 LOADK                            R11 K41 ["StyleLink"]
      273 DUPTABLE                         R12 K44 [{"StyleSheet"}]
      274 GETTABLEKS                       R13 R0 K45 ["Design"]
      276 SETTABLEKS                       R13 R12 K43 ["StyleSheet"]
      278 CALL                             R10 2 1
      279 SETTABLEKS                       R10 R9 K41 ["StyleLink"]
      281 CALL                             R6 3 -1
      282 RETURN                           R6 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+4]
        2 GETIMPORT                        R1 K2 [task.wait]
        4 CALL                             R1 0 0
        5 JUMPBACK                         ; [-6]
        6 GETUPVAL                         R1 1
        7 JUMPIFNOT                        R1 ; [+2]
        8 GETUPVAL                         R1 1
        9 RETURN                           R1 1
       10 LOADB                            R1 1
       11 SETUPVAL                         R1 0
       12 GETUPVAL                         R3 2
       13 DUPTABLE                         R4 K14 [{["Id"], ["InitialEnabled"] = False, ["MinSize"], ["Modal"] = False, ["Tooltip"] = True, ["Resizable"] = True, ["Size"], ["Title"] = "Tooltip", ["ZIndex"]}]
       14 GETUPVAL                         R5 2
       15 SETTABLEKS                       R5 R4 K3 ["Id"]
       17 GETIMPORT                        R5 K17 [Vector2.new]
       19 LOADN                            R6 50
       20 LOADN                            R7 50
       21 CALL                             R5 2 1
       22 SETTABLEKS                       R5 R4 K6 ["MinSize"]
       24 GETIMPORT                        R5 K17 [Vector2.new]
       26 LOADN                            R6 220
       27 LOADN                            R7 224
       28 CALL                             R5 2 1
       29 SETTABLEKS                       R5 R4 K11 ["Size"]
       31 GETUPVAL                         R6 3
       32 CALL                             R6 0 1
       33 JUMPIFNOT                        R6 ; [+2]
       34 LOADN                            R5 300
       35 JUMP                             ; [+1]
       36 LOADN                            R5 100
       37 SETTABLEKS                       R5 R4 K13 ["ZIndex"]
       39 NAMECALL                         R1 R0 K18 ["CreateQWidgetPluginGui"]
       41 CALL                             R1 3 1
       42 SETUPVAL                         R1 1
       43 GETUPVAL                         R1 1
       44 GETIMPORT                        R2 K22 [Enum.ZIndexBehavior.Sibling]
       46 SETTABLEKS                       R2 R1 K20 ["ZIndexBehavior"]
       48 GETUPVAL                         R1 5
       49 GETTABLEKS                       R1 R1 K23 ["createRoot"]
       51 GETUPVAL                         R2 1
       52 CALL                             R1 1 1
       53 SETUPVAL                         R1 4
       54 GETUPVAL                         R1 6
       55 GETUPVAL                         R2 1
       56 SETTABLEKS                       R2 R1 K24 ["panel"]
       58 LOADB                            R1 0
       59 SETUPVAL                         R1 0
       60 GETUPVAL                         R1 1
       61 RETURN                           R1 1

PROTO_6:
        0 MOVE                             R2 R0
        1 JUMPIFNOT                        R2 ; [+8]
        2 LOADK                            R5 K0 ["Role-Menu"]
        3 NAMECALL                         R3 R2 K1 ["HasTag"]
        5 CALL                             R3 2 1
        6 JUMPIF                           R3 ; [+3]
        7 GETTABLEKS                       R2 R2 K2 ["Parent"]
        9 JUMPBACK                         ; [-9]
       10 JUMPIFNOT                        R0 ; [+6]
       11 JUMPIFNOT                        R2 ; [+5]
       12 LOADK                            R5 K3 ["GuiBase2d"]
       13 NAMECALL                         R3 R2 K4 ["IsA"]
       15 CALL                             R3 2 1
       16 JUMPIF                           R3 ; [+3]
       17 GETIMPORT                        R3 K7 [Vector2.zero]
       19 RETURN                           R3 1
       20 JUMPIFNOTEQKS                    R1 K8 ["Right"] ; [+29]
       22 GETTABLEKS                       R4 R2 K9 ["AbsolutePosition"]
       24 GETTABLEKS                       R4 R4 K10 ["X"]
       26 GETTABLEKS                       R5 R2 K11 ["AbsoluteSize"]
       28 GETTABLEKS                       R5 R5 K10 ["X"]
       30 ADD                              R3 R4 R5
       31 GETIMPORT                        R4 K13 [Vector2.new]
       33 GETTABLEKS                       R8 R0 K9 ["AbsolutePosition"]
       35 GETTABLEKS                       R8 R8 K10 ["X"]
       37 GETTABLEKS                       R9 R0 K11 ["AbsoluteSize"]
       39 GETTABLEKS                       R9 R9 K10 ["X"]
       41 ADD                              R7 R8 R9
       42 SUB                              R6 R3 R7
       43 FASTCALL1                        MATH_CEIL R6 ; [+2]
       44 GETIMPORT                        R5 K16 [math.ceil]
       46 CALL                             R5 1 1
       47 LOADN                            R6 0
       48 CALL                             R4 2 -1
       49 RETURN                           R4 -1
       50 JUMPIFNOTEQKS                    R1 K17 ["Left"] ; [+19]
       52 GETIMPORT                        R3 K13 [Vector2.new]
       54 GETTABLEKS                       R6 R2 K9 ["AbsolutePosition"]
       56 GETTABLEKS                       R6 R6 K10 ["X"]
       58 GETTABLEKS                       R7 R0 K9 ["AbsolutePosition"]
       60 GETTABLEKS                       R7 R7 K10 ["X"]
       62 SUB                              R5 R6 R7
       63 FASTCALL1                        MATH_FLOOR R5 ; [+2]
       64 GETIMPORT                        R4 K19 [math.floor]
       66 CALL                             R4 1 1
       67 LOADN                            R5 0
       68 CALL                             R3 2 -1
       69 RETURN                           R3 -1
       70 GETIMPORT                        R3 K7 [Vector2.zero]
       72 RETURN                           R3 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K0 ["SetSizeAsync"]
        5 CALL                             R1 3 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["uniqueTooltipId"]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOTEQ                      R0 R1 ; [+6]
        6 GETUPVAL                         R0 2
        7 GETUPVAL                         R2 3
        8 NAMECALL                         R0 R0 K1 ["ShowIfAttachedAsync"]
       10 CALL                             R0 2 0
       11 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 CALL                             R3 1 0
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["wrap"]
        6 NAMECALL                         R4 R0 K1 ["GetUri"]
        8 CALL                             R4 1 -1
        9 CALL                             R3 -1 1
       10 GETUPVAL                         R4 1
       11 GETTABLEKS                       R4 R4 K2 ["join"]
       13 MOVE                             R5 R3
       14 DUPTABLE                         R6 K6 [{["Category"] = "Panels", ["ItemId"]}]
       15 GETUPVAL                         R7 2
       16 SETTABLEKS                       R7 R6 K5 ["ItemId"]
       18 CALL                             R4 2 1
       19 LOADK                            R7 K4 ["Panels"]
       20 NAMECALL                         R5 R0 K7 ["GetPluginComponent"]
       22 CALL                             R5 2 1
       23 GETUPVAL                         R6 3
       24 GETUPVAL                         R8 4
       25 GETTABLEKS                       R8 R8 K8 ["createElement"]
       27 GETUPVAL                         R9 5
       28 GETUPVAL                         R10 6
       29 MOVE                             R11 R1
       30 DUPTABLE                         R12 K11 [{"Design", "OnResize"}]
       31 SETTABLEKS                       R2 R12 K9 ["Design"]
       33 NEWCLOSURE                       R13 P0
       34 CAPTURE                          VAL R5
       35 CAPTURE                          VAL R4
       36 SETTABLEKS                       R13 R12 K10 ["OnResize"]
       38 CALL                             R10 2 -1
       39 CALL                             R8 -1 -1
       40 NAMECALL                         R6 R6 K12 ["render"]
       42 CALL                             R6 -1 0
       43 GETIMPORT                        R6 K15 [Vector2.new]
       45 LOADN                            R7 0
       46 LOADN                            R8 1
       47 CALL                             R6 2 1
       48 GETIMPORT                        R7 K15 [Vector2.new]
       50 LOADN                            R8 0
       51 LOADN                            R9 0
       52 CALL                             R7 2 1
       53 GETTABLEKS                       R8 R1 K16 ["Location"]
       55 JUMPIFNOT                        R8 ; [+67]
       56 GETTABLEKS                       R8 R1 K16 ["Location"]
       58 JUMPIFNOTEQKS                    R8 K17 ["Above"] ; [+14]
       60 GETIMPORT                        R8 K15 [Vector2.new]
       62 LOADN                            R9 0
       63 LOADN                            R10 0
       64 CALL                             R8 2 1
       65 MOVE                             R6 R8
       66 GETIMPORT                        R8 K15 [Vector2.new]
       68 LOADN                            R9 0
       69 LOADN                            R10 1
       70 CALL                             R8 2 1
       71 MOVE                             R7 R8
       72 JUMP                             ; [+50]
       73 GETTABLEKS                       R8 R1 K16 ["Location"]
       75 JUMPIFNOTEQKS                    R8 K18 ["Below"] ; [+14]
       77 GETIMPORT                        R8 K15 [Vector2.new]
       79 LOADN                            R9 0
       80 LOADN                            R10 1
       81 CALL                             R8 2 1
       82 MOVE                             R6 R8
       83 GETIMPORT                        R8 K15 [Vector2.new]
       85 LOADN                            R9 0
       86 LOADN                            R10 0
       87 CALL                             R8 2 1
       88 MOVE                             R7 R8
       89 JUMP                             ; [+33]
       90 GETTABLEKS                       R8 R1 K16 ["Location"]
       92 JUMPIFNOTEQKS                    R8 K19 ["Left"] ; [+14]
       94 GETIMPORT                        R8 K15 [Vector2.new]
       96 LOADN                            R9 0
       97 LOADN                            R10 0
       98 CALL                             R8 2 1
       99 MOVE                             R6 R8
      100 GETIMPORT                        R8 K15 [Vector2.new]
      102 LOADN                            R9 1
      103 LOADN                            R10 0
      104 CALL                             R8 2 1
      105 MOVE                             R7 R8
      106 JUMP                             ; [+16]
      107 GETTABLEKS                       R8 R1 K16 ["Location"]
      109 JUMPIFNOTEQKS                    R8 K20 ["Right"] ; [+13]
      111 GETIMPORT                        R8 K15 [Vector2.new]
      113 LOADN                            R9 1
      114 LOADN                            R10 0
      115 CALL                             R8 2 1
      116 MOVE                             R6 R8
      117 GETIMPORT                        R8 K15 [Vector2.new]
      119 LOADN                            R9 0
      120 LOADN                            R10 0
      121 CALL                             R8 2 1
      122 MOVE                             R7 R8
      123 MOVE                             R10 R4
      124 DUPTABLE                         R11 K27 [{["TargetWidgetUri"], ["TargetAnchorPoint"], ["SubjectAnchorPoint"], ["Offset"], ["AutoHide"] = True}]
      125 GETTABLEKS                       R12 R1 K28 ["Uri"]
      127 SETTABLEKS                       R12 R11 K21 ["TargetWidgetUri"]
      129 SETTABLEKS                       R6 R11 K22 ["TargetAnchorPoint"]
      131 SETTABLEKS                       R7 R11 K23 ["SubjectAnchorPoint"]
      133 GETUPVAL                         R13 7
      134 CALL                             R13 0 1
      135 JUMPIFNOT                        R13 ; [+12]
      136 GETTABLEKS                       R13 R1 K29 ["ShowInMenu"]
      138 JUMPIFNOT                        R13 ; [+9]
      139 GETUPVAL                         R12 8
      140 GETTABLEKS                       R13 R1 K30 ["WidgetRef"]
      142 GETTABLEKS                       R13 R13 K31 ["current"]
      144 GETTABLEKS                       R14 R1 K16 ["Location"]
      146 CALL                             R12 2 1
      147 JUMP                             ; [+5]
      148 GETIMPORT                        R12 K15 [Vector2.new]
      150 LOADN                            R13 0
      151 LOADN                            R14 0
      152 CALL                             R12 2 1
      153 SETTABLEKS                       R12 R11 K24 ["Offset"]
      155 NAMECALL                         R8 R5 K32 ["SetAttachmentAsync"]
      157 CALL                             R8 3 0
      158 GETUPVAL                         R8 9
      159 GETTABLEKS                       R9 R8 K33 ["uniqueTooltipId"]
      161 ADDK                             R9 R9 K34 [1]
      162 SETTABLEKS                       R9 R8 K33 ["uniqueTooltipId"]
      164 GETUPVAL                         R8 9
      165 GETTABLEKS                       R8 R8 K33 ["uniqueTooltipId"]
      167 GETIMPORT                        R9 K37 [task.delay]
      169 GETUPVAL                         R10 9
      170 GETTABLEKS                       R10 R10 K38 ["showDelay"]
      172 NEWCLOSURE                       R11 P1
      173 CAPTURE                          UPVAL U9
      174 CAPTURE                          VAL R8
      175 CAPTURE                          VAL R5
      176 CAPTURE                          VAL R4
      177 CALL                             R9 2 -1
      178 RETURN                           R9 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["uniqueTooltipId"]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOTEQ                      R0 R1 ; [+12]
        6 GETUPVAL                         R0 2
        7 GETUPVAL                         R1 3
        8 CALL                             R0 1 1
        9 LOADB                            R1 0
       10 SETTABLEKS                       R1 R0 K1 ["Enabled"]
       12 GETUPVAL                         R1 4
       13 LOADNIL                          R3
       14 NAMECALL                         R1 R1 K2 ["render"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["uniqueTooltipId"]
        3 ADDK                             R2 R2 K1 [1]
        4 SETTABLEKS                       R2 R1 K0 ["uniqueTooltipId"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["uniqueTooltipId"]
        9 GETIMPORT                        R2 K4 [task.delay]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K5 ["hideDelay"]
       14 NEWCLOSURE                       R4 P0
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          VAL R1
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          VAL R0
       19 CAPTURE                          UPVAL U2
       20 CALL                             R2 2 0
       21 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+21]
        4 GETIMPORT                        R1 K3 [coroutine.status]
        6 GETTABLEKS                       R2 R0 K4 ["watcherThread"]
        8 CALL                             R1 1 1
        9 JUMPIFEQKS                       R1 K5 ["running"] ; [+6]
       11 GETIMPORT                        R1 K7 [coroutine.close]
       13 GETTABLEKS                       R2 R0 K4 ["watcherThread"]
       15 CALL                             R1 1 0
       16 GETTABLEKS                       R1 R0 K8 ["mouseTrackerInstance"]
       18 NAMECALL                         R1 R1 K9 ["Destroy"]
       20 CALL                             R1 1 0
       21 GETUPVAL                         R1 0
       22 LOADNIL                          R2
       23 SETTABLEKS                       R2 R1 K0 ["current"]
       25 GETUPVAL                         R1 1
       26 GETTABLEKS                       R1 R1 K0 ["current"]
       28 JUMPIFNOT                        R1 ; [+19]
       29 GETUPVAL                         R2 1
       30 GETTABLEKS                       R2 R2 K0 ["current"]
       32 FASTCALL1                        TYPE R2 ; [+2]
       33 GETIMPORT                        R1 K11 [type]
       35 CALL                             R1 1 1
       36 JUMPIFNOTEQKS                    R1 K12 ["thread"] ; [+11]
       38 GETIMPORT                        R1 K15 [task.cancel]
       40 GETUPVAL                         R2 1
       41 GETTABLEKS                       R2 R2 K0 ["current"]
       43 CALL                             R1 1 0
       44 GETUPVAL                         R1 1
       45 LOADNIL                          R2
       46 SETTABLEKS                       R2 R1 K0 ["current"]
       48 GETUPVAL                         R1 2
       49 GETTABLEKS                       R1 R1 K0 ["current"]
       51 JUMPIFNOT                        R1 ; [+29]
       52 GETUPVAL                         R1 2
       53 LOADB                            R2 0
       54 SETTABLEKS                       R2 R1 K0 ["current"]
       56 GETUPVAL                         R1 3
       57 NAMECALL                         R1 R1 K16 ["get"]
       59 CALL                             R1 1 1
       60 GETUPVAL                         R2 4
       61 GETTABLEKS                       R3 R2 K17 ["uniqueTooltipId"]
       63 ADDK                             R3 R3 K18 [1]
       64 SETTABLEKS                       R3 R2 K17 ["uniqueTooltipId"]
       66 GETUPVAL                         R2 4
       67 GETTABLEKS                       R2 R2 K17 ["uniqueTooltipId"]
       69 GETIMPORT                        R3 K20 [task.delay]
       71 GETUPVAL                         R4 4
       72 GETTABLEKS                       R4 R4 K21 ["hideDelay"]
       74 NEWCLOSURE                       R5 P0
       75 CAPTURE                          UPVAL U4
       76 CAPTURE                          VAL R2
       77 CAPTURE                          UPVAL U5
       78 CAPTURE                          VAL R1
       79 CAPTURE                          UPVAL U6
       80 CALL                             R3 2 0
       81 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["open"]
        2 JUMPIF                           R1 ; [+15]
        3 LOADB                            R1 0
        4 GETTABLEKS                       R2 R0 K1 ["closeTime"]
        6 JUMPIFEQKNIL                     R2 ; [+11]
        8 GETIMPORT                        R2 K4 [os.clock]
       10 CALL                             R2 0 1
       11 GETTABLEKS                       R4 R0 K1 ["closeTime"]
       13 ADDK                             R3 R4 K5 [0.5]
       14 JUMPIFLT                         R2 R3 ; [+2]
       16 LOADB                            R1 0 +1
       17 LOADB                            R1 1
       18 RETURN                           R1 1

PROTO_14:
        0 GETIMPORT                        R0 K2 [task.wait]
        2 CALL                             R0 0 1
        3 JUMPIFNOT                        R0 ; [+44]
        4 GETUPVAL                         R0 0
        5 LOADK                            R2 K3 ["RBX_MousePosition"]
        6 NAMECALL                         R0 R0 K4 ["GetAttribute"]
        8 CALL                             R0 2 1
        9 JUMPIFNOT                        R0 ; [+37]
       10 GETUPVAL                         R1 1
       11 JUMPIFNOT                        R1 ; [+35]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K5 ["Parent"]
       15 JUMPIFNOT                        R1 ; [+31]
       16 GETTABLEKS                       R1 R0 K6 ["X"]
       18 LOADN                            R2 0
       19 JUMPIFLT                         R1 R2 ; [+24]
       21 GETTABLEKS                       R1 R0 K6 ["X"]
       23 GETUPVAL                         R2 1
       24 GETTABLEKS                       R2 R2 K7 ["AbsoluteSize"]
       26 GETTABLEKS                       R2 R2 K6 ["X"]
       28 JUMPIFLT                         R2 R1 ; [+15]
       30 GETTABLEKS                       R1 R0 K8 ["Y"]
       32 LOADN                            R2 0
       33 JUMPIFLT                         R1 R2 ; [+10]
       35 GETTABLEKS                       R1 R0 K8 ["Y"]
       37 GETUPVAL                         R2 1
       38 GETTABLEKS                       R2 R2 K7 ["AbsoluteSize"]
       40 GETTABLEKS                       R2 R2 K8 ["Y"]
       42 JUMPIFNOTLT                      R2 R1 ; [+4]
       44 GETUPVAL                         R1 2
       45 CALL                             R1 0 0
       46 RETURN                           R0 0
       47 JUMPBACK                         ; [-48]
       48 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["disableAllTooltips"]
        8 JUMPIFNOT                        R0 ; [+1]
        9 RETURN                           R0 0
       10 GETUPVAL                         R0 2
       11 GETTABLEKS                       R0 R0 K2 ["Text"]
       13 JUMPIFNOT                        R0 ; [+7]
       14 GETUPVAL                         R1 2
       15 GETTABLEKS                       R1 R1 K2 ["Text"]
       17 JUMPIFNOTEQKS                    R1 K3 [""] ; [+2]
       19 LOADB                            R0 0 +1
       20 LOADB                            R0 1
       21 GETUPVAL                         R1 2
       22 GETTABLEKS                       R1 R1 K4 ["Title"]
       24 JUMPIFNOT                        R1 ; [+7]
       25 GETUPVAL                         R2 2
       26 GETTABLEKS                       R2 R2 K4 ["Title"]
       28 JUMPIFNOTEQKS                    R2 K3 [""] ; [+2]
       30 LOADB                            R1 0 +1
       31 LOADB                            R1 1
       32 JUMPIF                           R0 ; [+2]
       33 JUMPIF                           R1 ; [+1]
       34 RETURN                           R0 0
       35 DUPCLOSURE                       R2 K5 [PROTO_13]
       36 GETUPVAL                         R3 3
       37 CALL                             R3 0 1
       38 JUMPIFNOT                        R3 ; [+4]
       39 GETUPVAL                         R3 2
       40 GETTABLEKS                       R3 R3 K6 ["ShowInMenu"]
       42 JUMPIF                           R3 ; [+18]
       43 GETUPVAL                         R3 4
       44 GETUPVAL                         R4 5
       45 GETTABLEKS                       R4 R4 K7 ["menus"]
       47 MOVE                             R5 R2
       48 CALL                             R3 2 1
       49 JUMPIF                           R3 ; [+10]
       50 GETUPVAL                         R3 3
       51 CALL                             R3 0 1
       52 JUMPIFNOT                        R3 ; [+8]
       53 GETUPVAL                         R3 4
       54 GETUPVAL                         R4 5
       55 GETTABLEKS                       R4 R4 K8 ["tooltipMenus"]
       57 MOVE                             R5 R2
       58 CALL                             R3 2 1
       59 JUMPIFNOT                        R3 ; [+1]
       60 RETURN                           R0 0
       61 GETUPVAL                         R3 6
       62 NAMECALL                         R3 R3 K9 ["get"]
       64 CALL                             R3 1 1
       65 GETUPVAL                         R4 7
       66 NAMECALL                         R4 R4 K9 ["get"]
       68 CALL                             R4 1 1
       69 GETUPVAL                         R5 8
       70 GETUPVAL                         R6 9
       71 MOVE                             R7 R3
       72 GETUPVAL                         R8 2
       73 MOVE                             R9 R4
       74 CALL                             R6 3 1
       75 SETTABLEKS                       R6 R5 K0 ["current"]
       77 GETUPVAL                         R5 0
       78 LOADB                            R6 1
       79 SETTABLEKS                       R6 R5 K0 ["current"]
       81 GETUPVAL                         R5 2
       82 GETTABLEKS                       R5 R5 K10 ["WidgetRef"]
       84 JUMPIFNOT                        R5 ; [+40]
       85 GETUPVAL                         R5 2
       86 GETTABLEKS                       R5 R5 K10 ["WidgetRef"]
       88 GETTABLEKS                       R5 R5 K0 ["current"]
       90 JUMPIFNOT                        R5 ; [+34]
       91 LOADK                            R7 K11 ["MouseTracker"]
       92 NAMECALL                         R5 R3 K12 ["GetPluginComponent"]
       94 CALL                             R5 2 1
       95 GETUPVAL                         R8 2
       96 GETTABLEKS                       R8 R8 K13 ["Uri"]
       98 NAMECALL                         R6 R5 K14 ["RegisterMouseTrackingRelativeToWidgetAsync"]
      100 CALL                             R6 2 1
      101 GETUPVAL                         R7 2
      102 GETTABLEKS                       R7 R7 K10 ["WidgetRef"]
      104 GETTABLEKS                       R7 R7 K0 ["current"]
      106 GETIMPORT                        R8 K17 [coroutine.create]
      108 NEWCLOSURE                       R9 P1
      109 CAPTURE                          VAL R6
      110 CAPTURE                          VAL R7
      111 CAPTURE                          UPVAL U10
      112 CALL                             R8 1 1
      113 GETIMPORT                        R9 K19 [coroutine.resume]
      115 MOVE                             R10 R8
      116 CALL                             R9 1 0
      117 GETUPVAL                         R9 11
      118 DUPTABLE                         R10 K22 [{"mouseTrackerInstance", "watcherThread"}]
      119 SETTABLEKS                       R6 R10 K20 ["mouseTrackerInstance"]
      121 SETTABLEKS                       R8 R10 K21 ["watcherThread"]
      123 SETTABLEKS                       R10 R9 K0 ["current"]
      125 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["use"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 LOADB                            R4 0
       10 CALL                             R3 1 1
       11 GETUPVAL                         R4 2
       12 LOADNIL                          R5
       13 CALL                             R4 1 1
       14 NEWTABLE                         R5 0 6
       16 GETTABLEKS                       R6 R0 K1 ["Uri"]
       18 GETTABLEKS                       R7 R0 K2 ["Title"]
       20 GETTABLEKS                       R8 R0 K3 ["Icon"]
       22 GETTABLEKS                       R9 R0 K4 ["Text"]
       24 GETTABLEKS                       R10 R0 K5 ["WidgetRef"]
       26 GETTABLEKS                       R11 R0 K6 ["ShowInMenu"]
       28 SETLIST                          R5 R6 6 [1]
       30 GETUPVAL                         R6 2
       31 LOADNIL                          R7
       32 CALL                             R6 1 1
       33 GETUPVAL                         R7 3
       34 NEWCLOSURE                       R8 P0
       35 CAPTURE                          VAL R6
       36 CAPTURE                          VAL R4
       37 CAPTURE                          VAL R3
       38 CAPTURE                          VAL R1
       39 CAPTURE                          UPVAL U4
       40 CAPTURE                          UPVAL U5
       41 CAPTURE                          UPVAL U6
       42 MOVE                             R9 R5
       43 CALL                             R7 2 1
       44 GETUPVAL                         R8 3
       45 NEWCLOSURE                       R9 P1
       46 CAPTURE                          VAL R3
       47 CAPTURE                          UPVAL U4
       48 CAPTURE                          VAL R0
       49 CAPTURE                          UPVAL U7
       50 CAPTURE                          UPVAL U8
       51 CAPTURE                          UPVAL U9
       52 CAPTURE                          VAL R1
       53 CAPTURE                          VAL R2
       54 CAPTURE                          VAL R4
       55 CAPTURE                          UPVAL U10
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R6
       58 MOVE                             R10 R5
       59 CALL                             R8 2 1
       60 GETUPVAL                         R9 11
       61 NEWCLOSURE                       R10 P2
       62 CAPTURE                          VAL R7
       63 NEWTABLE                         R11 0 0
       65 CALL                             R9 2 0
       66 MOVE                             R9 R8
       67 MOVE                             R10 R7
       68 RETURN                           R9 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactRoblox"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["Dash"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R4 K11 ["join"]
       37 GETTABLEKS                       R6 R4 K12 ["some"]
       39 GETIMPORT                        R7 K5 [require]
       41 GETTABLEKS                       R8 R0 K6 ["Packages"]
       43 GETTABLEKS                       R8 R8 K13 ["StudioFoundation"]
       45 CALL                             R7 1 1
       46 GETTABLEKS                       R8 R7 K14 ["Util"]
       48 GETTABLEKS                       R8 R8 K15 ["StudioUri"]
       50 GETTABLEKS                       R9 R1 K16 ["useCallback"]
       52 GETTABLEKS                       R10 R1 K17 ["useEffect"]
       54 GETTABLEKS                       R11 R1 K18 ["useRef"]
       56 GETTABLEKS                       R12 R3 K19 ["ContextServices"]
       58 GETTABLEKS                       R13 R12 K20 ["Plugin"]
       60 GETTABLEKS                       R14 R12 K21 ["Design"]
       62 GETTABLEKS                       R15 R3 K14 ["Util"]
       64 GETTABLEKS                       R15 R15 K22 ["counter"]
       66 GETIMPORT                        R16 K5 [require]
       68 GETTABLEKS                       R17 R0 K23 ["Src"]
       70 GETTABLEKS                       R17 R17 K24 ["Hooks"]
       72 GETTABLEKS                       R17 R17 K25 ["MenuSettings"]
       74 CALL                             R16 1 1
       75 GETIMPORT                        R17 K5 [require]
       77 GETIMPORT                        R18 K1 [script]
       79 GETTABLEKS                       R18 R18 K26 ["Parent"]
       81 GETTABLEKS                       R18 R18 K27 ["TooltipSettings"]
       83 CALL                             R17 1 1
       84 GETIMPORT                        R18 K5 [require]
       86 GETTABLEKS                       R19 R0 K23 ["Src"]
       88 GETTABLEKS                       R19 R19 K28 ["SharedFlags"]
       90 GETTABLEKS                       R19 R19 K29 ["getFFlagRibbonMenuInMenuTooltips"]
       92 CALL                             R18 1 1
       93 GETIMPORT                        R19 K5 [require]
       95 GETTABLEKS                       R20 R0 K23 ["Src"]
       97 GETTABLEKS                       R20 R20 K14 ["Util"]
       99 GETTABLEKS                       R20 R20 K30 ["uriToTestId"]
      101 CALL                             R19 1 1
      102 DUPCLOSURE                       R20 K31 [PROTO_0]
      103 DUPCLOSURE                       R21 K32 [PROTO_1]
      104 DUPCLOSURE                       R22 K33 [PROTO_4]
      105 CAPTURE                          VAL R11
      106 CAPTURE                          VAL R15
      107 CAPTURE                          VAL R10
      108 CAPTURE                          VAL R1
      109 CAPTURE                          VAL R19
      110 LOADK                            R23 K34 ["Tooltip_%*"]
      111 GETIMPORT                        R25 K37 [math.random]
      113 CALL                             R25 0 1
      114 NAMECALL                         R23 R23 K38 ["format"]
      116 CALL                             R23 2 1
      117 LOADNIL                          R24
      118 LOADNIL                          R25
      119 LOADB                            R26 0
      120 NEWCLOSURE                       R27 P3
      121 CAPTURE                          REF R26
      122 CAPTURE                          REF R24
      123 CAPTURE                          VAL R23
      124 CAPTURE                          VAL R18
      125 CAPTURE                          REF R25
      126 CAPTURE                          VAL R2
      127 CAPTURE                          VAL R17
      128 DUPCLOSURE                       R28 K39 [PROTO_6]
      129 NEWCLOSURE                       R29 P5
      130 CAPTURE                          VAL R27
      131 CAPTURE                          VAL R8
      132 CAPTURE                          VAL R23
      133 CAPTURE                          REF R25
      134 CAPTURE                          VAL R1
      135 CAPTURE                          VAL R22
      136 CAPTURE                          VAL R5
      137 CAPTURE                          VAL R18
      138 CAPTURE                          VAL R28
      139 CAPTURE                          VAL R17
      140 NEWCLOSURE                       R30 P6
      141 CAPTURE                          VAL R17
      142 CAPTURE                          VAL R27
      143 CAPTURE                          REF R25
      144 NEWCLOSURE                       R31 P7
      145 CAPTURE                          VAL R13
      146 CAPTURE                          VAL R14
      147 CAPTURE                          VAL R11
      148 CAPTURE                          VAL R9
      149 CAPTURE                          VAL R17
      150 CAPTURE                          VAL R27
      151 CAPTURE                          REF R25
      152 CAPTURE                          VAL R18
      153 CAPTURE                          VAL R6
      154 CAPTURE                          VAL R16
      155 CAPTURE                          VAL R29
      156 CAPTURE                          VAL R10
      157 CLOSEUPVALS                      R24
      158 RETURN                           R31 1
