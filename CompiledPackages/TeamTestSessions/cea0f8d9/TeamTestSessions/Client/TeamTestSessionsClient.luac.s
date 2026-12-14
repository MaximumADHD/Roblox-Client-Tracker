PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["startedAt"]
        2 GETTABLEKS                       R3 R1 K0 ["startedAt"]
        4 JUMPIFEQ                         R2 R3 ; [+10]
        6 GETTABLEKS                       R3 R0 K0 ["startedAt"]
        8 GETTABLEKS                       R4 R1 K0 ["startedAt"]
       10 JUMPIFLT                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1
       15 GETTABLEKS                       R3 R0 K1 ["gameId"]
       17 GETTABLEKS                       R4 R1 K1 ["gameId"]
       19 JUMPIFLT                         R3 R4 ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["startedAt"]
        2 GETTABLEKS                       R3 R1 K0 ["startedAt"]
        4 JUMPIFEQ                         R2 R3 ; [+10]
        6 GETTABLEKS                       R3 R0 K0 ["startedAt"]
        8 GETTABLEKS                       R4 R1 K0 ["startedAt"]
       10 JUMPIFLT                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1
       15 GETTABLEKS                       R3 R0 K1 ["sessionId"]
       17 GETTABLEKS                       R4 R1 K1 ["sessionId"]
       19 JUMPIFLT                         R3 R4 ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 RETURN                           R2 1

PROTO_2:
        0 JUMPIFNOT                        R1 ; [+6]
        1 GETTABLEKS                       R3 R1 K0 ["name"]
        3 JUMPIFNOT                        R3 ; [+3]
        4 GETTABLEKS                       R3 R1 K0 ["name"]
        6 RETURN                           R3 1
        7 JUMPIFNOT                        R1 ; [+8]
        8 GETTABLEKS                       R4 R1 K1 ["starterUserId"]
       10 JUMPIFNOT                        R4 ; [+5]
       11 MOVE                             R3 R2
       12 GETTABLEKS                       R4 R1 K1 ["starterUserId"]
       14 CALL                             R3 1 1
       15 JUMP                             ; [+1]
       16 LOADNIL                          R3
       17 JUMPIFNOT                        R3 ; [+8]
       18 GETTABLEKS                       R4 R0 K2 ["translate"]
       20 LOADK                            R5 K3 ["Studio.TeamTestSessions.Names.TeamTestDefaultName"]
       21 DUPTABLE                         R6 K4 [{"name"}]
       22 SETTABLEKS                       R3 R6 K0 ["name"]
       24 CALL                             R4 2 -1
       25 RETURN                           R4 -1
       26 GETTABLEKS                       R4 R0 K2 ["translate"]
       28 LOADK                            R5 K5 ["Studio.TeamTestSessions.Names.TeamTestFallbackName"]
       29 CALL                             R4 1 -1
       30 RETURN                           R4 -1

