PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["SetVisible"]
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+8]
        2 GETIMPORT                        R0 K2 [task.spawn]
        4 GETUPVAL                         R1 1
        5 GETUPVAL                         R2 0
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K3 ["Collapsed"]
        9 CALL                             R0 3 0
       10 RETURN                           R0 0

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
       18 GETUPVAL                         R2 2
       19 GETTABLEKS                       R2 R2 K3 ["useContext"]
       21 GETUPVAL                         R3 3
       22 GETTABLEKS                       R3 R3 K4 ["Context"]
       24 CALL                             R2 1 1
       25 GETTABLEKS                       R3 R1 K5 ["sessionId"]
       27 GETTABLEKS                       R4 R2 K6 ["setBoxPanelStateAsync"]
       29 GETUPVAL                         R5 2
       30 GETTABLEKS                       R5 R5 K7 ["useCallback"]
       32 NEWCLOSURE                       R6 P1
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R4
       35 CAPTURE                          UPVAL U4
       36 NEWTABLE                         R7 0 2
       38 MOVE                             R8 R3
       39 MOVE                             R9 R4
       40 SETLIST                          R7 R8 2 [1]
       42 CALL                             R5 2 1
       43 GETTABLEKS                       R6 R1 K8 ["visible"]
       45 JUMPIFNOT                        R6 ; [+41]
       46 LOADB                            R6 0
       47 JUMPIFEQKNIL                     R3 ; [+39]
       49 LOADB                            R6 0
       50 GETTABLEKS                       R7 R2 K9 ["expandedSessionId"]
       52 JUMPIFNOTEQ                      R7 R3 ; [+34]
       54 GETUPVAL                         R6 2
       55 GETTABLEKS                       R6 R6 K10 ["createElement"]
       57 GETUPVAL                         R7 5
       58 DUPTABLE                         R8 K14 [{["width"] = 480, ["onClose"]}]
       59 SETTABLEKS                       R5 R8 K13 ["onClose"]
       61 DUPTABLE                         R9 K16 [{"Panel"}]
       62 GETUPVAL                         R10 2
       63 GETTABLEKS                       R10 R10 K10 ["createElement"]
       65 GETUPVAL                         R11 2
       66 GETTABLEKS                       R11 R11 K17 ["Fragment"]
       68 DUPTABLE                         R12 K19 [{"key"}]
       69 SETTABLEKS                       R3 R12 K18 ["key"]
       71 GETUPVAL                         R13 2
       72 GETTABLEKS                       R13 R13 K10 ["createElement"]
       74 GETUPVAL                         R14 6
       75 DUPTABLE                         R15 K21 [{"viewModel", "onClose"}]
       76 GETTABLEKS                       R16 R1 K22 ["value"]
       78 SETTABLEKS                       R16 R15 K20 ["viewModel"]
       80 SETTABLEKS                       R5 R15 K13 ["onClose"]
       82 CALL                             R13 2 -1
       83 CALL                             R10 -1 1
       84 SETTABLEKS                       R10 R9 K15 ["Panel"]
       86 CALL                             R6 3 1
       87 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Contexts"]
       20 GETTABLEKS                       R3 R3 K10 ["BoxPanelContext"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Contexts"]
       29 GETTABLEKS                       R4 R4 K10 ["BoxPanelContext"]
       31 GETTABLEKS                       R4 R4 K11 ["Enums"]
       33 GETTABLEKS                       R4 R4 K12 ["BoxPanelState"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K5 [require]
       38 GETTABLEKS                       R5 R0 K8 ["Src"]
       40 GETTABLEKS                       R5 R5 K13 ["CoreGuiComponents"]
       42 GETTABLEKS                       R5 R5 K14 ["FloatingPopover"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K5 [require]
       47 GETTABLEKS                       R6 R0 K8 ["Src"]
       49 GETTABLEKS                       R6 R6 K15 ["Components"]
       51 GETTABLEKS                       R6 R6 K16 ["MeshGenPanel"]
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K5 [require]
       56 GETTABLEKS                       R7 R0 K8 ["Src"]
       58 GETTABLEKS                       R7 R7 K17 ["Hooks"]
       60 GETTABLEKS                       R7 R7 K18 ["useMeshGenViewModel"]
       62 CALL                             R6 1 1
       63 GETIMPORT                        R7 K5 [require]
       65 GETTABLEKS                       R8 R0 K19 ["Bin"]
       67 GETTABLEKS                       R8 R8 K20 ["Common"]
       69 GETTABLEKS                       R8 R8 K21 ["defineLuaFlags"]
       71 CALL                             R7 1 1
       72 GETTABLEKS                       R8 R7 K22 ["getFFlagGen3dExclusivePopups"]
       74 CALL                             R8 0 1
       75 DUPCLOSURE                       R9 K23 [PROTO_2]
       76 CAPTURE                          VAL R6
       77 CAPTURE                          VAL R8
       78 CAPTURE                          VAL R1
       79 CAPTURE                          VAL R2
       80 CAPTURE                          VAL R3
       81 CAPTURE                          VAL R4
       82 CAPTURE                          VAL R5
       83 RETURN                           R9 1
