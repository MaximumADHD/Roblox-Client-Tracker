PROTO_0:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["current"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["current"]
        6 GETUPVAL                         R0 1
        7 JUMPIFNOT                        R0 ; [+11]
        8 GETUPVAL                         R0 2
        9 GETTABLEKS                       R0 R0 K0 ["current"]
       11 GETTABLEKS                       R0 R0 K2 ["type"]
       13 JUMPIFNOTEQKS                    R0 K3 ["Countdown"] ; [+5]
       15 GETUPVAL                         R0 3
       16 GETTABLEKS                       R0 R0 K4 ["cancelSessionRestart"]
       18 CALL                             R0 0 0
       19 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getPlaceKindAsync"]
        3 GETUPVAL                         R2 1
        4 FASTPCALL                        pcall 2 ; [+2]
        5 GETIMPORT                        R0 K2 [pcall]
        7 CALL                             R0 2 2
        8 GETUPVAL                         R2 2
        9 GETUPVAL                         R3 3
       10 GETTABLEKS                       R3 R3 K3 ["current"]
       12 JUMPIFNOTEQ                      R2 R3 ; [+21]
       14 JUMPIFNOT                        R0 ; [+6]
       15 GETUPVAL                         R2 4
       16 DUPTABLE                         R3 K7 [{["type"] = "Prompt", ["place"]}]
       17 SETTABLEKS                       R1 R3 K6 ["place"]
       19 CALL                             R2 1 0
       20 RETURN                           R0 0
       21 GETIMPORT                        R2 K9 [warn]
       23 LOADK                            R4 K10 ["Failed to determine place kind for Expanded Terrain: "]
       24 FASTCALL1                        TOSTRING R1 ; [+3]
       25 MOVE                             R6 R1
       26 GETIMPORT                        R5 K12 [tostring]
       28 CALL                             R5 1 1
       29 CONCAT                           R3 R4 R5
       30 CALL                             R2 1 0
       31 GETUPVAL                         R2 4
       32 DUPTABLE                         R3 K14 [{["type"] = "Hidden"}]
       33 CALL                             R2 1 0
       34 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+3]
        2 GETUPVAL                         R2 1
        3 SETTABLEKS                       R0 R2 K0 ["current"]
        5 GETUPVAL                         R2 2
        6 CALL                             R2 0 1
        7 JUMPIFNOT                        R2 ; [+3]
        8 GETUPVAL                         R2 3
        9 SETTABLEKS                       R1 R2 K0 ["current"]
       11 GETUPVAL                         R2 4
       12 GETTABLEKS                       R2 R2 K0 ["current"]
       14 GETTABLEKS                       R2 R2 K1 ["type"]
       16 JUMPIFEQKS                       R2 K2 ["Restarting"] ; [+10]
       18 GETUPVAL                         R2 5
       19 JUMPIFNOT                        R2 ; [+8]
       20 GETUPVAL                         R2 4
       21 GETTABLEKS                       R2 R2 K0 ["current"]
       23 GETTABLEKS                       R2 R2 K1 ["type"]
       25 JUMPIFNOTEQKS                    R2 K3 ["Countdown"] ; [+2]
       27 RETURN                           R0 0
       28 GETUPVAL                         R2 6
       29 GETTABLEKS                       R3 R2 K0 ["current"]
       31 ADDK                             R3 R3 K4 [1]
       32 SETTABLEKS                       R3 R2 K0 ["current"]
       34 GETUPVAL                         R2 6
       35 GETTABLEKS                       R2 R2 K0 ["current"]
       37 GETUPVAL                         R3 7
       38 DUPTABLE                         R4 K6 [{["type"] = "Resolving"}]
       39 CALL                             R3 1 0
       40 GETIMPORT                        R3 K9 [task.spawn]
       42 NEWCLOSURE                       R4 P0
       43 CAPTURE                          UPVAL U8
       44 CAPTURE                          UPVAL U9
       45 CAPTURE                          VAL R2
       46 CAPTURE                          UPVAL U6
       47 CAPTURE                          UPVAL U7
       48 CALL                             R3 1 0
       49 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETTABLEKS                       R0 R0 K1 ["type"]
        5 JUMPIFNOTEQKS                    R0 K2 ["Prompt"] ; [+26]
        7 GETUPVAL                         R0 1
        8 DUPTABLE                         R1 K4 [{["type"] = "Hidden"}]
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 2
       11 CALL                             R0 0 1
       12 JUMPIFNOT                        R0 ; [+62]
       13 GETUPVAL                         R0 3
       14 GETTABLEKS                       R0 R0 K0 ["current"]
       16 JUMPIFEQKNIL                     R0 ; [+58]
       18 GETIMPORT                        R0 K6 [game]
       20 LOADK                            R2 K7 ["PlaceSettings"]
       21 NAMECALL                         R0 R0 K8 ["GetService"]
       23 CALL                             R0 2 1
       24 LOADK                            R2 K9 ["ExpandedTerrain"]
       25 GETUPVAL                         R3 3
       26 GETTABLEKS                       R3 R3 K0 ["current"]
       28 NAMECALL                         R0 R0 K10 ["SetRolloutState"]
       30 CALL                             R0 3 0
       31 RETURN                           R0 0
       32 GETUPVAL                         R0 4
       33 JUMPIFNOT                        R0 ; [+41]
       34 GETUPVAL                         R0 0
       35 GETTABLEKS                       R0 R0 K0 ["current"]
       37 GETTABLEKS                       R0 R0 K1 ["type"]
       39 JUMPIFNOTEQKS                    R0 K11 ["Countdown"] ; [+35]
       41 GETUPVAL                         R0 5
       42 GETTABLEKS                       R1 R0 K0 ["current"]
       44 ADDK                             R1 R1 K12 [1]
       45 SETTABLEKS                       R1 R0 K0 ["current"]
       47 GETUPVAL                         R0 6
       48 GETTABLEKS                       R0 R0 K13 ["cancelSessionRestart"]
       50 CALL                             R0 0 0
       51 GETUPVAL                         R0 1
       52 DUPTABLE                         R1 K4 [{["type"] = "Hidden"}]
       53 CALL                             R0 1 0
       54 GETUPVAL                         R0 2
       55 CALL                             R0 0 1
       56 JUMPIFNOT                        R0 ; [+18]
       57 GETUPVAL                         R0 3
       58 GETTABLEKS                       R0 R0 K0 ["current"]
       60 JUMPIFEQKNIL                     R0 ; [+14]
       62 GETIMPORT                        R0 K6 [game]
       64 LOADK                            R2 K7 ["PlaceSettings"]
       65 NAMECALL                         R0 R0 K8 ["GetService"]
       67 CALL                             R0 2 1
       68 LOADK                            R2 K9 ["ExpandedTerrain"]
       69 GETUPVAL                         R3 3
       70 GETTABLEKS                       R3 R3 K0 ["current"]
       72 NAMECALL                         R0 R0 K10 ["SetRolloutState"]
       74 CALL                             R0 3 0
       75 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["current"]
        4 JUMPIFNOTEQ                      R1 R2 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+11]
        2 DUPTABLE                         R0 K2 [{"isCancelled", "getTargetBackend"}]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 SETTABLEKS                       R1 R0 K0 ["isCancelled"]
        8 NEWCLOSURE                       R1 P1
        9 CAPTURE                          UPVAL U3
       10 SETTABLEKS                       R1 R0 K1 ["getTargetBackend"]
       12 JUMP                             ; [+1]
       13 LOADNIL                          R0
       14 GETUPVAL                         R2 4
       15 GETTABLEKS                       R2 R2 K3 ["restartAsync"]
       17 GETUPVAL                         R3 5
       18 GETUPVAL                         R4 6
       19 MOVE                             R5 R0
       20 FASTPCALL                        pcall 4 ; [+2]
       21 GETIMPORT                        R1 K5 [pcall]
       23 CALL                             R1 4 2
       24 GETUPVAL                         R3 1
       25 GETUPVAL                         R4 2
       26 GETTABLEKS                       R4 R4 K6 ["current"]
       28 JUMPIFEQ                         R3 R4 ; [+2]
       30 RETURN                           R0 0
       31 JUMPIFNOT                        R1 ; [+11]
       32 GETUPVAL                         R3 6
       33 GETTABLEKS                       R3 R3 K7 ["placeKind"]
       35 JUMPIFEQKS                       R3 K8 ["New"] ; [+3]
       37 GETUPVAL                         R3 0
       38 JUMPIFNOT                        R3 ; [+29]
       39 GETUPVAL                         R3 7
       40 DUPTABLE                         R4 K11 [{["type"] = "Hidden"}]
       41 CALL                             R3 1 0
       42 RETURN                           R0 0
       43 GETIMPORT                        R3 K13 [warn]
       45 LOADK                            R5 K14 ["Failed to restart place for Expanded Terrain: "]
       46 FASTCALL1                        TOSTRING R2 ; [+3]
       47 MOVE                             R7 R2
       48 GETIMPORT                        R6 K16 [tostring]
       50 CALL                             R6 1 1
       51 CONCAT                           R4 R5 R6
       52 CALL                             R3 1 0
       53 GETUPVAL                         R3 8
       54 JUMPIFNOT                        R3 ; [+7]
       55 GETUPVAL                         R3 9
       56 JUMPIFEQKNIL                     R3 ; [+5]
       58 GETUPVAL                         R3 4
       59 GETTABLEKS                       R3 R3 K17 ["cancelSessionRestart"]
       61 CALL                             R3 0 0
       62 GETUPVAL                         R3 7
       63 DUPTABLE                         R4 K20 [{["type"] = "Prompt", ["place"]}]
       64 GETUPVAL                         R5 6
       65 SETTABLEKS                       R5 R4 K19 ["place"]
       67 CALL                             R3 1 0
       68 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R3 0
        1 DUPTABLE                         R4 K4 [{[1] = "Restarting", ["place"], ["disconnectAt"]}]
        2 SETTABLEKS                       R0 R4 K2 ["place"]
        4 SETTABLEKS                       R2 R4 K3 ["disconnectAt"]
        6 CALL                             R3 1 0
        7 GETIMPORT                        R3 K7 [task.spawn]
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          VAL R1
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          UPVAL U6
       19 CAPTURE                          VAL R2
       20 CALL                             R3 1 0
       21 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["current"]
        4 JUMPIFNOTEQ                      R0 R1 ; [+6]
        6 GETUPVAL                         R0 2
        7 GETUPVAL                         R1 3
        8 GETUPVAL                         R2 0
        9 GETUPVAL                         R3 4
       10 CALL                             R0 3 0
       11 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETTABLEKS                       R1 R0 K1 ["type"]
        5 JUMPIFEQKS                       R1 K2 ["Prompt"] ; [+2]
        7 RETURN                           R0 0
        8 GETTABLEKS                       R1 R0 K3 ["place"]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R3 R2 K0 ["current"]
       13 ADDK                             R3 R3 K4 [1]
       14 SETTABLEKS                       R3 R2 K0 ["current"]
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R2 R2 K0 ["current"]
       19 GETUPVAL                         R3 2
       20 JUMPIFNOT                        R3 ; [+41]
       21 GETTABLEKS                       R3 R1 K5 ["placeKind"]
       23 JUMPIFNOTEQKS                    R3 K6 ["Cloud"] ; [+38]
       25 GETUPVAL                         R3 3
       26 GETTABLEKS                       R3 R3 K7 ["isTeamCreateEditClient"]
       28 CALL                             R3 0 1
       29 JUMPIFNOT                        R3 ; [+32]
       30 GETUPVAL                         R3 3
       31 GETTABLEKS                       R3 R3 K8 ["announceSessionRestart"]
       33 CALL                             R3 0 1
       34 GETUPVAL                         R4 4
       35 DUPTABLE                         R5 K11 [{["type"] = "Countdown", ["place"], ["disconnectAt"]}]
       36 SETTABLEKS                       R1 R5 K3 ["place"]
       38 SETTABLEKS                       R3 R5 K10 ["disconnectAt"]
       40 CALL                             R4 1 0
       41 GETIMPORT                        R4 K14 [task.delay]
       43 GETUPVAL                         R7 3
       44 GETTABLEKS                       R7 R7 K15 ["getServerTimeNow"]
       46 CALL                             R7 0 1
       47 SUB                              R6 R3 R7
       48 FASTCALL2K                       MATH_MAX R6 K16 ; [+4]
       50 LOADK                            R7 K16 [0]
       51 GETIMPORT                        R5 K19 [math.max]
       53 CALL                             R5 2 1
       54 NEWCLOSURE                       R6 P0
       55 CAPTURE                          VAL R2
       56 CAPTURE                          UPVAL U1
       57 CAPTURE                          UPVAL U5
       58 CAPTURE                          VAL R1
       59 CAPTURE                          VAL R3
       60 CALL                             R4 2 0
       61 RETURN                           R0 0
       62 GETUPVAL                         R3 5
       63 MOVE                             R4 R1
       64 MOVE                             R5 R2
       65 LOADNIL                          R6
       66 CALL                             R3 3 0
       67 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 MOVE                             R3 R2
        3 JUMPIFNOT                        R3 ; [+2]
        4 GETUPVAL                         R3 1
        5 CALL                             R3 0 1
        6 GETUPVAL                         R4 2
        7 GETTABLEKS                       R4 R4 K0 ["useState"]
        9 DUPTABLE                         R5 K3 [{["type"] = "Hidden"}]
       10 CALL                             R4 1 2
       11 GETUPVAL                         R6 2
       12 GETTABLEKS                       R6 R6 K4 ["useRef"]
       14 MOVE                             R7 R4
       15 CALL                             R6 1 1
       16 GETUPVAL                         R7 2
       17 GETTABLEKS                       R7 R7 K4 ["useRef"]
       19 LOADN                            R8 0
       20 CALL                             R7 1 1
       21 GETUPVAL                         R8 2
       22 GETTABLEKS                       R8 R8 K4 ["useRef"]
       24 LOADNIL                          R9
       25 CALL                             R8 1 1
       26 GETUPVAL                         R9 2
       27 GETTABLEKS                       R9 R9 K4 ["useRef"]
       29 LOADNIL                          R10
       30 CALL                             R9 1 1
       31 GETUPVAL                         R10 2
       32 GETTABLEKS                       R10 R10 K5 ["useCallback"]
       34 NEWCLOSURE                       R11 P0
       35 CAPTURE                          VAL R6
       36 CAPTURE                          VAL R5
       37 NEWTABLE                         R12 0 0
       39 CALL                             R10 2 1
       40 GETUPVAL                         R11 2
       41 GETTABLEKS                       R11 R11 K6 ["useEffect"]
       43 NEWCLOSURE                       R12 P1
       44 CAPTURE                          VAL R7
       45 CAPTURE                          VAL R3
       46 CAPTURE                          VAL R6
       47 CAPTURE                          UPVAL U3
       48 NEWTABLE                         R13 0 0
       50 CALL                             R11 2 0
       51 GETUPVAL                         R11 4
       52 MOVE                             R12 R1
       53 NEWCLOSURE                       R13 P2
       54 CAPTURE                          VAL R2
       55 CAPTURE                          VAL R8
       56 CAPTURE                          UPVAL U5
       57 CAPTURE                          VAL R9
       58 CAPTURE                          VAL R6
       59 CAPTURE                          VAL R3
       60 CAPTURE                          VAL R7
       61 CAPTURE                          VAL R10
       62 CAPTURE                          UPVAL U3
       63 CAPTURE                          VAL R0
       64 NEWTABLE                         R14 0 4
       66 MOVE                             R15 R0
       67 MOVE                             R16 R10
       68 MOVE                             R17 R2
       69 MOVE                             R18 R3
       70 SETLIST                          R14 R15 4 [1]
       72 CALL                             R11 3 0
       73 GETUPVAL                         R11 2
       74 GETTABLEKS                       R11 R11 K5 ["useCallback"]
       76 NEWCLOSURE                       R12 P3
       77 CAPTURE                          VAL R6
       78 CAPTURE                          VAL R10
       79 CAPTURE                          UPVAL U5
       80 CAPTURE                          VAL R9
       81 CAPTURE                          VAL R3
       82 CAPTURE                          VAL R7
       83 CAPTURE                          UPVAL U3
       84 NEWTABLE                         R13 0 2
       86 MOVE                             R14 R10
       87 MOVE                             R15 R3
       88 SETLIST                          R13 R14 2 [1]
       90 CALL                             R11 2 1
       91 GETUPVAL                         R12 2
       92 GETTABLEKS                       R12 R12 K5 ["useCallback"]
       94 NEWCLOSURE                       R13 P4
       95 CAPTURE                          VAL R10
       96 CAPTURE                          VAL R2
       97 CAPTURE                          VAL R7
       98 CAPTURE                          VAL R8
       99 CAPTURE                          UPVAL U3
      100 CAPTURE                          VAL R0
      101 CAPTURE                          VAL R3
      102 NEWTABLE                         R14 0 4
      104 MOVE                             R15 R0
      105 MOVE                             R16 R10
      106 MOVE                             R17 R2
      107 MOVE                             R18 R3
      108 SETLIST                          R14 R15 4 [1]
      110 CALL                             R12 2 1
      111 GETUPVAL                         R13 2
      112 GETTABLEKS                       R13 R13 K5 ["useCallback"]
      114 NEWCLOSURE                       R14 P5
      115 CAPTURE                          VAL R6
      116 CAPTURE                          VAL R7
      117 CAPTURE                          VAL R3
      118 CAPTURE                          UPVAL U3
      119 CAPTURE                          VAL R10
      120 CAPTURE                          VAL R12
      121 NEWTABLE                         R15 0 3
      123 MOVE                             R16 R10
      124 MOVE                             R17 R12
      125 MOVE                             R18 R3
      126 SETLIST                          R15 R16 3 [1]
      128 CALL                             R13 2 1
      129 GETTABLEKS                       R15 R4 K1 ["type"]
      131 JUMPIFNOTEQKS                    R15 K7 ["Prompt"] ; [+4]
      133 GETTABLEKS                       R14 R4 K8 ["place"]
      135 JUMP                             ; [+8]
      136 GETTABLEKS                       R15 R4 K1 ["type"]
      138 JUMPIFNOTEQKS                    R15 K9 ["Restarting"] ; [+4]
      140 GETTABLEKS                       R14 R4 K8 ["place"]
      142 JUMP                             ; [+1]
      143 LOADNIL                          R14
      144 MOVE                             R15 R3
      145 JUMPIFNOT                        R15 ; [+12]
      146 LOADB                            R15 0
      147 JUMPIFEQKNIL                     R14 ; [+10]
      149 LOADB                            R15 0
      150 GETTABLEKS                       R16 R14 K10 ["placeKind"]
      152 JUMPIFNOTEQKS                    R16 K11 ["Cloud"] ; [+5]
      154 GETUPVAL                         R15 3
      155 GETTABLEKS                       R15 R15 K12 ["isTeamCreateEditClient"]
      157 CALL                             R15 0 1
      158 DUPTABLE                         R16 K19 [{"isVisible", "isRestarting", "isTeamCreate", "countdownDisconnectAt", "close", "restart"}]
      159 LOADB                            R17 1
      160 GETTABLEKS                       R18 R4 K1 ["type"]
      162 JUMPIFEQKS                       R18 K7 ["Prompt"] ; [+14]
      164 LOADB                            R17 0
      165 GETTABLEKS                       R18 R4 K1 ["type"]
      167 JUMPIFNOTEQKS                    R18 K9 ["Restarting"] ; [+9]
      169 GETTABLEKS                       R18 R4 K8 ["place"]
      171 GETTABLEKS                       R18 R18 K10 ["placeKind"]
      173 JUMPIFNOTEQKS                    R18 K20 ["New"] ; [+2]
      175 LOADB                            R17 0 +1
      176 LOADB                            R17 1
      177 SETTABLEKS                       R17 R16 K13 ["isVisible"]
      179 LOADB                            R17 0
      180 GETTABLEKS                       R18 R4 K1 ["type"]
      182 JUMPIFNOTEQKS                    R18 K9 ["Restarting"] ; [+9]
      184 GETTABLEKS                       R18 R4 K8 ["place"]
      186 GETTABLEKS                       R18 R18 K10 ["placeKind"]
      188 JUMPIFNOTEQKS                    R18 K20 ["New"] ; [+2]
      190 LOADB                            R17 0 +1
      191 LOADB                            R17 1
      192 SETTABLEKS                       R17 R16 K14 ["isRestarting"]
      194 SETTABLEKS                       R15 R16 K15 ["isTeamCreate"]
      196 JUMPIFNOT                        R3 ; [+11]
      197 GETTABLEKS                       R18 R4 K1 ["type"]
      199 JUMPIFEQKS                       R18 K21 ["Countdown"] ; [+5]
      201 GETTABLEKS                       R18 R4 K1 ["type"]
      203 JUMPIFNOTEQKS                    R18 K9 ["Restarting"] ; [+4]
      205 GETTABLEKS                       R17 R4 K22 ["disconnectAt"]
      207 JUMP                             ; [+1]
      208 LOADNIL                          R17
      209 SETTABLEKS                       R17 R16 K16 ["countdownDisconnectAt"]
      211 SETTABLEKS                       R11 R16 K17 ["close"]
      213 SETTABLEKS                       R13 R16 K18 ["restart"]
      215 RETURN                           R16 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["ExpandedTerrainRestart"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Hooks"]
       29 GETTABLEKS                       R4 R4 K12 ["useEventConnection"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K13 ["Flags"]
       38 GETTABLEKS                       R5 R5 K14 ["getEngineFeatureTerrainRestartDialogCancel"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K8 ["Src"]
       45 GETTABLEKS                       R6 R6 K13 ["Flags"]
       47 GETTABLEKS                       R6 R6 K15 ["getEngineFeatureTerrainTeamCreateNewRestartFlow"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K8 ["Src"]
       54 GETTABLEKS                       R7 R7 K13 ["Flags"]
       56 GETTABLEKS                       R7 R7 K16 ["getFFlagTerrainEditorExpandedTerrainShutdownTeamCreate"]
       58 CALL                             R6 1 1
       59 DUPCLOSURE                       R7 K17 [PROTO_12]
       60 CAPTURE                          VAL R6
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R1
       63 CAPTURE                          VAL R2
       64 CAPTURE                          VAL R3
       65 CAPTURE                          VAL R4
       66 RETURN                           R7 1