PROTO_3:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 MOVE                             R4 R1
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 FORGPREP                         R4
        8 GETTABLEKS                       R11 R8 K0 ["gameCode"]
       10 NAMECALL                         R9 R0 K1 ["GetSessionOfGameCodeAsync"]
       12 CALL                             R9 2 1
       13 JUMPIFNOT                        R9 ; [+50]
       14 GETTABLEKS                       R11 R9 K2 ["SessionId"]
       16 GETTABLE                         R10 R2 R11
       17 JUMPIF                           R10 ; [+13]
       18 GETTABLEKS                       R10 R9 K2 ["SessionId"]
       20 NEWTABLE                         R11 0 0
       22 SETTABLE                         R11 R2 R10
       23 GETTABLEKS                       R12 R9 K2 ["SessionId"]
       25 FASTCALL2                        TABLE_INSERT R3 R12 ; [+4]
       27 MOVE                             R11 R3
       28 GETIMPORT                        R10 K5 [table.insert]
       30 CALL                             R10 2 0
       31 GETTABLEKS                       R12 R9 K2 ["SessionId"]
       33 GETTABLE                         R11 R2 R12
       34 DUPTABLE                         R12 K11 [{"gameId", "gameCode", "startedAt", "playerIds", "capacity", "isPublic"}]
       35 GETTABLEKS                       R13 R8 K6 ["gameId"]
       37 SETTABLEKS                       R13 R12 K6 ["gameId"]
       39 GETTABLEKS                       R13 R8 K0 ["gameCode"]
       41 SETTABLEKS                       R13 R12 K0 ["gameCode"]
       43 GETTABLEKS                       R13 R8 K7 ["startedAt"]
       45 SETTABLEKS                       R13 R12 K7 ["startedAt"]
       47 GETTABLEKS                       R13 R8 K8 ["playerIds"]
       49 SETTABLEKS                       R13 R12 K8 ["playerIds"]
       51 GETTABLEKS                       R13 R8 K9 ["capacity"]
       53 SETTABLEKS                       R13 R12 K9 ["capacity"]
       55 GETTABLEKS                       R13 R9 K12 ["IsPublic"]
       57 SETTABLEKS                       R13 R12 K10 ["isPublic"]
       59 FASTCALL2                        TABLE_INSERT R11 R12 ; [+3]
       61 GETIMPORT                        R10 K5 [table.insert]
       63 CALL                             R10 2 0
       64 FORGLOOP                         R4 2 ; [-57]
       66 RETURN                           R2 2

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIF                           R1 ; [+14]
        3 GETUPVAL                         R1 0
        4 LOADB                            R2 1
        5 SETTABLE                         R2 R1 R0
        6 GETUPVAL                         R2 1
        7 GETTABLE                         R1 R2 R0
        8 JUMPIFNOTEQKNIL                  R1 ; [+8]
       10 GETUPVAL                         R2 2
       11 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
       13 MOVE                             R3 R0
       14 GETIMPORT                        R1 K2 [table.insert]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_5:
        0 NEWTABLE                         R3 0 0
        2 NEWTABLE                         R4 0 0
        4 NEWCLOSURE                       R5 P0
        5 CAPTURE                          VAL R4
        6 CAPTURE                          VAL R2
        7 CAPTURE                          VAL R3
        8 MOVE                             R6 R0
        9 LOADNIL                          R7
       10 LOADNIL                          R8
       11 FORGPREP                         R6
       12 MOVE                             R11 R10
       13 LOADNIL                          R12
       14 LOADNIL                          R13
       15 FORGPREP                         R11
       16 GETTABLEKS                       R16 R15 K0 ["playerIds"]
       18 LOADNIL                          R17
       19 LOADNIL                          R18
       20 FORGPREP                         R16
       21 GETTABLE                         R21 R4 R20
       22 JUMPIF                           R21 ; [+12]
       23 LOADB                            R21 1
       24 SETTABLE                         R21 R4 R20
       25 GETTABLE                         R21 R2 R20
       26 JUMPIFNOTEQKNIL                  R21 ; [+8]
       28 FASTCALL2                        TABLE_INSERT R3 R20 ; [+5]
       30 MOVE                             R22 R3
       31 MOVE                             R23 R20
       32 GETIMPORT                        R21 K3 [table.insert]
       34 CALL                             R21 2 0
       35 FORGLOOP                         R16 2 ; [-15]
       37 FORGLOOP                         R11 2 ; [-22]
       39 FORGLOOP                         R6 2 ; [-28]
       41 MOVE                             R6 R1
       42 LOADNIL                          R7
       43 LOADNIL                          R8
       44 FORGPREP                         R6
       45 GETTABLEKS                       R11 R10 K4 ["starterUserId"]
       47 JUMPIFNOT                        R11 ; [+16]
       48 GETTABLEKS                       R11 R10 K4 ["starterUserId"]
       50 GETTABLE                         R12 R4 R11
       51 JUMPIF                           R12 ; [+12]
       52 LOADB                            R12 1
       53 SETTABLE                         R12 R4 R11
       54 GETTABLE                         R12 R2 R11
       55 JUMPIFNOTEQKNIL                  R12 ; [+8]
       57 FASTCALL2                        TABLE_INSERT R3 R11 ; [+5]
       59 MOVE                             R13 R3
       60 MOVE                             R14 R11
       61 GETIMPORT                        R12 K3 [table.insert]
       63 CALL                             R12 2 0
       64 FORGLOOP                         R6 2 ; [-20]
       66 RETURN                           R3 1

