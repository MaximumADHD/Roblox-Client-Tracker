PROTO_0:
        0 DUPTABLE                         R2 K4 [{"id", "text", "isDisabled", "trailing"}]
        1 SETTABLEKS                       R0 R2 K0 ["id"]
        3 SETTABLEKS                       R0 R2 K1 ["text"]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K5 ["None"]
        8 JUMPIFEQ                         R0 R4 ; [+2]
       10 LOADB                            R3 0 +1
       11 LOADB                            R3 1
       12 SETTABLEKS                       R3 R2 K2 ["isDisabled"]
       14 JUMPIFNOT                        R1 ; [+9]
       15 DUPTABLE                         R3 K9 [{["type"] = "Badge", ["text"], ["variant"]}]
       16 SETTABLEKS                       R1 R3 K1 ["text"]
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K10 ["Standard"]
       21 SETTABLEKS                       R4 R3 K8 ["variant"]
       23 JUMP                             ; [+1]
       24 LOADNIL                          R3
       25 SETTABLEKS                       R3 R2 K3 ["trailing"]
       27 RETURN                           R2 1

PROTO_1:
        0 NEWTABLE                         R0 0 7
        2 GETUPVAL                         R1 0
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["Critical"]
        6 GETUPVAL                         R3 2
        7 GETUPVAL                         R5 3
        8 GETTABLEKS                       R5 R5 K1 ["LogQuiet"]
       10 NAMECALL                         R3 R3 K2 ["FormatByKey"]
       12 CALL                             R3 2 -1
       13 CALL                             R1 -1 1
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K3 ["Error"]
       17 DUPTABLE                         R2 K9 [{["id"], ["text"], ["isDisabled"], ["trailing"] = }]
       18 SETTABLEKS                       R3 R2 K4 ["id"]
       20 SETTABLEKS                       R3 R2 K5 ["text"]
       22 GETUPVAL                         R5 1
       23 GETTABLEKS                       R5 R5 K10 ["None"]
       25 JUMPIFEQ                         R3 R5 ; [+2]
       27 LOADB                            R4 0 +1
       28 LOADB                            R4 1
       29 SETTABLEKS                       R4 R2 K6 ["isDisabled"]
       31 GETUPVAL                         R3 0
       32 GETUPVAL                         R4 1
       33 GETTABLEKS                       R4 R4 K11 ["Warning"]
       35 GETUPVAL                         R5 2
       36 GETUPVAL                         R7 3
       37 GETTABLEKS                       R7 R7 K12 ["LogDefault"]
       39 NAMECALL                         R5 R5 K2 ["FormatByKey"]
       41 CALL                             R5 2 -1
       42 CALL                             R3 -1 1
       43 GETUPVAL                         R5 1
       44 GETTABLEKS                       R5 R5 K13 ["Info"]
       46 DUPTABLE                         R4 K9 [{["id"], ["text"], ["isDisabled"], ["trailing"] = }]
       47 SETTABLEKS                       R5 R4 K4 ["id"]
       49 SETTABLEKS                       R5 R4 K5 ["text"]
       51 GETUPVAL                         R7 1
       52 GETTABLEKS                       R7 R7 K10 ["None"]
       54 JUMPIFEQ                         R5 R7 ; [+2]
       56 LOADB                            R6 0 +1
       57 LOADB                            R6 1
       58 SETTABLEKS                       R6 R4 K6 ["isDisabled"]
       60 GETUPVAL                         R6 1
       61 GETTABLEKS                       R6 R6 K14 ["Debug"]
       63 DUPTABLE                         R5 K9 [{["id"], ["text"], ["isDisabled"], ["trailing"] = }]
       64 SETTABLEKS                       R6 R5 K4 ["id"]
       66 SETTABLEKS                       R6 R5 K5 ["text"]
       68 GETUPVAL                         R8 1
       69 GETTABLEKS                       R8 R8 K10 ["None"]
       71 JUMPIFEQ                         R6 R8 ; [+2]
       73 LOADB                            R7 0 +1
       74 LOADB                            R7 1
       75 SETTABLEKS                       R7 R5 K6 ["isDisabled"]
       77 GETUPVAL                         R6 0
       78 GETUPVAL                         R7 1
       79 GETTABLEKS                       R7 R7 K15 ["Verbose"]
       81 GETUPVAL                         R8 2
       82 GETUPVAL                         R10 3
       83 GETTABLEKS                       R10 R10 K16 ["LogNoisy"]
       85 NAMECALL                         R8 R8 K2 ["FormatByKey"]
       87 CALL                             R8 2 -1
       88 CALL                             R6 -1 1
       89 GETUPVAL                         R7 0
       90 GETUPVAL                         R8 1
       91 GETTABLEKS                       R8 R8 K10 ["None"]
       93 GETUPVAL                         R9 2
       94 GETUPVAL                         R11 3
       95 GETTABLEKS                       R11 R11 K17 ["LogOff"]
       97 NAMECALL                         R9 R9 K2 ["FormatByKey"]
       99 CALL                             R9 2 -1
      100 CALL                             R7 -1 1
      101 SETLIST                          R0 R1 7 [1]
      103 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onChanged"]
        3 GETUPVAL                         R3 1
        4 NOT                              R2 R3
        5 FASTCALL1                        TOSTRING R2 ; [+2]
        6 GETIMPORT                        R1 K2 [tostring]
        8 CALL                             R1 1 1
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_3:
        0 FASTCALL1                        TOSTRING R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [tostring]
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["None"]
        8 JUMPIFNOTEQ                      R1 R2 ; [+2]
       10 RETURN                           R0 0
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K3 ["onChanged"]
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K4 ["FormatLogValue"]
       17 MOVE                             R4 R1
       18 GETUPVAL                         R5 3
       19 GETTABLEKS                       R5 R5 K5 ["channel"]
       21 CALL                             R3 2 -1
       22 CALL                             R2 -1 0
       23 RETURN                           R0 0

