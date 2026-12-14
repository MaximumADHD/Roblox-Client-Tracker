PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["TelemetryService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 JUMPIFNOT                        R0 ; [+1]
        3 RETURN                           R0 0
        4 LOADB                            R0 1
        5 SETUPVAL                         R0 0
        6 GETIMPORT                        R0 K1 [warn]
        8 LOADK                            R1 K2 ["TelemetryServiceInterface.%* called without TelemetryService available"]
        9 GETUPVAL                         R3 1
       10 NAMECALL                         R1 R1 K3 ["format"]
       12 CALL                             R1 2 1
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_2:
        0 LOADB                            R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R1
        3 CAPTURE                          VAL R0
        4 CLOSEUPVALS                      R1
        5 RETURN                           R2 1

PROTO_3:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETIMPORT                        R2 K5 [string.match]
        6 GETTABLEKS                       R3 R0 K6 ["lastUpdated"]
        8 LOADK                            R4 K7 ["^([0-9][0-9][0-9][0-9])%-([0-9][0-9])%-([0-9][0-9])$"]
        9 CALL                             R2 2 3
       10 MOVE                             R5 R2
       11 JUMPIFNOT                        R5 ; [+5]
       12 FASTCALL1                        TONUMBER R2 ; [+3]
       13 MOVE                             R6 R2
       14 GETIMPORT                        R5 K9 [tonumber]
       16 CALL                             R5 1 1
       17 MOVE                             R6 R3
       18 JUMPIFNOT                        R6 ; [+5]
       19 FASTCALL1                        TONUMBER R3 ; [+3]
       20 MOVE                             R7 R3
       21 GETIMPORT                        R6 K9 [tonumber]
       23 CALL                             R6 1 1
       24 MOVE                             R7 R4
       25 JUMPIFNOT                        R7 ; [+5]
       26 FASTCALL1                        TONUMBER R4 ; [+3]
       27 MOVE                             R8 R4
       28 GETIMPORT                        R7 K9 [tonumber]
       30 CALL                             R7 1 1
       31 JUMPIFEQKNIL                     R5 ; [+5]
       33 JUMPIFEQKNIL                     R6 ; [+3]
       35 JUMPIFNOTEQKNIL                  R7 ; [+6]
       37 GETIMPORT                        R8 K11 [error]
       39 LOADK                            R9 K12 ["Invalid date, expected ISO-8601 (YYYY-MM-DD)"]
       40 CALL                             R8 1 0
       41 RETURN                           R1 1
       42 LOADN                            R8 12
       43 JUMPIFLT                         R8 R6 ; [+4]
       45 LOADN                            R8 31
       46 JUMPIFNOTLT                      R8 R7 ; [+6]
       48 GETIMPORT                        R8 K11 [error]
       50 LOADK                            R9 K13 ["Invalid date, you probably flipped the month and day around. YYYY-MM-DD"]
       51 CALL                             R8 1 0
       52 RETURN                           R1 1
       53 NEWTABLE                         R8 0 3
       55 SUBK                             R9 R5 K14 [2000]
       56 MOVE                             R10 R6
       57 MOVE                             R11 R7
       58 SETLIST                          R8 R9 3 [1]
       60 SETTABLEKS                       R8 R1 K6 ["lastUpdated"]
       62 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 CALL                             R5 1 1
        4 DUPTABLE                         R6 K1 [{"customFields"}]
        5 SETTABLEKS                       R1 R6 K0 ["customFields"]
        7 MOVE                             R7 R2
        8 NAMECALL                         R3 R3 K2 ["LogCounter"]
       10 CALL                             R3 4 0
       11 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 CALL                             R4 1 1
        4 DUPTABLE                         R5 K2 [{"customFields", "standardizedFields"}]
        5 SETTABLEKS                       R1 R5 K0 ["customFields"]
        7 NEWTABLE                         R6 0 5
        9 GETIMPORT                        R7 K6 [Enum.TelemetryStandardizedField.AddPlaceId]
       11 GETIMPORT                        R8 K8 [Enum.TelemetryStandardizedField.AddUniverseId]
       13 GETIMPORT                        R9 K10 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       15 GETIMPORT                        R10 K12 [Enum.TelemetryStandardizedField.AddOsInfo]
       17 GETIMPORT                        R11 K14 [Enum.TelemetryStandardizedField.AddSessionInfo]
       19 SETLIST                          R6 R7 5 [1]
       21 SETTABLEKS                       R6 R5 K1 ["standardizedFields"]
       23 NAMECALL                         R2 R2 K15 ["LogEvent"]
       25 CALL                             R2 3 0
       26 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R5 1
        2 MOVE                             R6 R0
        3 CALL                             R5 1 1
        4 DUPTABLE                         R6 K1 [{"customFields"}]
        5 SETTABLEKS                       R1 R6 K0 ["customFields"]
        7 MOVE                             R7 R2
        8 NAMECALL                         R3 R3 K2 ["LogStat"]
       10 CALL                             R3 4 0
       11 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["AnalyticsTypes"]
        9 CALL                             R0 1 1
       10 DUPCLOSURE                       R2 K6 [PROTO_0]
       11 FASTPCALL                        pcall 1 ; [+2]
       12 GETIMPORT                        R1 K8 [pcall]
       14 CALL                             R1 1 2
       15 JUMPIFNOT                        R1 ; [+2]
       16 MOVE                             R3 R2
       17 JUMP                             ; [+1]
       18 LOADNIL                          R3
       19 JUMPIFNOTEQKNIL                  R3 ; [+28]
       21 DUPCLOSURE                       R4 K9 [PROTO_2]
       22 DUPTABLE                         R5 K13 [{"logEvent", "logCounter", "logStat"}]
       23 LOADB                            R7 0
       24 LOADK                            R8 K10 ["logEvent"]
       25 NEWCLOSURE                       R6 P2
       26 CAPTURE                          REF R7
       27 CAPTURE                          VAL R8
       28 CLOSEUPVALS                      R7
       29 SETTABLEKS                       R6 R5 K10 ["logEvent"]
       31 LOADB                            R7 0
       32 LOADK                            R8 K11 ["logCounter"]
       33 NEWCLOSURE                       R6 P2
       34 CAPTURE                          REF R7
       35 CAPTURE                          VAL R8
       36 CLOSEUPVALS                      R7
       37 SETTABLEKS                       R6 R5 K11 ["logCounter"]
       39 LOADB                            R7 0
       40 LOADK                            R8 K12 ["logStat"]
       41 NEWCLOSURE                       R6 P2
       42 CAPTURE                          REF R7
       43 CAPTURE                          VAL R8
       44 CLOSEUPVALS                      R7
       45 SETTABLEKS                       R6 R5 K12 ["logStat"]
       47 RETURN                           R5 1
       48 DUPCLOSURE                       R4 K14 [PROTO_3]
       49 DUPCLOSURE                       R5 K15 [PROTO_4]
       50 CAPTURE                          VAL R3
       51 CAPTURE                          VAL R4
       52 DUPCLOSURE                       R6 K16 [PROTO_5]
       53 CAPTURE                          VAL R3
       54 CAPTURE                          VAL R4
       55 DUPCLOSURE                       R7 K17 [PROTO_6]
       56 CAPTURE                          VAL R3
       57 CAPTURE                          VAL R4
       58 DUPTABLE                         R8 K18 [{"logCounter", "logEvent", "logStat"}]
       59 SETTABLEKS                       R5 R8 K11 ["logCounter"]
       61 SETTABLEKS                       R6 R8 K10 ["logEvent"]
       63 SETTABLEKS                       R7 R8 K12 ["logStat"]
       65 RETURN                           R8 1
