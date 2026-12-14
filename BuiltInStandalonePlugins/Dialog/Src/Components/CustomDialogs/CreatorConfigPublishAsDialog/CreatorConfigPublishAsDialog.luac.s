PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSelect"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["GameId"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["universe"]
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["Hooks"]
        7 GETTABLEKS                       R3 R3 K2 ["useTokens"]
        9 CALL                             R3 0 1
       10 GETTABLEKS                       R5 R1 K3 ["PrivacyType"]
       12 JUMPIFEQKS                       R5 K4 ["Public"] ; [+2]
       14 LOADB                            R4 0 +1
       15 LOADB                            R4 1
       16 JUMPIFNOT                        R4 ; [+7]
       17 GETTABLEKS                       R5 R3 K5 ["Color"]
       19 GETTABLEKS                       R5 R5 K6 ["System"]
       21 GETTABLEKS                       R5 R5 K7 ["Success"]
       23 JUMP                             ; [+1]
       24 LOADNIL                          R5
       25 GETUPVAL                         R6 2
       26 GETTABLEKS                       R6 R6 K8 ["createElement"]
       28 GETUPVAL                         R7 3
       29 DUPTABLE                         R8 K14 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y", ["Size"], ["onActivated"], ["stateLayer"]}]
       30 GETIMPORT                        R9 K17 [UDim2.fromOffset]
       32 LOADN                            R10 640
       33 LOADN                            R11 0
       34 CALL                             R9 2 1
       35 SETTABLEKS                       R9 R8 K11 ["Size"]
       37 NEWCLOSURE                       R9 P0
       38 CAPTURE                          VAL R0
       39 CAPTURE                          VAL R1
       40 SETTABLEKS                       R9 R8 K12 ["onActivated"]
       42 DUPTABLE                         R9 K19 [{"affordance"}]
       43 GETUPVAL                         R10 4
       44 GETTABLEKS                       R10 R10 K20 ["None"]
       46 SETTABLEKS                       R10 R9 K18 ["affordance"]
       48 SETTABLEKS                       R9 R8 K13 ["stateLayer"]
       50 DUPTABLE                         R9 K24 [{"RadioButton", "UniverseIcon", "TextColumn"}]
       51 GETUPVAL                         R10 2
       52 GETTABLEKS                       R10 R10 K8 ["createElement"]
       54 GETUPVAL                         R11 5
       55 GETTABLEKS                       R11 R11 K25 ["Item"]
       57 DUPTABLE                         R12 K31 [{["LayoutOrder"], ["value"], ["size"], ["label"] = ""}]
       58 MOVE                             R13 R2
       59 CALL                             R13 0 1
       60 SETTABLEKS                       R13 R12 K26 ["LayoutOrder"]
       62 GETTABLEKS                       R14 R1 K32 ["GameId"]
       64 FASTCALL1                        TOSTRING R14 ; [+2]
       65 GETIMPORT                        R13 K34 [tostring]
       67 CALL                             R13 1 1
       68 SETTABLEKS                       R13 R12 K27 ["value"]
       70 GETUPVAL                         R13 6
       71 GETTABLEKS                       R13 R13 K35 ["Small"]
       73 SETTABLEKS                       R13 R12 K28 ["size"]
       75 CALL                             R10 2 1
       76 SETTABLEKS                       R10 R9 K21 ["RadioButton"]
       78 GETUPVAL                         R10 2
       79 GETTABLEKS                       R10 R10 K8 ["createElement"]
       81 GETUPVAL                         R11 7
       82 DUPTABLE                         R12 K38 [{["LayoutOrder"], ["tag"] = "radius-small", ["Image"], ["Size"]}]
       83 MOVE                             R13 R2
       84 CALL                             R13 0 1
       85 SETTABLEKS                       R13 R12 K26 ["LayoutOrder"]
       87 GETTABLEKS                       R13 R1 K39 ["Icon"]
       89 SETTABLEKS                       R13 R12 K37 ["Image"]
       91 GETIMPORT                        R13 K17 [UDim2.fromOffset]
       93 LOADN                            R14 32
       94 LOADN                            R15 32
       95 CALL                             R13 2 1
       96 SETTABLEKS                       R13 R12 K11 ["Size"]
       98 CALL                             R10 2 1
       99 SETTABLEKS                       R10 R9 K22 ["UniverseIcon"]
      101 GETUPVAL                         R10 2
      102 GETTABLEKS                       R10 R10 K8 ["createElement"]
      104 GETUPVAL                         R11 3
      105 DUPTABLE                         R12 K41 [{["LayoutOrder"], ["tag"] = "col align-x-left fill gap-xxsmall size-0-0 auto-y"}]
      106 MOVE                             R13 R2
      107 CALL                             R13 0 1
      108 SETTABLEKS                       R13 R12 K26 ["LayoutOrder"]
      110 DUPTABLE                         R13 K43 [{"UniverseName", "PrivacyType"}]
      111 GETUPVAL                         R14 2
      112 GETTABLEKS                       R14 R14 K8 ["createElement"]
      114 GETUPVAL                         R15 8
      115 DUPTABLE                         R16 K46 [{["LayoutOrder"], ["tag"] = "auto-xy text-body-medium text-align-x-left content-emphasis", ["Text"]}]
      116 MOVE                             R17 R2
      117 CALL                             R17 0 1
      118 SETTABLEKS                       R17 R16 K26 ["LayoutOrder"]
      120 GETTABLEKS                       R17 R1 K47 ["Name"]
      122 SETTABLEKS                       R17 R16 K45 ["Text"]
      124 CALL                             R14 2 1
      125 SETTABLEKS                       R14 R13 K42 ["UniverseName"]
      127 GETUPVAL                         R14 2
      128 GETTABLEKS                       R14 R14 K8 ["createElement"]
      130 GETUPVAL                         R15 8
      131 DUPTABLE                         R16 K50 [{["LayoutOrder"], ["tag"] = "auto-xy text-label-small text-align-x-left", ["Text"], ["textStyle"]}]
      132 MOVE                             R17 R2
      133 CALL                             R17 0 1
      134 SETTABLEKS                       R17 R16 K26 ["LayoutOrder"]
      136 GETTABLEKS                       R17 R1 K3 ["PrivacyType"]
      138 SETTABLEKS                       R17 R16 K45 ["Text"]
      140 SETTABLEKS                       R5 R16 K49 ["textStyle"]
      142 CALL                             R14 2 1
      143 SETTABLEKS                       R14 R13 K3 ["PrivacyType"]
      145 CALL                             R10 3 1
      146 SETTABLEKS                       R10 R9 K23 ["TextColumn"]
      148 CALL                             R6 3 -1
      149 RETURN                           R6 -1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["translationStrings"]
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 1
        4 DUPTABLE                         R3 K2 [{"Body"}]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K3 ["createElement"]
        8 GETUPVAL                         R5 2
        9 DUPTABLE                         R6 K6 [{["tag"] = "row align-y-top gap-medium size-full-0 auto-y"}]
       10 DUPTABLE                         R7 K9 [{"ProgressSpinner", "Title"}]
       11 GETUPVAL                         R8 1
       12 GETTABLEKS                       R8 R8 K3 ["createElement"]
       14 GETUPVAL                         R9 3
       15 DUPTABLE                         R10 K14 [{["LayoutOrder"], ["tag"] = "auto-xy", ["shape"], ["size"]}]
       16 MOVE                             R11 R2
       17 CALL                             R11 0 1
       18 SETTABLEKS                       R11 R10 K10 ["LayoutOrder"]
       20 GETUPVAL                         R11 4
       21 GETTABLEKS                       R11 R11 K15 ["Circle"]
       23 SETTABLEKS                       R11 R10 K12 ["shape"]
       25 GETUPVAL                         R11 5
       26 GETTABLEKS                       R11 R11 K16 ["Medium"]
       28 SETTABLEKS                       R11 R10 K13 ["size"]
       30 CALL                             R8 2 1
       31 SETTABLEKS                       R8 R7 K7 ["ProgressSpinner"]
       33 GETUPVAL                         R8 1
       34 GETTABLEKS                       R8 R8 K3 ["createElement"]
       36 GETUPVAL                         R9 6
       37 DUPTABLE                         R10 K19 [{["tag"] = "auto-xy text-title-medium", ["LayoutOrder"], ["Text"]}]
       38 MOVE                             R11 R2
       39 CALL                             R11 0 1
       40 SETTABLEKS                       R11 R10 K10 ["LayoutOrder"]
       42 GETTABLEKS                       R11 R1 K20 ["PublishInProgress"]
       44 SETTABLEKS                       R11 R10 K18 ["Text"]
       46 CALL                             R8 2 1
       47 SETTABLEKS                       R8 R7 K8 ["Title"]
       49 CALL                             R4 3 1
       50 SETTABLEKS                       R4 R3 K1 ["Body"]
       52 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETUPVAL                         R1 1
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 2
        6 LOADB                            R2 1
        7 CALL                             R1 1 0
        8 RETURN                           R0 1