PROTO_4:
        0 LOADN                            R1 0
        1 JUMPIFLT                         R0 R1 ; [+7]
        3 LOADN                            R1 255
        4 JUMPIFLT                         R1 R0 ; [+4]
        6 MODK                             R1 R0 K0 [1]
        7 JUMPIFEQKN                       R1 K1 [0] ; [+2]
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K2 ["onChanged"]
       13 GETUPVAL                         R2 1
       14 GETTABLEKS                       R2 R2 K3 ["FormatLogValue"]
       16 GETUPVAL                         R3 2
       17 GETTABLEKS                       R3 R3 K4 ["severity"]
       19 MOVE                             R4 R0
       20 CALL                             R2 2 -1
       21 CALL                             R1 -1 0
       22 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onChanged"]
        3 FASTCALL1                        TOSTRING R0 ; [+3]
        4 MOVE                             R3 R0
        5 GETIMPORT                        R2 K2 [tostring]
        7 CALL                             R2 1 1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["value"]
        2 GETTABLEKS                       R2 R0 K1 ["valueType"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["FFlag"]
        7 JUMPIFNOTEQ                      R2 R3 ; [+42]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K3 ["CoerceValue"]
       12 GETTABLEKS                       R3 R0 K1 ["valueType"]
       14 MOVE                             R4 R1
       15 CALL                             R2 2 1
       16 GETUPVAL                         R3 2
       17 GETTABLEKS                       R3 R3 K4 ["createElement"]
       19 GETUPVAL                         R4 3
       20 DUPTABLE                         R5 K11 [{"text", "isChecked", "size", "onActivated", "LayoutOrder", "testId"}]
       21 FASTCALL1                        TOSTRING R2 ; [+3]
       22 MOVE                             R7 R2
       23 GETIMPORT                        R6 K13 [tostring]
       25 CALL                             R6 1 1
       26 SETTABLEKS                       R6 R5 K5 ["text"]
       28 SETTABLEKS                       R2 R5 K6 ["isChecked"]
       30 GETUPVAL                         R6 4
       31 GETTABLEKS                       R6 R6 K14 ["Small"]
       33 SETTABLEKS                       R6 R5 K7 ["size"]
       35 NEWCLOSURE                       R6 P0
       36 CAPTURE                          VAL R0
       37 CAPTURE                          VAL R2
       38 SETTABLEKS                       R6 R5 K8 ["onActivated"]
       40 GETTABLEKS                       R6 R0 K9 ["LayoutOrder"]
       42 SETTABLEKS                       R6 R5 K9 ["LayoutOrder"]
       44 GETTABLEKS                       R6 R0 K10 ["testId"]
       46 SETTABLEKS                       R6 R5 K10 ["testId"]
       48 CALL                             R3 2 -1
       49 RETURN                           R3 -1
       50 GETTABLEKS                       R2 R0 K1 ["valueType"]
       52 GETUPVAL                         R3 0
       53 GETTABLEKS                       R3 R3 K15 ["FLog"]
       55 JUMPIFNOTEQ                      R2 R3 ; [+138]
       57 GETUPVAL                         R2 1
       58 GETTABLEKS                       R2 R2 K16 ["ParseLogValue"]
       60 MOVE                             R3 R1
       61 CALL                             R2 1 1
       62 LOADK                            R5 K17 ["FLog value must be a severity, a channel, or both: %*"]
       63 MOVE                             R7 R1
       64 NAMECALL                         R5 R5 K18 ["format"]
       66 CALL                             R5 2 1
       67 FASTCALL2                        ASSERT R2 R5 ; [+4]
       69 MOVE                             R4 R2
       70 GETIMPORT                        R3 K20 [assert]
       72 CALL                             R3 2 0
       73 GETUPVAL                         R3 2
       74 GETTABLEKS                       R3 R3 K4 ["createElement"]
       76 GETUPVAL                         R4 5
       77 DUPTABLE                         R5 K23 [{["tag"] = "row gap-xsmall align-y-center size-full-full", ["LayoutOrder"], ["testId"]}]
       78 GETTABLEKS                       R6 R0 K9 ["LayoutOrder"]
       80 SETTABLEKS                       R6 R5 K9 ["LayoutOrder"]
       82 GETTABLEKS                       R6 R0 K10 ["testId"]
       84 SETTABLEKS                       R6 R5 K10 ["testId"]
       86 DUPTABLE                         R6 K26 [{"Severity", "Channel"}]
       87 GETUPVAL                         R7 2
       88 GETTABLEKS                       R7 R7 K4 ["createElement"]
       90 GETUPVAL                         R8 5
       91 DUPTABLE                         R9 K29 [{["tag"] = "grow size-0-full align-y-center", ["LayoutOrder"] = 1}]
       92 DUPTABLE                         R10 K31 [{"Input"}]
       93 GETUPVAL                         R11 2
       94 GETTABLEKS                       R11 R11 K4 ["createElement"]
       96 GETUPVAL                         R12 6
       97 DUPTABLE                         R13 K38 [{["items"], [2], ["label"] = "", ["size"], ["variant"], ["width"], ["onItemChanged"], ["testId"]}]
       98 GETUPVAL                         R14 7
       99 CALL                             R14 0 1
      100 SETTABLEKS                       R14 R13 K32 ["items"]
      102 GETTABLEKS                       R14 R2 K39 ["severity"]
      104 SETTABLEKS                       R14 R13 K0 ["value"]
      106 GETUPVAL                         R14 8
      107 GETTABLEKS                       R14 R14 K40 ["XSmall"]
      109 SETTABLEKS                       R14 R13 K7 ["size"]
      111 GETUPVAL                         R14 9
      112 GETTABLEKS                       R14 R14 K41 ["Standard"]
      114 SETTABLEKS                       R14 R13 K35 ["variant"]
      116 GETIMPORT                        R14 K44 [UDim.new]
      118 LOADN                            R15 1
      119 LOADN                            R16 0
      120 CALL                             R14 2 1
      121 SETTABLEKS                       R14 R13 K36 ["width"]
      123 NEWCLOSURE                       R14 P1
      124 CAPTURE                          UPVAL U10
      125 CAPTURE                          VAL R0
      126 CAPTURE                          UPVAL U1
      127 CAPTURE                          VAL R2
      128 SETTABLEKS                       R14 R13 K37 ["onItemChanged"]
      130 GETTABLEKS                       R15 R0 K10 ["testId"]
      132 JUMPIFNOT                        R15 ; [+7]
      133 LOADK                            R14 K45 ["%*-severity"]
      134 GETTABLEKS                       R16 R0 K10 ["testId"]
      136 NAMECALL                         R14 R14 K18 ["format"]
      138 CALL                             R14 2 1
      139 JUMP                             ; [+1]
      140 LOADNIL                          R14
      141 SETTABLEKS                       R14 R13 K10 ["testId"]
      143 CALL                             R11 2 1
      144 SETTABLEKS                       R11 R10 K30 ["Input"]
      146 CALL                             R7 3 1
      147 SETTABLEKS                       R7 R6 K24 ["Severity"]
      149 GETUPVAL                         R7 2
      150 GETTABLEKS                       R7 R7 K4 ["createElement"]
      152 GETUPVAL                         R8 11
      153 DUPTABLE                         R9 K56 [{[1], ["size"], ["label"] = "", ["hasControls"] = True, ["width"], ["minimum"] = 0, ["maximum"] = 255, ["precision"] = 0, ["step"] = 1, ["onChanged"], ["LayoutOrder"] = 2, ["testId"]}]
      154 GETTABLEKS                       R10 R2 K57 ["channel"]
      156 SETTABLEKS                       R10 R9 K0 ["value"]
      158 GETUPVAL                         R10 8
      159 GETTABLEKS                       R10 R10 K40 ["XSmall"]
      161 SETTABLEKS                       R10 R9 K7 ["size"]
      163 GETIMPORT                        R10 K44 [UDim.new]
      165 LOADN                            R11 0
      166 LOADN                            R12 96
      167 CALL                             R10 2 1
      168 SETTABLEKS                       R10 R9 K36 ["width"]
      170 NEWCLOSURE                       R10 P2
      171 CAPTURE                          VAL R0
      172 CAPTURE                          UPVAL U1
      173 CAPTURE                          VAL R2
      174 SETTABLEKS                       R10 R9 K54 ["onChanged"]
      176 GETTABLEKS                       R11 R0 K10 ["testId"]
      178 JUMPIFNOT                        R11 ; [+7]
      179 LOADK                            R10 K58 ["%*-channel"]
      180 GETTABLEKS                       R12 R0 K10 ["testId"]
      182 NAMECALL                         R10 R10 K18 ["format"]
      184 CALL                             R10 2 1
      185 JUMP                             ; [+1]
      186 LOADNIL                          R10
      187 SETTABLEKS                       R10 R9 K10 ["testId"]
      189 CALL                             R7 2 1
      190 SETTABLEKS                       R7 R6 K25 ["Channel"]
      192 CALL                             R3 3 -1
      193 RETURN                           R3 -1
      194 GETTABLEKS                       R2 R0 K1 ["valueType"]
      196 GETUPVAL                         R3 0
      197 GETTABLEKS                       R3 R3 K59 ["FString"]
      199 JUMPIFNOTEQ                      R2 R3 ; [+49]
      201 FASTCALL1                        TYPE R1 ; [+3]
      202 MOVE                             R5 R1
      203 GETIMPORT                        R4 K61 [type]
      205 CALL                             R4 1 1
      206 JUMPIFEQKS                       R4 K62 ["string"] ; [+2]
      208 LOADB                            R3 0 +1
      209 LOADB                            R3 1
      210 FASTCALL2K                       ASSERT R3 K63 ; [+4]
      212 LOADK                            R4 K63 ["FString value must be a string"]
      213 GETIMPORT                        R2 K20 [assert]
      215 CALL                             R2 2 0
      216 GETUPVAL                         R2 2
      217 GETTABLEKS                       R2 R2 K4 ["createElement"]
      219 GETUPVAL                         R3 12
      220 DUPTABLE                         R4 K64 [{["text"], ["size"], ["width"], ["label"] = "", ["onChanged"], ["LayoutOrder"], ["testId"]}]
      221 SETTABLEKS                       R1 R4 K5 ["text"]
      223 GETUPVAL                         R5 8
      224 GETTABLEKS                       R5 R5 K40 ["XSmall"]
      226 SETTABLEKS                       R5 R4 K7 ["size"]
      228 GETIMPORT                        R5 K44 [UDim.new]
      230 LOADN                            R6 1
      231 LOADN                            R7 0
      232 CALL                             R5 2 1
      233 SETTABLEKS                       R5 R4 K36 ["width"]
      235 GETTABLEKS                       R5 R0 K54 ["onChanged"]
      237 SETTABLEKS                       R5 R4 K54 ["onChanged"]
      239 GETTABLEKS                       R5 R0 K9 ["LayoutOrder"]
      241 SETTABLEKS                       R5 R4 K9 ["LayoutOrder"]
      243 GETTABLEKS                       R5 R0 K10 ["testId"]
      245 SETTABLEKS                       R5 R4 K10 ["testId"]
      247 CALL                             R2 2 -1
      248 RETURN                           R2 -1
      249 GETTABLEKS                       R2 R0 K1 ["valueType"]
      251 GETUPVAL                         R3 0
      252 GETTABLEKS                       R3 R3 K65 ["FInt"]
      254 JUMPIFNOTEQ                      R2 R3 ; [+52]
      256 FASTCALL1                        TONUMBER R1 ; [+3]
      257 MOVE                             R3 R1
      258 GETIMPORT                        R2 K67 [tonumber]
      260 CALL                             R2 1 1
      261 MOVE                             R4 R2
      262 JUMPIFNOT                        R4 ; [+5]
      263 MODK                             R5 R2 K28 [1]
      264 JUMPIFEQKN                       R5 K49 [0] ; [+2]
      266 LOADB                            R4 0 +1
      267 LOADB                            R4 1
      268 FASTCALL2K                       ASSERT R4 K68 ; [+4]
      270 LOADK                            R5 K68 ["FInt value must be an integer"]
      271 GETIMPORT                        R3 K20 [assert]
      273 CALL                             R3 2 0
      274 GETUPVAL                         R3 2
      275 GETTABLEKS                       R3 R3 K4 ["createElement"]
      277 GETUPVAL                         R4 11
      278 DUPTABLE                         R5 K69 [{[1], ["size"], ["label"] = "", ["hasControls"] = True, ["width"], ["step"] = 1, ["precision"] = 0, ["onChanged"], ["LayoutOrder"], ["testId"]}]
      279 SETTABLEKS                       R2 R5 K0 ["value"]
      281 GETUPVAL                         R6 8
      282 GETTABLEKS                       R6 R6 K40 ["XSmall"]
      284 SETTABLEKS                       R6 R5 K7 ["size"]
      286 GETIMPORT                        R6 K44 [UDim.new]
      288 LOADK                            R7 K70 [0.75]
      289 LOADN                            R8 0
      290 CALL                             R6 2 1
      291 SETTABLEKS                       R6 R5 K36 ["width"]
      293 NEWCLOSURE                       R6 P3
      294 CAPTURE                          VAL R0
      295 SETTABLEKS                       R6 R5 K54 ["onChanged"]
      297 GETTABLEKS                       R6 R0 K9 ["LayoutOrder"]
      299 SETTABLEKS                       R6 R5 K9 ["LayoutOrder"]
      301 GETTABLEKS                       R6 R0 K10 ["testId"]
      303 SETTABLEKS                       R6 R5 K10 ["testId"]
      305 CALL                             R3 2 -1
      306 RETURN                           R3 -1
      307 GETIMPORT                        R2 K72 [error]
      309 LOADK                            R3 K73 ["Unknown FlagValueType"]
      310 CALL                             R2 1 0
      311 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FlagEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Foundation"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R3 K9 ["Dropdown"]
       21 GETTABLEKS                       R4 R4 K10 ["Root"]
       23 GETTABLEKS                       R5 R3 K11 ["NumberInput"]
       25 GETTABLEKS                       R6 R3 K12 ["TextInput"]
       27 GETTABLEKS                       R7 R3 K13 ["View"]
       29 GETTABLEKS                       R8 R3 K14 ["Chip"]
       31 GETTABLEKS                       R9 R3 K15 ["Enums"]
       33 GETTABLEKS                       R9 R9 K16 ["BadgeVariant"]
       35 GETTABLEKS                       R10 R3 K15 ["Enums"]
       37 GETTABLEKS                       R10 R10 K17 ["ChipSize"]
       39 GETTABLEKS                       R11 R3 K15 ["Enums"]
       41 GETTABLEKS                       R11 R11 K18 ["InputSize"]
       43 GETTABLEKS                       R12 R3 K15 ["Enums"]
       45 GETTABLEKS                       R12 R12 K19 ["InputVariant"]
       47 GETIMPORT                        R13 K6 [require]
       49 GETTABLEKS                       R14 R0 K15 ["Enums"]
       51 GETTABLEKS                       R14 R14 K20 ["FLogValue"]
       53 CALL                             R13 1 1
       54 GETIMPORT                        R14 K6 [require]
       56 GETTABLEKS                       R15 R0 K21 ["Util"]
       58 GETTABLEKS                       R15 R15 K22 ["Localization"]
       60 GETTABLEKS                       R15 R15 K23 ["Translator"]
       62 CALL                             R14 1 1
       63 GETIMPORT                        R15 K6 [require]
       65 GETTABLEKS                       R16 R0 K21 ["Util"]
       67 GETTABLEKS                       R16 R16 K22 ["Localization"]
       69 GETTABLEKS                       R16 R16 K24 ["Constants"]
       71 CALL                             R15 1 1
       72 GETIMPORT                        R16 K6 [require]
       74 GETTABLEKS                       R17 R0 K25 ["FlagUtils"]
       76 CALL                             R16 1 1
       77 GETIMPORT                        R17 K6 [require]
       79 GETTABLEKS                       R18 R0 K15 ["Enums"]
       81 GETTABLEKS                       R18 R18 K26 ["FlagValueType"]
       83 CALL                             R17 1 1
       84 DUPCLOSURE                       R18 K27 [PROTO_0]
       85 CAPTURE                          VAL R13
       86 CAPTURE                          VAL R9
       87 DUPCLOSURE                       R19 K28 [PROTO_1]
       88 CAPTURE                          VAL R18
       89 CAPTURE                          VAL R13
       90 CAPTURE                          VAL R14
       91 CAPTURE                          VAL R15
       92 DUPCLOSURE                       R20 K29 [PROTO_6]
       93 CAPTURE                          VAL R17
       94 CAPTURE                          VAL R16
       95 CAPTURE                          VAL R2
       96 CAPTURE                          VAL R8
       97 CAPTURE                          VAL R10
       98 CAPTURE                          VAL R7
       99 CAPTURE                          VAL R4
      100 CAPTURE                          VAL R19
      101 CAPTURE                          VAL R11
      102 CAPTURE                          VAL R12
      103 CAPTURE                          VAL R13
      104 CAPTURE                          VAL R5
      105 CAPTURE                          VAL R6
      106 GETTABLEKS                       R21 R2 K30 ["memo"]
      108 MOVE                             R22 R20
      109 CALL                             R21 1 -1
      110 RETURN                           R21 -1
