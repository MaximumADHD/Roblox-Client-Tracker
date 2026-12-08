PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["Plugin"]
        3 GETTABLEKS                       R3 R0 K1 ["EditSessionId"]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R3 R0 K2 ["Boxes"]
        9 GETTABLEKS                       R4 R1 K3 ["sessionId"]
       11 CALL                             R2 2 1
       12 GETTABLEKS                       R3 R1 K4 ["value"]
       14 GETTABLEKS                       R3 R3 K5 ["close"]
       16 GETTABLEKS                       R4 R1 K3 ["sessionId"]
       18 GETTABLEKS                       R5 R1 K6 ["visible"]
       20 JUMPIFNOT                        R5 ; [+30]
       21 LOADB                            R5 0
       22 JUMPIFEQKNIL                     R4 ; [+28]
       24 GETUPVAL                         R5 2
       25 GETTABLEKS                       R5 R5 K7 ["createElement"]
       27 GETUPVAL                         R6 3
       28 DUPTABLE                         R7 K12 [{["sessionId"], ["box"], ["width"] = 480, ["onClose"]}]
       29 SETTABLEKS                       R4 R7 K3 ["sessionId"]
       31 SETTABLEKS                       R2 R7 K8 ["box"]
       33 SETTABLEKS                       R3 R7 K11 ["onClose"]
       35 DUPTABLE                         R8 K14 [{"Panel"}]
       36 GETUPVAL                         R9 2
       37 GETTABLEKS                       R9 R9 K7 ["createElement"]
       39 GETUPVAL                         R10 4
       40 DUPTABLE                         R11 K16 [{"viewModel", "onClose"}]
       41 GETTABLEKS                       R12 R1 K4 ["value"]
       43 SETTABLEKS                       R12 R11 K15 ["viewModel"]
       45 SETTABLEKS                       R3 R11 K11 ["onClose"]
       47 CALL                             R9 2 1
       48 SETTABLEKS                       R9 R8 K13 ["Panel"]
       50 CALL                             R5 3 1
       51 RETURN                           R5 1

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
       18 GETTABLEKS                       R3 R3 K9 ["CoreGuiComponents"]
       20 GETTABLEKS                       R3 R3 K10 ["BoxPopover"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Components"]
       29 GETTABLEKS                       R4 R4 K12 ["MeshGenPanel"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K13 ["Host"]
       38 GETTABLEKS                       R5 R5 K14 ["createBoxSessionsHost"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K8 ["Src"]
       45 GETTABLEKS                       R6 R6 K15 ["Hooks"]
       47 GETTABLEKS                       R6 R6 K16 ["useBoxPart"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K8 ["Src"]
       54 GETTABLEKS                       R7 R7 K15 ["Hooks"]
       56 GETTABLEKS                       R7 R7 K17 ["useMeshGenViewModel"]
       58 CALL                             R6 1 1
       59 DUPCLOSURE                       R7 K18 [PROTO_0]
       60 CAPTURE                          VAL R6
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R1
       63 CAPTURE                          VAL R2
       64 CAPTURE                          VAL R3
       65 RETURN                           R7 1
