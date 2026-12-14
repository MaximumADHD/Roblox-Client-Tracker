PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["SetVisible"]
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["Plugin"]
        3 GETTABLEKS                       R3 R0 K1 ["EditSessionId"]
        5 GETUPVAL                         R5 1
        6 JUMPIFNOT                        R5 ; [+3]
        7 GETTABLEKS                       R4 R0 K2 ["Visible"]
        9 JUMP                             ; [+1]
       10 LOADNIL                          R4
       11 GETUPVAL                         R6 1
       12 JUMPIFNOT                        R6 ; [+3]
       13 NEWCLOSURE                       R5 P0
       14 CAPTURE                          VAL R0
       15 JUMP                             ; [+1]
       16 LOADNIL                          R5
       17 CALL                             R1 4 1
       18 GETTABLEKS                       R2 R1 K3 ["visible"]
       20 JUMPIF                           R2 ; [+2]
       21 LOADNIL                          R2
       22 RETURN                           R2 1
       23 GETUPVAL                         R2 2
       24 GETTABLEKS                       R2 R2 K4 ["createElement"]
       26 GETUPVAL                         R3 3
       27 DUPTABLE                         R4 K9 [{["width"] = 360, ["onClose"], ["getTargets"]}]
       28 GETTABLEKS                       R5 R1 K10 ["value"]
       30 GETTABLEKS                       R5 R5 K11 ["close"]
       32 SETTABLEKS                       R5 R4 K7 ["onClose"]
       34 GETUPVAL                         R6 4
       35 GETTABLEKS                       R6 R6 K12 ["getFFlagGen3dMeshGen"]
       37 CALL                             R6 0 1
       38 JUMPIFNOT                        R6 ; [+2]
       39 GETUPVAL                         R5 5
       40 JUMP                             ; [+1]
       41 LOADNIL                          R5
       42 SETTABLEKS                       R5 R4 K8 ["getTargets"]
       44 DUPTABLE                         R5 K14 [{"Panel"}]
       45 GETUPVAL                         R6 2
       46 GETTABLEKS                       R6 R6 K4 ["createElement"]
       48 GETUPVAL                         R7 6
       49 DUPTABLE                         R8 K16 [{"viewModel"}]
       50 GETTABLEKS                       R9 R1 K10 ["value"]
       52 SETTABLEKS                       R9 R8 K15 ["viewModel"]
       54 CALL                             R6 2 1
       55 SETTABLEKS                       R6 R5 K13 ["Panel"]
       57 CALL                             R2 3 -1
       58 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Selection"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["CoreGuiComponents"]
       26 GETTABLEKS                       R4 R4 K14 ["FloatingPopover"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K12 ["Src"]
       33 GETTABLEKS                       R5 R5 K15 ["Components"]
       35 GETTABLEKS                       R5 R5 K16 ["SceneGenPanel"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K9 [require]
       40 GETTABLEKS                       R6 R1 K12 ["Src"]
       42 GETTABLEKS                       R6 R6 K17 ["Hooks"]
       44 GETTABLEKS                       R6 R6 K18 ["useSceneGenViewModel"]
       46 CALL                             R5 1 1
       47 GETIMPORT                        R6 K9 [require]
       49 GETTABLEKS                       R7 R1 K19 ["Bin"]
       51 GETTABLEKS                       R7 R7 K20 ["Common"]
       53 GETTABLEKS                       R7 R7 K21 ["defineLuaFlags"]
       55 CALL                             R6 1 1
       56 GETTABLEKS                       R7 R6 K22 ["getFFlagGen3dExclusivePopups"]
       58 CALL                             R7 0 1
       59 DUPCLOSURE                       R8 K23 [PROTO_0]
       60 CAPTURE                          VAL R0
       61 DUPCLOSURE                       R9 K24 [PROTO_2]
       62 CAPTURE                          VAL R5
       63 CAPTURE                          VAL R7
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R3
       66 CAPTURE                          VAL R6
       67 CAPTURE                          VAL R8
       68 CAPTURE                          VAL R4
       69 RETURN                           R9 1
