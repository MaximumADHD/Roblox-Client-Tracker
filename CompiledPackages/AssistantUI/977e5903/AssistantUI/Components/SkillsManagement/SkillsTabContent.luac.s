PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["getAll"]
        4 CALL                             R1 0 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Changed"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U0
        6 NAMECALL                         R0 R0 K1 ["Connect"]
        8 CALL                             R0 2 1
        9 NEWCLOSURE                       R1 P1
       10 CAPTURE                          VAL R0
       11 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useState"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["getAll"]
        6 CALL                             R0 1 2
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useEffect"]
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R1
       13 NEWTABLE                         R4 0 0
       15 CALL                             R2 2 0
       16 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["ErrorCodes"]
        3 GETTABLEKS                       R3 R2 K1 ["NameInvalid"]
        5 JUMPIFNOTEQ                      R1 R3 ; [+4]
        7 GETTABLEKS                       R3 R0 K1 ["NameInvalid"]
        9 RETURN                           R3 1
       10 GETTABLEKS                       R3 R2 K2 ["NameTaken"]
       12 JUMPIFNOTEQ                      R1 R3 ; [+4]
       14 GETTABLEKS                       R3 R0 K2 ["NameTaken"]
       16 RETURN                           R3 1
       17 GETTABLEKS                       R3 R2 K3 ["EmptyBody"]
       19 JUMPIFNOTEQ                      R1 R3 ; [+4]
       21 GETTABLEKS                       R3 R0 K4 ["ImportEmptyBody"]
       23 RETURN                           R3 1
       24 GETTABLEKS                       R3 R2 K5 ["ParseError"]
       26 JUMPIFNOTEQ                      R1 R3 ; [+4]
       28 GETTABLEKS                       R3 R0 K6 ["ImportParseError"]
       30 RETURN                           R3 1
       31 GETTABLEKS                       R3 R2 K7 ["ReadFailed"]
       33 JUMPIFNOTEQ                      R1 R3 ; [+4]
       35 GETTABLEKS                       R3 R0 K8 ["ImportReadFailed"]
       37 RETURN                           R3 1
       38 GETTABLEKS                       R3 R0 K9 ["ImportFailed"]
       40 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 JUMPIFNOTEQ                      R3 R0 ; [+3]
        4 LOADNIL                          R2
        5 JUMP                             ; [+1]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["getDisabledSetAsync"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 1
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K2 ["skill"]
       12 GETTABLEKS                       R3 R3 K3 ["source"]
       14 GETUPVAL                         R4 3
       15 GETTABLEKS                       R4 R4 K4 ["Roblox"]
       17 JUMPIFEQ                         R3 R4 ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 JUMPIFNOT                        R2 ; [+6]
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K5 ["getEnabledSetAsync"]
       25 MOVE                             R4 R0
       26 CALL                             R3 1 1
       27 JUMP                             ; [+1]
       28 LOADNIL                          R3
       29 GETUPVAL                         R4 2
       30 GETTABLEKS                       R4 R4 K6 ["isEnabled"]
       32 JUMPIFNOT                        R4 ; [+41]
       33 GETUPVAL                         R4 4
       34 GETTABLEKS                       R4 R4 K7 ["unregister"]
       36 GETUPVAL                         R5 5
       37 GETUPVAL                         R6 2
       38 GETTABLEKS                       R6 R6 K2 ["skill"]
       40 GETTABLEKS                       R6 R6 K3 ["source"]
       42 CALL                             R4 2 0
       43 GETUPVAL                         R4 6
       44 GETTABLEKS                       R4 R4 K8 ["store"]
       46 GETUPVAL                         R5 2
       47 GETTABLEKS                       R5 R5 K2 ["skill"]
       49 CALL                             R4 1 0
       50 GETUPVAL                         R4 5
       51 LOADB                            R5 1
       52 SETTABLE                         R5 R1 R4
       53 JUMPIFNOT                        R3 ; [+3]
       54 GETUPVAL                         R4 5
       55 LOADNIL                          R5
       56 SETTABLE                         R5 R3 R4
       57 GETUPVAL                         R4 2
       58 GETTABLEKS                       R4 R4 K2 ["skill"]
       60 GETTABLEKS                       R4 R4 K3 ["source"]
       62 GETUPVAL                         R5 3
       63 GETTABLEKS                       R5 R5 K9 ["User"]
       65 JUMPIFNOTEQ                      R4 R5 ; [+43]
       67 GETUPVAL                         R4 1
       68 GETTABLEKS                       R4 R4 K10 ["unshadowRobloxSkill"]
       70 GETUPVAL                         R5 5
       71 MOVE                             R6 R1
       72 CALL                             R4 2 0
       73 JUMP                             ; [+35]
       74 GETUPVAL                         R4 6
       75 GETTABLEKS                       R4 R4 K11 ["remove"]
       77 GETUPVAL                         R5 5
       78 CALL                             R4 1 0
       79 GETUPVAL                         R4 4
       80 GETTABLEKS                       R4 R4 K12 ["register"]
       82 GETUPVAL                         R5 2
       83 GETTABLEKS                       R5 R5 K2 ["skill"]
       85 CALL                             R4 1 0
       86 GETUPVAL                         R4 5
       87 LOADNIL                          R5
       88 SETTABLE                         R5 R1 R4
       89 JUMPIFNOT                        R3 ; [+3]
       90 GETUPVAL                         R4 5
       91 LOADB                            R5 1
       92 SETTABLE                         R5 R3 R4
       93 GETUPVAL                         R4 2
       94 GETTABLEKS                       R4 R4 K2 ["skill"]
       96 GETTABLEKS                       R4 R4 K3 ["source"]
       98 GETUPVAL                         R5 3
       99 GETTABLEKS                       R5 R5 K9 ["User"]
      101 JUMPIFNOTEQ                      R4 R5 ; [+7]
      103 GETUPVAL                         R4 1
      104 GETTABLEKS                       R4 R4 K13 ["shadowRobloxSkill"]
      106 GETUPVAL                         R5 5
      107 MOVE                             R6 R1
      108 CALL                             R4 2 0
      109 GETUPVAL                         R4 1
      110 GETTABLEKS                       R4 R4 K14 ["persistDisabledSetAsync"]
      112 MOVE                             R5 R0
      113 MOVE                             R6 R1
      114 CALL                             R4 2 0
      115 JUMPIFNOT                        R3 ; [+6]
      116 GETUPVAL                         R4 1
      117 GETTABLEKS                       R4 R4 K15 ["persistEnabledSetAsync"]
      119 MOVE                             R5 R0
      120 MOVE                             R6 R3
      121 CALL                             R4 2 0
      122 GETUPVAL                         R4 2
      123 GETTABLEKS                       R4 R4 K2 ["skill"]
      125 GETTABLEKS                       R4 R4 K3 ["source"]
      127 GETUPVAL                         R5 3
      128 GETTABLEKS                       R5 R5 K9 ["User"]
      130 JUMPIFNOTEQ                      R4 R5 ; [+46]
      132 GETUPVAL                         R4 2
      133 GETTABLEKS                       R4 R4 K2 ["skill"]
      135 GETTABLEKS                       R4 R4 K16 ["assetId"]
      137 JUMPIFNOT                        R4 ; [+39]
      138 GETTABLEKS                       R5 R0 K17 ["cloudSkillAssets"]
      140 GETTABLEKS                       R5 R5 K18 ["uploadAssetsAsync"]
      142 NEWTABLE                         R6 0 1
      144 DUPTABLE                         R7 K22 [{"assetId", "name", "description", "isDisabled"}]
      145 GETUPVAL                         R8 2
      146 GETTABLEKS                       R8 R8 K2 ["skill"]
      148 GETTABLEKS                       R8 R8 K16 ["assetId"]
      150 SETTABLEKS                       R8 R7 K16 ["assetId"]
      152 GETUPVAL                         R8 2
      153 GETTABLEKS                       R8 R8 K2 ["skill"]
      155 GETTABLEKS                       R8 R8 K19 ["name"]
      157 SETTABLEKS                       R8 R7 K19 ["name"]
      159 GETUPVAL                         R8 2
      160 GETTABLEKS                       R8 R8 K2 ["skill"]
      162 GETTABLEKS                       R8 R8 K20 ["description"]
      164 SETTABLEKS                       R8 R7 K20 ["description"]
      166 GETUPVAL                         R8 2
      167 GETTABLEKS                       R8 R8 K6 ["isEnabled"]
      169 SETTABLEKS                       R8 R7 K21 ["isDisabled"]
      171 SETLIST                          R6 R7 1 [1]
      173 FASTPCALL                        pcall 2 ; [+2]
      174 GETIMPORT                        R4 K24 [pcall]
      176 CALL                             R4 2 0
      177 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 CALL                             R1 1 0
        3 GETUPVAL                         R2 1
        4 GETTABLE                         R1 R2 R0
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETIMPORT                        R2 K2 [task.spawn]
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          UPVAL U5
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U6
       17 CALL                             R2 1 0
       18 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["refreshAsync"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["get"]
        6 CALL                             R1 0 -1
        7 CALL                             R0 -1 0
        8 RETURN                           R0 0

PROTO_9:
        0 DUPCLOSURE                       R1 K0 [PROTO_8]
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K2 [pcall]
        6 CALL                             R0 1 2
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K3 ["FFlagAssistantSkillsButtonLoading"]
       10 JUMPIFNOT                        R2 ; [+4]
       11 GETUPVAL                         R2 3
       12 LOADNIL                          R3
       13 CALL                             R2 1 0
       14 JUMP                             ; [+3]
       15 GETUPVAL                         R2 4
       16 LOADB                            R3 0
       17 CALL                             R2 1 0
       18 JUMPIF                           R0 ; [+4]
       19 GETIMPORT                        R2 K5 [warn]
       21 MOVE                             R3 R1
       22 CALL                             R2 1 0
       23 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantSkillsButtonLoading"]
        6 JUMPIFNOT                        R0 ; [+4]
        7 GETUPVAL                         R0 2
        8 LOADK                            R1 K1 ["refresh"]
        9 CALL                             R0 1 0
       10 JUMP                             ; [+3]
       11 GETUPVAL                         R0 3
       12 LOADB                            R1 1
       13 CALL                             R0 1 0
       14 GETIMPORT                        R0 K4 [task.spawn]
       16 NEWCLOSURE                       R1 P0
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          UPVAL U1
       20 CAPTURE                          UPVAL U2
       21 CAPTURE                          UPVAL U3
       22 CALL                             R0 1 0
       23 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+8]
        2 GETUPVAL                         R0 0
        3 GETTABLEKS                       R0 R0 K0 ["onClose"]
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["onClose"]
        9 CALL                             R0 0 0
       10 GETUPVAL                         R0 1
       11 GETTABLEKS                       R0 R0 K1 ["prefill"]
       13 LOADK                            R1 K2 ["/rbx-create-skill "]
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createAsync"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["get"]
        6 CALL                             R1 0 1
        7 GETUPVAL                         R2 2
        8 GETUPVAL                         R3 3
        9 CALL                             R0 3 0
       10 RETURN                           R0 0

PROTO_15:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R0 K1 [pcall]
        8 CALL                             R0 1 2
        9 GETUPVAL                         R2 4
       10 GETTABLEKS                       R2 R2 K2 ["FFlagAssistantSkillsButtonLoading"]
       12 JUMPIFNOT                        R2 ; [+4]
       13 GETUPVAL                         R2 5
       14 LOADNIL                          R3
       15 CALL                             R2 1 0
       16 JUMP                             ; [+3]
       17 GETUPVAL                         R2 6
       18 LOADB                            R3 0
       19 CALL                             R2 1 0
       20 JUMPIFNOT                        R0 ; [+4]
       21 GETUPVAL                         R2 7
       22 GETUPVAL                         R3 2
       23 CALL                             R2 1 0
       24 RETURN                           R0 0
       25 GETIMPORT                        R2 K4 [warn]
       27 MOVE                             R3 R1
       28 CALL                             R2 1 0
       29 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R2 0
        1 LOADNIL                          R3
        2 CALL                             R2 1 0
        3 GETUPVAL                         R2 1
        4 LOADB                            R3 0
        5 CALL                             R2 1 0
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantSkillsButtonLoading"]
        9 JUMPIFNOT                        R2 ; [+4]
       10 GETUPVAL                         R2 3
       11 LOADK                            R3 K1 ["create"]
       12 CALL                             R2 1 0
       13 JUMP                             ; [+3]
       14 GETUPVAL                         R2 4
       15 LOADB                            R3 1
       16 CALL                             R2 1 0
       17 GETIMPORT                        R2 K4 [task.spawn]
       19 NEWCLOSURE                       R3 P0
       20 CAPTURE                          UPVAL U5
       21 CAPTURE                          UPVAL U6
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R1
       24 CAPTURE                          UPVAL U2
       25 CAPTURE                          UPVAL U3
       26 CAPTURE                          UPVAL U4
       27 CAPTURE                          UPVAL U7
       28 CALL                             R2 1 0
       29 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createAsync"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["get"]
        6 CALL                             R1 0 1
        7 GETUPVAL                         R2 2
        8 GETUPVAL                         R3 3
        9 GETUPVAL                         R4 4
       10 CALL                             R0 4 0
       11 RETURN                           R0 0

PROTO_18:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R0 K1 [pcall]
        9 CALL                             R0 1 2
       10 GETUPVAL                         R2 5
       11 GETTABLEKS                       R2 R2 K2 ["FFlagAssistantSkillsButtonLoading"]
       13 JUMPIFNOT                        R2 ; [+4]
       14 GETUPVAL                         R2 6
       15 LOADNIL                          R3
       16 CALL                             R2 1 0
       17 JUMP                             ; [+3]
       18 GETUPVAL                         R2 7
       19 LOADB                            R3 0
       20 CALL                             R2 1 0
       21 JUMPIF                           R0 ; [+4]
       22 GETIMPORT                        R2 K4 [warn]
       24 MOVE                             R3 R1
       25 CALL                             R2 1 0
       26 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R3 0
        1 LOADNIL                          R4
        2 CALL                             R3 1 0
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["FFlagAssistantSkillsButtonLoading"]
        6 JUMPIFNOT                        R3 ; [+4]
        7 GETUPVAL                         R3 2
        8 LOADK                            R4 K1 ["duplicate"]
        9 CALL                             R3 1 0
       10 JUMP                             ; [+3]
       11 GETUPVAL                         R3 3
       12 LOADB                            R4 1
       13 CALL                             R3 1 0
       14 GETIMPORT                        R3 K4 [task.spawn]
       16 NEWCLOSURE                       R4 P0
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          VAL R0
       20 CAPTURE                          VAL R1
       21 CAPTURE                          VAL R2
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          UPVAL U2
       24 CAPTURE                          UPVAL U3
       25 CALL                             R3 1 0
       26 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["getBySource"]
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["User"]
       10 GETUPVAL                         R3 3
       11 CALL                             R1 2 1
       12 JUMPIF                           R1 ; [+5]
       13 GETUPVAL                         R1 4
       14 GETTABLEKS                       R1 R1 K0 ["get"]
       16 GETUPVAL                         R2 3
       17 CALL                             R1 1 1
       18 JUMPIFNOT                        R1 ; [+13]
       19 GETTABLEKS                       R2 R1 K3 ["assetId"]
       21 JUMPIFNOT                        R2 ; [+10]
       22 GETTABLEKS                       R3 R0 K4 ["cloudSkillAssets"]
       24 GETTABLEKS                       R3 R3 K5 ["deleteAssetAsync"]
       26 GETTABLEKS                       R4 R1 K3 ["assetId"]
       28 FASTPCALL                        pcall 2 ; [+2]
       29 GETIMPORT                        R2 K7 [pcall]
       31 CALL                             R2 2 0
       32 GETUPVAL                         R2 1
       33 GETTABLEKS                       R2 R2 K8 ["unregister"]
       35 GETUPVAL                         R3 3
       36 GETUPVAL                         R4 2
       37 GETTABLEKS                       R4 R4 K2 ["User"]
       39 CALL                             R2 2 0
       40 GETUPVAL                         R2 4
       41 GETTABLEKS                       R2 R2 K9 ["remove"]
       43 GETUPVAL                         R3 3
       44 CALL                             R2 1 0
       45 GETUPVAL                         R2 5
       46 GETTABLEKS                       R2 R2 K10 ["getDisabledSetAsync"]
       48 MOVE                             R3 R0
       49 CALL                             R2 1 1
       50 LOADB                            R3 0
       51 GETUPVAL                         R5 3
       52 GETTABLE                         R4 R2 R5
       53 JUMPIFNOT                        R4 ; [+4]
       54 GETUPVAL                         R4 3
       55 LOADNIL                          R5
       56 SETTABLE                         R5 R2 R4
       57 LOADB                            R3 1
       58 GETUPVAL                         R4 5
       59 GETTABLEKS                       R4 R4 K11 ["unshadowRobloxSkill"]
       61 GETUPVAL                         R5 3
       62 MOVE                             R6 R2
       63 CALL                             R4 2 1
       64 JUMPIFNOT                        R4 ; [+1]
       65 LOADB                            R3 1
       66 JUMPIFNOT                        R3 ; [+6]
       67 GETUPVAL                         R4 5
       68 GETTABLEKS                       R4 R4 K12 ["persistDisabledSetAsync"]
       70 MOVE                             R5 R0
       71 MOVE                             R6 R2
       72 CALL                             R4 2 0
       73 GETUPVAL                         R4 6
       74 LOADNIL                          R5
       75 CALL                             R4 1 0
       76 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 CALL                             R1 1 0
        3 GETIMPORT                        R1 K2 [task.spawn]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U6
       13 CALL                             R1 1 0
       14 RETURN                           R0 0

PROTO_22:
        0 DUPTABLE                         R0 K13 [{"Title", "Description", "CreateNew", "CreateFromText", "Refresh", "PersonalGroup", "RobloxGroup", "NameInvalid", "NameTaken", "ImportParseError", "ImportEmptyBody", "ImportReadFailed", "ImportFailed"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K14 ["SettingsDialog"]
        3 LOADK                            R4 K15 ["SkillsTab"]
        4 NAMECALL                         R1 R1 K16 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["Title"]
        9 GETUPVAL                         R1 0
       10 LOADK                            R3 K17 ["Skills"]
       11 LOADK                            R4 K1 ["Description"]
       12 NAMECALL                         R1 R1 K16 ["getText"]
       14 CALL                             R1 3 1
       15 SETTABLEKS                       R1 R0 K1 ["Description"]
       17 GETUPVAL                         R1 0
       18 LOADK                            R3 K17 ["Skills"]
       19 LOADK                            R4 K2 ["CreateNew"]
       20 NAMECALL                         R1 R1 K16 ["getText"]
       22 CALL                             R1 3 1
       23 SETTABLEKS                       R1 R0 K2 ["CreateNew"]
       25 GETUPVAL                         R1 0
       26 LOADK                            R3 K17 ["Skills"]
       27 LOADK                            R4 K3 ["CreateFromText"]
       28 NAMECALL                         R1 R1 K16 ["getText"]
       30 CALL                             R1 3 1
       31 SETTABLEKS                       R1 R0 K3 ["CreateFromText"]
       33 GETUPVAL                         R1 0
       34 LOADK                            R3 K17 ["Skills"]
       35 LOADK                            R4 K4 ["Refresh"]
       36 NAMECALL                         R1 R1 K16 ["getText"]
       38 CALL                             R1 3 1
       39 SETTABLEKS                       R1 R0 K4 ["Refresh"]
       41 GETUPVAL                         R1 0
       42 LOADK                            R3 K17 ["Skills"]
       43 LOADK                            R4 K5 ["PersonalGroup"]
       44 NAMECALL                         R1 R1 K16 ["getText"]
       46 CALL                             R1 3 1
       47 SETTABLEKS                       R1 R0 K5 ["PersonalGroup"]
       49 GETUPVAL                         R1 0
       50 LOADK                            R3 K17 ["Skills"]
       51 LOADK                            R4 K6 ["RobloxGroup"]
       52 NAMECALL                         R1 R1 K16 ["getText"]
       54 CALL                             R1 3 1
       55 SETTABLEKS                       R1 R0 K6 ["RobloxGroup"]
       57 GETUPVAL                         R1 0
       58 LOADK                            R3 K17 ["Skills"]
       59 LOADK                            R4 K18 ["CreateNameInvalid"]
       60 NAMECALL                         R1 R1 K16 ["getText"]
       62 CALL                             R1 3 1
       63 SETTABLEKS                       R1 R0 K7 ["NameInvalid"]
       65 GETUPVAL                         R1 0
       66 LOADK                            R3 K17 ["Skills"]
       67 LOADK                            R4 K19 ["CreateNameTaken"]
       68 NAMECALL                         R1 R1 K16 ["getText"]
       70 CALL                             R1 3 1
       71 SETTABLEKS                       R1 R0 K8 ["NameTaken"]
       73 GETUPVAL                         R1 0
       74 LOADK                            R3 K17 ["Skills"]
       75 LOADK                            R4 K9 ["ImportParseError"]
       76 NAMECALL                         R1 R1 K16 ["getText"]
       78 CALL                             R1 3 1
       79 SETTABLEKS                       R1 R0 K9 ["ImportParseError"]
       81 GETUPVAL                         R1 0
       82 LOADK                            R3 K17 ["Skills"]
       83 LOADK                            R4 K10 ["ImportEmptyBody"]
       84 NAMECALL                         R1 R1 K16 ["getText"]
       86 CALL                             R1 3 1
       87 SETTABLEKS                       R1 R0 K10 ["ImportEmptyBody"]
       89 GETUPVAL                         R1 0
       90 LOADK                            R3 K17 ["Skills"]
       91 LOADK                            R4 K11 ["ImportReadFailed"]
       92 NAMECALL                         R1 R1 K16 ["getText"]
       94 CALL                             R1 3 1
       95 SETTABLEKS                       R1 R0 K11 ["ImportReadFailed"]
       97 GETUPVAL                         R1 0
       98 LOADK                            R3 K17 ["Skills"]
       99 LOADK                            R4 K12 ["ImportFailed"]
      100 NAMECALL                         R1 R1 K16 ["getText"]
      102 CALL                             R1 3 1
      103 SETTABLEKS                       R1 R0 K12 ["ImportFailed"]
      105 RETURN                           R0 1

PROTO_23:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["importFromFileAsync"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["get"]
        6 CALL                             R1 0 -1
        7 CALL                             R0 -1 -1
        8 RETURN                           R0 -1

PROTO_24:
        0 DUPCLOSURE                       R1 K0 [PROTO_23]
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K2 [pcall]
        6 CALL                             R0 1 2
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K3 ["FFlagAssistantSkillsButtonLoading"]
       10 JUMPIFNOT                        R2 ; [+4]
       11 GETUPVAL                         R2 3
       12 LOADNIL                          R3
       13 CALL                             R2 1 0
       14 JUMP                             ; [+3]
       15 GETUPVAL                         R2 4
       16 LOADB                            R3 0
       17 CALL                             R2 1 0
       18 JUMPIF                           R0 ; [+10]
       19 GETIMPORT                        R2 K5 [warn]
       21 MOVE                             R3 R1
       22 CALL                             R2 1 0
       23 GETUPVAL                         R2 5
       24 GETUPVAL                         R3 6
       25 GETTABLEKS                       R3 R3 K6 ["ImportFailed"]
       27 CALL                             R2 1 0
       28 RETURN                           R0 0
       29 GETTABLEKS                       R2 R1 K7 ["status"]
       31 JUMPIFNOTEQKS                    R2 K8 ["created"] ; [+6]
       33 GETUPVAL                         R2 7
       34 GETTABLEKS                       R3 R1 K9 ["name"]
       36 CALL                             R2 1 0
       37 RETURN                           R0 0
       38 GETTABLEKS                       R2 R1 K7 ["status"]
       40 JUMPIFNOTEQKS                    R2 K10 ["error"] ; [+60]
       42 GETTABLEKS                       R2 R1 K11 ["detail"]
       44 JUMPIFNOT                        R2 ; [+11]
       45 GETIMPORT                        R2 K5 [warn]
       47 LOADK                            R3 K12 ["[Assistant][Skills] import failed (%*): %*"]
       48 GETTABLEKS                       R5 R1 K13 ["code"]
       50 GETTABLEKS                       R6 R1 K11 ["detail"]
       52 NAMECALL                         R3 R3 K14 ["format"]
       54 CALL                             R3 3 1
       55 CALL                             R2 1 0
       56 GETUPVAL                         R2 5
       57 GETUPVAL                         R4 6
       58 GETTABLEKS                       R5 R1 K13 ["code"]
       60 GETUPVAL                         R6 0
       61 GETTABLEKS                       R6 R6 K15 ["ErrorCodes"]
       63 GETTABLEKS                       R7 R6 K16 ["NameInvalid"]
       65 JUMPIFNOTEQ                      R5 R7 ; [+4]
       67 GETTABLEKS                       R3 R4 K16 ["NameInvalid"]
       69 JUMP                             ; [+30]
       70 GETTABLEKS                       R7 R6 K17 ["NameTaken"]
       72 JUMPIFNOTEQ                      R5 R7 ; [+4]
       74 GETTABLEKS                       R3 R4 K17 ["NameTaken"]
       76 JUMP                             ; [+23]
       77 GETTABLEKS                       R7 R6 K18 ["EmptyBody"]
       79 JUMPIFNOTEQ                      R5 R7 ; [+4]
       81 GETTABLEKS                       R3 R4 K19 ["ImportEmptyBody"]
       83 JUMP                             ; [+16]
       84 GETTABLEKS                       R7 R6 K20 ["ParseError"]
       86 JUMPIFNOTEQ                      R5 R7 ; [+4]
       88 GETTABLEKS                       R3 R4 K21 ["ImportParseError"]
       90 JUMP                             ; [+9]
       91 GETTABLEKS                       R7 R6 K22 ["ReadFailed"]
       93 JUMPIFNOTEQ                      R5 R7 ; [+4]
       95 GETTABLEKS                       R3 R4 K23 ["ImportReadFailed"]
       97 JUMP                             ; [+2]
       98 GETTABLEKS                       R3 R4 K6 ["ImportFailed"]
      100 CALL                             R2 1 0
      101 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantSkillsButtonLoading"]
        6 JUMPIFNOT                        R0 ; [+4]
        7 GETUPVAL                         R0 2
        8 LOADK                            R1 K1 ["import"]
        9 CALL                             R0 1 0
       10 JUMP                             ; [+3]
       11 GETUPVAL                         R0 3
       12 LOADB                            R1 1
       13 CALL                             R0 1 0
       14 GETIMPORT                        R0 K4 [task.spawn]
       16 NEWCLOSURE                       R1 P0
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          UPVAL U1
       20 CAPTURE                          UPVAL U2
       21 CAPTURE                          UPVAL U3
       22 CAPTURE                          UPVAL U0
       23 CAPTURE                          UPVAL U6
       24 CAPTURE                          UPVAL U7
       25 CALL                             R0 1 0
       26 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K0 ["useState"]
        7 LOADNIL                          R4
        8 CALL                             R3 1 2
        9 GETUPVAL                         R5 2
       10 GETTABLEKS                       R5 R5 K0 ["useState"]
       12 LOADB                            R6 0
       13 CALL                             R5 1 2
       14 GETUPVAL                         R7 2
       15 GETTABLEKS                       R7 R7 K0 ["useState"]
       17 LOADB                            R8 0
       18 CALL                             R7 1 2
       19 GETUPVAL                         R9 2
       20 GETTABLEKS                       R9 R9 K0 ["useState"]
       22 LOADNIL                          R10
       23 CALL                             R9 1 2
       24 GETUPVAL                         R12 3
       25 GETTABLEKS                       R12 R12 K1 ["FFlagAssistantSkillsButtonLoading"]
       27 JUMPIFNOT                        R12 ; [+5]
       28 JUMPIFNOTEQKNIL                  R9 ; [+2]
       30 LOADB                            R11 0 +1
       31 LOADB                            R11 1
       32 JUMP                             ; [+1]
       33 MOVE                             R11 R7
       34 GETUPVAL                         R12 2
       35 GETTABLEKS                       R12 R12 K0 ["useState"]
       37 LOADNIL                          R13
       38 CALL                             R12 1 2
       39 NEWTABLE                         R14 0 0
       41 NEWTABLE                         R15 0 0
       43 MOVE                             R16 R1
       44 LOADNIL                          R17
       45 LOADNIL                          R18
       46 FORGPREP                         R16
       47 DUPTABLE                         R21 K7 [{["skill"], ["isEnabled"] = True, ["isToggleDisabled"] = False}]
       48 SETTABLEKS                       R20 R21 K2 ["skill"]
       50 SETTABLE                         R21 R14 R19
       51 GETTABLEKS                       R21 R20 K8 ["source"]
       53 GETUPVAL                         R22 4
       54 GETTABLEKS                       R22 R22 K9 ["User"]
       56 JUMPIFNOTEQ                      R21 R22 ; [+3]
       58 LOADB                            R21 1
       59 SETTABLE                         R21 R15 R19
       60 FORGLOOP                         R16 2 ; [-14]
       62 MOVE                             R16 R2
       63 LOADNIL                          R17
       64 LOADNIL                          R18
       65 FORGPREP                         R16
       66 DUPTABLE                         R21 K10 [{["skill"], ["isEnabled"] = False, ["isToggleDisabled"] = False}]
       67 SETTABLEKS                       R20 R21 K2 ["skill"]
       69 SETTABLE                         R21 R14 R19
       70 FORGLOOP                         R16 2 ; [-5]
       72 MOVE                             R16 R14
       73 LOADNIL                          R17
       74 LOADNIL                          R18
       75 FORGPREP                         R16
       76 GETTABLEKS                       R21 R20 K2 ["skill"]
       78 GETTABLEKS                       R21 R21 K8 ["source"]
       80 GETUPVAL                         R22 4
       81 GETTABLEKS                       R22 R22 K11 ["Roblox"]
       83 JUMPIFNOTEQ                      R21 R22 ; [+19]
       85 LOADN                            R24 1
       86 LOADN                            R25 4
       87 NAMECALL                         R22 R19 K12 ["sub"]
       89 CALL                             R22 3 1
       90 JUMPIFNOTEQKS                    R22 K13 ["rbx-"] ; [+6]
       92 LOADN                            R23 5
       93 NAMECALL                         R21 R19 K12 ["sub"]
       95 CALL                             R21 2 1
       96 JUMP                             ; [+1]
       97 MOVE                             R21 R19
       98 GETTABLE                         R22 R15 R21
       99 JUMPIFNOT                        R22 ; [+3]
      100 LOADB                            R22 1
      101 SETTABLEKS                       R22 R20 K5 ["isToggleDisabled"]
      103 FORGLOOP                         R16 2 ; [-28]
      105 LOADNIL                          R16
      106 JUMPIFNOT                        R3 ; [+11]
      107 GETTABLE                         R17 R14 R3
      108 JUMPIFNOT                        R17 ; [+3]
      109 GETTABLEKS                       R16 R17 K2 ["skill"]
      111 JUMP                             ; [+1]
      112 LOADNIL                          R16
      113 JUMPIFNOTEQKNIL                  R16 ; [+4]
      115 MOVE                             R18 R4
      116 LOADNIL                          R19
      117 CALL                             R18 1 0
      118 GETUPVAL                         R17 2
      119 GETTABLEKS                       R17 R17 K14 ["useCallback"]
      121 NEWCLOSURE                       R18 P0
      122 CAPTURE                          VAL R4
      123 CAPTURE                          VAL R3
      124 NEWTABLE                         R19 0 1
      126 MOVE                             R20 R3
      127 SETLIST                          R19 R20 1 [1]
      129 CALL                             R17 2 1
      130 GETUPVAL                         R18 2
      131 GETTABLEKS                       R18 R18 K14 ["useCallback"]
      133 NEWCLOSURE                       R19 P1
      134 CAPTURE                          VAL R13
      135 CAPTURE                          VAL R14
      136 CAPTURE                          UPVAL U5
      137 CAPTURE                          UPVAL U6
      138 CAPTURE                          UPVAL U4
      139 CAPTURE                          UPVAL U7
      140 CAPTURE                          UPVAL U8
      141 NEWTABLE                         R20 0 1
      143 MOVE                             R21 R14
      144 SETLIST                          R20 R21 1 [1]
      146 CALL                             R18 2 1
      147 GETUPVAL                         R19 2
      148 GETTABLEKS                       R19 R19 K14 ["useCallback"]
      150 NEWCLOSURE                       R20 P2
      151 CAPTURE                          VAL R13
      152 CAPTURE                          UPVAL U3
      153 CAPTURE                          VAL R10
      154 CAPTURE                          VAL R8
      155 CAPTURE                          UPVAL U9
      156 CAPTURE                          UPVAL U5
      157 NEWTABLE                         R21 0 0
      159 CALL                             R19 2 1
      160 GETUPVAL                         R20 2
      161 GETTABLEKS                       R20 R20 K14 ["useCallback"]
      163 NEWCLOSURE                       R21 P3
      164 CAPTURE                          VAL R0
      165 CAPTURE                          UPVAL U10
      166 NEWTABLE                         R22 0 1
      168 JUMPIFNOT                        R0 ; [+3]
      169 GETTABLEKS                       R23 R0 K15 ["onClose"]
      171 JUMP                             ; [+1]
      172 LOADNIL                          R23
      173 SETLIST                          R22 R23 1 [1]
      175 CALL                             R20 2 1
      176 GETUPVAL                         R21 2
      177 GETTABLEKS                       R21 R21 K14 ["useCallback"]
      179 NEWCLOSURE                       R22 P4
      180 CAPTURE                          VAL R6
      181 NEWTABLE                         R23 0 0
      183 CALL                             R21 2 1
      184 GETUPVAL                         R22 2
      185 GETTABLEKS                       R22 R22 K14 ["useCallback"]
      187 NEWCLOSURE                       R23 P5
      188 CAPTURE                          VAL R6
      189 NEWTABLE                         R24 0 0
      191 CALL                             R22 2 1
      192 GETUPVAL                         R23 2
      193 GETTABLEKS                       R23 R23 K14 ["useCallback"]
      195 NEWCLOSURE                       R24 P6
      196 CAPTURE                          VAL R13
      197 CAPTURE                          VAL R6
      198 CAPTURE                          UPVAL U3
      199 CAPTURE                          VAL R10
      200 CAPTURE                          VAL R8
      201 CAPTURE                          UPVAL U11
      202 CAPTURE                          UPVAL U5
      203 CAPTURE                          VAL R4
      204 NEWTABLE                         R25 0 0
      206 CALL                             R23 2 1
      207 GETUPVAL                         R24 2
      208 GETTABLEKS                       R24 R24 K14 ["useCallback"]
      210 NEWCLOSURE                       R25 P7
      211 CAPTURE                          VAL R13
      212 CAPTURE                          UPVAL U3
      213 CAPTURE                          VAL R10
      214 CAPTURE                          VAL R8
      215 CAPTURE                          UPVAL U11
      216 CAPTURE                          UPVAL U5
      217 NEWTABLE                         R26 0 0
      219 CALL                             R24 2 1
      220 GETUPVAL                         R25 2
      221 GETTABLEKS                       R25 R25 K14 ["useCallback"]
      223 NEWCLOSURE                       R26 P8
      224 CAPTURE                          VAL R13
      225 CAPTURE                          UPVAL U5
      226 CAPTURE                          UPVAL U7
      227 CAPTURE                          UPVAL U4
      228 CAPTURE                          UPVAL U8
      229 CAPTURE                          UPVAL U6
      230 CAPTURE                          VAL R4
      231 NEWTABLE                         R27 0 0
      233 CALL                             R25 2 1
      234 GETUPVAL                         R26 2
      235 GETTABLEKS                       R26 R26 K16 ["useMemo"]
      237 DUPCLOSURE                       R27 K17 [PROTO_22]
      238 CAPTURE                          UPVAL U12
      239 NEWTABLE                         R28 0 1
      241 GETUPVAL                         R29 12
      242 GETTABLEKS                       R29 R29 K18 ["locale"]
      244 SETLIST                          R28 R29 1 [1]
      246 CALL                             R26 2 1
      247 GETUPVAL                         R27 2
      248 GETTABLEKS                       R27 R27 K14 ["useCallback"]
      250 NEWCLOSURE                       R28 P10
      251 CAPTURE                          VAL R13
      252 CAPTURE                          UPVAL U3
      253 CAPTURE                          VAL R10
      254 CAPTURE                          VAL R8
      255 CAPTURE                          UPVAL U13
      256 CAPTURE                          UPVAL U5
      257 CAPTURE                          VAL R26
      258 CAPTURE                          VAL R4
      259 NEWTABLE                         R29 0 1
      261 MOVE                             R30 R26
      262 SETLIST                          R29 R30 1 [1]
      264 CALL                             R27 2 1
      265 GETUPVAL                         R28 14
      266 CALL                             R28 0 1
      267 LOADB                            R29 0
      268 JUMPIFNOTEQKS                    R9 K19 ["duplicate"] ; [+13]
      270 LOADB                            R29 0
      271 JUMPIFEQKNIL                     R16 ; [+10]
      273 GETTABLEKS                       R30 R16 K8 ["source"]
      275 GETUPVAL                         R31 4
      276 GETTABLEKS                       R31 R31 K9 ["User"]
      278 JUMPIFNOTEQ                      R30 R31 ; [+2]
      280 LOADB                            R29 0 +1
      281 LOADB                            R29 1
      282 GETUPVAL                         R30 3
      283 GETTABLEKS                       R30 R30 K1 ["FFlagAssistantSkillsButtonLoading"]
      285 JUMPIFNOT                        R30 ; [+6]
      286 JUMPIFEQKNIL                     R9 ; [+4]
      288 LOADB                            R30 1
      289 JUMPIFNOTEQKS                    R9 K19 ["duplicate"] ; [+2]
      291 MOVE                             R30 R29
      292 GETUPVAL                         R31 14
      293 CALL                             R31 0 1
      294 GETUPVAL                         R32 15
      295 GETUPVAL                         R33 16
      296 DUPTABLE                         R34 K23 [{["tag"] = "col gap-small size-full-full", ["testId"]}]
      297 GETUPVAL                         R35 17
      298 GETTABLEKS                       R35 R35 K24 ["Skills"]
      300 GETTABLEKS                       R35 R35 K25 ["TabContent"]
      302 SETTABLEKS                       R35 R34 K22 ["testId"]
      304 DUPTABLE                         R35 K33 [{"TitleAndButtons", "ImportError", "Description", "TreeScroll", "DetailDivider", "DetailPane", "CreateModal"}]
      305 GETUPVAL                         R36 15
      306 GETUPVAL                         R37 16
      307 DUPTABLE                         R38 K36 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-small size-full-0 auto-y"}]
      308 MOVE                             R39 R28
      309 CALL                             R39 0 1
      310 SETTABLEKS                       R39 R38 K34 ["LayoutOrder"]
      312 DUPTABLE                         R39 K44 [{"TitleText", "Spacer", "LoadingSpinner", "RefreshButton", "CreateNewButton", "CreateFromTextButton", "UploadButton"}]
      313 GETUPVAL                         R40 15
      314 GETUPVAL                         R41 18
      315 DUPTABLE                         R42 K47 [{["tag"] = "auto-xy text-title-medium text-align-x-left", ["Text"], ["LayoutOrder"]}]
      316 GETTABLEKS                       R43 R26 K48 ["Title"]
      318 SETTABLEKS                       R43 R42 K46 ["Text"]
      320 MOVE                             R43 R31
      321 CALL                             R43 0 1
      322 SETTABLEKS                       R43 R42 K34 ["LayoutOrder"]
      324 CALL                             R40 2 1
      325 SETTABLEKS                       R40 R39 K37 ["TitleText"]
      327 GETUPVAL                         R40 15
      328 GETUPVAL                         R41 16
      329 DUPTABLE                         R42 K50 [{["tag"] = "fill", ["LayoutOrder"]}]
      330 MOVE                             R43 R31
      331 CALL                             R43 0 1
      332 SETTABLEKS                       R43 R42 K34 ["LayoutOrder"]
      334 CALL                             R40 2 1
      335 SETTABLEKS                       R40 R39 K38 ["Spacer"]
      337 JUMPIFNOT                        R11 ; [+15]
      338 JUMPIF                           R30 ; [+14]
      339 GETUPVAL                         R40 15
      340 GETUPVAL                         R41 19
      341 DUPTABLE                         R42 K52 [{"size", "LayoutOrder"}]
      342 GETUPVAL                         R43 20
      343 GETTABLEKS                       R43 R43 K53 ["Small"]
      345 SETTABLEKS                       R43 R42 K51 ["size"]
      347 MOVE                             R43 R31
      348 CALL                             R43 0 1
      349 SETTABLEKS                       R43 R42 K34 ["LayoutOrder"]
      351 CALL                             R40 2 1
      352 JUMP                             ; [+1]
      353 LOADNIL                          R40
      354 SETTABLEKS                       R40 R39 K39 ["LoadingSpinner"]
      356 GETUPVAL                         R41 3
      357 GETTABLEKS                       R41 R41 K1 ["FFlagAssistantSkillsButtonLoading"]
      359 JUMPIFNOT                        R41 ; [+45]
      360 GETUPVAL                         R40 15
      361 GETUPVAL                         R41 21
      362 DUPTABLE                         R42 K59 [{"icon", "size", "variant", "onActivated", "isDisabled", "isLoading", "testId", "LayoutOrder"}]
      363 GETUPVAL                         R43 22
      364 GETTABLEKS                       R43 R43 K60 ["Enums"]
      366 GETTABLEKS                       R43 R43 K61 ["IconName"]
      368 GETTABLEKS                       R43 R43 K62 ["TwoArrowsSpinClockwise"]
      370 SETTABLEKS                       R43 R42 K54 ["icon"]
      372 GETUPVAL                         R43 23
      373 GETTABLEKS                       R43 R43 K63 ["XSmall"]
      375 SETTABLEKS                       R43 R42 K51 ["size"]
      377 GETUPVAL                         R43 24
      378 GETTABLEKS                       R43 R43 K64 ["Utility"]
      380 SETTABLEKS                       R43 R42 K55 ["variant"]
      382 SETTABLEKS                       R19 R42 K56 ["onActivated"]
      384 SETTABLEKS                       R11 R42 K57 ["isDisabled"]
      386 JUMPIFEQKS                       R9 K65 ["refresh"] ; [+2]
      388 LOADB                            R43 0 +1
      389 LOADB                            R43 1
      390 SETTABLEKS                       R43 R42 K58 ["isLoading"]
      392 GETUPVAL                         R43 17
      393 GETTABLEKS                       R43 R43 K24 ["Skills"]
      395 GETTABLEKS                       R43 R43 K40 ["RefreshButton"]
      397 SETTABLEKS                       R43 R42 K22 ["testId"]
      399 MOVE                             R43 R31
      400 CALL                             R43 0 1
      401 SETTABLEKS                       R43 R42 K34 ["LayoutOrder"]
      403 CALL                             R40 2 1
      404 JUMP                             ; [+42]
      405 GETUPVAL                         R40 15
      406 GETUPVAL                         R41 25
      407 DUPTABLE                         R42 K66 [{"icon", "size", "variant", "onActivated", "isDisabled", "testId", "LayoutOrder"}]
      408 GETUPVAL                         R43 22
      409 GETTABLEKS                       R43 R43 K60 ["Enums"]
      411 GETTABLEKS                       R43 R43 K61 ["IconName"]
      413 GETTABLEKS                       R43 R43 K62 ["TwoArrowsSpinClockwise"]
      415 SETTABLEKS                       R43 R42 K54 ["icon"]
      417 GETUPVAL                         R43 22
      418 GETTABLEKS                       R43 R43 K60 ["Enums"]
      420 GETTABLEKS                       R43 R43 K67 ["InputSize"]
      422 GETTABLEKS                       R43 R43 K63 ["XSmall"]
      424 SETTABLEKS                       R43 R42 K51 ["size"]
      426 GETUPVAL                         R43 24
      427 GETTABLEKS                       R43 R43 K64 ["Utility"]
      429 SETTABLEKS                       R43 R42 K55 ["variant"]
      431 SETTABLEKS                       R19 R42 K56 ["onActivated"]
      433 SETTABLEKS                       R11 R42 K57 ["isDisabled"]
      435 GETUPVAL                         R43 17
      436 GETTABLEKS                       R43 R43 K24 ["Skills"]
      438 GETTABLEKS                       R43 R43 K40 ["RefreshButton"]
      440 SETTABLEKS                       R43 R42 K22 ["testId"]
      442 MOVE                             R43 R31
      443 CALL                             R43 0 1
      444 SETTABLEKS                       R43 R42 K34 ["LayoutOrder"]
      446 CALL                             R40 2 1
      447 SETTABLEKS                       R40 R39 K40 ["RefreshButton"]
      449 GETUPVAL                         R40 15
      450 GETUPVAL                         R41 21
      451 DUPTABLE                         R42 K69 [{"text", "size", "variant", "onActivated", "isDisabled", "testId", "LayoutOrder"}]
      452 GETTABLEKS                       R43 R26 K70 ["CreateNew"]
      454 SETTABLEKS                       R43 R42 K68 ["text"]
      456 GETUPVAL                         R43 23
      457 GETTABLEKS                       R43 R43 K63 ["XSmall"]
      459 SETTABLEKS                       R43 R42 K51 ["size"]
      461 GETUPVAL                         R43 24
      462 GETTABLEKS                       R43 R43 K71 ["Emphasis"]
      464 SETTABLEKS                       R43 R42 K55 ["variant"]
      466 SETTABLEKS                       R20 R42 K56 ["onActivated"]
      468 GETUPVAL                         R44 3
      469 GETTABLEKS                       R44 R44 K1 ["FFlagAssistantSkillsButtonLoading"]
      471 JUMPIFNOT                        R44 ; [+2]
      472 MOVE                             R43 R11
      473 JUMP                             ; [+1]
      474 LOADNIL                          R43
      475 SETTABLEKS                       R43 R42 K57 ["isDisabled"]
      477 GETUPVAL                         R43 17
      478 GETTABLEKS                       R43 R43 K24 ["Skills"]
      480 GETTABLEKS                       R43 R43 K41 ["CreateNewButton"]
      482 SETTABLEKS                       R43 R42 K22 ["testId"]
      484 MOVE                             R43 R31
      485 CALL                             R43 0 1
      486 SETTABLEKS                       R43 R42 K34 ["LayoutOrder"]
      488 CALL                             R40 2 1
      489 SETTABLEKS                       R40 R39 K41 ["CreateNewButton"]
      491 GETUPVAL                         R40 15
      492 GETUPVAL                         R41 21
      493 DUPTABLE                         R42 K72 [{"text", "size", "variant", "onActivated", "isDisabled", "isLoading", "testId", "LayoutOrder"}]
      494 GETTABLEKS                       R43 R26 K73 ["CreateFromText"]
      496 SETTABLEKS                       R43 R42 K68 ["text"]
      498 GETUPVAL                         R43 23
      499 GETTABLEKS                       R43 R43 K63 ["XSmall"]
      501 SETTABLEKS                       R43 R42 K51 ["size"]
      503 GETUPVAL                         R43 24
      504 GETTABLEKS                       R43 R43 K74 ["Standard"]
      506 SETTABLEKS                       R43 R42 K55 ["variant"]
      508 SETTABLEKS                       R21 R42 K56 ["onActivated"]
      510 GETUPVAL                         R44 3
      511 GETTABLEKS                       R44 R44 K1 ["FFlagAssistantSkillsButtonLoading"]
      513 JUMPIFNOT                        R44 ; [+2]
      514 MOVE                             R43 R11
      515 JUMP                             ; [+1]
      516 LOADNIL                          R43
      517 SETTABLEKS                       R43 R42 K57 ["isDisabled"]
      519 GETUPVAL                         R44 3
      520 GETTABLEKS                       R44 R44 K1 ["FFlagAssistantSkillsButtonLoading"]
      522 JUMPIFNOT                        R44 ; [+5]
      523 JUMPIFEQKS                       R9 K75 ["create"] ; [+2]
      525 LOADB                            R43 0 +1
      526 LOADB                            R43 1
      527 JUMP                             ; [+1]
      528 LOADNIL                          R43
      529 SETTABLEKS                       R43 R42 K58 ["isLoading"]
      531 GETUPVAL                         R43 17
      532 GETTABLEKS                       R43 R43 K24 ["Skills"]
      534 GETTABLEKS                       R43 R43 K42 ["CreateFromTextButton"]
      536 SETTABLEKS                       R43 R42 K22 ["testId"]
      538 MOVE                             R43 R31
      539 CALL                             R43 0 1
      540 SETTABLEKS                       R43 R42 K34 ["LayoutOrder"]
      542 CALL                             R40 2 1
      543 SETTABLEKS                       R40 R39 K42 ["CreateFromTextButton"]
      545 GETUPVAL                         R41 3
      546 GETTABLEKS                       R41 R41 K1 ["FFlagAssistantSkillsButtonLoading"]
      548 JUMPIFNOT                        R41 ; [+45]
      549 GETUPVAL                         R40 15
      550 GETUPVAL                         R41 21
      551 DUPTABLE                         R42 K59 [{"icon", "size", "variant", "onActivated", "isDisabled", "isLoading", "testId", "LayoutOrder"}]
      552 GETUPVAL                         R43 22
      553 GETTABLEKS                       R43 R43 K60 ["Enums"]
      555 GETTABLEKS                       R43 R43 K61 ["IconName"]
      557 GETTABLEKS                       R43 R43 K76 ["ArrowUpFromLine"]
      559 SETTABLEKS                       R43 R42 K54 ["icon"]
      561 GETUPVAL                         R43 23
      562 GETTABLEKS                       R43 R43 K63 ["XSmall"]
      564 SETTABLEKS                       R43 R42 K51 ["size"]
      566 GETUPVAL                         R43 24
      567 GETTABLEKS                       R43 R43 K64 ["Utility"]
      569 SETTABLEKS                       R43 R42 K55 ["variant"]
      571 SETTABLEKS                       R27 R42 K56 ["onActivated"]
      573 SETTABLEKS                       R11 R42 K57 ["isDisabled"]
      575 JUMPIFEQKS                       R9 K77 ["import"] ; [+2]
      577 LOADB                            R43 0 +1
      578 LOADB                            R43 1
      579 SETTABLEKS                       R43 R42 K58 ["isLoading"]
      581 GETUPVAL                         R43 17
      582 GETTABLEKS                       R43 R43 K24 ["Skills"]
      584 GETTABLEKS                       R43 R43 K43 ["UploadButton"]
      586 SETTABLEKS                       R43 R42 K22 ["testId"]
      588 MOVE                             R43 R31
      589 CALL                             R43 0 1
      590 SETTABLEKS                       R43 R42 K34 ["LayoutOrder"]
      592 CALL                             R40 2 1
      593 JUMP                             ; [+42]
      594 GETUPVAL                         R40 15
      595 GETUPVAL                         R41 25
      596 DUPTABLE                         R42 K66 [{"icon", "size", "variant", "onActivated", "isDisabled", "testId", "LayoutOrder"}]
      597 GETUPVAL                         R43 22
      598 GETTABLEKS                       R43 R43 K60 ["Enums"]
      600 GETTABLEKS                       R43 R43 K61 ["IconName"]
      602 GETTABLEKS                       R43 R43 K76 ["ArrowUpFromLine"]
      604 SETTABLEKS                       R43 R42 K54 ["icon"]
      606 GETUPVAL                         R43 22
      607 GETTABLEKS                       R43 R43 K60 ["Enums"]
      609 GETTABLEKS                       R43 R43 K67 ["InputSize"]
      611 GETTABLEKS                       R43 R43 K63 ["XSmall"]
      613 SETTABLEKS                       R43 R42 K51 ["size"]
      615 GETUPVAL                         R43 24
      616 GETTABLEKS                       R43 R43 K64 ["Utility"]
      618 SETTABLEKS                       R43 R42 K55 ["variant"]
      620 SETTABLEKS                       R27 R42 K56 ["onActivated"]
      622 SETTABLEKS                       R11 R42 K57 ["isDisabled"]
      624 GETUPVAL                         R43 17
      625 GETTABLEKS                       R43 R43 K24 ["Skills"]
      627 GETTABLEKS                       R43 R43 K43 ["UploadButton"]
      629 SETTABLEKS                       R43 R42 K22 ["testId"]
      631 MOVE                             R43 R31
      632 CALL                             R43 0 1
      633 SETTABLEKS                       R43 R42 K34 ["LayoutOrder"]
      635 CALL                             R40 2 1
      636 SETTABLEKS                       R40 R39 K43 ["UploadButton"]
      638 CALL                             R36 3 1
      639 SETTABLEKS                       R36 R35 K26 ["TitleAndButtons"]
      641 JUMPIFEQKNIL                     R12 ; [+19]
      643 GETUPVAL                         R36 15
      644 GETUPVAL                         R37 18
      645 DUPTABLE                         R38 K79 [{["tag"] = "auto-xy text-caption-small text-wrap text-align-x-left content-system-warning", ["Text"], ["testId"], ["LayoutOrder"]}]
      646 SETTABLEKS                       R12 R38 K46 ["Text"]
      648 GETUPVAL                         R39 17
      649 GETTABLEKS                       R39 R39 K24 ["Skills"]
      651 GETTABLEKS                       R39 R39 K27 ["ImportError"]
      653 SETTABLEKS                       R39 R38 K22 ["testId"]
      655 MOVE                             R39 R28
      656 CALL                             R39 0 1
      657 SETTABLEKS                       R39 R38 K34 ["LayoutOrder"]
      659 CALL                             R36 2 1
      660 JUMP                             ; [+1]
      661 LOADNIL                          R36
      662 SETTABLEKS                       R36 R35 K27 ["ImportError"]
      664 GETUPVAL                         R36 15
      665 GETUPVAL                         R37 18
      666 DUPTABLE                         R38 K81 [{["tag"] = "auto-xy text-caption-small text-wrap text-align-x-left", ["Text"], ["LayoutOrder"]}]
      667 GETTABLEKS                       R39 R26 K28 ["Description"]
      669 SETTABLEKS                       R39 R38 K46 ["Text"]
      671 MOVE                             R39 R28
      672 CALL                             R39 0 1
      673 SETTABLEKS                       R39 R38 K34 ["LayoutOrder"]
      675 CALL                             R36 2 1
      676 SETTABLEKS                       R36 R35 K28 ["Description"]
      678 GETUPVAL                         R36 15
      679 GETUPVAL                         R37 26
      680 DUPTABLE                         R38 K85 [{"Size", "LayoutOrder", "scroll", "layout"}]
      681 GETIMPORT                        R39 K88 [UDim2.new]
      683 LOADN                            R40 1
      684 LOADN                            R41 0
      685 LOADN                            R42 1
      686 JUMPIFNOT                        R16 ; [+2]
      687 LOADN                            R45 200
      688 JUMP                             ; [+1]
      689 LOADN                            R45 120
      690 MINUS                            R44 R45
      691 JUMPIFEQKNIL                     R12 ; [+3]
      693 LOADN                            R45 48
      694 JUMP                             ; [+1]
      695 LOADN                            R45 0
      696 SUB                              R43 R44 R45
      697 CALL                             R39 4 1
      698 SETTABLEKS                       R39 R38 K82 ["Size"]
      700 MOVE                             R39 R28
      701 CALL                             R39 0 1
      702 SETTABLEKS                       R39 R38 K34 ["LayoutOrder"]
      704 DUPTABLE                         R39 K93 [{"AutomaticCanvasSize", "CanvasSize", "ScrollingDirection", "scrollBarVisibility"}]
      705 GETIMPORT                        R40 K97 [Enum.AutomaticSize.Y]
      707 SETTABLEKS                       R40 R39 K89 ["AutomaticCanvasSize"]
      709 GETIMPORT                        R40 K88 [UDim2.new]
      711 LOADN                            R41 0
      712 LOADN                            R42 0
      713 LOADN                            R43 0
      714 LOADN                            R44 0
      715 CALL                             R40 4 1
      716 SETTABLEKS                       R40 R39 K90 ["CanvasSize"]
      718 GETIMPORT                        R40 K98 [Enum.ScrollingDirection.Y]
      720 SETTABLEKS                       R40 R39 K91 ["ScrollingDirection"]
      722 GETUPVAL                         R40 22
      723 GETTABLEKS                       R40 R40 K60 ["Enums"]
      725 GETTABLEKS                       R40 R40 K99 ["Visibility"]
      727 GETTABLEKS                       R40 R40 K100 ["Auto"]
      729 SETTABLEKS                       R40 R39 K92 ["scrollBarVisibility"]
      731 SETTABLEKS                       R39 R38 K83 ["scroll"]
      733 DUPTABLE                         R39 K103 [{"SortOrder", "FillDirection"}]
      734 GETIMPORT                        R40 K104 [Enum.SortOrder.LayoutOrder]
      736 SETTABLEKS                       R40 R39 K101 ["SortOrder"]
      738 GETIMPORT                        R40 K106 [Enum.FillDirection.Vertical]
      740 SETTABLEKS                       R40 R39 K102 ["FillDirection"]
      742 SETTABLEKS                       R39 R38 K84 ["layout"]
      744 DUPTABLE                         R39 K108 [{"Tree"}]
      745 GETUPVAL                         R40 15
      746 GETUPVAL                         R41 27
      747 DUPTABLE                         R42 K116 [{["skills"], ["personalGroupLabel"], ["robloxGroupLabel"], ["selectedSkillName"], ["onSelectSkill"], ["onToggleSkill"], ["LayoutOrder"] = 1}]
      748 SETTABLEKS                       R14 R42 K109 ["skills"]
      750 GETTABLEKS                       R43 R26 K117 ["PersonalGroup"]
      752 SETTABLEKS                       R43 R42 K110 ["personalGroupLabel"]
      754 GETTABLEKS                       R43 R26 K118 ["RobloxGroup"]
      756 SETTABLEKS                       R43 R42 K111 ["robloxGroupLabel"]
      758 SETTABLEKS                       R3 R42 K112 ["selectedSkillName"]
      760 SETTABLEKS                       R17 R42 K113 ["onSelectSkill"]
      762 SETTABLEKS                       R18 R42 K114 ["onToggleSkill"]
      764 CALL                             R40 2 1
      765 SETTABLEKS                       R40 R39 K107 ["Tree"]
      767 CALL                             R36 3 1
      768 SETTABLEKS                       R36 R35 K29 ["TreeScroll"]
      770 GETUPVAL                         R36 15
      771 GETUPVAL                         R37 28
      772 DUPTABLE                         R38 K119 [{"LayoutOrder"}]
      773 MOVE                             R39 R28
      774 CALL                             R39 0 1
      775 SETTABLEKS                       R39 R38 K34 ["LayoutOrder"]
      777 CALL                             R36 2 1
      778 SETTABLEKS                       R36 R35 K30 ["DetailDivider"]
      780 GETUPVAL                         R36 15
      781 GETUPVAL                         R37 29
      782 DUPTABLE                         R38 K123 [{"skill", "isDisabled", "isDuplicating", "onDeleteSkill", "onDuplicateSkill", "onClose", "LayoutOrder"}]
      783 SETTABLEKS                       R16 R38 K2 ["skill"]
      785 GETUPVAL                         R40 3
      786 GETTABLEKS                       R40 R40 K1 ["FFlagAssistantSkillsButtonLoading"]
      788 JUMPIFNOT                        R40 ; [+2]
      789 MOVE                             R39 R11
      790 JUMP                             ; [+1]
      791 LOADNIL                          R39
      792 SETTABLEKS                       R39 R38 K57 ["isDisabled"]
      794 GETUPVAL                         R40 3
      795 GETTABLEKS                       R40 R40 K1 ["FFlagAssistantSkillsButtonLoading"]
      797 JUMPIFNOT                        R40 ; [+5]
      798 JUMPIFEQKS                       R9 K19 ["duplicate"] ; [+2]
      800 LOADB                            R39 0 +1
      801 LOADB                            R39 1
      802 JUMP                             ; [+1]
      803 LOADNIL                          R39
      804 SETTABLEKS                       R39 R38 K120 ["isDuplicating"]
      806 SETTABLEKS                       R25 R38 K121 ["onDeleteSkill"]
      808 SETTABLEKS                       R24 R38 K122 ["onDuplicateSkill"]
      810 JUMPIFNOT                        R0 ; [+3]
      811 GETTABLEKS                       R39 R0 K15 ["onClose"]
      813 JUMP                             ; [+1]
      814 LOADNIL                          R39
      815 SETTABLEKS                       R39 R38 K15 ["onClose"]
      817 MOVE                             R39 R28
      818 CALL                             R39 0 1
      819 SETTABLEKS                       R39 R38 K34 ["LayoutOrder"]
      821 CALL                             R36 2 1
      822 SETTABLEKS                       R36 R35 K31 ["DetailPane"]
      824 JUMPIFNOT                        R5 ; [+18]
      825 GETUPVAL                         R36 15
      826 GETUPVAL                         R37 30
      827 DUPTABLE                         R38 K126 [{"existingUserSkills", "onCreate", "onClose"}]
      828 GETUPVAL                         R39 7
      829 GETTABLEKS                       R39 R39 K127 ["getAllBySource"]
      831 GETUPVAL                         R40 4
      832 GETTABLEKS                       R40 R40 K9 ["User"]
      834 CALL                             R39 1 1
      835 SETTABLEKS                       R39 R38 K124 ["existingUserSkills"]
      837 SETTABLEKS                       R23 R38 K125 ["onCreate"]
      839 SETTABLEKS                       R22 R38 K15 ["onClose"]
      841 CALL                             R36 2 1
      842 JUMP                             ; [+1]
      843 LOADNIL                          R36
      844 SETTABLEKS                       R36 R35 K32 ["CreateModal"]
      846 CALL                             R32 3 -1
      847 RETURN                           R32 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["ComposerPrefill"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETIMPORT                        R3 K1 [script]
       18 GETTABLEKS                       R3 R3 K8 ["Parent"]
       20 GETTABLEKS                       R3 R3 K9 ["CreateSkillModal"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K10 ["Skills"]
       27 GETTABLEKS                       R4 R4 K11 ["DisabledSkillsStore"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K12 ["Guest"]
       34 GETTABLEKS                       R5 R5 K13 ["Environment"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K14 ["Flags"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K8 ["Parent"]
       46 GETTABLEKS                       R7 R7 K15 ["Foundation"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K8 ["Parent"]
       53 GETTABLEKS                       R8 R8 K16 ["React"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K8 ["Parent"]
       60 GETTABLEKS                       R9 R9 K17 ["ReactUtils"]
       62 CALL                             R8 1 1
       63 GETIMPORT                        R9 K5 [require]
       65 GETTABLEKS                       R10 R0 K10 ["Skills"]
       67 GETTABLEKS                       R10 R10 K18 ["SkillDefinition"]
       69 CALL                             R9 1 1
       70 GETIMPORT                        R10 K5 [require]
       72 GETIMPORT                        R11 K1 [script]
       74 GETTABLEKS                       R11 R11 K8 ["Parent"]
       76 GETTABLEKS                       R11 R11 K19 ["SkillDetailPane"]
       78 CALL                             R10 1 1
       79 GETIMPORT                        R11 K5 [require]
       81 GETTABLEKS                       R12 R0 K10 ["Skills"]
       83 GETTABLEKS                       R12 R12 K20 ["SkillRegistry"]
       85 CALL                             R11 1 1
       86 GETIMPORT                        R12 K5 [require]
       88 GETTABLEKS                       R13 R0 K10 ["Skills"]
       90 CALL                             R12 1 1
       91 GETIMPORT                        R13 K5 [require]
       93 GETIMPORT                        R14 K1 [script]
       95 GETTABLEKS                       R14 R14 K8 ["Parent"]
       97 GETTABLEKS                       R14 R14 K21 ["SkillsTree"]
       99 CALL                             R13 1 1
      100 GETIMPORT                        R14 K5 [require]
      102 GETTABLEKS                       R15 R0 K6 ["Util"]
      104 GETTABLEKS                       R15 R15 K22 ["TestIds"]
      106 CALL                             R14 1 1
      107 GETIMPORT                        R15 K5 [require]
      109 GETTABLEKS                       R16 R0 K23 ["Resources"]
      111 GETTABLEKS                       R16 R16 K24 ["Localization"]
      113 GETTABLEKS                       R16 R16 K25 ["Translator"]
      115 CALL                             R15 1 1
      116 GETIMPORT                        R16 K5 [require]
      118 GETTABLEKS                       R17 R0 K10 ["Skills"]
      120 GETTABLEKS                       R17 R17 K26 ["createUserSkillAsync"]
      122 CALL                             R16 1 1
      123 GETIMPORT                        R17 K5 [require]
      125 GETTABLEKS                       R18 R0 K10 ["Skills"]
      127 GETTABLEKS                       R18 R18 K27 ["importUserSkillAsync"]
      129 CALL                             R17 1 1
      130 GETIMPORT                        R18 K5 [require]
      132 GETTABLEKS                       R19 R0 K10 ["Skills"]
      134 GETTABLEKS                       R19 R19 K28 ["loadUserSkills"]
      136 CALL                             R18 1 1
      137 GETIMPORT                        R19 K5 [require]
      139 GETTABLEKS                       R20 R0 K29 ["Hooks"]
      141 GETTABLEKS                       R20 R20 K30 ["useSkillsRegistryWatch"]
      143 CALL                             R19 1 1
      144 GETTABLEKS                       R20 R9 K31 ["Sources"]
      146 GETTABLEKS                       R21 R6 K32 ["Button"]
      148 GETTABLEKS                       R22 R6 K33 ["Divider"]
      150 GETTABLEKS                       R23 R6 K34 ["IconButton"]
      152 GETTABLEKS                       R24 R6 K35 ["Loading"]
      154 GETTABLEKS                       R25 R6 K36 ["ScrollView"]
      156 GETTABLEKS                       R26 R6 K37 ["Text"]
      158 GETTABLEKS                       R27 R6 K38 ["View"]
      160 GETTABLEKS                       R28 R6 K39 ["Enums"]
      162 GETTABLEKS                       R28 R28 K40 ["ButtonSize"]
      164 GETTABLEKS                       R29 R6 K39 ["Enums"]
      166 GETTABLEKS                       R29 R29 K41 ["ButtonVariant"]
      168 GETTABLEKS                       R30 R6 K39 ["Enums"]
      170 GETTABLEKS                       R30 R30 K42 ["IconSize"]
      172 GETTABLEKS                       R31 R8 K43 ["createNextOrder"]
      174 GETTABLEKS                       R32 R7 K44 ["createElement"]
      176 DUPCLOSURE                       R33 K45 [PROTO_3]
      177 CAPTURE                          VAL R7
      178 CAPTURE                          VAL R3
      179 DUPCLOSURE                       R34 K46 [PROTO_4]
      180 CAPTURE                          VAL R17
      181 DUPTABLE                         R35 K55 [{["Refresh"] = "refresh", ["Create"] = "create", ["Import"] = "import", ["Duplicate"] = "duplicate"}]
      182 DUPCLOSURE                       R36 K56 [PROTO_26]
      183 CAPTURE                          VAL R19
      184 CAPTURE                          VAL R33
      185 CAPTURE                          VAL R7
      186 CAPTURE                          VAL R5
      187 CAPTURE                          VAL R20
      188 CAPTURE                          VAL R4
      189 CAPTURE                          VAL R12
      190 CAPTURE                          VAL R11
      191 CAPTURE                          VAL R3
      192 CAPTURE                          VAL R18
      193 CAPTURE                          VAL R1
      194 CAPTURE                          VAL R16
      195 CAPTURE                          VAL R15
      196 CAPTURE                          VAL R17
      197 CAPTURE                          VAL R31
      198 CAPTURE                          VAL R32
      199 CAPTURE                          VAL R27
      200 CAPTURE                          VAL R14
      201 CAPTURE                          VAL R26
      202 CAPTURE                          VAL R24
      203 CAPTURE                          VAL R30
      204 CAPTURE                          VAL R21
      205 CAPTURE                          VAL R6
      206 CAPTURE                          VAL R28
      207 CAPTURE                          VAL R29
      208 CAPTURE                          VAL R23
      209 CAPTURE                          VAL R25
      210 CAPTURE                          VAL R13
      211 CAPTURE                          VAL R22
      212 CAPTURE                          VAL R10
      213 CAPTURE                          VAL R2
      214 RETURN                           R36 1
