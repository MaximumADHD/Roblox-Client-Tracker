PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R2 K1 [{"Provider"}]
        2 GETUPVAL                         R3 1
        3 DUPTABLE                         R4 K4 [{"Plugin", "Localization"}]
        4 GETUPVAL                         R5 2
        5 GETTABLEKS                       R5 R5 K5 ["new"]
        7 GETUPVAL                         R6 3
        8 CALL                             R5 1 1
        9 SETTABLEKS                       R5 R4 K2 ["Plugin"]
       11 GETUPVAL                         R5 4
       12 SETTABLEKS                       R5 R4 K3 ["Localization"]
       14 DUPTABLE                         R5 K7 [{"TelemetryServiceProvider"}]
       15 GETUPVAL                         R6 5
       16 GETUPVAL                         R7 6
       17 GETTABLEKS                       R7 R7 K8 ["Contexts"]
       19 GETTABLEKS                       R7 R7 K9 ["TelemetryServiceContext"]
       21 GETTABLEKS                       R7 R7 K0 ["Provider"]
       23 DUPTABLE                         R8 K11 [{"value"}]
       24 GETUPVAL                         R9 7
       25 JUMPIF                           R9 ; [+4]
       26 DUPTABLE                         R9 K13 [{"LogEvent"}]
       27 DUPCLOSURE                       R10 K14 [PROTO_0]
       28 SETTABLEKS                       R10 R9 K12 ["LogEvent"]
       30 SETTABLEKS                       R9 R8 K10 ["value"]
       32 DUPTABLE                         R9 K16 [{"Element"}]
       33 GETUPVAL                         R10 5
       34 GETUPVAL                         R11 8
       35 GETTABLEKS                       R11 R11 K17 ["component"]
       37 DUPTABLE                         R12 K21 [{"uri", "input", "onResolved"}]
       38 GETUPVAL                         R13 8
       39 GETTABLEKS                       R13 R13 K18 ["uri"]
       41 SETTABLEKS                       R13 R12 K18 ["uri"]
       43 SETTABLEKS                       R0 R12 K19 ["input"]
       45 GETUPVAL                         R13 9
       46 SETTABLEKS                       R13 R12 K20 ["onResolved"]
       48 CALL                             R10 2 1
       49 SETTABLEKS                       R10 R9 K15 ["Element"]
       51 CALL                             R6 3 1
       52 SETTABLEKS                       R6 R5 K6 ["TelemetryServiceProvider"]
       54 CALL                             R3 2 1
       55 SETTABLEKS                       R3 R2 K0 ["Provider"]
       57 CALL                             R1 1 -1
       58 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["rerender"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 -1
        6 CALL                             R1 -1 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["click"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["getByTestId"]
        6 LOADK                            R2 K2 ["--dialog-button-primary"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["click"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["getByTestId"]
        6 LOADK                            R2 K2 ["--dialog-button-secondary"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["click"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["getByTestId"]
        6 LOADK                            R2 K2 ["--dialog-button-tertiary"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_6:
        0 JUMPIFNOT                        R2 ; [+2]
        1 MOVE                             R4 R2
        2 JUMP                             ; [+4]
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K0 ["new"]
        6 CALL                             R4 0 1
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R5 R5 K1 ["mock"]
       10 CALL                             R5 0 1
       11 GETUPVAL                         R6 2
       12 GETTABLEKS                       R6 R6 K2 ["fn"]
       14 CALL                             R6 0 2
       15 NEWCLOSURE                       R8 P0
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          VAL R4
       20 CAPTURE                          VAL R5
       21 CAPTURE                          UPVAL U6
       22 CAPTURE                          UPVAL U7
       23 CAPTURE                          VAL R3
       24 CAPTURE                          VAL R0
       25 CAPTURE                          VAL R7
       26 GETUPVAL                         R9 8
       27 MOVE                             R10 R8
       28 MOVE                             R11 R1
       29 CALL                             R10 1 -1
       30 CALL                             R9 -1 1
       31 GETUPVAL                         R10 9
       32 GETTABLEKS                       R11 R4 K3 ["subWindows"]
       34 CALL                             R10 1 1
       35 GETTABLEKS                       R10 R10 K4 ["toHaveLength"]
       37 LOADN                            R11 1
       38 CALL                             R10 1 0
       39 GETTABLEKS                       R11 R4 K3 ["subWindows"]
       41 GETTABLEN                        R10 R11 1
       42 GETUPVAL                         R11 10
       43 MOVE                             R12 R10
       44 CALL                             R11 1 1
       45 GETUPVAL                         R12 11
       46 GETTABLEKS                       R12 R12 K5 ["join"]
       48 MOVE                             R13 R9
       49 MOVE                             R14 R11
       50 DUPTABLE                         R15 K11 [{"onResolvedSpy", "rerender", "clickPrimaryButton", "clickSecondaryButton", "clickTertiaryButton"}]
       51 SETTABLEKS                       R6 R15 K6 ["onResolvedSpy"]
       53 NEWCLOSURE                       R16 P1
       54 CAPTURE                          VAL R9
       55 CAPTURE                          VAL R8
       56 SETTABLEKS                       R16 R15 K7 ["rerender"]
       58 NEWCLOSURE                       R16 P2
       59 CAPTURE                          UPVAL U12
       60 CAPTURE                          VAL R11
       61 SETTABLEKS                       R16 R15 K8 ["clickPrimaryButton"]
       63 NEWCLOSURE                       R16 P3
       64 CAPTURE                          UPVAL U12
       65 CAPTURE                          VAL R11
       66 SETTABLEKS                       R16 R15 K9 ["clickSecondaryButton"]
       68 NEWCLOSURE                       R16 P4
       69 CAPTURE                          UPVAL U12
       70 CAPTURE                          VAL R11
       71 SETTABLEKS                       R16 R15 K10 ["clickTertiaryButton"]
       73 CALL                             R12 3 -1
       74 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Dialog"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Dev"]
       27 GETTABLEKS                       R4 R4 K10 ["JestGlobals"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Packages"]
       34 GETTABLEKS                       R5 R5 K11 ["React"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K6 ["Packages"]
       41 GETTABLEKS                       R6 R6 K9 ["Dev"]
       43 GETTABLEKS                       R6 R6 K12 ["ReactTestingLibrary"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K6 ["Packages"]
       50 GETTABLEKS                       R7 R7 K13 ["StudioFoundation"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K14 ["Src"]
       57 GETTABLEKS                       R8 R8 K15 ["Types"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K14 ["Src"]
       64 GETTABLEKS                       R9 R9 K16 ["Util"]
       66 GETTABLEKS                       R9 R9 K17 ["mockContext"]
       68 CALL                             R8 1 1
       69 GETTABLEKS                       R9 R2 K18 ["TestHelpers"]
       71 GETTABLEKS                       R9 R9 K19 ["Instances"]
       73 GETTABLEKS                       R9 R9 K20 ["MockPlugin"]
       75 GETTABLEKS                       R10 R2 K21 ["ContextServices"]
       77 GETTABLEKS                       R10 R10 K22 ["Plugin"]
       79 GETTABLEKS                       R11 R2 K21 ["ContextServices"]
       81 GETTABLEKS                       R11 R11 K23 ["Localization"]
       83 GETTABLEKS                       R12 R4 K24 ["createElement"]
       85 GETTABLEKS                       R13 R3 K25 ["expect"]
       87 GETTABLEKS                       R14 R5 K26 ["fireEvent"]
       89 GETTABLEKS                       R15 R3 K27 ["jest"]
       91 GETTABLEKS                       R16 R2 K21 ["ContextServices"]
       93 GETTABLEKS                       R16 R16 K28 ["provide"]
       95 GETTABLEKS                       R17 R5 K29 ["render"]
       97 GETTABLEKS                       R18 R5 K30 ["within"]
       99 DUPCLOSURE                       R19 K31 [PROTO_6]
      100 CAPTURE                          VAL R9
      101 CAPTURE                          VAL R11
      102 CAPTURE                          VAL R15
      103 CAPTURE                          VAL R8
      104 CAPTURE                          VAL R16
      105 CAPTURE                          VAL R10
      106 CAPTURE                          VAL R12
      107 CAPTURE                          VAL R6
      108 CAPTURE                          VAL R17
      109 CAPTURE                          VAL R13
      110 CAPTURE                          VAL R18
      111 CAPTURE                          VAL R1
      112 CAPTURE                          VAL R14
      113 RETURN                           R19 1