PROTO_6:
        0 NEWTABLE                         R4 0 0
        2 MOVE                             R5 R1
        3 LOADNIL                          R6
        4 LOADNIL                          R7
        5 FORGPREP                         R5
        6 GETIMPORT                        R10 K2 [table.sort]
        8 MOVE                             R11 R9
        9 GETUPVAL                         R12 0
       10 CALL                             R10 2 0
       11 NEWTABLE                         R10 0 0
       13 NEWTABLE                         R11 0 0
       15 MOVE                             R12 R9
       16 LOADNIL                          R13
       17 LOADNIL                          R14
       18 FORGPREP                         R12
       19 GETTABLEKS                       R17 R16 K3 ["playerIds"]
       21 LOADNIL                          R18
       22 LOADNIL                          R19
       23 FORGPREP                         R17
       24 GETTABLE                         R22 R11 R21
       25 JUMPIF                           R22 ; [+22]
       26 LOADB                            R22 1
       27 SETTABLE                         R22 R11 R21
       28 DUPTABLE                         R24 K6 [{"userId", "displayName"}]
       29 SETTABLEKS                       R21 R24 K4 ["userId"]
       31 MOVE                             R25 R3
       32 MOVE                             R26 R21
       33 CALL                             R25 1 1
       34 JUMPIF                           R25 ; [+5]
       35 FASTCALL1                        TOSTRING R21 ; [+3]
       36 MOVE                             R26 R21
       37 GETIMPORT                        R25 K8 [tostring]
       39 CALL                             R25 1 1
       40 SETTABLEKS                       R25 R24 K5 ["displayName"]
       42 FASTCALL2                        TABLE_INSERT R10 R24 ; [+4]
       44 MOVE                             R23 R10
       45 GETIMPORT                        R22 K10 [table.insert]
       47 CALL                             R22 2 0
       48 FORGLOOP                         R17 2 ; [-25]
       50 FORGLOOP                         R12 2 ; [-32]
       52 GETUPVAL                         R12 1
       53 GETTABLEKS                       R12 R12 K11 ["selectJoinServer"]
       55 MOVE                             R13 R9
       56 CALL                             R12 1 2
       57 DUPTABLE                         R16 K18 [{"sessionId", "name", "players", "startedAt", "occupancy", "joinServer"}]
       58 SETTABLEKS                       R8 R16 K12 ["sessionId"]
       60 GETUPVAL                         R17 2
       61 MOVE                             R18 R0
       62 GETTABLE                         R19 R2 R8
       63 MOVE                             R20 R3
       64 CALL                             R17 3 1
       65 SETTABLEKS                       R17 R16 K13 ["name"]
       67 SETTABLEKS                       R10 R16 K14 ["players"]
       69 GETTABLEN                        R17 R9 1
       70 GETTABLEKS                       R17 R17 K15 ["startedAt"]
       72 SETTABLEKS                       R17 R16 K15 ["startedAt"]
       74 SETTABLEKS                       R13 R16 K16 ["occupancy"]
       76 SETTABLEKS                       R12 R16 K17 ["joinServer"]
       78 FASTCALL2                        TABLE_INSERT R4 R16 ; [+4]
       80 MOVE                             R15 R4
       81 GETIMPORT                        R14 K10 [table.insert]
       83 CALL                             R14 2 0
       84 FORGLOOP                         R5 2 ; [-79]
       86 GETIMPORT                        R5 K2 [table.sort]
       88 MOVE                             R6 R4
       89 GETUPVAL                         R7 3
       90 CALL                             R5 2 0
       91 RETURN                           R4 1

