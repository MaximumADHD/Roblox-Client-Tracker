PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["ProcessService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AnimationClipEditorFlags"]
        2 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        4 CALL                             R0 2 1
        5 JUMPIF                           R0 ; [+2]
        6 GETUPVAL                         R1 1
        7 RETURN                           R1 1
        8 GETUPVAL                         R3 2
        9 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
       11 CALL                             R1 2 1
       12 JUMPIFNOT                        R1 ; [+3]
       13 GETTABLEKS                       R2 R1 K2 ["Value"]
       15 RETURN                           R2 1
       16 GETUPVAL                         R2 3
       17 JUMPIF                           R2 ; [+2]
       18 NEWTABLE                         R2 0 0
       20 LOADB                            R3 0
       21 MOVE                             R4 R2
       22 LOADNIL                          R5
       23 LOADNIL                          R6
       24 FORGPREP                         R4
       25 MOVE                             R11 R8
       26 NAMECALL                         R9 R0 K1 ["FindFirstChild"]
       28 CALL                             R9 2 1
       29 JUMPIFNOT                        R9 ; [+6]
       30 LOADB                            R3 1
       31 GETTABLEKS                       R10 R9 K2 ["Value"]
       33 JUMPIFNOT                        R10 ; [+2]
       34 LOADB                            R10 1
       35 RETURN                           R10 1
       36 FORGLOOP                         R4 2 ; [-12]
       38 JUMPIFNOT                        R3 ; [+2]
       39 LOADB                            R4 0
       40 RETURN                           R4 1
       41 GETUPVAL                         R4 1
       42 RETURN                           R4 1

PROTO_2:
        0 ORK                              R1 R1 K0 [False]
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          REF R1
        4 CAPTURE                          VAL R0
        5 CAPTURE                          VAL R2
        6 CLOSEUPVALS                      R1
        7 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Workspace"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R2 K4 [PROTO_0]
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R1 K6 [pcall]
       11 CALL                             R1 1 1
       12 DUPCLOSURE                       R2 K7 [PROTO_2]
       13 CAPTURE                          VAL R0
       14 DUPTABLE                         R3 K12 [{"RunUnitTests", "LogRoduxEvents", "LogAnalytics", "RunningUnderCLI"}]
       15 LOADNIL                          R5
       16 NEWTABLE                         R6 0 2
       18 LOADK                            R7 K13 ["RunTests"]
       19 LOADK                            R8 K14 ["RunRhodiumTests"]
       20 SETLIST                          R6 R7 2 [1]
       22 ORK                              R5 R5 K15 [False]
       23 LOADK                            R7 K8 ["RunUnitTests"]
       24 NEWCLOSURE                       R4 P2
       25 CAPTURE                          VAL R0
       26 CAPTURE                          REF R5
       27 CAPTURE                          VAL R7
       28 CAPTURE                          VAL R6
       29 CLOSEUPVALS                      R5
       30 SETTABLEKS                       R4 R3 K8 ["RunUnitTests"]
       32 LOADNIL                          R5
       33 ORK                              R5 R5 K15 [False]
       34 LOADK                            R6 K9 ["LogRoduxEvents"]
       35 LOADNIL                          R7
       36 NEWCLOSURE                       R4 P2
       37 CAPTURE                          VAL R0
       38 CAPTURE                          REF R5
       39 CAPTURE                          VAL R6
       40 CAPTURE                          VAL R7
       41 CLOSEUPVALS                      R5
       42 SETTABLEKS                       R4 R3 K9 ["LogRoduxEvents"]
       44 LOADNIL                          R5
       45 ORK                              R5 R5 K15 [False]
       46 LOADK                            R6 K10 ["LogAnalytics"]
       47 LOADNIL                          R7
       48 NEWCLOSURE                       R4 P2
       49 CAPTURE                          VAL R0
       50 CAPTURE                          REF R5
       51 CAPTURE                          VAL R6
       52 CAPTURE                          VAL R7
       53 CLOSEUPVALS                      R5
       54 SETTABLEKS                       R4 R3 K10 ["LogAnalytics"]
       56 MOVE                             R5 R1
       57 ORK                              R5 R5 K15 [False]
       58 LOADK                            R6 K11 ["RunningUnderCLI"]
       59 LOADNIL                          R7
       60 NEWCLOSURE                       R4 P2
       61 CAPTURE                          VAL R0
       62 CAPTURE                          REF R5
       63 CAPTURE                          VAL R6
       64 CAPTURE                          VAL R7
       65 CLOSEUPVALS                      R5
       66 SETTABLEKS                       R4 R3 K11 ["RunningUnderCLI"]
       68 RETURN                           R3 1
