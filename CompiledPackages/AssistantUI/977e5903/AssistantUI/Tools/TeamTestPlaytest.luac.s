PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantStartStopPlayTeamTest"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["EngineFeatureStudioStandaloneTeamTestSessionsEnabled"]
        7 RETURN                           R0 1

PROTO_1:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETTABLEKS                       R3 R0 K0 ["isThirdPartyRequest"]
        3 JUMPIFNOT                        R3 ; [+2]
        4 LOADN                            R2 45
        5 JUMP                             ; [+1]
        6 LOADN                            R2 180
        7 DUPTABLE                         R3 K4 [{"seconds", "deadline", "signal"}]
        8 SETTABLEKS                       R2 R3 K1 ["seconds"]
       10 GETIMPORT                        R5 K7 [os.clock]
       12 CALL                             R5 0 1
       13 ADD                              R4 R5 R2
       14 SETTABLEKS                       R4 R3 K2 ["deadline"]
       16 JUMPIFNOT                        R1 ; [+3]
       17 GETTABLEKS                       R4 R1 K3 ["signal"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R4
       21 SETTABLEKS                       R4 R3 K3 ["signal"]
       23 RETURN                           R3 1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["getTeamTestSessionBridge"]
        2 CALL                             R1 0 1
        3 JUMPIF                           R1 ; [+5]
        4 GETIMPORT                        R2 K2 [error]
        6 LOADK                            R3 K3 ["Team Tests aren't available in this Studio."]
        7 LOADN                            R4 0
        8 CALL                             R2 2 0
        9 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R6 R2 K0 ["signal"]
        2 JUMPIFNOT                        R6 ; [+10]
        3 GETTABLEKS                       R6 R2 K0 ["signal"]
        5 GETTABLEKS                       R6 R6 K1 ["aborted"]
        7 JUMPIFNOT                        R6 ; [+5]
        8 GETIMPORT                        R6 K3 [error]
       10 MOVE                             R7 R5
       11 LOADN                            R8 0
       12 CALL                             R6 2 0
       13 MOVE                             R8 R1
       14 NAMECALL                         R6 R0 K4 ["GetPlaceAsync"]
       16 CALL                             R6 2 1
       17 JUMPIF                           R6 ; [+2]
       18 LOADB                            R7 0
       19 RETURN                           R7 1
       20 MOVE                             R7 R3
       21 MOVE                             R8 R6
       22 CALL                             R7 1 1
       23 JUMPIFNOT                        R7 ; [+2]
       24 LOADB                            R7 1
       25 RETURN                           R7 1
       26 GETIMPORT                        R7 K7 [os.clock]
       28 CALL                             R7 0 1
       29 GETTABLEKS                       R8 R2 K8 ["deadline"]
       31 JUMPIFNOTLT                      R8 R7 ; [+6]
       33 GETIMPORT                        R7 K3 [error]
       35 MOVE                             R8 R4
       36 LOADN                            R9 0
       37 CALL                             R7 2 0
       38 GETIMPORT                        R7 K11 [task.wait]
       40 LOADK                            R8 K12 [0.5]
       41 CALL                             R7 1 0
       42 JUMPBACK                         ; [-43]
       43 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["getTeamTestSessionBridge"]
        2 CALL                             R1 0 1
        3 GETTABLEKS                       R2 R0 K1 ["getPlaceSessionBridge"]
        5 CALL                             R2 0 1
        6 JUMPIFNOT                        R1 ; [+1]
        7 JUMPIF                           R2 ; [+4]
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 LOADNIL                          R5
       11 RETURN                           R3 3
       12 NAMECALL                         R3 R2 K2 ["GetFocusedSessionIdAsync"]
       14 CALL                             R3 1 1
       15 JUMPIF                           R3 ; [+4]
       16 MOVE                             R4 R1
       17 LOADNIL                          R5
       18 LOADNIL                          R6
       19 RETURN                           R4 3
       20 MOVE                             R4 R1
       21 MOVE                             R5 R3
       22 MOVE                             R8 R3
       23 NAMECALL                         R6 R1 K3 ["GetPlaceAsync"]
       25 CALL                             R6 2 -1
       26 RETURN                           R4 -1

PROTO_5:
        0 GETTABLEKS                       R5 R0 K0 ["getTeamTestSessionBridge"]
        2 CALL                             R5 0 1
        3 GETTABLEKS                       R6 R0 K1 ["getPlaceSessionBridge"]
        5 CALL                             R6 0 1
        6 JUMPIFNOT                        R5 ; [+1]
        7 JUMPIF                           R6 ; [+4]
        8 LOADNIL                          R2
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 JUMP                             ; [+15]
       12 NAMECALL                         R7 R6 K2 ["GetFocusedSessionIdAsync"]
       14 CALL                             R7 1 1
       15 JUMPIF                           R7 ; [+4]
       16 MOVE                             R2 R5
       17 LOADNIL                          R3
       18 LOADNIL                          R4
       19 JUMP                             ; [+7]
       20 MOVE                             R2 R5
       21 MOVE                             R3 R7
       22 MOVE                             R10 R7
       23 NAMECALL                         R8 R5 K3 ["GetPlaceAsync"]
       25 CALL                             R8 2 1
       26 MOVE                             R4 R8
       27 JUMPIF                           R2 ; [+5]
       28 GETIMPORT                        R5 K5 [error]
       30 LOADK                            R6 K6 ["Team Tests aren't available in this Studio."]
       31 LOADN                            R7 0
       32 CALL                             R5 2 0
       33 JUMPIF                           R3 ; [+5]
       34 GETIMPORT                        R5 K5 [error]
       36 LOADK                            R6 K7 ["No place is open in Studio."]
       37 LOADN                            R7 0
       38 CALL                             R5 2 0
       39 JUMPIFNOT                        R4 ; [+42]
       40 GETTABLEKS                       R5 R4 K8 ["CurrentSessionId"]
       42 JUMPIFNOT                        R5 ; [+39]
       43 GETTABLEKS                       R5 R4 K9 ["IsRunning"]
       45 JUMPIFNOT                        R5 ; [+25]
       46 JUMPIFNOT                        R1 ; [+13]
       47 GETTABLEKS                       R5 R4 K8 ["CurrentSessionId"]
       49 JUMPIFNOTEQ                      R5 R1 ; [+10]
       51 GETIMPORT                        R5 K5 [error]
       53 LOADK                            R6 K10 ["This Studio is already in Team Test %*."]
       54 MOVE                             R8 R1
       55 NAMECALL                         R6 R6 K11 ["format"]
       57 CALL                             R6 2 1
       58 LOADN                            R7 0
       59 CALL                             R5 2 0
       60 GETIMPORT                        R5 K5 [error]
       62 LOADK                            R6 K12 ["This Studio is already in a Team Test, and a Studio can be in only one at a time. Stop it first with %* and is_start false. Other people in this place can run their own Team Tests at the same time."]
       63 GETUPVAL                         R8 0
       64 GETTABLEKS                       R8 R8 K13 ["StartStopPlay"]
       66 NAMECALL                         R6 R6 K11 ["format"]
       68 CALL                             R6 2 1
       69 LOADN                            R7 0
       70 CALL                             R5 2 0
       71 GETIMPORT                        R5 K5 [error]
       73 LOADK                            R6 K14 ["A Team Test is already starting or stopping in this Studio, and a Studio can be in only one at a time. To end it, call %* with is_start false; while it is still starting that fails, so retry every few seconds."]
       74 GETUPVAL                         R8 0
       75 GETTABLEKS                       R8 R8 K13 ["StartStopPlay"]
       77 NAMECALL                         R6 R6 K11 ["format"]
       79 CALL                             R6 2 1
       80 LOADN                            R7 0
       81 CALL                             R5 2 0
       82 RETURN                           R2 2

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["CurrentSessionId"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+6]
        5 GETIMPORT                        R1 K2 [error]
        7 LOADK                            R2 K3 ["The Team Test ended before it started running. Studio's log has the reason."]
        8 LOADN                            R3 0
        9 CALL                             R1 2 0
       10 GETTABLEKS                       R1 R0 K4 ["IsRunning"]
       12 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R4 0
        1 MOVE                             R5 R0
        2 MOVE                             R6 R1
        3 MOVE                             R7 R3
        4 NEWCLOSURE                       R8 P0
        5 CAPTURE                          VAL R2
        6 LOADK                            R9 K0 ["The Team Test did not start running within %* seconds. %*"]
        7 GETTABLEKS                       R11 R3 K1 ["seconds"]
        9 GETUPVAL                         R12 1
       10 NAMECALL                         R9 R9 K2 ["format"]
       12 CALL                             R9 3 1
       13 LOADK                            R10 K3 ["Cancelled before the Team Test started running. %*"]
       14 GETUPVAL                         R12 1
       15 NAMECALL                         R10 R10 K2 ["format"]
       17 CALL                             R10 2 1
       18 CALL                             R4 6 1
       19 JUMPIF                           R4 ; [+5]
       20 GETIMPORT                        R5 K5 [error]
       22 LOADK                            R6 K6 ["The place closed while the Team Test was starting."]
       23 LOADN                            R7 0
       24 CALL                             R5 2 0
       25 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 CALL                             R3 1 2
        3 JUMPIFNOT                        R2 ; [+2]
        4 MOVE                             R5 R2
        5 CALL                             R5 0 0
        6 MOVE                             R7 R4
        7 NAMECALL                         R5 R3 K0 ["StartNewAsync"]
        9 CALL                             R5 2 1
       10 GETUPVAL                         R6 1
       11 MOVE                             R7 R3
       12 MOVE                             R8 R4
       13 MOVE                             R9 R5
       14 MOVE                             R10 R1
       15 CALL                             R6 4 0
       16 RETURN                           R5 1

PROTO_9:
        0 GETIMPORT                        R5 K3 [string.match]
        2 MOVE                             R6 R1
        3 LOADK                            R7 K4 ["^%s*(.-)%s*$"]
        4 CALL                             R5 2 1
        5 ORK                              R4 R5 K0 [""]
        6 JUMPIFNOTEQKS                    R4 K0 [""] ; [+6]
        8 GETIMPORT                        R5 K6 [error]
       10 LOADK                            R6 K7 ["team_test_session_id must be a non-empty session ID; omit it and pass team_test true to start a new Team Test."]
       11 LOADN                            R7 0
       12 CALL                             R5 2 0
       13 GETUPVAL                         R5 0
       14 MOVE                             R6 R0
       15 MOVE                             R7 R4
       16 CALL                             R5 2 2
       17 GETTABLEKS                       R7 R0 K8 ["getTeamTestSessionsClient"]
       19 CALL                             R7 0 1
       20 JUMPIF                           R7 ; [+5]
       21 GETIMPORT                        R8 K6 [error]
       23 LOADK                            R9 K9 ["Team Tests aren't available in this Studio."]
       24 LOADN                            R10 0
       25 CALL                             R8 2 0
       26 MOVE                             R10 R6
       27 NAMECALL                         R8 R7 K10 ["listSessionsAsync"]
       29 CALL                             R8 2 1
       30 LOADNIL                          R9
       31 MOVE                             R10 R8
       32 LOADNIL                          R11
       33 LOADNIL                          R12
       34 FORGPREP                         R10
       35 GETTABLEKS                       R15 R14 K11 ["sessionId"]
       37 JUMPIFNOTEQ                      R15 R4 ; [+3]
       39 MOVE                             R9 R14
       40 JUMP                             ; [+2]
       41 FORGLOOP                         R10 2 ; [-7]
       43 JUMPIF                           R9 ; [+12]
       44 GETIMPORT                        R10 K6 [error]
       46 LOADK                            R11 K12 ["No running Team Test with session_id \"%*\" was found in this place. Call %* with include_team_tests true to list running Team Tests."]
       47 MOVE                             R13 R4
       48 GETUPVAL                         R14 1
       49 GETTABLEKS                       R14 R14 K13 ["GetStudioState"]
       51 NAMECALL                         R11 R11 K14 ["format"]
       53 CALL                             R11 3 1
       54 LOADN                            R12 0
       55 CALL                             R10 2 0
       56 GETTABLEKS                       R10 R9 K15 ["joinServer"]
       58 JUMPIF                           R10 ; [+9]
       59 GETIMPORT                        R10 K6 [error]
       61 LOADK                            R11 K16 ["Team Test \"%*\" is full or has no open public server to join."]
       62 MOVE                             R13 R4
       63 NAMECALL                         R11 R11 K14 ["format"]
       65 CALL                             R11 2 1
       66 LOADN                            R12 0
       67 CALL                             R10 2 0
       68 GETTABLEKS                       R10 R2 K17 ["signal"]
       70 JUMPIFNOT                        R10 ; [+10]
       71 GETTABLEKS                       R10 R2 K17 ["signal"]
       73 GETTABLEKS                       R10 R10 K18 ["aborted"]
       75 JUMPIFNOT                        R10 ; [+5]
       76 GETIMPORT                        R10 K6 [error]
       78 LOADK                            R11 K19 ["Cancelled before joining the Team Test."]
       79 LOADN                            R12 0
       80 CALL                             R10 2 0
       81 JUMPIFNOT                        R3 ; [+2]
       82 MOVE                             R10 R3
       83 CALL                             R10 0 0
       84 MOVE                             R12 R6
       85 MOVE                             R13 R9
       86 NAMECALL                         R10 R7 K20 ["joinSessionAsync"]
       88 CALL                             R10 3 1
       89 GETUPVAL                         R11 2
       90 MOVE                             R12 R5
       91 MOVE                             R13 R6
       92 MOVE                             R14 R10
       93 MOVE                             R15 R2
       94 CALL                             R11 4 0
       95 RETURN                           R10 1

PROTO_10:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["[\r\n]+"]
        4 LOADK                            R4 K4 [" "]
        5 CALL                             R1 3 1
        6 GETIMPORT                        R2 K2 [string.gsub]
        8 MOVE                             R3 R1
        9 LOADK                            R4 K5 ["|"]
       10 LOADK                            R5 K6 ["/"]
       11 CALL                             R2 3 1
       12 RETURN                           R2 1

PROTO_11:
        0 NEWTABLE                         R2 0 0
        2 GETTABLEKS                       R3 R0 K0 ["players"]
        4 LOADNIL                          R4
        5 LOADNIL                          R5
        6 FORGPREP                         R3
        7 GETTABLEKS                       R11 R7 K1 ["displayName"]
        9 GETIMPORT                        R12 K4 [string.gsub]
       11 MOVE                             R13 R11
       12 LOADK                            R14 K5 ["[\r\n]+"]
       13 LOADK                            R15 K6 [" "]
       14 CALL                             R12 3 1
       15 GETIMPORT                        R13 K4 [string.gsub]
       17 MOVE                             R14 R12
       18 LOADK                            R15 K7 ["|"]
       19 LOADK                            R16 K8 ["/"]
       20 CALL                             R13 3 1
       21 MOVE                             R10 R13
       22 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       24 MOVE                             R9 R2
       25 GETIMPORT                        R8 K11 [table.insert]
       27 CALL                             R8 2 0
       28 FORGLOOP                         R3 2 ; [-22]
       30 LENGTH                           R4 R2
       31 LOADN                            R5 0
       32 JUMPIFNOTLT                      R5 R4 ; [+7]
       34 GETIMPORT                        R3 K13 [table.concat]
       36 MOVE                             R4 R2
       37 LOADK                            R5 K14 [", "]
       38 CALL                             R3 2 1
       39 JUMP                             ; [+1]
       40 LOADK                            R3 K15 ["none"]
       41 NEWTABLE                         R4 0 3
       43 LOADK                            R5 K16 ["session_id: %*"]
       44 GETTABLEKS                       R7 R0 K17 ["sessionId"]
       46 NAMECALL                         R5 R5 K18 ["format"]
       48 CALL                             R5 2 1
       49 LOADK                            R6 K19 ["name: %*"]
       50 GETTABLEKS                       R9 R0 K20 ["name"]
       52 GETIMPORT                        R10 K4 [string.gsub]
       54 MOVE                             R11 R9
       55 LOADK                            R12 K5 ["[\r\n]+"]
       56 LOADK                            R13 K6 [" "]
       57 CALL                             R10 3 1
       58 GETIMPORT                        R11 K4 [string.gsub]
       60 MOVE                             R12 R10
       61 LOADK                            R13 K7 ["|"]
       62 LOADK                            R14 K8 ["/"]
       63 CALL                             R11 3 1
       64 MOVE                             R8 R11
       65 NAMECALL                         R6 R6 K18 ["format"]
       67 CALL                             R6 2 1
       68 LOADK                            R7 K21 ["players: %*"]
       69 MOVE                             R9 R3
       70 NAMECALL                         R7 R7 K18 ["format"]
       72 CALL                             R7 2 1
       73 SETLIST                          R4 R5 3 [1]
       75 GETTABLEKS                       R5 R0 K22 ["occupancy"]
       77 JUMPIFNOT                        R5 ; [+18]
       78 LOADK                            R7 K23 ["occupancy: %*/%*"]
       79 GETTABLEKS                       R9 R0 K22 ["occupancy"]
       81 GETTABLEKS                       R9 R9 K24 ["playerCount"]
       83 GETTABLEKS                       R10 R0 K22 ["occupancy"]
       85 GETTABLEKS                       R10 R10 K25 ["capacity"]
       87 NAMECALL                         R7 R7 K18 ["format"]
       89 CALL                             R7 3 1
       90 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
       92 MOVE                             R6 R4
       93 GETIMPORT                        R5 K11 [table.insert]
       95 CALL                             R5 2 0
       96 GETTABLEKS                       R5 R0 K26 ["startedAt"]
       98 LOADN                            R6 0
       99 JUMPIFNOTLT                      R6 R5 ; [+25]
      101 LOADN                            R6 0
      102 GETTABLEKS                       R9 R0 K26 ["startedAt"]
      104 SUB                              R8 R1 R9
      105 FASTCALL1                        MATH_FLOOR R8 ; [+2]
      106 GETIMPORT                        R7 K29 [math.floor]
      108 CALL                             R7 1 1
      109 FASTCALL2                        MATH_MAX R6 R7 ; [+3]
      111 GETIMPORT                        R5 K31 [math.max]
      113 CALL                             R5 2 1
      114 LOADK                            R8 K32 ["age: %*s"]
      115 MOVE                             R10 R5
      116 NAMECALL                         R8 R8 K18 ["format"]
      118 CALL                             R8 2 1
      119 FASTCALL2                        TABLE_INSERT R4 R8 ; [+4]
      121 MOVE                             R7 R4
      122 GETIMPORT                        R6 K11 [table.insert]
      124 CALL                             R6 2 0
      125 GETTABLEKS                       R6 R0 K33 ["joinServer"]
      127 JUMPIFEQKNIL                     R6 ; [+3]
      129 LOADK                            R5 K34 ["true"]
      130 JUMP                             ; [+16]
      131 GETTABLEKS                       R6 R0 K22 ["occupancy"]
      133 JUMPIFNOT                        R6 ; [+12]
      134 GETTABLEKS                       R6 R0 K22 ["occupancy"]
      136 GETTABLEKS                       R6 R6 K24 ["playerCount"]
      138 GETTABLEKS                       R7 R0 K22 ["occupancy"]
      140 GETTABLEKS                       R7 R7 K25 ["capacity"]
      142 JUMPIFNOTLE                      R7 R6 ; [+3]
      144 LOADK                            R5 K35 ["false (full)"]
      145 JUMP                             ; [+1]
      146 LOADK                            R5 K36 ["false (no open public server)"]
      147 LOADK                            R8 K37 ["joinable: %*"]
      148 MOVE                             R10 R5
      149 NAMECALL                         R8 R8 K18 ["format"]
      151 CALL                             R8 2 1
      152 FASTCALL2                        TABLE_INSERT R4 R8 ; [+4]
      154 MOVE                             R7 R4
      155 GETIMPORT                        R6 K11 [table.insert]
      157 CALL                             R6 2 0
      158 LOADK                            R6 K38 ["  - %*"]
      159 GETIMPORT                        R8 K13 [table.concat]
      161 MOVE                             R9 R4
      162 LOADK                            R10 K39 [" | "]
      163 CALL                             R8 2 1
      164 NAMECALL                         R6 R6 K18 ["format"]
      166 CALL                             R6 2 1
      167 RETURN                           R6 1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["listSessionsAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 FASTPCALL                        pcall 2 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 2 4
        6 JUMPIF                           R1 ; [+6]
        7 LOADK                            R5 K2 ["- Running Team Tests: error (%*)"]
        8 MOVE                             R7 R2
        9 NAMECALL                         R5 R5 K3 ["format"]
       11 CALL                             R5 2 1
       12 RETURN                           R5 1
       13 GETTABLEKS                       R5 R0 K4 ["getTeamTestSessionsClient"]
       15 CALL                             R5 0 1
       16 JUMPIFNOT                        R2 ; [+1]
       17 JUMPIF                           R5 ; [+2]
       18 LOADK                            R6 K5 ["- Running Team Tests: unavailable (Team Tests aren't available in this Studio)"]
       19 RETURN                           R6 1
       20 JUMPIFNOT                        R3 ; [+1]
       21 JUMPIF                           R4 ; [+2]
       22 LOADK                            R6 K6 ["- Running Team Tests: unavailable (not an open Team Create place)"]
       23 RETURN                           R6 1
       24 NEWTABLE                         R6 0 0
       26 GETTABLEKS                       R7 R4 K7 ["CurrentSessionId"]
       28 JUMPIFNOT                        R7 ; [+19]
       29 GETTABLEKS                       R8 R4 K8 ["IsRunning"]
       31 JUMPIFNOT                        R8 ; [+2]
       32 LOADK                            R7 K9 ["running"]
       33 JUMP                             ; [+1]
       34 LOADK                            R7 K10 ["starting/stopping"]
       35 LOADK                            R10 K11 ["- Current Team Test: %* (%*)"]
       36 GETTABLEKS                       R12 R4 K7 ["CurrentSessionId"]
       38 MOVE                             R13 R7
       39 NAMECALL                         R10 R10 K3 ["format"]
       41 CALL                             R10 3 1
       42 FASTCALL2                        TABLE_INSERT R6 R10 ; [+4]
       44 MOVE                             R9 R6
       45 GETIMPORT                        R8 K14 [table.insert]
       47 CALL                             R8 2 0
       48 NEWCLOSURE                       R8 P0
       49 CAPTURE                          VAL R5
       50 CAPTURE                          VAL R3
       51 FASTPCALL                        pcall 1 ; [+2]
       52 GETIMPORT                        R7 K1 [pcall]
       54 CALL                             R7 1 2
       55 JUMPIF                           R7 ; [+17]
       56 LOADK                            R11 K2 ["- Running Team Tests: error (%*)"]
       57 MOVE                             R13 R8
       58 NAMECALL                         R11 R11 K3 ["format"]
       60 CALL                             R11 2 1
       61 FASTCALL2                        TABLE_INSERT R6 R11 ; [+4]
       63 MOVE                             R10 R6
       64 GETIMPORT                        R9 K14 [table.insert]
       66 CALL                             R9 2 0
       67 GETIMPORT                        R9 K16 [table.concat]
       69 MOVE                             R10 R6
       70 LOADK                            R11 K17 ["\n"]
       71 CALL                             R9 2 -1
       72 RETURN                           R9 -1
       73 LENGTH                           R9 R8
       74 JUMPIFNOTEQKN                    R9 K18 [0] ; [+14]
       76 FASTCALL2K                       TABLE_INSERT R6 K19 ; [+5]
       78 MOVE                             R10 R6
       79 LOADK                            R11 K19 ["- Running Team Tests: none"]
       80 GETIMPORT                        R9 K14 [table.insert]
       82 CALL                             R9 2 0
       83 GETIMPORT                        R9 K16 [table.concat]
       85 MOVE                             R10 R6
       86 LOADK                            R11 K17 ["\n"]
       87 CALL                             R9 2 -1
       88 RETURN                           R9 -1
       89 FASTCALL2K                       TABLE_INSERT R6 K20 ; [+5]
       91 MOVE                             R10 R6
       92 LOADK                            R11 K20 ["- Running Team Tests:"]
       93 GETIMPORT                        R9 K14 [table.insert]
       95 CALL                             R9 2 0
       96 GETIMPORT                        R9 K23 [os.time]
       98 CALL                             R9 0 1
       99 MOVE                             R10 R8
      100 LOADNIL                          R11
      101 LOADNIL                          R12
      102 FORGPREP                         R10
      103 GETUPVAL                         R17 1
      104 MOVE                             R18 R14
      105 MOVE                             R19 R9
      106 CALL                             R17 2 1
      107 FASTCALL2                        TABLE_INSERT R6 R17 ; [+4]
      109 MOVE                             R16 R6
      110 GETIMPORT                        R15 K14 [table.insert]
      112 CALL                             R15 2 0
      113 FORGLOOP                         R10 2 ; [-11]
      115 GETIMPORT                        R10 K16 [table.concat]
      117 MOVE                             R11 R6
      118 LOADK                            R12 K17 ["\n"]
      119 CALL                             R10 2 -1
      120 RETURN                           R10 -1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 FASTPCALL                        pcall 2 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 2 4
        6 JUMPIFNOT                        R1 ; [+5]
        7 JUMPIFNOT                        R3 ; [+4]
        8 JUMPIFNOT                        R4 ; [+3]
        9 GETTABLEKS                       R5 R4 K2 ["CurrentSessionId"]
       11 JUMPIF                           R5 ; [+2]
       12 LOADNIL                          R5
       13 RETURN                           R5 1
       14 DUPTABLE                         R5 K5 [{"placeSessionId", "sessionId"}]
       15 SETTABLEKS                       R3 R5 K3 ["placeSessionId"]
       17 GETTABLEKS                       R6 R4 K2 ["CurrentSessionId"]
       19 SETTABLEKS                       R6 R5 K4 ["sessionId"]
       21 RETURN                           R5 1

PROTO_15:
        0 GETTABLEKS                       R2 R0 K0 ["CurrentSessionId"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["sessionId"]
        5 JUMPIFNOTEQ                      R2 R3 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_16:
        0 GETTABLEKS                       R3 R0 K0 ["getTeamTestSessionBridge"]
        2 CALL                             R3 0 1
        3 JUMPIF                           R3 ; [+5]
        4 GETIMPORT                        R4 K2 [error]
        6 LOADK                            R5 K3 ["Team Tests aren't available in this Studio."]
        7 LOADN                            R6 0
        8 CALL                             R4 2 0
        9 GETTABLEKS                       R6 R1 K4 ["placeSessionId"]
       11 GETTABLEKS                       R7 R1 K5 ["sessionId"]
       13 NAMECALL                         R4 R3 K6 ["StopAsync"]
       15 CALL                             R4 3 0
       16 GETUPVAL                         R4 0
       17 MOVE                             R5 R3
       18 GETTABLEKS                       R6 R1 K4 ["placeSessionId"]
       20 MOVE                             R7 R2
       21 NEWCLOSURE                       R8 P0
       22 CAPTURE                          VAL R1
       23 LOADK                            R9 K7 ["The Team Test did not finish stopping within %* seconds."]
       24 GETTABLEKS                       R11 R2 K8 ["seconds"]
       26 NAMECALL                         R9 R9 K9 ["format"]
       28 CALL                             R9 2 1
       29 LOADK                            R10 K10 ["Cancelled before the Team Test finished stopping."]
       30 CALL                             R4 6 1
       31 JUMPIF                           R4 ; [+2]
       32 LOADK                            R5 K11 ["The place closed while the Team Test was stopping."]
       33 RETURN                           R5 1
       34 LOADK                            R5 K12 ["Team Test stopped"]
       35 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["ModelContextProtocol"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["TeamTestSessions"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R0 K9 ["Guest"]
       23 GETTABLEKS                       R5 R5 K10 ["Environment"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K6 [require]
       28 GETTABLEKS                       R6 R0 K11 ["Flags"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K6 [require]
       33 GETTABLEKS                       R7 R0 K12 ["Tools"]
       35 GETTABLEKS                       R7 R7 K13 ["ToolTypes"]
       37 CALL                             R6 1 1
       38 GETTABLEKS                       R7 R6 K14 ["ToolNames"]
       40 LOADK                            R8 K15 ["Studio may still be starting it. To end it, call %* with is_start false; that fails until the Team Test is running, so retry it every few seconds."]
       41 GETTABLEKS                       R10 R7 K16 ["StartStopPlay"]
       43 NAMECALL                         R8 R8 K17 ["format"]
       45 CALL                             R8 2 1
       46 NEWTABLE                         R9 8 0
       48 DUPCLOSURE                       R10 K18 [PROTO_0]
       49 CAPTURE                          VAL R5
       50 SETTABLEKS                       R10 R9 K19 ["isEnabled"]
       52 DUPCLOSURE                       R10 K20 [PROTO_1]
       53 SETTABLEKS                       R10 R9 K21 ["newBudget"]
       55 DUPCLOSURE                       R10 K22 [PROTO_2]
       56 DUPCLOSURE                       R11 K23 [PROTO_3]
       57 DUPCLOSURE                       R12 K24 [PROTO_4]
       58 DUPCLOSURE                       R13 K25 [PROTO_5]
       59 CAPTURE                          VAL R7
       60 DUPCLOSURE                       R14 K26 [PROTO_7]
       61 CAPTURE                          VAL R11
       62 CAPTURE                          VAL R8
       63 DUPCLOSURE                       R15 K27 [PROTO_8]
       64 CAPTURE                          VAL R13
       65 CAPTURE                          VAL R14
       66 SETTABLEKS                       R15 R9 K28 ["startAsync"]
       68 DUPCLOSURE                       R15 K29 [PROTO_9]
       69 CAPTURE                          VAL R13
       70 CAPTURE                          VAL R7
       71 CAPTURE                          VAL R14
       72 SETTABLEKS                       R15 R9 K30 ["joinAsync"]
       74 DUPCLOSURE                       R15 K31 [PROTO_10]
       75 DUPCLOSURE                       R16 K32 [PROTO_11]
       76 DUPCLOSURE                       R17 K33 [PROTO_13]
       77 CAPTURE                          VAL R12
       78 CAPTURE                          VAL R16
       79 SETTABLEKS                       R17 R9 K34 ["formatStateAsync"]
       81 DUPCLOSURE                       R17 K35 [PROTO_14]
       82 CAPTURE                          VAL R12
       83 SETTABLEKS                       R17 R9 K36 ["getFocused"]
       85 DUPCLOSURE                       R17 K37 [PROTO_16]
       86 CAPTURE                          VAL R11
       87 SETTABLEKS                       R17 R9 K38 ["stopAsync"]
       89 RETURN                           R9 1