PROTO_4:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 GETUPVAL                         R3 0
        3 CALL                             R2 1 1
        4 SETTABLE                         R1 R2 R0
        5 GETUPVAL                         R3 1
        6 MOVE                             R4 R2
        7 CALL                             R3 1 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+4]
        3 GETTABLEKS                       R2 R1 K0 ["Failed"]
        5 JUMPIF                           R2 ; [+1]
        6 RETURN                           R0 0
        7 JUMPIFNOT                        R1 ; [+4]
        8 GETUPVAL                         R2 1
        9 MOVE                             R3 R0
       10 LOADNIL                          R4
       11 CALL                             R2 2 0
       12 GETIMPORT                        R2 K3 [string.split]
       14 MOVE                             R3 R0
       15 LOADK                            R4 K4 [":"]
       16 CALL                             R2 2 1
       17 GETTABLEN                        R3 R2 1
       18 GETTABLEN                        R6 R2 2
       19 FASTCALL1                        TONUMBER R6 ; [+2]
       20 GETIMPORT                        R5 K7 [tonumber]
       22 CALL                             R5 1 1
       23 ORK                              R4 R5 K5 [0]
       24 GETUPVAL                         R5 2
       25 MOVE                             R6 R3
       26 MOVE                             R7 R4
       27 CALL                             R5 2 1
       28 GETUPVAL                         R6 1
       29 MOVE                             R7 R0
       30 DUPTABLE                         R8 K9 [{"Universes", "Failed"}]
       31 SETTABLEKS                       R5 R8 K8 ["Universes"]
       33 JUMPIFEQKNIL                     R5 ; [+2]
       35 LOADB                            R9 0 +1
       36 LOADB                            R9 1
       37 SETTABLEKS                       R9 R8 K0 ["Failed"]
       39 CALL                             R6 2 0
       40 RETURN                           R0 0

