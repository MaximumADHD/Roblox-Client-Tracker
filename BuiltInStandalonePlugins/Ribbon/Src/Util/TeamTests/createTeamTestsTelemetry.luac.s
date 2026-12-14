PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["joinDeep"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["DEFAULT_METADATA"]
        6 DUPTABLE                         R3 K3 [{"customFields"}]
        7 DUPTABLE                         R4 K5 [{"result"}]
        8 SETTABLEKS                       R0 R4 K4 ["result"]
       10 SETTABLEKS                       R4 R3 K2 ["customFields"]
       12 CALL                             R1 2 -1
       13 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["TEAM_TEST_DROPDOWN_JOIN"]
        4 JUMPIFNOT                        R0 ; [+2]
        5 LOADK                            R5 K1 ["Scheduled"]
        6 JUMP                             ; [+1]
        7 LOADK                            R5 K2 ["Refused"]
        8 GETUPVAL                         R6 2
        9 GETTABLEKS                       R6 R6 K3 ["joinDeep"]
       11 GETUPVAL                         R7 1
       12 GETTABLEKS                       R7 R7 K4 ["DEFAULT_METADATA"]
       14 DUPTABLE                         R8 K6 [{"customFields"}]
       15 DUPTABLE                         R9 K8 [{"result"}]
       16 SETTABLEKS                       R5 R9 K7 ["result"]
       18 SETTABLEKS                       R9 R8 K5 ["customFields"]
       20 CALL                             R6 2 1
       21 MOVE                             R4 R6
       22 LOADN                            R5 1
       23 NAMECALL                         R1 R1 K9 ["LogCounter"]
       25 CALL                             R1 4 0
       26 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["TEAM_TEST_DROPDOWN_RUNNING_TEAM_TESTS"]
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["DEFAULT_METADATA"]
        7 LENGTH                           R5 R0
        8 NAMECALL                         R1 R1 K2 ["LogStat"]
       10 CALL                             R1 4 0
       11 MOVE                             R1 R0
       12 LOADNIL                          R2
       13 LOADNIL                          R3
       14 FORGPREP                         R1
       15 GETUPVAL                         R6 0
       16 GETUPVAL                         R8 1
       17 GETTABLEKS                       R8 R8 K3 ["TEAM_TEST_DROPDOWN_TEAM_TEST_PLAYERS"]
       19 GETUPVAL                         R9 1
       20 GETTABLEKS                       R9 R9 K1 ["DEFAULT_METADATA"]
       22 GETTABLEKS                       R11 R5 K4 ["players"]
       24 LENGTH                           R10 R11
       25 NAMECALL                         R6 R6 K2 ["LogStat"]
       27 CALL                             R6 4 0
       28 FORGLOOP                         R1 2 ; [-14]
       30 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R1 K2 [{"logJoin", "logListed"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 SETTABLEKS                       R2 R1 K0 ["logJoin"]
        7 NEWCLOSURE                       R2 P1
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U0
       10 SETTABLEKS                       R2 R1 K1 ["logListed"]
       12 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["TeamTestSessions"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Resources"]
       27 GETTABLEKS                       R4 R4 K11 ["TelemetryConfigs"]
       29 CALL                             R3 1 1
       30 DUPCLOSURE                       R4 K12 [PROTO_0]
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R3
       33 DUPCLOSURE                       R5 K13 [PROTO_3]
       34 CAPTURE                          VAL R3
       35 CAPTURE                          VAL R1
       36 RETURN                           R5 1
