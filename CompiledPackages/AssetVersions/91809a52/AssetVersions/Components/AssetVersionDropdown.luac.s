PROTO_0:
        0 LOADB                            R4 0
        1 JUMPIFEQKNIL                     R0 ; [+7]
        3 GETTABLEKS                       R5 R0 K0 ["status"]
        5 JUMPIFEQKS                       R5 K1 ["loading"] ; [+2]
        7 LOADB                            R4 0 +1
        8 LOADB                            R4 1
        9 GETUPVAL                         R5 0
       10 CALL                             R5 0 1
       11 JUMPIFNOT                        R5 ; [+9]
       12 LOADB                            R5 0
       13 JUMPIFEQKNIL                     R0 ; [+7]
       15 GETTABLEKS                       R6 R0 K0 ["status"]
       17 JUMPIFEQKS                       R6 K2 ["error"] ; [+2]
       19 LOADB                            R5 0 +1
       20 LOADB                            R5 1
       21 NEWTABLE                         R6 0 1
       23 DUPTABLE                         R7 K4 [{"items"}]
       24 NEWTABLE                         R8 0 1
       26 DUPTABLE                         R9 K9 [{["id"] = "Reload", ["text"], ["isDisabled"]}]
       27 SETTABLEKS                       R3 R9 K7 ["text"]
       29 SETTABLEKS                       R4 R9 K8 ["isDisabled"]
       31 SETLIST                          R8 R9 1 [1]
       33 SETTABLEKS                       R8 R7 K3 ["items"]
       35 SETLIST                          R6 R7 1 [1]
       37 JUMPIFNOT                        R0 ; [+7]
       38 GETTABLEKS                       R8 R0 K0 ["status"]
       40 JUMPIFNOTEQKS                    R8 K10 ["ok"] ; [+4]
       42 GETTABLEKS                       R7 R0 K11 ["versions"]
       44 JUMP                             ; [+2]
       45 NEWTABLE                         R7 0 0
       47 GETUPVAL                         R8 1
       48 GETTABLEKS                       R8 R8 K12 ["getNewestVersion"]
       50 MOVE                             R9 R0
       51 CALL                             R8 1 1
       52 NEWTABLE                         R9 0 1
       54 DUPTABLE                         R10 K14 [{["id"] = "Latest", ["text"], ["isDisabled"]}]
       55 MOVE                             R12 R2
       56 JUMPIFNOT                        R8 ; [+6]
       57 LOADK                            R13 K15 [" (%*)"]
       58 MOVE                             R15 R8
       59 NAMECALL                         R13 R13 K16 ["format"]
       61 CALL                             R13 2 1
       62 JUMP                             ; [+1]
       63 LOADK                            R13 K17 [""]
       64 CONCAT                           R11 R12 R13
       65 SETTABLEKS                       R11 R10 K7 ["text"]
       67 SETTABLEKS                       R5 R10 K8 ["isDisabled"]
       69 SETLIST                          R9 R10 1 [1]
       71 LOADB                            R10 0
       72 MOVE                             R11 R7
       73 LOADNIL                          R12
       74 LOADNIL                          R13
       75 FORGPREP                         R11
       76 MOVE                             R16 R10
       77 JUMPIF                           R16 ; [+6]
       78 GETTABLEKS                       R17 R15 K18 ["number"]
       80 JUMPIFEQ                         R17 R1 ; [+2]
       82 LOADB                            R16 0 +1
       83 LOADB                            R16 1
       84 MOVE                             R10 R16
       85 DUPTABLE                         R18 K19 [{"id", "text"}]
       86 GETTABLEKS                       R19 R15 K18 ["number"]
       88 SETTABLEKS                       R19 R18 K5 ["id"]
       90 GETTABLEKS                       R20 R15 K18 ["number"]
       92 FASTCALL1                        TOSTRING R20 ; [+2]
       93 GETIMPORT                        R19 K21 [tostring]
       95 CALL                             R19 1 1
       96 SETTABLEKS                       R19 R18 K7 ["text"]
       98 FASTCALL2                        TABLE_INSERT R9 R18 ; [+4]
      100 MOVE                             R17 R9
      101 GETIMPORT                        R16 K24 [table.insert]
      103 CALL                             R16 2 0
      104 FORGLOOP                         R11 2 ; [-29]
      106 JUMPIFEQKNIL                     R1 ; [+18]
      108 JUMPIF                           R10 ; [+16]
      109 DUPTABLE                         R13 K19 [{"id", "text"}]
      110 SETTABLEKS                       R1 R13 K5 ["id"]
      112 FASTCALL1                        TOSTRING R1 ; [+3]
      113 MOVE                             R15 R1
      114 GETIMPORT                        R14 K21 [tostring]
      116 CALL                             R14 1 1
      117 SETTABLEKS                       R14 R13 K7 ["text"]
      119 FASTCALL2                        TABLE_INSERT R9 R13 ; [+4]
      121 MOVE                             R12 R9
      122 GETIMPORT                        R11 K24 [table.insert]
      124 CALL                             R11 2 0
      125 DUPTABLE                         R13 K4 [{"items"}]
      126 SETTABLEKS                       R9 R13 K3 ["items"]
      128 FASTCALL2                        TABLE_INSERT R6 R13 ; [+4]
      130 MOVE                             R12 R6
      131 GETIMPORT                        R11 K24 [table.insert]
      133 CALL                             R11 2 0
      134 RETURN                           R6 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+8]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 CALL                             R0 0 0
        8 GETUPVAL                         R0 0
        9 LOADNIL                          R1
       10 SETTABLEKS                       R1 R0 K0 ["current"]
       12 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+8]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K0 ["current"]
        7 CALL                             R1 0 0
        8 GETUPVAL                         R1 0
        9 LOADNIL                          R2
       10 SETTABLEKS                       R2 R1 K0 ["current"]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K1 ["retryLoad"]
       15 MOVE                             R2 R0
       16 CALL                             R1 1 0
       17 GETUPVAL                         R1 2
       18 GETTABLEKS                       R1 R1 K2 ["onReloaded"]
       20 JUMPIFNOT                        R1 ; [+17]
       21 GETUPVAL                         R1 3
       22 CALL                             R1 0 1
       23 JUMPIFNOT                        R1 ; [+14]
       24 GETUPVAL                         R1 0
       25 GETUPVAL                         R2 1
       26 GETTABLEKS                       R2 R2 K3 ["onFetched"]
       28 NEWTABLE                         R3 1 0
       30 LOADB                            R4 1
       31 SETTABLE                         R4 R3 R0
       32 GETUPVAL                         R4 2
       33 GETTABLEKS                       R4 R4 K2 ["onReloaded"]
       35 CALL                             R2 2 1
       36 SETTABLEKS                       R2 R1 K0 ["current"]
       38 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKNIL                  R1 ; [+2]
        3 RETURN                           R0 0
        4 JUMPIFNOTEQKS                    R0 K0 ["Reload"] ; [+5]
        6 GETUPVAL                         R1 1
        7 GETUPVAL                         R2 0
        8 CALL                             R1 1 0
        9 RETURN                           R0 0
       10 JUMPIFNOTEQKS                    R0 K1 ["Latest"] ; [+12]
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K2 ["onChanged"]
       15 LOADB                            R2 1
       16 GETUPVAL                         R3 3
       17 GETTABLEKS                       R3 R3 K3 ["buildContentId"]
       19 GETUPVAL                         R4 0
       20 CALL                             R3 1 -1
       21 CALL                             R1 -1 0
       22 RETURN                           R0 0
       23 FASTCALL1                        TYPEOF R0 ; [+3]
       24 MOVE                             R2 R0
       25 GETIMPORT                        R1 K5 [typeof]
       27 CALL                             R1 1 1
       28 JUMPIFNOTEQKS                    R1 K6 ["number"] ; [+12]
       30 GETUPVAL                         R1 2
       31 GETTABLEKS                       R1 R1 K2 ["onChanged"]
       33 LOADB                            R2 0
       34 GETUPVAL                         R3 3
       35 GETTABLEKS                       R3 R3 K3 ["buildContentId"]
       37 GETUPVAL                         R4 0
       38 MOVE                             R5 R0
       39 CALL                             R3 2 -1
       40 CALL                             R1 -1 0
       41 RETURN                           R0 0

