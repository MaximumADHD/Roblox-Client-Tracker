PROTO_0:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["props"]
        5 GETTABLEKS                       R1 R1 K1 ["design"]
        7 JUMP                             ; [+1]
        8 LOADNIL                          R1
        9 SETTABLEKS                       R1 R0 K1 ["design"]
       11 RETURN                           R0 0

PROTO_1:
        0 LOADNIL                          R1
        1 SETTABLEKS                       R1 R0 K0 ["design"]
        3 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["localization"]
        4 GETTABLEKS                       R3 R1 K2 ["plugin"]
        6 GETTABLEKS                       R4 R1 K3 ["settings"]
        8 GETTABLEKS                       R5 R1 K4 ["store"]
       10 GETTABLEKS                       R6 R1 K5 ["theme"]
       12 GETTABLEKS                       R7 R1 K6 ["analytics"]
       14 GETTABLEKS                       R8 R1 K7 ["ixp"]
       16 NAMECALL                         R9 R3 K8 ["GetMouse"]
       18 CALL                             R9 1 1
       19 GETUPVAL                         R10 0
       20 GETTABLEKS                       R10 R10 K9 ["provide"]
       22 NEWTABLE                         R11 0 11
       24 GETUPVAL                         R12 0
       25 GETTABLEKS                       R12 R12 K10 ["API"]
       27 GETTABLEKS                       R12 R12 K11 ["new"]
       29 CALL                             R12 0 1
       30 GETUPVAL                         R13 0
       31 GETTABLEKS                       R13 R13 K12 ["Plugin"]
       33 GETTABLEKS                       R13 R13 K11 ["new"]
       35 MOVE                             R14 R3
       36 CALL                             R13 1 1
       37 MOVE                             R14 R2
       38 GETUPVAL                         R15 1
       39 CALL                             R15 0 1
       40 GETUPVAL                         R16 0
       41 GETTABLEKS                       R16 R16 K13 ["Store"]
       43 GETTABLEKS                       R16 R16 K11 ["new"]
       45 MOVE                             R17 R5
       46 CALL                             R16 1 1
       47 GETUPVAL                         R17 2
       48 GETTABLEKS                       R17 R17 K11 ["new"]
       50 MOVE                             R18 R4
       51 CALL                             R17 1 1
       52 GETUPVAL                         R18 0
       53 GETTABLEKS                       R18 R18 K14 ["Mouse"]
       55 GETTABLEKS                       R18 R18 K11 ["new"]
       57 MOVE                             R19 R9
       58 CALL                             R18 1 1
       59 MOVE                             R19 R7
       60 GETTABLEKS                       R20 R1 K15 ["assetAnalytics"]
       62 GETTABLEKS                       R21 R1 K7 ["ixp"]
       64 GETTABLEKS                       R22 R0 K16 ["design"]
       66 SETLIST                          R11 R12 11 [1]
       68 GETUPVAL                         R13 3
       69 GETTABLEKS                       R13 R13 K17 ["Children"]
       71 GETTABLE                         R12 R1 R13
       72 CALL                             R10 2 -1
       73 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["Roact"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R1 K7 ["Framework"]
       20 CALL                             R3 1 1
       21 GETTABLEKS                       R3 R3 K8 ["ContextServices"]
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R0 K9 ["Src"]
       27 GETTABLEKS                       R5 R5 K8 ["ContextServices"]
       29 GETTABLEKS                       R5 R5 K10 ["Settings"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K9 ["Src"]
       36 GETTABLEKS                       R6 R6 K11 ["Flags"]
       38 GETTABLEKS                       R6 R6 K12 ["getFFlagToolboxMigrateStyledDialog"]
       40 CALL                             R5 1 1
       41 GETTABLEKS                       R6 R0 K9 ["Src"]
       43 GETTABLEKS                       R6 R6 K13 ["Util"]
       45 GETIMPORT                        R7 K5 [require]
       47 GETTABLEKS                       R8 R6 K14 ["makeTheme"]
       49 CALL                             R7 1 1
       50 GETTABLEKS                       R8 R2 K15 ["PureComponent"]
       52 LOADK                            R10 K16 ["ToolboxServiceWrapper"]
       53 NAMECALL                         R8 R8 K17 ["extend"]
       55 CALL                             R8 2 1
       56 DUPCLOSURE                       R9 K18 [PROTO_0]
       57 CAPTURE                          VAL R5
       58 SETTABLEKS                       R9 R8 K19 ["init"]
       60 DUPCLOSURE                       R9 K20 [PROTO_1]
       61 SETTABLEKS                       R9 R8 K21 ["willUnmount"]
       63 DUPCLOSURE                       R9 K22 [PROTO_2]
       64 CAPTURE                          VAL R3
       65 CAPTURE                          VAL R7
       66 CAPTURE                          VAL R4
       67 CAPTURE                          VAL R2
       68 SETTABLEKS                       R9 R8 K23 ["render"]
       70 RETURN                           R8 1
