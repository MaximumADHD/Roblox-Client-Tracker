PROTO_0:
        0 LOADB                            R4 0
        1 JUMPIFEQKNIL                     R0 ; [+7]
        3 GETTABLEKS                       R5 R0 K0 ["status"]
        5 JUMPIFEQKS                       R5 K1 ["loading"] ; [+2]
        7 LOADB                            R4 0 +1
        8 LOADB                            R4 1
        9 NEWTABLE                         R5 0 1
       11 DUPTABLE                         R6 K3 [{"items"}]
       12 NEWTABLE                         R7 0 1
       14 DUPTABLE                         R8 K8 [{["id"] = "Reload", ["text"], ["isDisabled"]}]
       15 SETTABLEKS                       R3 R8 K6 ["text"]
       17 SETTABLEKS                       R4 R8 K7 ["isDisabled"]
       19 SETLIST                          R7 R8 1 [1]
       21 SETTABLEKS                       R7 R6 K2 ["items"]
       23 SETLIST                          R5 R6 1 [1]
       25 JUMPIFNOT                        R0 ; [+7]
       26 GETTABLEKS                       R7 R0 K0 ["status"]
       28 JUMPIFNOTEQKS                    R7 K9 ["ok"] ; [+4]
       30 GETTABLEKS                       R6 R0 K10 ["versions"]
       32 JUMP                             ; [+2]
       33 NEWTABLE                         R6 0 0
       35 NEWTABLE                         R7 0 1
       37 DUPTABLE                         R8 K12 [{["id"] = "Latest", ["text"]}]
       38 MOVE                             R10 R2
       39 LENGTH                           R12 R6
       40 LOADN                            R13 0
       41 JUMPIFNOTLT                      R13 R12 ; [+9]
       43 LOADK                            R11 K13 [" (%*)"]
       44 GETTABLEN                        R13 R6 1
       45 GETTABLEKS                       R13 R13 K14 ["number"]
       47 NAMECALL                         R11 R11 K15 ["format"]
       49 CALL                             R11 2 1
       50 JUMP                             ; [+1]
       51 LOADK                            R11 K16 [""]
       52 CONCAT                           R9 R10 R11
       53 SETTABLEKS                       R9 R8 K6 ["text"]
       55 SETLIST                          R7 R8 1 [1]
       57 LOADB                            R8 0
       58 MOVE                             R9 R6
       59 LOADNIL                          R10
       60 LOADNIL                          R11
       61 FORGPREP                         R9
       62 MOVE                             R14 R8
       63 JUMPIF                           R14 ; [+6]
       64 GETTABLEKS                       R15 R13 K14 ["number"]
       66 JUMPIFEQ                         R15 R1 ; [+2]
       68 LOADB                            R14 0 +1
       69 LOADB                            R14 1
       70 MOVE                             R8 R14
       71 DUPTABLE                         R16 K17 [{"id", "text"}]
       72 GETTABLEKS                       R17 R13 K14 ["number"]
       74 SETTABLEKS                       R17 R16 K4 ["id"]
       76 GETTABLEKS                       R18 R13 K14 ["number"]
       78 FASTCALL1                        TOSTRING R18 ; [+2]
       79 GETIMPORT                        R17 K19 [tostring]
       81 CALL                             R17 1 1
       82 SETTABLEKS                       R17 R16 K6 ["text"]
       84 FASTCALL2                        TABLE_INSERT R7 R16 ; [+4]
       86 MOVE                             R15 R7
       87 GETIMPORT                        R14 K22 [table.insert]
       89 CALL                             R14 2 0
       90 FORGLOOP                         R9 2 ; [-29]
       92 JUMPIFEQKNIL                     R1 ; [+18]
       94 JUMPIF                           R8 ; [+16]
       95 DUPTABLE                         R11 K17 [{"id", "text"}]
       96 SETTABLEKS                       R1 R11 K4 ["id"]
       98 FASTCALL1                        TOSTRING R1 ; [+3]
       99 MOVE                             R13 R1
      100 GETIMPORT                        R12 K19 [tostring]
      102 CALL                             R12 1 1
      103 SETTABLEKS                       R12 R11 K6 ["text"]
      105 FASTCALL2                        TABLE_INSERT R7 R11 ; [+4]
      107 MOVE                             R10 R7
      108 GETIMPORT                        R9 K22 [table.insert]
      110 CALL                             R9 2 0
      111 DUPTABLE                         R11 K3 [{"items"}]
      112 SETTABLEKS                       R7 R11 K2 ["items"]
      114 FASTCALL2                        TABLE_INSERT R5 R11 ; [+4]
      116 MOVE                             R10 R5
      117 GETIMPORT                        R9 K22 [table.insert]
      119 CALL                             R9 2 0
      120 RETURN                           R5 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKNIL                  R1 ; [+2]
        3 RETURN                           R0 0
        4 JUMPIFNOTEQKS                    R0 K0 ["Reload"] ; [+7]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["retryLoad"]
        9 GETUPVAL                         R2 0
       10 CALL                             R1 1 0
       11 RETURN                           R0 0
       12 JUMPIFNOTEQKS                    R0 K2 ["Latest"] ; [+12]
       14 GETUPVAL                         R1 2
       15 GETTABLEKS                       R1 R1 K3 ["onChanged"]
       17 LOADB                            R2 1
       18 GETUPVAL                         R3 3
       19 GETTABLEKS                       R3 R3 K4 ["buildContentId"]
       21 GETUPVAL                         R4 0
       22 CALL                             R3 1 -1
       23 CALL                             R1 -1 0
       24 RETURN                           R0 0
       25 FASTCALL1                        TYPEOF R0 ; [+3]
       26 MOVE                             R2 R0
       27 GETIMPORT                        R1 K6 [typeof]
       29 CALL                             R1 1 1
       30 JUMPIFNOTEQKS                    R1 K7 ["number"] ; [+12]
       32 GETUPVAL                         R1 2
       33 GETTABLEKS                       R1 R1 K3 ["onChanged"]
       35 LOADB                            R2 0
       36 GETUPVAL                         R3 3
       37 GETTABLEKS                       R3 R3 K4 ["buildContentId"]
       39 GETUPVAL                         R4 0
       40 MOVE                             R5 R0
       41 CALL                             R3 2 -1
       42 CALL                             R1 -1 0
       43 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["ContextServices"]
       10 GETTABLEKS                       R2 R2 K3 ["Localization"]
       12 NAMECALL                         R2 R2 K4 ["use"]
       14 CALL                             R2 1 1
       15 GETUPVAL                         R3 3
       16 GETTABLEKS                       R3 R3 K5 ["Hooks"]
       18 GETTABLEKS                       R3 R3 K6 ["useTokens"]
       20 CALL                             R3 0 1
       21 GETTABLEKS                       R5 R0 K7 ["contentId"]
       23 JUMPIFNOT                        R5 ; [+7]
       24 GETUPVAL                         R4 4
       25 GETTABLEKS                       R4 R4 K8 ["getAssetIdAndVersion"]
       27 GETTABLEKS                       R5 R0 K7 ["contentId"]
       29 CALL                             R4 1 1
       30 JUMP                             ; [+1]
       31 LOADNIL                          R4
       32 JUMPIFNOT                        R4 ; [+3]
       33 GETTABLEKS                       R5 R4 K9 ["assetId"]
       35 JUMP                             ; [+1]
       36 LOADNIL                          R5
       37 JUMPIFNOT                        R4 ; [+3]
       38 GETTABLEKS                       R6 R4 K10 ["version"]
       40 JUMP                             ; [+1]
       41 LOADNIL                          R6
       42 GETTABLEKS                       R7 R0 K11 ["isLatest"]
       44 JUMPIF                           R7 ; [+4]
       45 JUMPIFEQKNIL                     R6 ; [+2]
       47 LOADB                            R7 0 +1
       48 LOADB                            R7 1
       49 GETUPVAL                         R8 1
       50 GETTABLEKS                       R8 R8 K12 ["useAssetVersions"]
       52 MOVE                             R9 R5
       53 CALL                             R8 1 1
       54 JUMPIFNOT                        R8 ; [+3]
       55 GETTABLEKS                       R9 R8 K13 ["status"]
       57 JUMP                             ; [+1]
       58 LOADNIL                          R9
       59 GETUPVAL                         R10 5
       60 MOVE                             R11 R8
       61 MOVE                             R12 R6
       62 LOADK                            R15 K14 ["Studio"]
       63 LOADK                            R16 K15 ["AssetVersions"]
       64 LOADK                            R17 K16 ["Dropdown"]
       65 LOADK                            R18 K17 ["LatestVersion"]
       66 NAMECALL                         R13 R2 K18 ["getExternalText"]
       68 CALL                             R13 5 1
       69 LOADK                            R16 K14 ["Studio"]
       70 LOADK                            R17 K15 ["AssetVersions"]
       71 LOADK                            R18 K16 ["Dropdown"]
       72 LOADK                            R19 K19 ["ReloadVersions"]
       73 NAMECALL                         R14 R2 K18 ["getExternalText"]
       75 CALL                             R14 5 -1
       76 CALL                             R10 -1 1
       77 NEWCLOSURE                       R11 P0
       78 CAPTURE                          VAL R5
       79 CAPTURE                          VAL R1
       80 CAPTURE                          VAL R0
       81 CAPTURE                          UPVAL U4
       82 GETTABLEKS                       R12 R0 K20 ["size"]
       84 JUMPIF                           R12 ; [+3]
       85 GETUPVAL                         R12 6
       86 GETTABLEKS                       R12 R12 K21 ["Medium"]
       88 GETTABLEKS                       R14 R3 K22 ["Size"]
       90 GETUPVAL                         R16 7
       91 GETTABLE                         R15 R16 R12
       92 GETTABLE                         R13 R14 R15
       93 GETTABLEKS                       R14 R0 K23 ["isDisabled"]
       95 JUMPIF                           R14 ; [+4]
       96 JUMPIFEQKNIL                     R5 ; [+2]
       98 LOADB                            R14 0 +1
       99 LOADB                            R14 1
      100 JUMPIFEQKS                       R9 K24 ["error"] ; [+2]
      102 LOADB                            R15 0 +1
      103 LOADB                            R15 1
      104 JUMPIFNOTEQKS                    R9 K25 ["loading"] ; [+9]
      106 LOADK                            R18 K14 ["Studio"]
      107 LOADK                            R19 K15 ["AssetVersions"]
      108 LOADK                            R20 K16 ["Dropdown"]
      109 LOADK                            R21 K26 ["LoadingVersions"]
      110 NAMECALL                         R16 R2 K18 ["getExternalText"]
      112 CALL                             R16 5 1
      113 JUMP                             ; [+10]
      114 JUMPIFNOT                        R15 ; [+8]
      115 LOADK                            R18 K14 ["Studio"]
      116 LOADK                            R19 K15 ["AssetVersions"]
      117 LOADK                            R20 K16 ["Dropdown"]
      118 LOADK                            R21 K27 ["CouldNotLoadVersions"]
      119 NAMECALL                         R16 R2 K18 ["getExternalText"]
      121 CALL                             R16 5 1
      122 JUMP                             ; [+1]
      123 LOADNIL                          R16
      124 GETUPVAL                         R17 3
      125 GETTABLEKS                       R17 R17 K28 ["Utility"]
      127 GETTABLEKS                       R17 R17 K29 ["withCommonProps"]
      129 MOVE                             R18 R0
      130 DUPTABLE                         R19 K32 [{["Size"], ["tag"] = "col gap-xxsmall auto-y"}]
      131 GETIMPORT                        R20 K35 [UDim2.new]
      133 GETTABLEKS                       R21 R0 K36 ["width"]
      135 JUMPIF                           R21 ; [+1]
      136 GETUPVAL                         R21 8
      137 GETIMPORT                        R22 K38 [UDim.new]
      139 CALL                             R22 0 -1
      140 CALL                             R20 -1 1
      141 SETTABLEKS                       R20 R19 K22 ["Size"]
      143 CALL                             R17 2 1
      144 GETTABLEKS                       R19 R0 K39 ["testId"]
      146 JUMPIFNOT                        R19 ; [+7]
      147 LOADK                            R18 K40 ["%*--container"]
      148 GETTABLEKS                       R20 R0 K39 ["testId"]
      150 NAMECALL                         R18 R18 K41 ["format"]
      152 CALL                             R18 2 1
      153 JUMP                             ; [+1]
      154 LOADNIL                          R18
      155 SETTABLEKS                       R18 R17 K39 ["testId"]
      157 GETUPVAL                         R18 0
      158 GETTABLEKS                       R18 R18 K42 ["createElement"]
      160 GETUPVAL                         R19 3
      161 GETTABLEKS                       R19 R19 K43 ["View"]
      163 MOVE                             R20 R17
      164 DUPTABLE                         R21 K45 [{"Dropdown", "Hint"}]
      165 GETUPVAL                         R22 0
      166 GETTABLEKS                       R22 R22 K42 ["createElement"]
      168 GETUPVAL                         R23 3
      169 GETTABLEKS                       R23 R23 K16 ["Dropdown"]
      171 GETTABLEKS                       R23 R23 K46 ["Root"]
      173 DUPTABLE                         R24 K59 [{["size"], ["width"], ["variant"], ["label"], ["placeholder"], ["items"], ["value"], ["onItemChanged"], ["isDisabled"], ["hasError"], ["maxHeight"], ["selection"], ["selectionGroup"], ["LayoutOrder"] = 1, ["testId"]}]
      174 SETTABLEKS                       R12 R24 K20 ["size"]
      176 GETIMPORT                        R25 K38 [UDim.new]
      178 LOADN                            R26 1
      179 LOADN                            R27 0
      180 CALL                             R25 2 1
      181 SETTABLEKS                       R25 R24 K36 ["width"]
      183 GETTABLEKS                       R25 R0 K47 ["variant"]
      185 SETTABLEKS                       R25 R24 K47 ["variant"]
      187 GETTABLEKS                       R26 R0 K48 ["label"]
      189 ORK                              R25 R26 K60 [""]
      190 SETTABLEKS                       R25 R24 K48 ["label"]
      192 GETTABLEKS                       R25 R0 K49 ["placeholder"]
      194 SETTABLEKS                       R25 R24 K49 ["placeholder"]
      196 SETTABLEKS                       R10 R24 K50 ["items"]
      198 JUMPIFNOT                        R7 ; [+2]
      199 LOADK                            R25 K61 ["Latest"]
      200 JUMP                             ; [+1]
      201 MOVE                             R25 R6
      202 SETTABLEKS                       R25 R24 K51 ["value"]
      204 SETTABLEKS                       R11 R24 K52 ["onItemChanged"]
      206 SETTABLEKS                       R14 R24 K23 ["isDisabled"]
      208 SETTABLEKS                       R15 R24 K53 ["hasError"]
      210 GETTABLEKS                       R25 R0 K54 ["maxHeight"]
      212 JUMPIF                           R25 ; [+8]
      213 MULK                             R26 R13 K62 [10]
      214 LOADN                            R28 2
      215 GETTABLEKS                       R29 R3 K63 ["Padding"]
      217 GETTABLEKS                       R29 R29 K64 ["XSmall"]
      219 MUL                              R27 R28 R29
      220 ADD                              R25 R26 R27
      221 SETTABLEKS                       R25 R24 K54 ["maxHeight"]
      223 GETTABLEKS                       R25 R0 K55 ["selection"]
      225 SETTABLEKS                       R25 R24 K55 ["selection"]
      227 GETTABLEKS                       R25 R0 K56 ["selectionGroup"]
      229 SETTABLEKS                       R25 R24 K56 ["selectionGroup"]
      231 GETTABLEKS                       R25 R0 K39 ["testId"]
      233 SETTABLEKS                       R25 R24 K39 ["testId"]
      235 CALL                             R22 2 1
      236 SETTABLEKS                       R22 R21 K16 ["Dropdown"]
      238 JUMPIFNOT                        R16 ; [+43]
      239 GETUPVAL                         R22 0
      240 GETTABLEKS                       R22 R22 K42 ["createElement"]
      242 GETUPVAL                         R23 3
      243 GETTABLEKS                       R23 R23 K65 ["Text"]
      245 DUPTABLE                         R24 K67 [{["Text"], ["tag"], ["LayoutOrder"] = 2, ["testId"]}]
      246 SETTABLEKS                       R16 R24 K65 ["Text"]
      248 NEWTABLE                         R25 4 0
      250 LOADB                            R26 1
      251 SETTABLEKS                       R26 R25 K68 ["size-full-0 auto-y text-caption-small text-align-x-left text-truncate-end"]
      253 SETTABLEKS                       R15 R25 K69 ["content-action-alert"]
      255 MOVE                             R26 R14
      256 JUMPIFNOT                        R26 ; [+1]
      257 NOT                              R26 R15
      258 SETTABLEKS                       R26 R25 K70 ["content-muted"]
      260 NOT                              R26 R14
      261 JUMPIFNOT                        R26 ; [+1]
      262 NOT                              R26 R15
      263 SETTABLEKS                       R26 R25 K71 ["content-default"]
      265 SETTABLEKS                       R25 R24 K30 ["tag"]
      267 GETTABLEKS                       R26 R0 K39 ["testId"]
      269 JUMPIFNOT                        R26 ; [+7]
      270 LOADK                            R25 K72 ["%*--hint"]
      271 GETTABLEKS                       R27 R0 K39 ["testId"]
      273 NAMECALL                         R25 R25 K41 ["format"]
      275 CALL                             R25 2 1
      276 JUMP                             ; [+1]
      277 LOADNIL                          R25
      278 SETTABLEKS                       R25 R24 K39 ["testId"]
      280 CALL                             R22 2 1
      281 JUMP                             ; [+1]
      282 LOADNIL                          R22
      283 SETTABLEKS                       R22 R21 K44 ["Hint"]
      285 CALL                             R18 3 -1
      286 RETURN                           R18 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetVersions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetIdUtils"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Contexts"]
       18 GETTABLEKS                       R3 R3 K9 ["AssetVersionsContext"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Parent"]
       25 GETTABLEKS                       R4 R4 K11 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Parent"]
       32 GETTABLEKS                       R5 R5 K12 ["Framework"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K10 ["Parent"]
       39 GETTABLEKS                       R6 R6 K13 ["React"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K14 ["Types"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K17 [UDim.new]
       49 LOADN                            R8 0
       50 LOADN                            R9 400
       51 CALL                             R7 2 1
       52 GETTABLEKS                       R8 R3 K18 ["Enums"]
       54 GETTABLEKS                       R8 R8 K19 ["InputSize"]
       56 NEWTABLE                         R9 4 0
       58 GETTABLEKS                       R10 R8 K20 ["XSmall"]
       60 LOADK                            R11 K21 ["Size_600"]
       61 SETTABLE                         R11 R9 R10
       62 GETTABLEKS                       R10 R8 K22 ["Small"]
       64 LOADK                            R11 K23 ["Size_800"]
       65 SETTABLE                         R11 R9 R10
       66 GETTABLEKS                       R10 R8 K24 ["Medium"]
       68 LOADK                            R11 K25 ["Size_1000"]
       69 SETTABLE                         R11 R9 R10
       70 GETTABLEKS                       R10 R8 K26 ["Large"]
       72 LOADK                            R11 K27 ["Size_1200"]
       73 SETTABLE                         R11 R9 R10
       74 DUPCLOSURE                       R10 K28 [PROTO_0]
       75 DUPCLOSURE                       R11 K29 [PROTO_2]
       76 CAPTURE                          VAL R5
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R4
       79 CAPTURE                          VAL R3
       80 CAPTURE                          VAL R1
       81 CAPTURE                          VAL R10
       82 CAPTURE                          VAL R8
       83 CAPTURE                          VAL R9
       84 CAPTURE                          VAL R7
       85 RETURN                           R11 1
