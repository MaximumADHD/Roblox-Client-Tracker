PROTO_0:
        0 LOADN                            R1 0
        1 MOVE                             R2 R0
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 ADDK                             R1 R1 K0 [1]
        6 FORGLOOP                         R2 1 ; [-2]
        8 RETURN                           R1 1

PROTO_1:
        0 JUMPIFNOT                        R1 ; [+12]
        1 GETTABLEKS                       R2 R0 K0 ["EarlyTesters"]
        3 JUMPIFEQKNIL                     R2 ; [+4]
        5 GETTABLEKS                       R3 R2 K1 ["LoadError"]
        7 JUMPIFNOT                        R3 ; [+2]
        8 LOADNIL                          R3
        9 RETURN                           R3 1
       10 GETTABLEKS                       R3 R2 K2 ["SavedMemberCount"]
       12 RETURN                           R3 1
       13 GETTABLEKS                       R2 R0 K3 ["PendingPlayTesters"]
       15 JUMPIFNOTEQKNIL                  R2 ; [+3]
       17 LOADNIL                          R3
       18 RETURN                           R3 1
       19 GETTABLEKS                       R4 R2 K4 ["CurrentPlayTesters"]
       21 LOADN                            R3 0
       22 MOVE                             R5 R4
       23 LOADNIL                          R6
       24 LOADNIL                          R7
       25 FORGPREP                         R5
       26 ADDK                             R3 R3 K5 [1]
       27 FORGLOOP                         R5 1 ; [-2]
       29 RETURN                           R3 1

PROTO_2:
        0 GETTABLEKS                       R2 R1 K0 ["telemetryService"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 RETURN                           R0 0
        5 NAMECALL                         R3 R0 K1 ["getState"]
        7 CALL                             R3 1 1
        8 GETUPVAL                         R4 0
        9 MOVE                             R5 R3
       10 CALL                             R4 1 1
       11 GETUPVAL                         R7 1
       12 DUPTABLE                         R8 K4 [{"customFields", "standardizedFields"}]
       13 GETUPVAL                         R9 2
       14 GETTABLEKS                       R9 R9 K5 ["Dictionary"]
       16 GETTABLEKS                       R9 R9 K6 ["join"]
       18 GETUPVAL                         R10 3
       19 JUMPIF                           R10 ; [+2]
       20 NEWTABLE                         R10 0 0
       22 DUPTABLE                         R11 K9 [{"gameType", "earlyTesterCount"}]
       23 JUMPIFNOT                        R4 ; [+2]
       24 LOADK                            R12 K10 ["group"]
       25 JUMP                             ; [+1]
       26 LOADK                            R12 K11 ["user"]
       27 SETTABLEKS                       R12 R11 K7 ["gameType"]
       29 JUMPIFNOT                        R4 ; [+12]
       30 GETTABLEKS                       R13 R3 K12 ["EarlyTesters"]
       32 JUMPIFEQKNIL                     R13 ; [+4]
       34 GETTABLEKS                       R14 R13 K13 ["LoadError"]
       36 JUMPIFNOT                        R14 ; [+2]
       37 LOADNIL                          R12
       38 JUMP                             ; [+19]
       39 GETTABLEKS                       R12 R13 K14 ["SavedMemberCount"]
       41 JUMP                             ; [+16]
       42 GETTABLEKS                       R13 R3 K15 ["PendingPlayTesters"]
       44 JUMPIFNOTEQKNIL                  R13 ; [+3]
       46 LOADNIL                          R12
       47 JUMP                             ; [+10]
       48 GETTABLEKS                       R14 R13 K16 ["CurrentPlayTesters"]
       50 LOADN                            R12 0
       51 MOVE                             R15 R14
       52 LOADNIL                          R16
       53 LOADNIL                          R17
       54 FORGPREP                         R15
       55 ADDK                             R12 R12 K17 [1]
       56 FORGLOOP                         R15 1 ; [-2]
       58 SETTABLEKS                       R12 R11 K8 ["earlyTesterCount"]
       60 CALL                             R9 2 1
       61 SETTABLEKS                       R9 R8 K2 ["customFields"]
       63 NEWTABLE                         R9 0 3
       65 GETIMPORT                        R10 K21 [Enum.TelemetryStandardizedField.AddPlaceId]
       67 GETIMPORT                        R11 K23 [Enum.TelemetryStandardizedField.AddUniverseId]
       69 GETIMPORT                        R12 K25 [Enum.TelemetryStandardizedField.AddSessionInfo]
       71 SETLIST                          R9 R10 3 [1]
       73 SETTABLEKS                       R9 R8 K3 ["standardizedFields"]
       75 NAMECALL                         R5 R2 K26 ["LogEvent"]
       77 CALL                             R5 3 0
       78 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          VAL R1
        5 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Cryo"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K7 ["Src"]
       20 GETTABLEKS                       R3 R3 K8 ["Selectors"]
       22 GETTABLEKS                       R3 R3 K9 ["IsGroupGame"]
       24 CALL                             R2 1 1
       25 DUPCLOSURE                       R3 K10 [PROTO_0]
       26 DUPCLOSURE                       R4 K11 [PROTO_1]
       27 DUPCLOSURE                       R5 K12 [PROTO_3]
       28 CAPTURE                          VAL R2
       29 CAPTURE                          VAL R1
       30 RETURN                           R5 1
