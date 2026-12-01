PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["unmount"]
        5 GETUPVAL                         R2 0
        6 CALL                             R1 1 0
        7 GETTABLEKS                       R1 R0 K1 ["OnClose"]
        9 JUMPIFNOT                        R1 ; [+3]
       10 GETTABLEKS                       R1 R0 K1 ["OnClose"]
       12 CALL                             R1 0 0
       13 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R1 R1 K0 ["unmount"]
        6 GETUPVAL                         R2 1
        7 CALL                             R1 1 0
        8 GETTABLEKS                       R1 R0 K1 ["OnClose"]
       10 JUMPIFNOT                        R1 ; [+3]
       11 GETTABLEKS                       R1 R0 K1 ["OnClose"]
       13 CALL                             R1 0 0
       14 RETURN                           R0 0

PROTO_2:
        0 LOADNIL                          R4
        1 NEWCLOSURE                       R5 P0
        2 CAPTURE                          REF R4
        3 CAPTURE                          UPVAL U0
        4 GETUPVAL                         R6 1
        5 GETTABLEKS                       R6 R6 K0 ["RunTests"]
        7 CALL                             R6 0 1
        8 LOADNIL                          R7
        9 JUMPIFNOT                        R6 ; [+6]
       10 GETUPVAL                         R8 2
       11 GETTABLEKS                       R8 R8 K1 ["mock"]
       13 CALL                             R8 0 1
       14 MOVE                             R7 R8
       15 JUMP                             ; [+5]
       16 GETUPVAL                         R8 2
       17 GETTABLEKS                       R8 R8 K2 ["makePluginTheme"]
       19 CALL                             R8 0 1
       20 MOVE                             R7 R8
       21 GETUPVAL                         R8 3
       22 GETTABLEKS                       R8 R8 K3 ["provide"]
       24 NEWTABLE                         R9 0 4
       26 MOVE                             R10 R1
       27 MOVE                             R11 R7
       28 MOVE                             R12 R0
       29 GETUPVAL                         R13 4
       30 GETTABLEKS                       R13 R13 K4 ["new"]
       32 NAMECALL                         R14 R0 K5 ["get"]
       34 CALL                             R14 1 1
       35 NAMECALL                         R14 R14 K6 ["getMouse"]
       37 CALL                             R14 1 -1
       38 CALL                             R13 -1 -1
       39 SETLIST                          R9 R10 -1 [1]
       41 NEWTABLE                         R10 0 1
       43 GETUPVAL                         R11 0
       44 GETTABLEKS                       R11 R11 K7 ["createElement"]
       46 MOVE                             R12 R2
       47 GETUPVAL                         R13 5
       48 GETTABLEKS                       R13 R13 K8 ["Dictionary"]
       50 GETTABLEKS                       R13 R13 K9 ["join"]
       52 MOVE                             R14 R3
       53 DUPTABLE                         R15 K11 [{"OnClose"}]
       54 NEWCLOSURE                       R16 P1
       55 CAPTURE                          VAL R3
       56 CAPTURE                          REF R4
       57 CAPTURE                          UPVAL U0
       58 SETTABLEKS                       R16 R15 K10 ["OnClose"]
       60 CALL                             R13 2 -1
       61 CALL                             R11 -1 -1
       62 SETLIST                          R10 R11 -1 [1]
       64 CALL                             R8 2 1
       65 GETUPVAL                         R9 0
       66 GETTABLEKS                       R9 R9 K12 ["mount"]
       68 MOVE                             R10 R8
       69 LOADNIL                          R11
       70 CALL                             R9 2 1
       71 MOVE                             R4 R9
       72 CLOSEUPVALS                      R4
       73 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["AvatarToolsShared"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R2 K9 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K10 ["Mouse"]
       34 GETIMPORT                        R6 K4 [require]
       36 GETTABLEKS                       R7 R0 K11 ["Src"]
       38 GETTABLEKS                       R7 R7 K12 ["Resources"]
       40 GETTABLEKS                       R7 R7 K13 ["PluginTheme"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K4 [require]
       45 GETTABLEKS                       R8 R0 K11 ["Src"]
       47 GETTABLEKS                       R8 R8 K14 ["Util"]
       49 GETTABLEKS                       R8 R8 K15 ["DebugFlags"]
       51 CALL                             R7 1 1
       52 GETIMPORT                        R8 K4 [require]
       54 GETTABLEKS                       R9 R0 K5 ["Packages"]
       56 GETTABLEKS                       R9 R9 K16 ["Cryo"]
       58 CALL                             R8 1 1
       59 GETTABLEKS                       R9 R2 K9 ["ContextServices"]
       61 DUPCLOSURE                       R10 K17 [PROTO_2]
       62 CAPTURE                          VAL R1
       63 CAPTURE                          VAL R7
       64 CAPTURE                          VAL R6
       65 CAPTURE                          VAL R9
       66 CAPTURE                          VAL R5
       67 CAPTURE                          VAL R8
       68 RETURN                           R10 1