PROTO_5:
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
       59 GETUPVAL                         R10 0
       60 GETTABLEKS                       R10 R10 K14 ["useRef"]
       62 LOADNIL                          R11
       63 CALL                             R10 1 1
       64 GETUPVAL                         R11 0
       65 GETTABLEKS                       R11 R11 K15 ["useEffect"]
       67 NEWCLOSURE                       R12 P0
       68 CAPTURE                          VAL R10
       69 NEWTABLE                         R13 0 2
       71 MOVE                             R14 R5
       72 MOVE                             R15 R1
       73 SETLIST                          R13 R14 2 [1]
       75 CALL                             R11 2 0
       76 NEWCLOSURE                       R11 P1
       77 CAPTURE                          VAL R10
       78 CAPTURE                          VAL R1
       79 CAPTURE                          VAL R0
       80 CAPTURE                          UPVAL U5
       81 GETUPVAL                         R12 6
       82 MOVE                             R13 R8
       83 MOVE                             R14 R6
       84 LOADK                            R17 K16 ["Studio"]
       85 LOADK                            R18 K17 ["AssetVersions"]
       86 LOADK                            R19 K18 ["Dropdown"]
       87 LOADK                            R20 K19 ["LatestVersion"]
       88 NAMECALL                         R15 R2 K20 ["getExternalText"]
       90 CALL                             R15 5 1
       91 LOADK                            R18 K16 ["Studio"]
       92 LOADK                            R19 K17 ["AssetVersions"]
       93 LOADK                            R20 K18 ["Dropdown"]
       94 LOADK                            R21 K21 ["ReloadVersions"]
       95 NAMECALL                         R16 R2 K20 ["getExternalText"]
       97 CALL                             R16 5 -1
       98 CALL                             R12 -1 1
       99 NEWCLOSURE                       R13 P2
      100 CAPTURE                          VAL R5
      101 CAPTURE                          VAL R11
      102 CAPTURE                          VAL R0
      103 CAPTURE                          UPVAL U4
      104 GETTABLEKS                       R14 R0 K22 ["size"]
      106 JUMPIF                           R14 ; [+3]
      107 GETUPVAL                         R14 7
      108 GETTABLEKS                       R14 R14 K23 ["Medium"]
      110 GETTABLEKS                       R16 R3 K24 ["Size"]
      112 GETUPVAL                         R18 8
      113 GETTABLE                         R17 R18 R14
      114 GETTABLE                         R15 R16 R17
      115 GETTABLEKS                       R16 R0 K25 ["isDisabled"]
      117 JUMPIF                           R16 ; [+4]
      118 JUMPIFEQKNIL                     R5 ; [+2]
      120 LOADB                            R16 0 +1
      121 LOADB                            R16 1
      122 JUMPIFEQKS                       R9 K26 ["error"] ; [+2]
      124 LOADB                            R17 0 +1
      125 LOADB                            R17 1
      126 JUMPIFNOTEQKS                    R9 K27 ["loading"] ; [+9]
      128 LOADK                            R20 K16 ["Studio"]
      129 LOADK                            R21 K17 ["AssetVersions"]
      130 LOADK                            R22 K18 ["Dropdown"]
      131 LOADK                            R23 K28 ["LoadingVersions"]
      132 NAMECALL                         R18 R2 K20 ["getExternalText"]
      134 CALL                             R18 5 1
      135 JUMP                             ; [+10]
      136 JUMPIFNOT                        R17 ; [+8]
      137 LOADK                            R20 K16 ["Studio"]
      138 LOADK                            R21 K17 ["AssetVersions"]
      139 LOADK                            R22 K18 ["Dropdown"]
      140 LOADK                            R23 K29 ["CouldNotLoadVersions"]
      141 NAMECALL                         R18 R2 K20 ["getExternalText"]
      143 CALL                             R18 5 1
      144 JUMP                             ; [+1]
      145 LOADNIL                          R18
      146 GETUPVAL                         R19 3
      147 GETTABLEKS                       R19 R19 K30 ["Utility"]
      149 GETTABLEKS                       R19 R19 K31 ["withCommonProps"]
      151 MOVE                             R20 R0
      152 DUPTABLE                         R21 K34 [{["Size"], ["tag"] = "col gap-xxsmall auto-y"}]
      153 GETIMPORT                        R22 K37 [UDim2.new]
      155 GETTABLEKS                       R23 R0 K38 ["width"]
      157 JUMPIF                           R23 ; [+1]
      158 GETUPVAL                         R23 9
      159 GETIMPORT                        R24 K40 [UDim.new]
      161 CALL                             R24 0 -1
      162 CALL                             R22 -1 1
      163 SETTABLEKS                       R22 R21 K24 ["Size"]
      165 CALL                             R19 2 1
      166 GETTABLEKS                       R21 R0 K41 ["testId"]
      168 JUMPIFNOT                        R21 ; [+7]
      169 LOADK                            R20 K42 ["%*--container"]
      170 GETTABLEKS                       R22 R0 K41 ["testId"]
      172 NAMECALL                         R20 R20 K43 ["format"]
      174 CALL                             R20 2 1
      175 JUMP                             ; [+1]
      176 LOADNIL                          R20
      177 SETTABLEKS                       R20 R19 K41 ["testId"]
      179 GETUPVAL                         R20 0
      180 GETTABLEKS                       R20 R20 K44 ["createElement"]
      182 GETUPVAL                         R21 3
      183 GETTABLEKS                       R21 R21 K45 ["View"]
      185 MOVE                             R22 R19
      186 DUPTABLE                         R23 K47 [{"Dropdown", "Hint"}]
      187 GETUPVAL                         R24 0
      188 GETTABLEKS                       R24 R24 K44 ["createElement"]
      190 GETUPVAL                         R25 3
      191 GETTABLEKS                       R25 R25 K18 ["Dropdown"]
      193 GETTABLEKS                       R25 R25 K48 ["Root"]
      195 DUPTABLE                         R26 K61 [{["size"], ["width"], ["variant"], ["label"], ["placeholder"], ["items"], ["value"], ["onItemChanged"], ["isDisabled"], ["hasError"], ["maxHeight"], ["selection"], ["selectionGroup"], ["LayoutOrder"] = 1, ["testId"]}]
      196 SETTABLEKS                       R14 R26 K22 ["size"]
      198 GETIMPORT                        R27 K40 [UDim.new]
      200 LOADN                            R28 1
      201 LOADN                            R29 0
      202 CALL                             R27 2 1
      203 SETTABLEKS                       R27 R26 K38 ["width"]
      205 GETTABLEKS                       R27 R0 K49 ["variant"]
      207 SETTABLEKS                       R27 R26 K49 ["variant"]
      209 GETTABLEKS                       R28 R0 K50 ["label"]
      211 ORK                              R27 R28 K62 [""]
      212 SETTABLEKS                       R27 R26 K50 ["label"]
      214 GETTABLEKS                       R27 R0 K51 ["placeholder"]
      216 SETTABLEKS                       R27 R26 K51 ["placeholder"]
      218 SETTABLEKS                       R12 R26 K52 ["items"]
      220 JUMPIFNOT                        R7 ; [+2]
      221 LOADK                            R27 K63 ["Latest"]
      222 JUMP                             ; [+1]
      223 MOVE                             R27 R6
      224 SETTABLEKS                       R27 R26 K53 ["value"]
      226 SETTABLEKS                       R13 R26 K54 ["onItemChanged"]
      228 SETTABLEKS                       R16 R26 K25 ["isDisabled"]
      230 SETTABLEKS                       R17 R26 K55 ["hasError"]
      232 GETTABLEKS                       R27 R0 K56 ["maxHeight"]
      234 JUMPIF                           R27 ; [+8]
      235 MULK                             R28 R15 K64 [10]
      236 LOADN                            R30 2
      237 GETTABLEKS                       R31 R3 K65 ["Padding"]
      239 GETTABLEKS                       R31 R31 K66 ["XSmall"]
      241 MUL                              R29 R30 R31
      242 ADD                              R27 R28 R29
      243 SETTABLEKS                       R27 R26 K56 ["maxHeight"]
      245 GETTABLEKS                       R27 R0 K57 ["selection"]
      247 SETTABLEKS                       R27 R26 K57 ["selection"]
      249 GETTABLEKS                       R27 R0 K58 ["selectionGroup"]
      251 SETTABLEKS                       R27 R26 K58 ["selectionGroup"]
      253 GETTABLEKS                       R27 R0 K41 ["testId"]
      255 SETTABLEKS                       R27 R26 K41 ["testId"]
      257 CALL                             R24 2 1
      258 SETTABLEKS                       R24 R23 K18 ["Dropdown"]
      260 JUMPIFNOT                        R18 ; [+43]
      261 GETUPVAL                         R24 0
      262 GETTABLEKS                       R24 R24 K44 ["createElement"]
      264 GETUPVAL                         R25 3
      265 GETTABLEKS                       R25 R25 K67 ["Text"]
      267 DUPTABLE                         R26 K69 [{["Text"], ["tag"], ["LayoutOrder"] = 2, ["testId"]}]
      268 SETTABLEKS                       R18 R26 K67 ["Text"]
      270 NEWTABLE                         R27 4 0
      272 LOADB                            R28 1
      273 SETTABLEKS                       R28 R27 K70 ["size-full-0 auto-y text-caption-small text-align-x-left text-truncate-end"]
      275 SETTABLEKS                       R17 R27 K71 ["content-action-alert"]
      277 MOVE                             R28 R16
      278 JUMPIFNOT                        R28 ; [+1]
      279 NOT                              R28 R17
      280 SETTABLEKS                       R28 R27 K72 ["content-muted"]
      282 NOT                              R28 R16
      283 JUMPIFNOT                        R28 ; [+1]
      284 NOT                              R28 R17
      285 SETTABLEKS                       R28 R27 K73 ["content-default"]
      287 SETTABLEKS                       R27 R26 K32 ["tag"]
      289 GETTABLEKS                       R28 R0 K41 ["testId"]
      291 JUMPIFNOT                        R28 ; [+7]
      292 LOADK                            R27 K74 ["%*--hint"]
      293 GETTABLEKS                       R29 R0 K41 ["testId"]
      295 NAMECALL                         R27 R27 K43 ["format"]
      297 CALL                             R27 2 1
      298 JUMP                             ; [+1]
      299 LOADNIL                          R27
      300 SETTABLEKS                       R27 R26 K41 ["testId"]
      302 CALL                             R24 2 1
      303 JUMP                             ; [+1]
      304 LOADNIL                          R24
      305 SETTABLEKS                       R24 R23 K46 ["Hint"]
      307 CALL                             R20 3 -1
      308 RETURN                           R20 -1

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
       47 GETIMPORT                        R7 K5 [require]
       49 GETTABLEKS                       R8 R0 K15 ["Flags"]
       51 GETTABLEKS                       R8 R8 K16 ["getFFlagEnableAssetVersionsInternalLibrary"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K19 [UDim.new]
       56 LOADN                            R9 0
       57 LOADN                            R10 400
       58 CALL                             R8 2 1
       59 GETTABLEKS                       R9 R3 K20 ["Enums"]
       61 GETTABLEKS                       R9 R9 K21 ["InputSize"]
       63 NEWTABLE                         R10 4 0
       65 GETTABLEKS                       R11 R9 K22 ["XSmall"]
       67 LOADK                            R12 K23 ["Size_600"]
       68 SETTABLE                         R12 R10 R11
       69 GETTABLEKS                       R11 R9 K24 ["Small"]
       71 LOADK                            R12 K25 ["Size_800"]
       72 SETTABLE                         R12 R10 R11
       73 GETTABLEKS                       R11 R9 K26 ["Medium"]
       75 LOADK                            R12 K27 ["Size_1000"]
       76 SETTABLE                         R12 R10 R11
       77 GETTABLEKS                       R11 R9 K28 ["Large"]
       79 LOADK                            R12 K29 ["Size_1200"]
       80 SETTABLE                         R12 R10 R11
       81 DUPCLOSURE                       R11 K30 [PROTO_0]
       82 CAPTURE                          VAL R7
       83 CAPTURE                          VAL R1
       84 DUPCLOSURE                       R12 K31 [PROTO_5]
       85 CAPTURE                          VAL R5
       86 CAPTURE                          VAL R2
       87 CAPTURE                          VAL R4
       88 CAPTURE                          VAL R3
       89 CAPTURE                          VAL R1
       90 CAPTURE                          VAL R7
       91 CAPTURE                          VAL R11
       92 CAPTURE                          VAL R9
       93 CAPTURE                          VAL R10
       94 CAPTURE                          VAL R8
       95 RETURN                           R12 1