PROTO_7:
        0 DUPTABLE                         R3 K6 [{[1], ["_services"], ["_destroyed"] = False, ["_displayNamesByUserId"], ["_warnedKinds"]}]
        1 SETTABLEKS                       R0 R3 K0 ["_bridge"]
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETTABLEKS                       R4 R1 K7 ["services"]
        6 JUMP                             ; [+1]
        7 LOADNIL                          R4
        8 SETTABLEKS                       R4 R3 K1 ["_services"]
       10 NEWTABLE                         R4 0 0
       12 SETTABLEKS                       R4 R3 K4 ["_displayNamesByUserId"]
       14 NEWTABLE                         R4 0 0
       16 SETTABLEKS                       R4 R3 K5 ["_warnedKinds"]
       18 GETUPVAL                         R4 0
       19 FASTCALL2                        SETMETATABLE R3 R4 ; [+3]
       21 GETIMPORT                        R2 K9 [setmetatable]
       23 CALL                             R2 2 1
       24 RETURN                           R2 1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["_services"]
        2 JUMPIF                           R1 ; [+6]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["createDefaultServices"]
        6 CALL                             R1 0 1
        7 SETTABLEKS                       R1 R0 K0 ["_services"]
        9 GETTABLEKS                       R1 R0 K0 ["_services"]
       11 RETURN                           R1 1

PROTO_9:
        0 GETTABLEKS                       R5 R0 K0 ["_warnedKinds"]
        2 GETTABLE                         R4 R5 R2
        3 JUMPIFNOT                        R4 ; [+1]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R4 R0 K1 ["_destroyed"]
        7 JUMPIF                           R4 ; [+4]
        8 GETTABLEKS                       R4 R0 K0 ["_warnedKinds"]
       10 LOADB                            R5 1
       11 SETTABLE                         R5 R4 R2
       12 GETTABLEKS                       R4 R1 K2 ["warn"]
       14 MOVE                             R5 R3
       15 CALL                             R4 1 0
       16 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 OR                               R1 R2 R0
        2 SETUPVAL                         R1 0
        3 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 OR                               R1 R2 R0
        2 SETUPVAL                         R1 0
        3 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIF                           R1 ; [+4]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["_displayNamesByUserId"]
        6 GETTABLE                         R1 R2 R0
        7 RETURN                           R1 1

