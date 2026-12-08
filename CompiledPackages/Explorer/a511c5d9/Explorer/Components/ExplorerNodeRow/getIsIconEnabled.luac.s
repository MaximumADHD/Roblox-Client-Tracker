PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["datum"]
        2 GETTABLEKS                       R1 R1 K1 ["isGhost"]
        4 JUMPIFNOT                        R1 ; [+2]
        5 LOADB                            R1 0
        6 RETURN                           R1 1
        7 GETUPVAL                         R1 0
        8 MOVE                             R2 R0
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K2 ["key"]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R2 0
       14 MOVE                             R3 R0
       15 GETUPVAL                         R4 2
       16 GETTABLEKS                       R4 R4 K2 ["key"]
       18 CALL                             R2 2 1
       19 GETUPVAL                         R3 0
       20 MOVE                             R4 R0
       21 GETUPVAL                         R5 3
       22 GETTABLEKS                       R5 R5 K2 ["key"]
       24 CALL                             R3 2 1
       25 LOADB                            R4 0
       26 JUMPIFEQKNIL                     R3 ; [+9]
       28 GETTABLEKS                       R5 R3 K3 ["ServiceType"]
       30 JUMPIFNOTEQKN                    R5 K4 [1] ; [+5]
       32 GETTABLEKS                       R6 R3 K5 ["RunningTCS"]
       34 NOT                              R5 R6
       35 RETURN                           R5 1
       36 LOADB                            R5 0
       37 JUMPIFEQKNIL                     R1 ; [+3]
       39 GETTABLEKS                       R5 R1 K6 ["Disabled"]
       41 JUMPIFEQKB                       R2 FALSE ; [+2]
       43 LOADB                            R6 0 +1
       44 LOADB                            R6 1
       45 GETUPVAL                         R7 4
       46 CALL                             R7 0 1
       47 JUMPIFNOT                        R7 ; [+10]
       48 GETUPVAL                         R7 0
       49 MOVE                             R8 R0
       50 GETUPVAL                         R9 5
       51 GETTABLEKS                       R9 R9 K2 ["key"]
       53 CALL                             R7 2 1
       54 JUMPIFEQKB                       R7 TRUE ; [+2]
       56 LOADB                            R4 0 +1
       57 LOADB                            R4 1
       58 MOVE                             R7 R5
       59 JUMPIF                           R7 ; [+3]
       60 MOVE                             R7 R6
       61 JUMPIF                           R7 ; [+1]
       62 MOVE                             R7 R4
       63 NOT                              R8 R7
       64 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Explorer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Fields"]
       11 GETTABLEKS                       R2 R2 K7 ["AllFields"]
       13 GETTABLEKS                       R2 R2 K8 ["ChatMigration"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Fields"]
       20 GETTABLEKS                       R3 R3 K7 ["AllFields"]
       22 GETTABLEKS                       R3 R3 K9 ["IsGuiShown"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Fields"]
       29 GETTABLEKS                       R4 R4 K7 ["AllFields"]
       31 GETTABLEKS                       R4 R4 K10 ["ScriptState"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K11 ["Flags"]
       38 GETTABLEKS                       R5 R5 K12 ["getFFlagBehaviorVisualState"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K13 ["Util"]
       45 GETTABLEKS                       R6 R6 K14 ["getField"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K6 ["Fields"]
       52 GETTABLEKS                       R7 R7 K7 ["AllFields"]
       54 GETTABLEKS                       R7 R7 K15 ["isAuroraDisabled"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K16 ["Hooks"]
       61 GETTABLEKS                       R8 R8 K17 ["useVisibleExplorerNodeRange"]
       63 CALL                             R7 1 1
       64 DUPCLOSURE                       R8 K18 [PROTO_0]
       65 CAPTURE                          VAL R5
       66 CAPTURE                          VAL R3
       67 CAPTURE                          VAL R2
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R4
       70 CAPTURE                          VAL R6
       71 RETURN                           R8 1
