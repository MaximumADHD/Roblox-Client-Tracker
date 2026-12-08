PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["join"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 DUPTABLE                         R1 K3 [{"Color3", "Transparency"}]
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K4 ["Color"]
        9 GETTABLEKS                       R2 R2 K5 ["Content"]
       11 GETTABLEKS                       R2 R2 K6 ["Emphasis"]
       13 GETTABLEKS                       R2 R2 K1 ["Color3"]
       15 SETTABLEKS                       R2 R1 K1 ["Color3"]
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K7 ["isDisabled"]
       20 JUMPIFNOT                        R3 ; [+2]
       21 LOADK                            R2 K8 [0.5]
       22 JUMP                             ; [+9]
       23 GETUPVAL                         R2 2
       24 GETTABLEKS                       R2 R2 K4 ["Color"]
       26 GETTABLEKS                       R2 R2 K5 ["Content"]
       28 GETTABLEKS                       R2 R2 K6 ["Emphasis"]
       30 GETTABLEKS                       R2 R2 K2 ["Transparency"]
       32 SETTABLEKS                       R2 R1 K2 ["Transparency"]
       34 SETTABLEKS                       R1 R0 K9 ["textStyle"]
       36 LOADNIL                          R1
       37 SETTABLEKS                       R1 R0 K7 ["isDisabled"]
       39 RETURN                           R0 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["Text"]
        2 JUMPIF                           R1 ; [+2]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["Hooks"]
        8 GETTABLEKS                       R1 R1 K2 ["useTokens"]
       10 CALL                             R1 0 1
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K3 ["useMemo"]
       14 NEWCLOSURE                       R3 P0
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          VAL R0
       17 CAPTURE                          VAL R1
       18 NEWTABLE                         R4 0 1
       20 MOVE                             R5 R0
       21 SETLIST                          R4 R5 1 [1]
       23 CALL                             R2 2 1
       24 GETUPVAL                         R3 1
       25 GETTABLEKS                       R3 R3 K4 ["createElement"]
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K0 ["Text"]
       30 MOVE                             R5 R2
       31 GETTABLEKS                       R6 R0 K5 ["children"]
       33 CALL                             R3 3 -1
       34 RETURN                           R3 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["join"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETUPVAL                         R2 2
        6 JUMPIFNOT                        R2 ; [+8]
        7 GETUPVAL                         R1 3
        8 GETTABLEKS                       R1 R1 K1 ["Color"]
       10 GETTABLEKS                       R1 R1 K2 ["Content"]
       12 GETTABLEKS                       R1 R1 K3 ["Muted"]
       14 JUMP                             ; [+7]
       15 GETUPVAL                         R1 3
       16 GETTABLEKS                       R1 R1 K1 ["Color"]
       18 GETTABLEKS                       R1 R1 K2 ["Content"]
       20 GETTABLEKS                       R1 R1 K4 ["Emphasis"]
       22 DUPTABLE                         R2 K7 [{"Color3", "Transparency"}]
       23 GETTABLEKS                       R3 R1 K5 ["Color3"]
       25 SETTABLEKS                       R3 R2 K5 ["Color3"]
       27 GETUPVAL                         R4 1
       28 GETTABLEKS                       R4 R4 K8 ["isDisabled"]
       30 JUMPIFNOT                        R4 ; [+2]
       31 LOADK                            R3 K9 [0.5]
       32 JUMP                             ; [+2]
       33 GETTABLEKS                       R3 R1 K6 ["Transparency"]
       35 SETTABLEKS                       R3 R2 K6 ["Transparency"]
       37 SETTABLEKS                       R2 R0 K10 ["textStyle"]
       39 LOADNIL                          R2
       40 SETTABLEKS                       R2 R0 K8 ["isDisabled"]
       42 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["useContext"]
        9 GETUPVAL                         R4 2
       10 GETTABLEKS                       R4 R4 K3 ["Context"]
       12 CALL                             R3 1 1
       13 JUMPIFEQKB                       R3 TRUE ; [+2]
       15 LOADB                            R2 0 +1
       16 LOADB                            R2 1
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K2 ["useContext"]
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K4 ["Indent"]
       23 CALL                             R3 1 1
       24 GETUPVAL                         R4 1
       25 GETTABLEKS                       R4 R4 K5 ["useMemo"]
       27 NEWCLOSURE                       R5 P0
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          VAL R0
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R1
       32 NEWTABLE                         R6 0 2
       34 MOVE                             R7 R0
       35 MOVE                             R8 R2
       36 SETLIST                          R6 R7 2 [1]
       38 CALL                             R4 2 1
       39 GETTABLEKS                       R5 R0 K6 ["Text"]
       41 JUMPIF                           R5 ; [+2]
       42 LOADNIL                          R5
       43 RETURN                           R5 1
       44 LOADN                            R5 0
       45 JUMPIFNOTLT                      R5 R3 ; [+30]
       47 GETUPVAL                         R5 1
       48 GETTABLEKS                       R5 R5 K7 ["createElement"]
       50 GETUPVAL                         R6 0
       51 GETTABLEKS                       R6 R6 K6 ["Text"]
       53 MOVE                             R7 R4
       54 DUPTABLE                         R8 K9 [{"Children", "Indent"}]
       55 GETTABLEKS                       R9 R0 K10 ["children"]
       57 SETTABLEKS                       R9 R8 K8 ["Children"]
       59 GETUPVAL                         R9 1
       60 GETTABLEKS                       R9 R9 K7 ["createElement"]
       62 LOADK                            R10 K11 ["UIPadding"]
       63 DUPTABLE                         R11 K13 [{"PaddingLeft"}]
       64 GETIMPORT                        R12 K16 [UDim.new]
       66 LOADN                            R13 0
       67 MOVE                             R14 R3
       68 CALL                             R12 2 1
       69 SETTABLEKS                       R12 R11 K12 ["PaddingLeft"]
       71 CALL                             R9 2 1
       72 SETTABLEKS                       R9 R8 K4 ["Indent"]
       74 CALL                             R5 3 -1
       75 RETURN                           R5 -1
       76 GETUPVAL                         R5 1
       77 GETTABLEKS                       R5 R5 K7 ["createElement"]
       79 GETUPVAL                         R6 0
       80 GETTABLEKS                       R6 R6 K6 ["Text"]
       82 MOVE                             R7 R4
       83 GETTABLEKS                       R8 R0 K10 ["children"]
       85 CALL                             R5 3 -1
       86 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Components"]
       25 GETTABLEKS                       R4 R4 K10 ["CompositorNodeProperty"]
       27 GETTABLEKS                       R4 R4 K11 ["PropertyRowContext"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Parent"]
       34 GETTABLEKS                       R5 R5 K12 ["React"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K13 ["Flags"]
       41 GETTABLEKS                       R6 R6 K14 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       43 CALL                             R5 1 1
       44 DUPCLOSURE                       R6 K15 [PROTO_1]
       45 CAPTURE                          VAL R2
       46 CAPTURE                          VAL R4
       47 CAPTURE                          VAL R1
       48 DUPCLOSURE                       R7 K16 [PROTO_3]
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R4
       51 CAPTURE                          VAL R3
       52 CAPTURE                          VAL R1
       53 MOVE                             R9 R5
       54 CALL                             R9 0 1
       55 JUMPIFNOT                        R9 ; [+2]
       56 MOVE                             R8 R7
       57 RETURN                           R8 1
       58 MOVE                             R8 R6
       59 RETURN                           R8 1