PROTO_13:
        0 GETTABLEKS                       R2 R0 K0 ["_destroyed"]
        2 JUMPIFNOT                        R2 ; [+5]
        3 GETIMPORT                        R2 K2 [error]
        5 LOADK                            R3 K3 ["TeamTestSessionsClient has been destroyed"]
        6 LOADN                            R4 0
        7 CALL                             R2 2 0
        8 NAMECALL                         R2 R0 K4 ["_getServices"]
       10 CALL                             R2 1 1
       11 GETTABLEKS                       R3 R0 K5 ["_bridge"]
       13 MOVE                             R5 R1
       14 NAMECALL                         R3 R3 K6 ["GetPlaceAsync"]
       16 CALL                             R3 2 1
       17 JUMPIF                           R3 ; [+5]
       18 GETIMPORT                        R4 K2 [error]
       20 LOADK                            R5 K7 ["The place isn't an open Team Create place"]
       21 LOADN                            R6 0
       22 CALL                             R4 2 0
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R5 R5 K8 ["fetchAsync"]
       26 MOVE                             R6 R2
       27 GETTABLEKS                       R7 R3 K9 ["PlaceId"]
       29 FASTPCALL                        pcall 3 ; [+2]
       30 GETIMPORT                        R4 K11 [pcall]
       32 CALL                             R4 3 2
       33 JUMPIF                           R4 ; [+9]
       34 GETIMPORT                        R6 K2 [error]
       36 LOADK                            R7 K12 ["Couldn't list the place's running servers: %*"]
       37 MOVE                             R9 R5
       38 NAMECALL                         R7 R7 K13 ["format"]
       40 CALL                             R7 2 1
       41 LOADN                            R8 0
       42 CALL                             R6 2 0
       43 GETUPVAL                         R6 1
       44 GETTABLEKS                       R7 R0 K5 ["_bridge"]
       46 MOVE                             R8 R5
       47 CALL                             R6 2 2
       48 LENGTH                           R8 R7
       49 JUMPIFNOTEQKN                    R8 K14 [0] ; [+4]
       51 NEWTABLE                         R8 0 0
       53 RETURN                           R8 1
       54 NEWTABLE                         R8 0 0
       56 MOVE                             R9 R7
       57 LOADNIL                          R10
       58 LOADNIL                          R11
       59 FORGPREP                         R9
       60 GETUPVAL                         R14 2
       61 GETTABLEKS                       R14 R14 K15 ["isStudioSessionId"]
       63 MOVE                             R15 R13
       64 CALL                             R14 1 1
       65 JUMPIFNOT                        R14 ; [+7]
       66 FASTCALL2                        TABLE_INSERT R8 R13 ; [+5]
       68 MOVE                             R15 R8
       69 MOVE                             R16 R13
       70 GETIMPORT                        R14 K18 [table.insert]
       72 CALL                             R14 2 0
       73 FORGLOOP                         R9 2 ; [-14]
       75 LOADNIL                          R9
       76 LENGTH                           R11 R8
       77 LOADN                            R12 0
       78 JUMPIFNOTLT                      R12 R11 ; [+12]
       80 GETUPVAL                         R10 3
       81 GETTABLEKS                       R10 R10 K8 ["fetchAsync"]
       83 MOVE                             R11 R2
       84 GETTABLEKS                       R12 R3 K9 ["PlaceId"]
       86 MOVE                             R13 R8
       87 NEWCLOSURE                       R14 P0
       88 CAPTURE                          REF R9
       89 CALL                             R10 4 1
       90 JUMP                             ; [+2]
       91 NEWTABLE                         R10 0 0
       93 GETUPVAL                         R11 4
       94 MOVE                             R12 R6
       95 MOVE                             R13 R10
       96 GETTABLEKS                       R14 R0 K19 ["_displayNamesByUserId"]
       98 CALL                             R11 3 1
       99 LOADNIL                          R12
      100 LENGTH                           R14 R11
      101 LOADN                            R15 0
      102 JUMPIFNOTLT                      R15 R14 ; [+10]
      104 GETUPVAL                         R13 5
      105 GETTABLEKS                       R13 R13 K8 ["fetchAsync"]
      107 MOVE                             R14 R2
      108 MOVE                             R15 R11
      109 NEWCLOSURE                       R16 P1
      110 CAPTURE                          REF R12
      111 CALL                             R13 3 1
      112 JUMP                             ; [+2]
      113 NEWTABLE                         R13 0 0
      115 GETTABLEKS                       R14 R0 K0 ["_destroyed"]
      117 JUMPIF                           R14 ; [+9]
      118 MOVE                             R14 R13
      119 LOADNIL                          R15
      120 LOADNIL                          R16
      121 FORGPREP                         R14
      122 GETTABLEKS                       R19 R0 K19 ["_displayNamesByUserId"]
      124 SETTABLE                         R18 R19 R17
      125 FORGLOOP                         R14 2 ; [-4]
      127 JUMPIFNOT                        R9 ; [+10]
      128 MOVE                             R16 R2
      129 LOADK                            R17 K20 ["names"]
      130 LOADK                            R18 K21 ["Couldn't read the Team Test names: %*"]
      131 MOVE                             R20 R9
      132 NAMECALL                         R18 R18 K13 ["format"]
      134 CALL                             R18 2 1
      135 NAMECALL                         R14 R0 K22 ["_warnOnce"]
      137 CALL                             R14 4 0
      138 JUMPIFNOT                        R12 ; [+10]
      139 MOVE                             R16 R2
      140 LOADK                            R17 K23 ["displayNames"]
      141 LOADK                            R18 K24 ["Couldn't read the Team Test players' display names: %*"]
      142 MOVE                             R20 R12
      143 NAMECALL                         R18 R18 K13 ["format"]
      145 CALL                             R18 2 1
      146 NAMECALL                         R14 R0 K22 ["_warnOnce"]
      148 CALL                             R14 4 0
      149 NEWCLOSURE                       R14 P2
      150 CAPTURE                          VAL R13
      151 CAPTURE                          VAL R0
      152 GETUPVAL                         R15 6
      153 MOVE                             R16 R2
      154 MOVE                             R17 R6
      155 MOVE                             R18 R10
      156 MOVE                             R19 R14
      157 CALL                             R15 4 1
      158 CLOSEUPVALS                      R9
      159 RETURN                           R15 1

