PROTO_0:
        0 GETIMPORT                        R0 K1 [require]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["Packages"]
        5 GETTABLEKS                       R1 R1 K3 ["Dev"]
        7 GETTABLEKS                       R1 R1 K4 ["Jest"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K2 ["Packages"]
       15 GETTABLEKS                       R2 R2 K5 ["TestLoader"]
       17 CALL                             R1 1 1
       18 GETTABLEKS                       R2 R1 K6 ["runJestAsync"]
       20 DUPTABLE                         R3 K9 [{"Jest", "rootDir", "projects"}]
       21 SETTABLEKS                       R0 R3 K4 ["Jest"]
       23 GETUPVAL                         R4 0
       24 SETTABLEKS                       R4 R3 K7 ["rootDir"]
       26 NEWTABLE                         R4 0 4
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K10 ["Src"]
       31 GETUPVAL                         R6 0
       32 GETTABLEKS                       R6 R6 K11 ["IntegrationTests"]
       34 GETUPVAL                         R7 0
       35 GETTABLEKS                       R7 R7 K2 ["Packages"]
       37 GETTABLEKS                       R7 R7 K12 ["_Index"]
       39 GETTABLEKS                       R7 R7 K13 ["AvatarToolsShared"]
       41 GETTABLEKS                       R7 R7 K13 ["AvatarToolsShared"]
       43 GETUPVAL                         R8 0
       44 GETTABLEKS                       R8 R8 K2 ["Packages"]
       46 GETTABLEKS                       R8 R8 K14 ["LuaMeshEditingModule"]
       48 SETLIST                          R4 R5 4 [1]
       50 SETTABLEKS                       R4 R3 K8 ["projects"]
       52 CALL                             R2 1 2
       53 JUMPIFNOTEQKS                    R2 K15 ["Resolved"] ; [+15]
       55 GETTABLEKS                       R4 R3 K16 ["results"]
       57 GETTABLEKS                       R4 R4 K17 ["numFailedTestSuites"]
       59 LOADN                            R5 0
       60 JUMPIFLT                         R5 R4 ; [+8]
       62 GETTABLEKS                       R4 R3 K16 ["results"]
       64 GETTABLEKS                       R4 R4 K18 ["numFailedTests"]
       66 LOADN                            R5 0
       67 JUMPIFNOTLT                      R5 R4 ; [+19]
       69 JUMPIFNOTEQKS                    R2 K19 ["Rejected"] ; [+5]
       71 GETIMPORT                        R4 K21 [print]
       73 MOVE                             R5 R3
       74 CALL                             R4 1 0
       75 GETIMPORT                        R4 K23 [game]
       77 LOADK                            R6 K24 ["TestService"]
       78 NAMECALL                         R4 R4 K25 ["GetService"]
       80 CALL                             R4 2 1
       81 LOADK                            R6 K26 ["Jest 3 test run failed"]
       82 NAMECALL                         R4 R4 K27 ["Error"]
       84 CALL                             R4 2 0
       85 LOADB                            R4 0
       86 RETURN                           R4 1
       87 LOADB                            R4 1
       88 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Src"]
       11 GETTABLEKS                       R2 R2 K6 ["Util"]
       13 GETTABLEKS                       R2 R2 K7 ["DebugFlags"]
       15 CALL                             R1 1 1
       16 DUPCLOSURE                       R2 K8 [PROTO_0]
       17 CAPTURE                          VAL R0
       18 GETTABLEKS                       R3 R1 K9 ["RunTests"]
       20 CALL                             R3 0 1
       21 JUMPIFNOT                        R3 ; [+24]
       22 GETIMPORT                        R3 K4 [require]
       24 GETIMPORT                        R4 K1 [script]
       26 GETTABLEKS                       R4 R4 K2 ["Parent"]
       28 GETTABLEKS                       R4 R4 K10 ["defineLuaFlags"]
       30 CALL                             R3 1 0
       31 MOVE                             R3 R2
       32 CALL                             R3 0 1
       33 GETIMPORT                        R4 K12 [game]
       35 LOADK                            R6 K13 ["ProcessService"]
       36 NAMECALL                         R4 R4 K14 ["GetService"]
       38 CALL                             R4 2 1
       39 JUMPIFNOT                        R3 ; [+2]
       40 LOADN                            R6 0
       41 JUMP                             ; [+1]
       42 LOADN                            R6 1
       43 NAMECALL                         R4 R4 K15 ["ExitAsync"]
       45 CALL                             R4 2 0
       46 RETURN                           R0 0
