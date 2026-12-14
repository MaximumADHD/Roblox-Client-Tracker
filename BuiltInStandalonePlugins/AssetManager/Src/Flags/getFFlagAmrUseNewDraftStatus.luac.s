PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["AmrUseNewDraftStatus"]
        2 CALL                             R0 1 1
        3 JUMPIFNOT                        R0 ; [+5]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 1
        6 JUMPIFNOT                        R0 ; [+2]
        7 GETUPVAL                         R0 2
        8 CALL                             R0 0 1
        9 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AmrUseNewDraftStatus"]
        4 LOADB                            R3 0
        5 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
        7 CALL                             R0 3 0
        8 GETIMPORT                        R0 K5 [script]
       10 LOADK                            R2 K6 ["AssetManager"]
       11 NAMECALL                         R0 R0 K7 ["FindFirstAncestor"]
       13 CALL                             R0 2 1
       14 GETIMPORT                        R1 K9 [require]
       16 GETTABLEKS                       R2 R0 K10 ["Src"]
       18 GETTABLEKS                       R2 R2 K11 ["Flags"]
       20 GETTABLEKS                       R2 R2 K12 ["getFFlagAmrEnableDraftStatus"]
       22 CALL                             R1 1 1
       23 GETIMPORT                        R2 K9 [require]
       25 GETTABLEKS                       R3 R0 K10 ["Src"]
       27 GETTABLEKS                       R3 R3 K11 ["Flags"]
       29 GETTABLEKS                       R3 R3 K13 ["getFFlagAmrEnableVersioning"]
       31 CALL                             R2 1 1
       32 GETIMPORT                        R3 K9 [require]
       34 GETTABLEKS                       R4 R0 K14 ["Bin"]
       36 GETTABLEKS                       R4 R4 K15 ["Common"]
       38 GETTABLEKS                       R4 R4 K16 ["safeGetFastFlag"]
       40 CALL                             R3 1 1
       41 DUPCLOSURE                       R4 K17 [PROTO_0]
       42 CAPTURE                          VAL R3
       43 CAPTURE                          VAL R1
       44 CAPTURE                          VAL R2
       45 RETURN                           R4 1
