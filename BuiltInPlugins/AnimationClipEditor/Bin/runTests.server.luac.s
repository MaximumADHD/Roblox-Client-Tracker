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
       20 DUPTABLE                         R3 K11 [{"Jest", "suiteName", "rootDir", "projects", "options"}]
       21 SETTABLEKS                       R0 R3 K4 ["Jest"]
       23 GETUPVAL                         R4 0
       24 GETTABLEKS                       R4 R4 K12 ["Name"]
       26 SETTABLEKS                       R4 R3 K7 ["suiteName"]
       28 GETUPVAL                         R4 0
       29 GETTABLEKS                       R4 R4 K13 ["Src"]
       31 SETTABLEKS                       R4 R3 K8 ["rootDir"]
       33 NEWTABLE                         R4 0 1
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K13 ["Src"]
       38 SETLIST                          R4 R5 1 [1]
       40 SETTABLEKS                       R4 R3 K9 ["projects"]
       42 DUPTABLE                         R4 K19 [{["ci"] = True, ["verbose"] = True, ["testTimeout"] = 30000}]
       43 SETTABLEKS                       R4 R3 K10 ["options"]
       45 CALL                             R2 1 2
       46 JUMPIFNOTEQKS                    R2 K20 ["Resolved"] ; [+15]
       48 GETTABLEKS                       R4 R3 K21 ["results"]
       50 GETTABLEKS                       R4 R4 K22 ["numFailedTestSuites"]
       52 LOADN                            R5 0
       53 JUMPIFLT                         R5 R4 ; [+8]
       55 GETTABLEKS                       R4 R3 K21 ["results"]
       57 GETTABLEKS                       R4 R4 K23 ["numFailedTests"]
       59 LOADN                            R5 0
       60 JUMPIFNOTLT                      R5 R4 ; [+19]
       62 JUMPIFNOTEQKS                    R2 K24 ["Rejected"] ; [+5]
       64 GETIMPORT                        R4 K26 [print]
       66 MOVE                             R5 R3
       67 CALL                             R4 1 0
       68 GETIMPORT                        R4 K28 [game]
       70 LOADK                            R6 K29 ["TestService"]
       71 NAMECALL                         R4 R4 K30 ["GetService"]
       73 CALL                             R4 2 1
       74 LOADK                            R6 K31 ["Jest 3 test run failed"]
       75 NAMECALL                         R4 R4 K32 ["Error"]
       77 CALL                             R4 2 0
       78 LOADB                            R4 0
       79 RETURN                           R4 1
       80 LOADB                            R4 1
       81 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["defineLuaFlags"]
        9 CALL                             R0 1 0
       10 GETIMPORT                        R0 K3 [script]
       12 LOADK                            R2 K6 ["AnimationClipEditor"]
       13 NAMECALL                         R0 R0 K7 ["FindFirstAncestor"]
       15 CALL                             R0 2 1
       16 GETIMPORT                        R1 K1 [require]
       18 GETTABLEKS                       R2 R0 K8 ["Src"]
       20 GETTABLEKS                       R2 R2 K9 ["Util"]
       22 GETTABLEKS                       R2 R2 K10 ["DebugFlags"]
       24 CALL                             R1 1 1
       25 DUPCLOSURE                       R2 K11 [PROTO_0]
       26 CAPTURE                          VAL R0
       27 GETTABLEKS                       R3 R1 K12 ["RunUnitTests"]
       29 CALL                             R3 0 1
       30 JUMPIFNOT                        R3 ; [+24]
       31 GETIMPORT                        R3 K14 [_G]
       33 LOADB                            R4 1
       34 SETTABLEKS                       R4 R3 K15 ["__ROACT_17_COMPAT_LEGACY_ROOT__"]
       36 MOVE                             R3 R2
       37 CALL                             R3 0 1
       38 GETTABLEKS                       R4 R1 K16 ["RunningUnderCLI"]
       40 CALL                             R4 0 1
       41 JUMPIFNOT                        R4 ; [+13]
       42 GETIMPORT                        R4 K18 [game]
       44 LOADK                            R6 K19 ["ProcessService"]
       45 NAMECALL                         R4 R4 K20 ["GetService"]
       47 CALL                             R4 2 1
       48 JUMPIFNOT                        R3 ; [+2]
       49 LOADN                            R6 0
       50 JUMP                             ; [+1]
       51 LOADN                            R6 1
       52 NAMECALL                         R4 R4 K21 ["ExitAsync"]
       54 CALL                             R4 2 0
       55 RETURN                           R0 0
