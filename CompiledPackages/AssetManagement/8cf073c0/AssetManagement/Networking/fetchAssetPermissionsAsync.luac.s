PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Id"]
        4 NAMECALL                         R0 R0 K1 ["GetNameFromUserIdAsync"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Id"]
        4 NAMECALL                         R0 R0 K1 ["GetGroupInfoAsync"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["name"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Type"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
        6 GETTABLEKS                       R2 R2 K2 ["User"]
        8 JUMPIFNOTEQ                      R1 R2 ; [+15]
       10 NEWCLOSURE                       R2 P0
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          UPVAL U0
       13 FASTPCALL                        pcall 1 ; [+2]
       14 GETIMPORT                        R1 K4 [pcall]
       16 CALL                             R1 1 2
       17 MOVE                             R3 R0
       18 JUMPIFNOT                        R1 ; [+2]
       19 MOVE                             R4 R2
       20 JUMP                             ; [+1]
       21 LOADNIL                          R4
       22 CALL                             R3 1 0
       23 RETURN                           R0 0
       24 GETUPVAL                         R1 0
       25 GETTABLEKS                       R1 R1 K0 ["Type"]
       27 GETUPVAL                         R2 1
       28 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
       30 GETTABLEKS                       R2 R2 K5 ["Group"]
       32 JUMPIFNOTEQ                      R1 R2 ; [+16]
       34 NEWCLOSURE                       R2 P1
       35 CAPTURE                          UPVAL U3
       36 CAPTURE                          UPVAL U0
       37 FASTPCALL                        pcall 1 ; [+2]
       38 GETIMPORT                        R1 K4 [pcall]
       40 CALL                             R1 1 2
       41 MOVE                             R3 R0
       42 JUMPIFNOT                        R1 ; [+3]
       43 GETTABLEKS                       R4 R2 K6 ["Name"]
       45 JUMP                             ; [+1]
       46 LOADNIL                          R4
       47 CALL                             R3 1 0
       48 RETURN                           R0 0
       49 GETUPVAL                         R1 0
       50 GETTABLEKS                       R1 R1 K0 ["Type"]
       52 GETUPVAL                         R2 1
       53 GETTABLEKS                       R2 R2 K1 ["ScopeType"]
       55 GETTABLEKS                       R2 R2 K7 ["Universe"]
       57 JUMPIFNOTEQ                      R1 R2 ; [+14]
       59 GETUPVAL                         R1 4
       60 GETUPVAL                         R2 0
       61 GETTABLEKS                       R2 R2 K8 ["Id"]
       63 CALL                             R1 1 1
       64 NEWCLOSURE                       R3 P2
       65 CAPTURE                          VAL R0
       66 NEWCLOSURE                       R4 P3
       67 CAPTURE                          VAL R0
       68 NAMECALL                         R1 R1 K9 ["andThen"]
       70 CALL                             R1 3 0
       71 RETURN                           R0 0
       72 MOVE                             R1 R0
       73 LOADNIL                          R2
       74 CALL                             R1 1 0
       75 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CALL                             R1 1 -1
       10 RETURN                           R1 -1

PROTO_6:
        0 LOADB                            R2 0
        1 NEWTABLE                         R3 0 0
        3 NEWTABLE                         R4 0 0
        5 MOVE                             R5 R0
        6 LOADNIL                          R6
        7 LOADNIL                          R7
        8 FORGPREP                         R5
        9 GETTABLEKS                       R10 R9 K0 ["action"]
       11 GETTABLEKS                       R11 R9 K1 ["subjectType"]
       13 GETUPVAL                         R12 0
       14 GETTABLEKS                       R12 R12 K2 ["All"]
       16 JUMPIFNOTEQ                      R11 R12 ; [+8]
       18 GETUPVAL                         R11 1
       19 GETTABLEKS                       R11 R11 K3 ["Use"]
       21 JUMPIFNOTEQ                      R10 R11 ; [+3]
       23 LOADB                            R2 1
       24 JUMP                             ; [+65]
       25 GETUPVAL                         R12 2
       26 GETTABLEKS                       R13 R9 K1 ["subjectType"]
       28 GETTABLE                         R11 R12 R13
       29 GETTABLEKS                       R13 R9 K4 ["subjectId"]
       31 FASTCALL1                        TONUMBER R13 ; [+2]
       32 GETIMPORT                        R12 K6 [tonumber]
       34 CALL                             R12 1 1
       35 JUMPIFEQKNIL                     R11 ; [+54]
       37 JUMPIFEQKNIL                     R12 ; [+52]
       39 JUMPIFEQKNIL                     R10 ; [+50]
       41 GETUPVAL                         R14 3
       42 GETTABLE                         R13 R14 R10
       43 JUMPIFNOT                        R13 ; [+46]
       44 GETUPVAL                         R13 4
       45 MOVE                             R14 R11
       46 MOVE                             R15 R12
       47 CALL                             R13 2 1
       48 GETTABLEKS                       R14 R1 K7 ["Uid"]
       50 JUMPIFEQ                         R13 R14 ; [+39]
       52 GETTABLE                         R14 R4 R13
       53 JUMPIFEQKNIL                     R14 ; [+9]
       55 GETUPVAL                         R15 1
       56 GETTABLEKS                       R15 R15 K8 ["Edit"]
       58 JUMPIFNOTEQ                      R10 R15 ; [+31]
       60 SETTABLEKS                       R10 R14 K9 ["Action"]
       62 JUMP                             ; [+27]
       63 DUPTABLE                         R15 K11 [{"Scope", "Action"}]
       64 DUPTABLE                         R16 K15 [{"Id", "Name", "Type", "Uid"}]
       65 SETTABLEKS                       R12 R16 K12 ["Id"]
       67 FASTCALL1                        TOSTRING R12 ; [+3]
       68 MOVE                             R18 R12
       69 GETIMPORT                        R17 K17 [tostring]
       71 CALL                             R17 1 1
       72 SETTABLEKS                       R17 R16 K13 ["Name"]
       74 SETTABLEKS                       R11 R16 K14 ["Type"]
       76 SETTABLEKS                       R13 R16 K7 ["Uid"]
       78 SETTABLEKS                       R16 R15 K10 ["Scope"]
       80 SETTABLEKS                       R10 R15 K9 ["Action"]
       82 SETTABLE                         R15 R4 R13
       83 FASTCALL2                        TABLE_INSERT R3 R15 ; [+5]
       85 MOVE                             R17 R3
       86 MOVE                             R18 R15
       87 GETIMPORT                        R16 K20 [table.insert]
       89 CALL                             R16 2 0
       90 FORGLOOP                         R5 2 ; [-82]
       92 JUMPIFNOT                        R2 ; [+6]
       93 GETUPVAL                         R5 5
       94 GETTABLEKS                       R5 R5 K21 ["AssetPrivacy"]
       96 GETTABLEKS                       R5 R5 K22 ["OpenUse"]
       98 JUMP                             ; [+15]
       99 LENGTH                           R6 R3
      100 LOADN                            R7 0
      101 JUMPIFNOTLT                      R7 R6 ; [+7]
      103 GETUPVAL                         R5 5
      104 GETTABLEKS                       R5 R5 K21 ["AssetPrivacy"]
      106 GETTABLEKS                       R5 R5 K23 ["Shared"]
      108 JUMP                             ; [+5]
      109 GETUPVAL                         R5 5
      110 GETTABLEKS                       R5 R5 K21 ["AssetPrivacy"]
      112 GETTABLEKS                       R5 R5 K24 ["Restricted"]
      114 DUPTABLE                         R6 K27 [{"Privacy", "SharedWith"}]
      115 SETTABLEKS                       R5 R6 K25 ["Privacy"]
      117 SETTABLEKS                       R3 R6 K26 ["SharedWith"]
      119 RETURN                           R6 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["Scope"]
        2 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLE                         R6 R0 R4
        5 JUMPIF                           R6 ; [+2]
        6 GETTABLEKS                       R6 R5 K0 ["Name"]
        8 SETTABLEKS                       R6 R5 K0 ["Name"]
       10 FORGLOOP                         R1 2 ; [-7]
       12 GETUPVAL                         R1 1
       13 GETUPVAL                         R2 2
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["responseBody"]
        2 GETUPVAL                         R2 0
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETTABLEKS                       R3 R1 K1 ["results"]
        6 JUMPIF                           R3 ; [+2]
        7 NEWTABLE                         R3 0 0
        9 GETUPVAL                         R4 1
       10 CALL                             R2 2 1
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K2 ["map"]
       14 GETTABLEKS                       R4 R2 K3 ["SharedWith"]
       16 DUPCLOSURE                       R5 K4 [PROTO_7]
       17 CALL                             R3 2 1
       18 GETUPVAL                         R4 3
       19 GETTABLEKS                       R4 R4 K5 ["all"]
       21 GETUPVAL                         R5 2
       22 GETTABLEKS                       R5 R5 K2 ["map"]
       24 MOVE                             R6 R3
       25 GETUPVAL                         R7 4
       26 CALL                             R5 2 -1
       27 CALL                             R4 -1 1
       28 NEWCLOSURE                       R6 P1
       29 CAPTURE                          VAL R3
       30 CAPTURE                          UPVAL U5
       31 CAPTURE                          VAL R2
       32 NAMECALL                         R4 R4 K6 ["andThen"]
       34 CALL                             R4 2 -1
       35 RETURN                           R4 -1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["fetchAssetPermissionsAsync failed: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["pretty"]
        5 MOVE                             R5 R0
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 2 1
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 2
       12 GETUPVAL                         R2 3
       13 GETTABLEKS                       R2 R2 K3 ["toError"]
       15 MOVE                             R3 R0
       16 CALL                             R2 1 -1
       17 CALL                             R1 -1 0
       18 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GetAssetPermissionsRequest"]
        3 NEWTABLE                         R3 0 1
        5 GETUPVAL                         R4 1
        6 SETLIST                          R3 R4 1 [1]
        8 CALL                             R2 1 1
        9 NAMECALL                         R2 R2 K1 ["makeRequest"]
       11 CALL                             R2 1 1
       12 NEWCLOSURE                       R4 P0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 CAPTURE                          UPVAL U6
       18 CAPTURE                          VAL R0
       19 NAMECALL                         R2 R2 K2 ["andThen"]
       21 CALL                             R2 2 1
       22 NEWCLOSURE                       R4 P1
       23 CAPTURE                          UPVAL U7
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          VAL R1
       26 CAPTURE                          UPVAL U8
       27 NAMECALL                         R2 R2 K3 ["catch"]
       29 CALL                             R2 2 0
       30 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["new"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          VAL R1
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U6
       13 CALL                             R2 1 -1
       14 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Dash"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R0 K8 ["Enums"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R0 K9 ["Networking"]
       23 GETTABLEKS                       R5 R5 K10 ["Types"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K6 [require]
       28 GETTABLEKS                       R6 R1 K11 ["Promise"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K6 [require]
       33 GETTABLEKS                       R7 R0 K12 ["Services"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K6 [require]
       38 GETTABLEKS                       R8 R0 K9 ["Networking"]
       40 GETTABLEKS                       R8 R8 K13 ["Shared"]
       42 CALL                             R7 1 1
       43 GETIMPORT                        R8 K6 [require]
       45 GETTABLEKS                       R9 R0 K10 ["Types"]
       47 CALL                             R8 1 1
       48 GETIMPORT                        R9 K6 [require]
       50 GETTABLEKS                       R10 R0 K9 ["Networking"]
       52 GETTABLEKS                       R10 R10 K14 ["Urls"]
       54 CALL                             R9 1 1
       55 GETIMPORT                        R10 K6 [require]
       57 GETTABLEKS                       R11 R0 K15 ["Utils"]
       59 GETTABLEKS                       R11 R11 K16 ["createScopeUid"]
       61 CALL                             R10 1 1
       62 GETIMPORT                        R11 K6 [require]
       64 GETTABLEKS                       R12 R0 K9 ["Networking"]
       66 GETTABLEKS                       R12 R12 K17 ["fetchUniverseInfoAsync"]
       68 CALL                             R11 1 1
       69 GETIMPORT                        R12 K6 [require]
       71 GETTABLEKS                       R13 R0 K15 ["Utils"]
       73 GETTABLEKS                       R13 R13 K18 ["logIfDebug"]
       75 CALL                             R12 1 1
       76 GETTABLEKS                       R13 R6 K19 ["GetService"]
       78 LOADK                            R14 K20 ["GroupService"]
       79 CALL                             R13 1 1
       80 GETTABLEKS                       R14 R6 K19 ["GetService"]
       82 LOADK                            R15 K21 ["Players"]
       83 CALL                             R14 1 1
       84 GETTABLEKS                       R15 R3 K22 ["PermissionsAction"]
       86 GETTABLEKS                       R16 R3 K23 ["PermissionsSubject"]
       88 NEWTABLE                         R17 4 0
       90 GETTABLEKS                       R18 R16 K24 ["User"]
       92 GETTABLEKS                       R19 R3 K25 ["ScopeType"]
       94 GETTABLEKS                       R19 R19 K24 ["User"]
       96 SETTABLE                         R19 R17 R18
       97 GETTABLEKS                       R18 R16 K26 ["Group"]
       99 GETTABLEKS                       R19 R3 K25 ["ScopeType"]
      101 GETTABLEKS                       R19 R19 K26 ["Group"]
      103 SETTABLE                         R19 R17 R18
      104 GETTABLEKS                       R18 R16 K27 ["Universe"]
      106 GETTABLEKS                       R19 R3 K25 ["ScopeType"]
      108 GETTABLEKS                       R19 R19 K27 ["Universe"]
      110 SETTABLE                         R19 R17 R18
      111 NEWTABLE                         R18 2 0
      113 GETTABLEKS                       R19 R15 K28 ["Use"]
      115 LOADB                            R20 1
      116 SETTABLE                         R20 R18 R19
      117 GETTABLEKS                       R19 R15 K29 ["Edit"]
      119 LOADB                            R20 1
      120 SETTABLE                         R20 R18 R19
      121 DUPCLOSURE                       R19 K30 [PROTO_5]
      122 CAPTURE                          VAL R5
      123 CAPTURE                          VAL R3
      124 CAPTURE                          VAL R14
      125 CAPTURE                          VAL R13
      126 CAPTURE                          VAL R11
      127 DUPCLOSURE                       R20 K31 [PROTO_6]
      128 CAPTURE                          VAL R16
      129 CAPTURE                          VAL R15
      130 CAPTURE                          VAL R17
      131 CAPTURE                          VAL R18
      132 CAPTURE                          VAL R10
      133 CAPTURE                          VAL R3
      134 DUPCLOSURE                       R21 K32 [PROTO_12]
      135 CAPTURE                          VAL R5
      136 CAPTURE                          VAL R9
      137 CAPTURE                          VAL R20
      138 CAPTURE                          VAL R2
      139 CAPTURE                          VAL R19
      140 CAPTURE                          VAL R12
      141 CAPTURE                          VAL R7
      142 RETURN                           R21 1