PROTO_6:
        0 GETIMPORT                        R3 K2 [string.lower]
        2 GETTABLEKS                       R4 R0 K3 ["name"]
        4 CALL                             R3 1 1
        5 GETIMPORT                        R4 K2 [string.lower]
        7 GETTABLEKS                       R5 R1 K3 ["name"]
        9 CALL                             R4 1 1
       10 JUMPIFLT                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_7:
        0 NEWTABLE                         R0 0 0
        2 DUPTABLE                         R3 K2 [{"id", "text"}]
        3 LOADK                            R4 K3 ["User:%*"]
        4 GETUPVAL                         R6 0
        5 NAMECALL                         R6 R6 K4 ["GetUserId"]
        7 CALL                             R6 1 1
        8 NAMECALL                         R4 R4 K5 ["format"]
       10 CALL                             R4 2 1
       11 SETTABLEKS                       R4 R3 K0 ["id"]
       13 GETUPVAL                         R4 1
       14 GETTABLEKS                       R4 R4 K6 ["MyExperiences"]
       16 SETTABLEKS                       R4 R3 K1 ["text"]
       18 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
       20 MOVE                             R2 R0
       21 GETIMPORT                        R1 K9 [table.insert]
       23 CALL                             R1 2 0
       24 GETUPVAL                         R1 2
       25 JUMPIFNOT                        R1 ; [+49]
       26 GETUPVAL                         R1 2
       27 LOADNIL                          R2
       28 LOADNIL                          R3
       29 FORGPREP                         R1
       30 GETTABLEKS                       R6 R5 K10 ["name"]
       32 JUMPIF                           R6 ; [+6]
       33 GETTABLEKS                       R7 R5 K0 ["id"]
       35 FASTCALL1                        TOSTRING R7 ; [+2]
       36 GETIMPORT                        R6 K12 [tostring]
       38 CALL                             R6 1 1
       39 SETTABLEKS                       R6 R5 K10 ["name"]
       41 FORGLOOP                         R1 2 ; [-12]
       43 GETUPVAL                         R1 2
       44 GETIMPORT                        R2 K14 [table.sort]
       46 MOVE                             R3 R1
       47 DUPCLOSURE                       R4 K15 [PROTO_6]
       48 CALL                             R2 2 0
       49 GETIMPORT                        R2 K17 [ipairs]
       51 MOVE                             R3 R1
       52 CALL                             R2 1 3
       53 FORGPREP_INEXT                   R2
       54 DUPTABLE                         R9 K2 [{"id", "text"}]
       55 LOADK                            R10 K18 ["Group:%*"]
       56 GETTABLEKS                       R12 R6 K0 ["id"]
       58 NAMECALL                         R10 R10 K5 ["format"]
       60 CALL                             R10 2 1
       61 SETTABLEKS                       R10 R9 K0 ["id"]
       63 GETTABLEKS                       R10 R6 K10 ["name"]
       65 SETTABLEKS                       R10 R9 K1 ["text"]
       67 FASTCALL2                        TABLE_INSERT R0 R9 ; [+4]
       69 MOVE                             R8 R0
       70 GETIMPORT                        R7 K9 [table.insert]
       72 CALL                             R7 2 0
       73 FORGLOOP                         R2 2 [inext] ; [-20]
       75 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 GETTABLEN                        R0 R1 1
        5 GETTABLEKS                       R0 R0 K0 ["id"]
        7 GETUPVAL                         R1 2
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 3
       11 MOVE                             R2 R0
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_9:
        0 GETIMPORT                        R0 K2 [task.spawn]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 DUPTABLE                         R1 K2 [{"message", "universe"}]
        6 GETUPVAL                         R2 2
        7 SETTABLEKS                       R2 R1 K0 ["message"]
        9 GETUPVAL                         R2 0
       10 SETTABLEKS                       R2 R1 K1 ["universe"]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLE                         R1 R2 R3
        3 MOVE                             R2 R1
        4 JUMPIFNOT                        R2 ; [+2]
        5 GETTABLEKS                       R2 R1 K0 ["Universes"]
        7 JUMPIF                           R2 ; [+1]
        8 RETURN                           R0 0
        9 MOVE                             R3 R2
       10 LOADNIL                          R4
       11 LOADNIL                          R5
       12 FORGPREP                         R3
       13 GETTABLEKS                       R8 R7 K1 ["GameId"]
       15 JUMPIFNOTEQ                      R8 R0 ; [+8]
       17 GETUPVAL                         R8 2
       18 MOVE                             R9 R0
       19 CALL                             R8 1 0
       20 GETUPVAL                         R8 3
       21 MOVE                             R9 R7
       22 CALL                             R8 1 0
       23 RETURN                           R0 0
       24 FORGLOOP                         R3 2 ; [-12]
       26 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLE                         R0 R1 R2
        3 MOVE                             R1 R0
        4 JUMPIFNOT                        R1 ; [+2]
        5 GETTABLEKS                       R1 R0 K0 ["Universes"]
        7 JUMPIFNOT                        R0 ; [+4]
        8 JUMPIFNOT                        R1 ; [+3]
        9 GETTABLEKS                       R2 R0 K1 ["Failed"]
       11 JUMPIFNOT                        R2 ; [+3]
       12 NEWTABLE                         R2 0 0
       14 RETURN                           R2 1
       15 NEWTABLE                         R2 0 0
       17 GETIMPORT                        R3 K4 [string.lower]
       19 GETUPVAL                         R4 2
       20 CALL                             R3 1 1
       21 MOVE                             R4 R1
       22 LOADNIL                          R5
       23 LOADNIL                          R6
       24 FORGPREP                         R4
       25 JUMPIFEQKS                       R3 K5 [""] ; [+13]
       27 GETIMPORT                        R9 K4 [string.lower]
       29 GETTABLEKS                       R11 R8 K6 ["Name"]
       31 ORK                              R10 R11 K5 [""]
       32 CALL                             R9 1 1
       33 GETIMPORT                        R10 K8 [string.find]
       35 MOVE                             R11 R9
       36 MOVE                             R12 R3
       37 CALL                             R10 2 1
       38 JUMPIFNOT                        R10 ; [+18]
       39 GETTABLEKS                       R10 R8 K9 ["GameId"]
       41 FASTCALL1                        TOSTRING R10 ; [+2]
       42 GETIMPORT                        R9 K11 [tostring]
       44 CALL                             R9 1 1
       45 GETUPVAL                         R10 3
       46 GETTABLEKS                       R10 R10 K12 ["createElement"]
       48 GETUPVAL                         R11 4
       49 DUPTABLE                         R12 K15 [{"universe", "onSelect"}]
       50 SETTABLEKS                       R8 R12 K13 ["universe"]
       52 GETUPVAL                         R13 5
       53 SETTABLEKS                       R13 R12 K14 ["onSelect"]
       55 CALL                             R10 2 1
       56 SETTABLE                         R10 R2 R9
       57 FORGLOOP                         R4 2 ; [-33]
       59 RETURN                           R2 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 1
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 CALL                             R0 0 0
        7 RETURN                           R0 0
        8 GETUPVAL                         R0 3
        9 GETUPVAL                         R1 4
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_15:
        0 FASTCALL1                        TONUMBER R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [tonumber]
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+3]
        6 GETUPVAL                         R2 0
        7 MOVE                             R3 R1
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["translationStrings"]
        2 GETTABLEKS                       R2 R0 K1 ["tokens"]
        4 GETTABLEKS                       R3 R0 K2 ["getUniverses"]
        6 GETTABLEKS                       R4 R0 K3 ["getGroups"]
        8 GETTABLEKS                       R5 R0 K4 ["requestPublish"]
       10 GETTABLEKS                       R6 R0 K5 ["universe"]
       12 GETTABLEKS                       R7 R0 K6 ["setUniverse"]
       14 GETUPVAL                         R8 0
       15 GETTABLEKS                       R8 R8 K7 ["useState"]
       17 LOADK                            R9 K8 [""]
       18 CALL                             R8 1 2
       19 GETUPVAL                         R10 0
       20 GETTABLEKS                       R10 R10 K7 ["useState"]
       22 LOADNIL                          R11
       23 CALL                             R10 1 2
       24 GETUPVAL                         R12 0
       25 GETTABLEKS                       R12 R12 K7 ["useState"]
       27 LOADK                            R13 K8 [""]
       28 CALL                             R12 1 2
       29 GETUPVAL                         R14 0
       30 GETTABLEKS                       R14 R14 K7 ["useState"]
       32 LOADK                            R15 K8 [""]
       33 CALL                             R14 1 2
       34 GETUPVAL                         R16 0
       35 GETTABLEKS                       R16 R16 K7 ["useState"]
       37 LOADB                            R17 0
       38 CALL                             R16 1 2
       39 GETUPVAL                         R18 0
       40 GETTABLEKS                       R18 R18 K7 ["useState"]
       42 LOADNIL                          R19
       43 CALL                             R18 1 2
       44 GETUPVAL                         R20 0
       45 GETTABLEKS                       R20 R20 K7 ["useState"]
       47 NEWTABLE                         R21 0 0
       49 CALL                             R20 1 2
       50 GETUPVAL                         R22 0
       51 GETTABLEKS                       R22 R22 K9 ["useCallback"]
       53 NEWCLOSURE                       R23 P0
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R19
       56 CAPTURE                          VAL R17
       57 NEWTABLE                         R24 0 2
       59 MOVE                             R25 R4
       60 MOVE                             R26 R19
       61 SETLIST                          R24 R25 2 [1]
       63 CALL                             R22 2 1
       64 GETUPVAL                         R23 0
       65 GETTABLEKS                       R23 R23 K9 ["useCallback"]
       67 NEWCLOSURE                       R24 P1
       68 CAPTURE                          VAL R20
       69 CAPTURE                          VAL R21
       70 NEWTABLE                         R25 0 2
       72 MOVE                             R26 R20
       73 MOVE                             R27 R21
       74 SETLIST                          R25 R26 2 [1]
       76 CALL                             R23 2 1
       77 GETUPVAL                         R24 0
       78 GETTABLEKS                       R24 R24 K9 ["useCallback"]
       80 NEWCLOSURE                       R25 P2
       81 CAPTURE                          VAL R20
       82 CAPTURE                          VAL R23
       83 CAPTURE                          VAL R3
       84 NEWTABLE                         R26 0 4
       86 MOVE                             R27 R12
       87 MOVE                             R28 R3
       88 MOVE                             R29 R20
       89 MOVE                             R30 R21
       90 SETLIST                          R26 R27 4 [1]
       92 CALL                             R24 2 1
       93 GETUPVAL                         R25 0
       94 GETTABLEKS                       R25 R25 K10 ["useMemo"]
       96 NEWCLOSURE                       R26 P3
       97 CAPTURE                          UPVAL U1
       98 CAPTURE                          VAL R1
       99 CAPTURE                          VAL R18
      100 NEWTABLE                         R27 0 2
      102 MOVE                             R28 R18
      103 MOVE                             R29 R1
      104 SETLIST                          R27 R28 2 [1]
      106 CALL                             R25 2 1
      107 GETUPVAL                         R26 0
      108 GETTABLEKS                       R26 R26 K11 ["useEffect"]
      110 NEWCLOSURE                       R27 P4
      111 CAPTURE                          VAL R16
      112 CAPTURE                          VAL R25
      113 CAPTURE                          VAL R13
      114 CAPTURE                          VAL R24
      115 NEWTABLE                         R28 0 2
      117 MOVE                             R29 R16
      118 MOVE                             R30 R25
      119 SETLIST                          R28 R29 2 [1]
      121 CALL                             R26 2 0
      122 GETUPVAL                         R26 0
      123 GETTABLEKS                       R26 R26 K11 ["useEffect"]
      125 NEWCLOSURE                       R27 P5
      126 CAPTURE                          VAL R22
      127 NEWTABLE                         R28 0 1
      129 MOVE                             R29 R22
      130 SETLIST                          R28 R29 1 [1]
      132 CALL                             R26 2 0
      133 GETUPVAL                         R26 0
      134 GETTABLEKS                       R26 R26 K9 ["useCallback"]
      136 NEWCLOSURE                       R27 P6
      137 CAPTURE                          VAL R6
      138 CAPTURE                          VAL R5
      139 CAPTURE                          VAL R8
      140 NEWTABLE                         R28 0 3
      142 MOVE                             R29 R8
      143 MOVE                             R30 R10
      144 MOVE                             R31 R5
      145 SETLIST                          R28 R29 3 [1]
      147 CALL                             R26 2 1
      148 GETUPVAL                         R27 0
      149 GETTABLEKS                       R27 R27 K9 ["useCallback"]
      151 NEWCLOSURE                       R28 P7
      152 CAPTURE                          VAL R20
      153 CAPTURE                          VAL R12
      154 CAPTURE                          VAL R11
      155 CAPTURE                          VAL R7
      156 NEWTABLE                         R29 0 3
      158 MOVE                             R30 R20
      159 MOVE                             R31 R12
      160 MOVE                             R32 R7
      161 SETLIST                          R29 R30 3 [1]
      163 CALL                             R27 2 1
      164 GETUPVAL                         R28 0
      165 GETTABLEKS                       R28 R28 K10 ["useMemo"]
      167 NEWCLOSURE                       R29 P8
      168 CAPTURE                          VAL R20
      169 CAPTURE                          VAL R12
      170 CAPTURE                          VAL R14
      171 CAPTURE                          UPVAL U0
      172 CAPTURE                          UPVAL U2
      173 CAPTURE                          VAL R27
      174 NEWTABLE                         R30 0 4
      176 MOVE                             R31 R20
      177 MOVE                             R32 R12
      178 MOVE                             R33 R14
      179 MOVE                             R34 R27
      180 SETLIST                          R30 R31 4 [1]
      182 CALL                             R28 2 1
      183 GETTABLE                         R29 R20 R12
      184 NOT                              R30 R16
      185 JUMPIF                           R30 ; [+4]
      186 JUMPIFEQKNIL                     R29 ; [+2]
      188 LOADB                            R30 0 +1
      189 LOADB                            R30 1
      190 MOVE                             R31 R16
      191 JUMPIFNOT                        R31 ; [+4]
      192 JUMPIFEQKNIL                     R18 ; [+2]
      194 LOADB                            R31 0 +1
      195 LOADB                            R31 1
      196 JUMPIFNOT                        R29 ; [+3]
      197 GETTABLEKS                       R32 R29 K12 ["Failed"]
      199 JUMPIF                           R32 ; [+1]
      200 LOADB                            R32 0
      201 GETUPVAL                         R33 3
      202 CALL                             R33 0 1
      203 GETTABLEKS                       R34 R2 K13 ["Size"]
      205 GETTABLEKS                       R34 R34 K14 ["Size_800"]
      207 DUPTABLE                         R35 K18 [{"FilterOptions", "UniverseView", "MessageField"}]
      208 GETUPVAL                         R36 0
      209 GETTABLEKS                       R36 R36 K19 ["createElement"]
      211 GETUPVAL                         R37 4
      212 DUPTABLE                         R38 K23 [{["LayoutOrder"], ["tag"] = "row flex-between size-full-0 auto-y"}]
      213 MOVE                             R39 R33
      214 CALL                             R39 0 1
      215 SETTABLEKS                       R39 R38 K20 ["LayoutOrder"]
      217 DUPTABLE                         R39 K26 [{"CreatorDropdown", "SearchField"}]
      218 GETUPVAL                         R40 0
      219 GETTABLEKS                       R40 R40 K19 ["createElement"]
      221 GETUPVAL                         R41 5
      222 GETTABLEKS                       R41 R41 K27 ["Root"]
      224 DUPTABLE                         R42 K36 [{["LayoutOrder"], ["label"] = "", ["value"], ["items"], ["width"], ["size"], ["maxHeight"], ["isDisabled"], ["onItemChanged"]}]
      225 MOVE                             R43 R33
      226 CALL                             R43 0 1
      227 SETTABLEKS                       R43 R42 K20 ["LayoutOrder"]
      229 SETTABLEKS                       R12 R42 K29 ["value"]
      231 SETTABLEKS                       R25 R42 K30 ["items"]
      233 GETIMPORT                        R43 K39 [UDim.new]
      235 LOADN                            R44 0
      236 LOADN                            R45 220
      237 CALL                             R43 2 1
      238 SETTABLEKS                       R43 R42 K31 ["width"]
      240 GETUPVAL                         R43 6
      241 GETTABLEKS                       R43 R43 K40 ["Small"]
      243 SETTABLEKS                       R43 R42 K32 ["size"]
      245 MULK                             R43 R34 K41 [6]
      246 SETTABLEKS                       R43 R42 K33 ["maxHeight"]
      248 OR                               R43 R30 R31
      249 SETTABLEKS                       R43 R42 K34 ["isDisabled"]
      251 NEWCLOSURE                       R43 P9
      252 CAPTURE                          VAL R13
      253 CAPTURE                          VAL R24
      254 SETTABLEKS                       R43 R42 K35 ["onItemChanged"]
      256 CALL                             R40 2 1
      257 SETTABLEKS                       R40 R39 K24 ["CreatorDropdown"]
      259 GETUPVAL                         R40 0
      260 GETTABLEKS                       R40 R40 K19 ["createElement"]
      262 GETUPVAL                         R41 7
      263 DUPTABLE                         R42 K46 [{["LayoutOrder"], ["label"] = "", ["text"], ["placeholder"], ["size"], ["width"], ["isDisabled"], ["shape"], ["onChanged"]}]
      264 MOVE                             R43 R33
      265 CALL                             R43 0 1
      266 SETTABLEKS                       R43 R42 K20 ["LayoutOrder"]
      268 SETTABLEKS                       R14 R42 K42 ["text"]
      270 GETTABLEKS                       R43 R1 K47 ["SearchPlaceholder"]
      272 SETTABLEKS                       R43 R42 K43 ["placeholder"]
      274 GETUPVAL                         R43 6
      275 GETTABLEKS                       R43 R43 K40 ["Small"]
      277 SETTABLEKS                       R43 R42 K32 ["size"]
      279 GETIMPORT                        R43 K39 [UDim.new]
      281 LOADN                            R44 0
      282 LOADN                            R45 200
      283 CALL                             R43 2 1
      284 SETTABLEKS                       R43 R42 K31 ["width"]
      286 SETTABLEKS                       R30 R42 K34 ["isDisabled"]
      288 GETUPVAL                         R43 8
      289 GETTABLEKS                       R43 R43 K48 ["Rounded"]
      291 SETTABLEKS                       R43 R42 K44 ["shape"]
      293 SETTABLEKS                       R15 R42 K45 ["onChanged"]
      295 CALL                             R40 2 1
      296 SETTABLEKS                       R40 R39 K25 ["SearchField"]
      298 CALL                             R36 3 1
      299 SETTABLEKS                       R36 R35 K15 ["FilterOptions"]
      301 JUMPIFNOT                        R30 ; [+34]
      302 GETUPVAL                         R36 0
      303 GETTABLEKS                       R36 R36 K19 ["createElement"]
      305 GETUPVAL                         R37 4
      306 DUPTABLE                         R38 K50 [{["LayoutOrder"], ["tag"] = "col align-x-center align-y-center size-full-2200"}]
      307 MOVE                             R39 R33
      308 CALL                             R39 0 1
      309 SETTABLEKS                       R39 R38 K20 ["LayoutOrder"]
      311 DUPTABLE                         R39 K52 [{"ProgressSpinner"}]
      312 GETUPVAL                         R40 0
      313 GETTABLEKS                       R40 R40 K19 ["createElement"]
      315 GETUPVAL                         R41 9
      316 DUPTABLE                         R42 K53 [{"LayoutOrder", "shape", "size"}]
      317 MOVE                             R43 R33
      318 CALL                             R43 0 1
      319 SETTABLEKS                       R43 R42 K20 ["LayoutOrder"]
      321 GETUPVAL                         R43 10
      322 GETTABLEKS                       R43 R43 K54 ["Circle"]
      324 SETTABLEKS                       R43 R42 K44 ["shape"]
      326 GETUPVAL                         R43 11
      327 GETTABLEKS                       R43 R43 K55 ["Large"]
      329 SETTABLEKS                       R43 R42 K32 ["size"]
      331 CALL                             R40 2 1
      332 SETTABLEKS                       R40 R39 K51 ["ProgressSpinner"]
      334 CALL                             R36 3 1
      335 JUMP                             ; [+168]
      336 GETUPVAL                         R36 0
      337 GETTABLEKS                       R36 R36 K19 ["createElement"]
      339 GETUPVAL                         R37 12
      340 DUPTABLE                         R38 K59 [{["LayoutOrder"], ["tag"] = "col gap-medium size-full-2200", ["layout"], ["scroll"]}]
      341 MOVE                             R39 R33
      342 CALL                             R39 0 1
      343 SETTABLEKS                       R39 R38 K20 ["LayoutOrder"]
      345 DUPTABLE                         R39 K61 [{"FillDirection"}]
      346 GETIMPORT                        R40 K64 [Enum.FillDirection.Vertical]
      348 SETTABLEKS                       R40 R39 K60 ["FillDirection"]
      350 SETTABLEKS                       R39 R38 K57 ["layout"]
      352 DUPTABLE                         R39 K69 [{"CanvasSize", "AutomaticCanvasSize", "ScrollingDirection", "scrollBarVisibility"}]
      353 GETIMPORT                        R40 K72 [UDim2.fromOffset]
      355 LOADN                            R41 0
      356 LOADN                            R42 0
      357 CALL                             R40 2 1
      358 SETTABLEKS                       R40 R39 K65 ["CanvasSize"]
      360 GETIMPORT                        R40 K75 [Enum.AutomaticSize.Y]
      362 SETTABLEKS                       R40 R39 K66 ["AutomaticCanvasSize"]
      364 GETIMPORT                        R40 K76 [Enum.ScrollingDirection.Y]
      366 SETTABLEKS                       R40 R39 K67 ["ScrollingDirection"]
      368 GETUPVAL                         R40 13
      369 GETTABLEKS                       R40 R40 K77 ["Always"]
      371 SETTABLEKS                       R40 R39 K68 ["scrollBarVisibility"]
      373 SETTABLEKS                       R39 R38 K58 ["scroll"]
      375 DUPTABLE                         R39 K79 [{"UniverseList"}]
      376 JUMPIF                           R31 ; [+1]
      377 JUMPIFNOT                        R32 ; [+70]
      378 GETUPVAL                         R40 0
      379 GETTABLEKS                       R40 R40 K19 ["createElement"]
      381 GETUPVAL                         R41 4
      382 DUPTABLE                         R42 K81 [{["tag"] = "col align-x-center align-y-center gap-medium size-full-full"}]
      383 DUPTABLE                         R43 K84 [{"Message", "RetryButton"}]
      384 GETUPVAL                         R44 0
      385 GETTABLEKS                       R44 R44 K19 ["createElement"]
      387 GETUPVAL                         R45 14
      388 DUPTABLE                         R46 K88 [{["LayoutOrder"], ["tag"] = "auto-xy text-body-medium", ["textStyle"], ["Text"]}]
      389 MOVE                             R47 R33
      390 CALL                             R47 0 1
      391 SETTABLEKS                       R47 R46 K20 ["LayoutOrder"]
      393 GETTABLEKS                       R47 R2 K89 ["Color"]
      395 GETTABLEKS                       R47 R47 K90 ["System"]
      397 GETTABLEKS                       R47 R47 K91 ["Alert"]
      399 SETTABLEKS                       R47 R46 K86 ["textStyle"]
      401 JUMPIFNOT                        R31 ; [+3]
      402 GETTABLEKS                       R47 R1 K92 ["FailedToLoadGroups"]
      404 JUMP                             ; [+2]
      405 GETTABLEKS                       R47 R1 K93 ["FailedToLoadUniverses"]
      407 SETTABLEKS                       R47 R46 K87 ["Text"]
      409 CALL                             R44 2 1
      410 SETTABLEKS                       R44 R43 K82 ["Message"]
      412 GETUPVAL                         R44 0
      413 GETTABLEKS                       R44 R44 K19 ["createElement"]
      415 GETUPVAL                         R45 15
      416 DUPTABLE                         R46 K96 [{"LayoutOrder", "text", "variant", "size", "onActivated"}]
      417 MOVE                             R47 R33
      418 CALL                             R47 0 1
      419 SETTABLEKS                       R47 R46 K20 ["LayoutOrder"]
      421 GETTABLEKS                       R47 R1 K83 ["RetryButton"]
      423 SETTABLEKS                       R47 R46 K42 ["text"]
      425 GETUPVAL                         R47 16
      426 GETTABLEKS                       R47 R47 K97 ["Emphasis"]
      428 SETTABLEKS                       R47 R46 K94 ["variant"]
      430 GETUPVAL                         R47 6
      431 GETTABLEKS                       R47 R47 K98 ["XSmall"]
      433 SETTABLEKS                       R47 R46 K32 ["size"]
      435 NEWCLOSURE                       R47 P10
      436 CAPTURE                          VAL R31
      437 CAPTURE                          VAL R17
      438 CAPTURE                          VAL R22
      439 CAPTURE                          VAL R24
      440 CAPTURE                          VAL R12
      441 SETTABLEKS                       R47 R46 K95 ["onActivated"]
      443 CALL                             R44 2 1
      444 SETTABLEKS                       R44 R43 K83 ["RetryButton"]
      446 CALL                             R40 3 1
      447 JUMP                             ; [+53]
      448 GETIMPORT                        R41 K100 [next]
      450 MOVE                             R42 R28
      451 CALL                             R41 1 1
      452 JUMPIFNOTEQKNIL                  R41 ; [+25]
      454 GETUPVAL                         R40 0
      455 GETTABLEKS                       R40 R40 K19 ["createElement"]
      457 GETUPVAL                         R41 4
      458 DUPTABLE                         R42 K81 [{["tag"] = "col align-x-center align-y-center gap-medium size-full-full"}]
      459 DUPTABLE                         R43 K101 [{"Message"}]
      460 GETUPVAL                         R44 0
      461 GETTABLEKS                       R44 R44 K19 ["createElement"]
      463 GETUPVAL                         R45 14
      464 DUPTABLE                         R46 K103 [{["LayoutOrder"], ["tag"] = "auto-xy text-body-small", ["Text"]}]
      465 MOVE                             R47 R33
      466 CALL                             R47 0 1
      467 SETTABLEKS                       R47 R46 K20 ["LayoutOrder"]
      469 GETTABLEKS                       R47 R1 K104 ["NoExperiencesMatchFilter"]
      471 SETTABLEKS                       R47 R46 K87 ["Text"]
      473 CALL                             R44 2 1
      474 SETTABLEKS                       R44 R43 K82 ["Message"]
      476 CALL                             R40 3 1
      477 JUMP                             ; [+23]
      478 GETUPVAL                         R40 0
      479 GETTABLEKS                       R40 R40 K19 ["createElement"]
      481 GETUPVAL                         R41 17
      482 GETTABLEKS                       R41 R41 K27 ["Root"]
      484 DUPTABLE                         R42 K106 [{"value", "onValueChanged"}]
      485 JUMPIFNOT                        R10 ; [+6]
      486 FASTCALL1                        TOSTRING R10 ; [+3]
      487 MOVE                             R44 R10
      488 GETIMPORT                        R43 K108 [tostring]
      490 CALL                             R43 1 1
      491 JUMP                             ; [+1]
      492 LOADNIL                          R43
      493 SETTABLEKS                       R43 R42 K29 ["value"]
      495 NEWCLOSURE                       R43 P11
      496 CAPTURE                          VAL R27
      497 SETTABLEKS                       R43 R42 K105 ["onValueChanged"]
      499 MOVE                             R43 R28
      500 CALL                             R40 3 1
      501 SETTABLEKS                       R40 R39 K78 ["UniverseList"]
      503 CALL                             R36 3 1
      504 SETTABLEKS                       R36 R35 K16 ["UniverseView"]
      506 GETUPVAL                         R36 0
      507 GETTABLEKS                       R36 R36 K19 ["createElement"]
      509 GETUPVAL                         R37 18
      510 DUPTABLE                         R38 K110 [{"LayoutOrder", "text", "label", "hint", "placeholder", "size", "width", "onChanged"}]
      511 MOVE                             R39 R33
      512 CALL                             R39 0 1
      513 SETTABLEKS                       R39 R38 K20 ["LayoutOrder"]
      515 SETTABLEKS                       R8 R38 K42 ["text"]
      517 GETTABLEKS                       R39 R1 K111 ["MessageFieldLabel"]
      519 SETTABLEKS                       R39 R38 K28 ["label"]
      521 GETTABLEKS                       R39 R1 K112 ["MessageFieldHint"]
      523 SETTABLEKS                       R39 R38 K109 ["hint"]
      525 GETTABLEKS                       R39 R1 K113 ["MessageFieldPlaceholder"]
      527 SETTABLEKS                       R39 R38 K43 ["placeholder"]
      529 GETUPVAL                         R39 6
      530 GETTABLEKS                       R39 R39 K40 ["Small"]
      532 SETTABLEKS                       R39 R38 K32 ["size"]
      534 GETIMPORT                        R39 K39 [UDim.new]
      536 LOADN                            R40 1
      537 LOADN                            R41 0
      538 CALL                             R39 2 1
      539 SETTABLEKS                       R39 R38 K31 ["width"]
      541 SETTABLEKS                       R9 R38 K45 ["onChanged"]
      543 CALL                             R36 2 1
      544 SETTABLEKS                       R36 R35 K17 ["MessageField"]
      546 DUPTABLE                         R36 K117 [{"body", "publish", "isPublishDisabled"}]
      547 SETTABLEKS                       R35 R36 K114 ["body"]
      549 SETTABLEKS                       R26 R36 K115 ["publish"]
      551 MOVE                             R37 R30
      552 JUMPIF                           R37 ; [+4]
      553 JUMPIFEQKNIL                     R10 ; [+2]
      555 LOADB                            R37 0 +1
      556 LOADB                            R37 1
      557 SETTABLEKS                       R37 R36 K116 ["isPublishDisabled"]
      559 RETURN                           R36 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 LOADK                            R2 K0 ["PublishInProgress"]
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["requestPublish"]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 3
       12 MOVE                             R3 R1
       13 CALL                             R2 1 0
       14 GETUPVAL                         R2 1
       15 LOADK                            R3 K2 ["PublishCompleted"]
       16 CALL                             R2 1 0
       17 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onResolved"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["success"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_20:
        0 GETTABLEKS                       R1 R0 K0 ["input"]
        2 GETTABLEKS                       R2 R1 K1 ["translationStrings"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["Hooks"]
        7 GETTABLEKS                       R3 R3 K3 ["useTokens"]
        9 CALL                             R3 0 1
       10 GETUPVAL                         R4 1
       11 GETTABLEKS                       R4 R4 K4 ["useState"]
       13 LOADK                            R5 K5 ["PublishAs"]
       14 CALL                             R4 1 2
       15 GETUPVAL                         R6 1
       16 GETTABLEKS                       R6 R6 K4 ["useState"]
       18 LOADNIL                          R7
       19 CALL                             R6 1 2
       20 GETUPVAL                         R8 1
       21 GETTABLEKS                       R8 R8 K4 ["useState"]
       23 LOADNIL                          R9
       24 CALL                             R8 1 2
       25 GETUPVAL                         R10 1
       26 GETTABLEKS                       R10 R10 K4 ["useState"]
       28 DUPTABLE                         R11 K10 [{["success"] = False, ["error"] = }]
       29 CALL                             R10 1 2
       30 GETUPVAL                         R12 1
       31 GETTABLEKS                       R12 R12 K11 ["useCallback"]
       33 NEWCLOSURE                       R13 P0
       34 CAPTURE                          VAL R9
       35 CAPTURE                          VAL R5
       36 CAPTURE                          VAL R1
       37 CAPTURE                          VAL R11
       38 NEWTABLE                         R14 0 4
       40 MOVE                             R15 R1
       41 MOVE                             R16 R4
       42 MOVE                             R17 R5
       43 MOVE                             R18 R11
       44 SETLIST                          R14 R15 4 [1]
       46 CALL                             R12 2 1
       47 GETUPVAL                         R13 1
       48 GETTABLEKS                       R13 R13 K11 ["useCallback"]
       50 NEWCLOSURE                       R14 P1
       51 CAPTURE                          VAL R12
       52 CAPTURE                          VAL R8
       53 NEWTABLE                         R15 0 2
       55 MOVE                             R16 R12
       56 MOVE                             R17 R8
       57 SETLIST                          R15 R16 2 [1]
       59 CALL                             R13 2 1
       60 GETUPVAL                         R14 1
       61 GETTABLEKS                       R14 R14 K11 ["useCallback"]
       63 NEWCLOSURE                       R15 P2
       64 CAPTURE                          VAL R0
       65 CAPTURE                          VAL R10
       66 NEWTABLE                         R16 0 2
       68 GETTABLEKS                       R17 R0 K12 ["onResolved"]
       70 MOVE                             R18 R10
       71 SETLIST                          R16 R17 2 [1]
       73 CALL                             R14 2 1
       74 GETUPVAL                         R15 2
       75 DUPTABLE                         R16 K19 [{"translationStrings", "tokens", "getUniverses", "getGroups", "requestPublish", "universe", "setUniverse"}]
       76 SETTABLEKS                       R2 R16 K1 ["translationStrings"]
       78 SETTABLEKS                       R3 R16 K13 ["tokens"]
       80 GETTABLEKS                       R17 R1 K14 ["getUniverses"]
       82 SETTABLEKS                       R17 R16 K14 ["getUniverses"]
       84 GETTABLEKS                       R17 R1 K15 ["getGroups"]
       86 SETTABLEKS                       R17 R16 K15 ["getGroups"]
       88 SETTABLEKS                       R12 R16 K16 ["requestPublish"]
       90 SETTABLEKS                       R6 R16 K17 ["universe"]
       92 SETTABLEKS                       R7 R16 K18 ["setUniverse"]
       94 CALL                             R15 1 1
       95 LOADNIL                          R16
       96 LOADNIL                          R17
       97 JUMPIFNOTEQKS                    R4 K5 ["PublishAs"] ; [+60]
       99 DUPTABLE                         R18 K30 [{["uri"], ["type"] = "Default", ["width"] = 640, ["title"], ["description"], ["showIndeterminateProgressIndicator"] = False, ["primaryAction"], ["secondaryAction"]}]
      100 GETTABLEKS                       R19 R0 K20 ["uri"]
      102 SETTABLEKS                       R19 R18 K20 ["uri"]
      104 GETTABLEKS                       R19 R2 K31 ["Title"]
      106 SETTABLEKS                       R19 R18 K25 ["title"]
      108 GETTABLEKS                       R19 R2 K32 ["Description"]
      110 SETTABLEKS                       R19 R18 K26 ["description"]
      112 DUPTABLE                         R19 K36 [{"uri", "text", "onActivated", "disabled"}]
      113 GETUPVAL                         R20 3
      114 GETTABLEKS                       R20 R20 K37 ["child"]
      116 GETTABLEKS                       R21 R0 K20 ["uri"]
      118 LOADK                            R22 K38 ["Publish"]
      119 CALL                             R20 2 1
      120 SETTABLEKS                       R20 R19 K20 ["uri"]
      122 GETTABLEKS                       R20 R2 K39 ["PublishButton"]
      124 SETTABLEKS                       R20 R19 K33 ["text"]
      126 GETTABLEKS                       R20 R15 K40 ["publish"]
      128 SETTABLEKS                       R20 R19 K34 ["onActivated"]
      130 GETTABLEKS                       R20 R15 K41 ["isPublishDisabled"]
      132 SETTABLEKS                       R20 R19 K35 ["disabled"]
      134 SETTABLEKS                       R19 R18 K28 ["primaryAction"]
      136 DUPTABLE                         R19 K42 [{"uri", "text", "onActivated"}]
      137 GETUPVAL                         R20 3
      138 GETTABLEKS                       R20 R20 K37 ["child"]
      140 GETTABLEKS                       R21 R0 K20 ["uri"]
      142 LOADK                            R22 K43 ["Cancel"]
      143 CALL                             R20 2 1
      144 SETTABLEKS                       R20 R19 K20 ["uri"]
      146 GETTABLEKS                       R20 R2 K44 ["CancelButton"]
      148 SETTABLEKS                       R20 R19 K33 ["text"]
      150 SETTABLEKS                       R14 R19 K34 ["onActivated"]
      152 SETTABLEKS                       R19 R18 K29 ["secondaryAction"]
      154 MOVE                             R16 R18
      155 GETTABLEKS                       R17 R15 K45 ["body"]
      157 JUMP                             ; [+136]
      158 JUMPIFNOTEQKS                    R4 K46 ["PublishInProgress"] ; [+32]
      160 DUPTABLE                         R18 K48 [{["uri"], ["type"] = "Default", ["width"] = 400, ["secondaryAction"]}]
      161 GETTABLEKS                       R19 R0 K20 ["uri"]
      163 SETTABLEKS                       R19 R18 K20 ["uri"]
      165 DUPTABLE                         R19 K42 [{"uri", "text", "onActivated"}]
      166 GETUPVAL                         R20 3
      167 GETTABLEKS                       R20 R20 K37 ["child"]
      169 GETTABLEKS                       R21 R0 K20 ["uri"]
      171 LOADK                            R22 K43 ["Cancel"]
      172 CALL                             R20 2 1
      173 SETTABLEKS                       R20 R19 K20 ["uri"]
      175 GETTABLEKS                       R20 R2 K44 ["CancelButton"]
      177 SETTABLEKS                       R20 R19 K33 ["text"]
      179 SETTABLEKS                       R14 R19 K34 ["onActivated"]
      181 SETTABLEKS                       R19 R18 K29 ["secondaryAction"]
      183 MOVE                             R16 R18
      184 GETUPVAL                         R18 4
      185 DUPTABLE                         R19 K49 [{"translationStrings"}]
      186 SETTABLEKS                       R2 R19 K1 ["translationStrings"]
      188 CALL                             R18 1 1
      189 MOVE                             R17 R18
      190 JUMP                             ; [+103]
      191 GETTABLEKS                       R19 R10 K6 ["success"]
      193 ORK                              R18 R19 K7 [False]
      194 LOADNIL                          R19
      195 LOADNIL                          R20
      196 JUMPIFNOT                        R18 ; [+15]
      197 GETTABLEKS                       R21 R10 K50 ["message"]
      199 JUMPIFNOT                        R21 ; [+4]
      200 GETTABLEKS                       R19 R10 K50 ["message"]
      202 LOADNIL                          R20
      203 JUMP                             ; [+16]
      204 GETTABLEKS                       R19 R2 K51 ["PublishSuccess"]
      206 GETTABLEKS                       R21 R2 K52 ["PublishToExperienceSuccess"]
      208 MOVE                             R22 R6
      209 CALL                             R21 1 1
      210 MOVE                             R20 R21
      211 JUMP                             ; [+8]
      212 GETTABLEKS                       R19 R2 K53 ["PublishFailure"]
      214 GETTABLEKS                       R21 R10 K50 ["message"]
      216 JUMPIF                           R21 ; [+2]
      217 GETTABLEKS                       R21 R2 K53 ["PublishFailure"]
      219 MOVE                             R20 R21
      220 DUPTABLE                         R21 K54 [{["uri"], ["type"], ["width"] = 400, ["title"], ["description"], ["showIndeterminateProgressIndicator"] = False, ["primaryAction"], ["secondaryAction"]}]
      221 GETTABLEKS                       R22 R0 K20 ["uri"]
      223 SETTABLEKS                       R22 R21 K20 ["uri"]
      225 JUMPIFNOT                        R18 ; [+2]
      226 LOADK                            R22 K55 ["Success"]
      227 JUMP                             ; [+1]
      228 LOADK                            R22 K56 ["Critical"]
      229 SETTABLEKS                       R22 R21 K21 ["type"]
      231 SETTABLEKS                       R19 R21 K25 ["title"]
      233 SETTABLEKS                       R20 R21 K26 ["description"]
      235 JUMPIFNOT                        R18 ; [+17]
      236 DUPTABLE                         R22 K42 [{"uri", "text", "onActivated"}]
      237 GETUPVAL                         R23 3
      238 GETTABLEKS                       R23 R23 K37 ["child"]
      240 GETTABLEKS                       R24 R0 K20 ["uri"]
      242 LOADK                            R25 K57 ["Done"]
      243 CALL                             R23 2 1
      244 SETTABLEKS                       R23 R22 K20 ["uri"]
      246 GETTABLEKS                       R23 R2 K58 ["DoneButton"]
      248 SETTABLEKS                       R23 R22 K33 ["text"]
      250 SETTABLEKS                       R14 R22 K34 ["onActivated"]
      252 JUMP                             ; [+16]
      253 DUPTABLE                         R22 K42 [{"uri", "text", "onActivated"}]
      254 GETUPVAL                         R23 3
      255 GETTABLEKS                       R23 R23 K37 ["child"]
      257 GETTABLEKS                       R24 R0 K20 ["uri"]
      259 LOADK                            R25 K59 ["Retry"]
      260 CALL                             R23 2 1
      261 SETTABLEKS                       R23 R22 K20 ["uri"]
      263 GETTABLEKS                       R23 R2 K60 ["RetryButton"]
      265 SETTABLEKS                       R23 R22 K33 ["text"]
      267 SETTABLEKS                       R13 R22 K34 ["onActivated"]
      269 SETTABLEKS                       R22 R21 K28 ["primaryAction"]
      271 JUMPIFNOT                        R18 ; [+2]
      272 LOADNIL                          R22
      273 JUMP                             ; [+16]
      274 DUPTABLE                         R22 K42 [{"uri", "text", "onActivated"}]
      275 GETUPVAL                         R23 3
      276 GETTABLEKS                       R23 R23 K37 ["child"]
      278 GETTABLEKS                       R24 R0 K20 ["uri"]
      280 LOADK                            R25 K61 ["Close"]
      281 CALL                             R23 2 1
      282 SETTABLEKS                       R23 R22 K20 ["uri"]
      284 GETTABLEKS                       R23 R2 K44 ["CancelButton"]
      286 SETTABLEKS                       R23 R22 K33 ["text"]
      288 SETTABLEKS                       R14 R22 K34 ["onActivated"]
      290 SETTABLEKS                       R22 R21 K29 ["secondaryAction"]
      292 MOVE                             R16 R21
      293 LOADNIL                          R17
      294 DUPTABLE                         R18 K63 [{"uri", "onClose"}]
      295 GETUPVAL                         R19 3
      296 GETTABLEKS                       R19 R19 K37 ["child"]
      298 GETTABLEKS                       R20 R0 K20 ["uri"]
      300 LOADK                            R21 K61 ["Close"]
      301 CALL                             R19 2 1
      302 SETTABLEKS                       R19 R18 K20 ["uri"]
      304 SETTABLEKS                       R14 R18 K62 ["onClose"]
      306 SETTABLEKS                       R18 R16 K64 ["escapeAction"]
      308 GETUPVAL                         R18 1
      309 GETTABLEKS                       R18 R18 K65 ["createElement"]
      311 GETUPVAL                         R19 5
      312 MOVE                             R20 R16
      313 DUPTABLE                         R21 K67 [{"Content"}]
      314 GETUPVAL                         R22 1
      315 GETTABLEKS                       R22 R22 K65 ["createElement"]
      317 GETUPVAL                         R23 6
      318 DUPTABLE                         R24 K70 [{["tag"] = "col align-x-center align-y-center gap-medium size-full-0 auto-y"}]
      319 MOVE                             R25 R17
      320 CALL                             R22 3 1
      321 SETTABLEKS                       R22 R21 K66 ["Content"]
      323 CALL                             R18 3 -1
      324 RETURN                           R18 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Dialog"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["React"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["StudioFoundation"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K14 ["Src"]
       38 GETTABLEKS                       R6 R6 K15 ["Types"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R1 K10 ["Packages"]
       45 GETTABLEKS                       R7 R7 K16 ["Framework"]
       47 CALL                             R6 1 1
       48 GETTABLEKS                       R7 R6 K17 ["Util"]
       50 GETTABLEKS                       R7 R7 K18 ["counter"]
       52 GETTABLEKS                       R8 R4 K19 ["Components"]
       54 GETTABLEKS                       R8 R8 K6 ["Dialog"]
       56 GETTABLEKS                       R9 R4 K17 ["Util"]
       58 GETTABLEKS                       R9 R9 K20 ["StudioUri"]
       60 GETTABLEKS                       R10 R2 K21 ["SearchInput"]
       62 GETTABLEKS                       R11 R2 K22 ["TextInput"]
       64 GETTABLEKS                       R12 R2 K23 ["ScrollView"]
       66 GETTABLEKS                       R13 R2 K24 ["RadioGroup"]
       68 GETTABLEKS                       R14 R2 K25 ["Dropdown"]
       70 GETTABLEKS                       R15 R2 K26 ["Progress"]
       72 GETTABLEKS                       R16 R2 K27 ["Button"]
       74 GETTABLEKS                       R17 R2 K28 ["Image"]
       76 GETTABLEKS                       R18 R2 K29 ["View"]
       78 GETTABLEKS                       R19 R2 K30 ["Text"]
       80 GETTABLEKS                       R20 R2 K31 ["Enums"]
       82 GETTABLEKS                       R20 R20 K32 ["SearchInputShape"]
       84 GETTABLEKS                       R21 R2 K31 ["Enums"]
       86 GETTABLEKS                       R21 R21 K33 ["InputSize"]
       88 GETTABLEKS                       R22 R2 K31 ["Enums"]
       90 GETTABLEKS                       R22 R22 K34 ["Visibility"]
       92 GETTABLEKS                       R23 R2 K31 ["Enums"]
       94 GETTABLEKS                       R23 R23 K35 ["ButtonVariant"]
       96 GETTABLEKS                       R24 R2 K31 ["Enums"]
       98 GETTABLEKS                       R24 R24 K36 ["StateLayerAffordance"]
      100 GETTABLEKS                       R25 R2 K31 ["Enums"]
      102 GETTABLEKS                       R25 R25 K37 ["ProgressShape"]
      104 GETTABLEKS                       R26 R2 K31 ["Enums"]
      106 GETTABLEKS                       R26 R26 K38 ["ProgressSize"]
      108 DUPCLOSURE                       R27 K39 [PROTO_1]
      109 CAPTURE                          VAL R7
      110 CAPTURE                          VAL R2
      111 CAPTURE                          VAL R3
      112 CAPTURE                          VAL R18
      113 CAPTURE                          VAL R24
      114 CAPTURE                          VAL R13
      115 CAPTURE                          VAL R21
      116 CAPTURE                          VAL R17
      117 CAPTURE                          VAL R19
      118 DUPCLOSURE                       R28 K40 [PROTO_2]
      119 CAPTURE                          VAL R7
      120 CAPTURE                          VAL R3
      121 CAPTURE                          VAL R18
      122 CAPTURE                          VAL R15
      123 CAPTURE                          VAL R25
      124 CAPTURE                          VAL R26
      125 CAPTURE                          VAL R19
      126 DUPCLOSURE                       R29 K41 [PROTO_16]
      127 CAPTURE                          VAL R3
      128 CAPTURE                          VAL R0
      129 CAPTURE                          VAL R27
      130 CAPTURE                          VAL R7
      131 CAPTURE                          VAL R18
      132 CAPTURE                          VAL R14
      133 CAPTURE                          VAL R21
      134 CAPTURE                          VAL R10
      135 CAPTURE                          VAL R20
      136 CAPTURE                          VAL R15
      137 CAPTURE                          VAL R25
      138 CAPTURE                          VAL R26
      139 CAPTURE                          VAL R12
      140 CAPTURE                          VAL R22
      141 CAPTURE                          VAL R19
      142 CAPTURE                          VAL R16
      143 CAPTURE                          VAL R23
      144 CAPTURE                          VAL R13
      145 CAPTURE                          VAL R11
      146 DUPCLOSURE                       R30 K42 [PROTO_20]
      147 CAPTURE                          VAL R2
      148 CAPTURE                          VAL R3
      149 CAPTURE                          VAL R29
      150 CAPTURE                          VAL R9
      151 CAPTURE                          VAL R28
      152 CAPTURE                          VAL R8
      153 CAPTURE                          VAL R18
      154 GETIMPORT                        R31 K45 [table.freeze]
      156 DUPTABLE                         R32 K48 [{"uri", "component"}]
      157 GETTABLEKS                       R33 R9 K49 ["fromWidget"]
      159 LOADK                            R34 K50 ["CreatorConfig"]
      160 LOADK                            R35 K51 ["PublishAsDialog"]
      161 CALL                             R33 2 1
      162 SETTABLEKS                       R33 R32 K46 ["uri"]
      164 GETTABLEKS                       R33 R3 K52 ["memo"]
      166 MOVE                             R34 R30
      167 CALL                             R33 1 1
      168 SETTABLEKS                       R33 R32 K47 ["component"]
      170 CALL                             R31 1 -1
      171 RETURN                           R31 -1