PROTO_14:
        0 GETTABLEKS                       R3 R0 K0 ["_destroyed"]
        2 JUMPIFNOT                        R3 ; [+5]
        3 GETIMPORT                        R3 K2 [error]
        5 LOADK                            R4 K3 ["TeamTestSessionsClient has been destroyed"]
        6 LOADN                            R5 0
        7 CALL                             R3 2 0
        8 GETTABLEKS                       R3 R2 K4 ["joinServer"]
       10 JUMPIF                           R3 ; [+5]
       11 GETIMPORT                        R4 K2 [error]
       13 LOADK                            R5 K5 ["The Team Test has no open public server to join"]
       14 LOADN                            R6 0
       15 CALL                             R4 2 0
       16 GETTABLEKS                       R4 R0 K6 ["_bridge"]
       18 MOVE                             R6 R1
       19 GETTABLEKS                       R7 R3 K7 ["gameCode"]
       21 GETTABLEKS                       R8 R3 K8 ["gameId"]
       23 NAMECALL                         R4 R4 K9 ["JoinAsync"]
       25 CALL                             R4 4 -1
       26 RETURN                           R4 -1

PROTO_15:
        0 LOADB                            R1 1
        1 SETTABLEKS                       R1 R0 K0 ["_destroyed"]
        3 GETIMPORT                        R1 K3 [table.clear]
        5 GETTABLEKS                       R2 R0 K4 ["_displayNamesByUserId"]
        7 CALL                             R1 1 0
        8 GETIMPORT                        R1 K3 [table.clear]
       10 GETTABLEKS                       R2 R0 K5 ["_warnedKinds"]
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TeamTestSessions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Network"]
       11 GETTABLEKS                       R2 R2 K7 ["TeamTestSessionsDisplayNamesApi"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Network"]
       18 GETTABLEKS                       R3 R3 K8 ["TeamTestSessionsHttpClient"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Util"]
       25 GETTABLEKS                       R4 R4 K10 ["TeamTestSessionsIdUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K9 ["Util"]
       32 GETTABLEKS                       R5 R5 K11 ["TeamTestSessionsJoinServerSelector"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Network"]
       39 GETTABLEKS                       R6 R6 K12 ["TeamTestSessionsNamesApi"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K6 ["Network"]
       46 GETTABLEKS                       R7 R7 K13 ["TeamTestSessionsRunningGamesApi"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K14 ["TeamTestSessionsTypes"]
       53 CALL                             R7 1 1
       54 NEWTABLE                         R8 8 0
       56 SETTABLEKS                       R8 R8 K15 ["__index"]
       58 DUPCLOSURE                       R9 K16 [PROTO_0]
       59 DUPCLOSURE                       R10 K17 [PROTO_1]
       60 DUPCLOSURE                       R11 K18 [PROTO_2]
       61 DUPCLOSURE                       R12 K19 [PROTO_3]
       62 DUPCLOSURE                       R13 K20 [PROTO_5]
       63 DUPCLOSURE                       R14 K21 [PROTO_6]
       64 CAPTURE                          VAL R9
       65 CAPTURE                          VAL R4
       66 CAPTURE                          VAL R11
       67 CAPTURE                          VAL R10
       68 DUPCLOSURE                       R15 K22 [PROTO_7]
       69 CAPTURE                          VAL R8
       70 SETTABLEKS                       R15 R8 K23 ["new"]
       72 DUPCLOSURE                       R15 K24 [PROTO_8]
       73 CAPTURE                          VAL R2
       74 SETTABLEKS                       R15 R8 K25 ["_getServices"]
       76 DUPCLOSURE                       R15 K26 [PROTO_9]
       77 SETTABLEKS                       R15 R8 K27 ["_warnOnce"]
       79 DUPCLOSURE                       R15 K28 [PROTO_13]
       80 CAPTURE                          VAL R6
       81 CAPTURE                          VAL R12
       82 CAPTURE                          VAL R3
       83 CAPTURE                          VAL R5
       84 CAPTURE                          VAL R13
       85 CAPTURE                          VAL R1
       86 CAPTURE                          VAL R14
       87 SETTABLEKS                       R15 R8 K29 ["listSessionsAsync"]
       89 DUPCLOSURE                       R15 K30 [PROTO_14]
       90 SETTABLEKS                       R15 R8 K31 ["joinSessionAsync"]
       92 DUPCLOSURE                       R15 K32 [PROTO_15]
       93 SETTABLEKS                       R15 R8 K33 ["destroy"]
       95 RETURN                           R8 1
