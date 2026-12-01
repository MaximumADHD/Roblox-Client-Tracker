PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 2
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K0 ["sourceIndexToClipNumbers"]
        6 GETTABLE                         R2 R3 R0
        7 ADDK                             R5 R0 K1 [1]
        8 MOVE                             R3 R1
        9 LOADN                            R4 1
       10 FORNPREP                         R3
       11 GETUPVAL                         R7 2
       12 GETTABLEKS                       R7 R7 K0 ["sourceIndexToClipNumbers"]
       14 GETTABLE                         R6 R7 R5
       15 JUMPIFEQ                         R6 R2 ; [+3]
       17 DUPTABLE                         R6 K4 [{["type"] = "multiple"}]
       18 RETURN                           R6 1
       19 FORNLOOP                         R3
       20 JUMPIFNOTEQKNIL                  R2 ; [+3]
       22 DUPTABLE                         R3 K6 [{["type"] = "none"}]
       23 RETURN                           R3 1
       24 DUPTABLE                         R3 K9 [{["type"] = "single", ["number"]}]
       25 SETTABLEKS                       R2 R3 K8 ["number"]
       27 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useMemo"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R1
        6 CAPTURE                          VAL R0
        7 NEWTABLE                         R4 0 3
        9 GETTABLEKS                       R5 R0 K1 ["clips"]
       11 MOVE                             R6 R1
       12 GETTABLEKS                       R7 R0 K2 ["sourceIndexToClipNumbers"]
       14 SETLIST                          R4 R5 3 [1]
       16 CALL                             R2 2 -1
       17 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Libraries"]
       27 GETTABLEKS                       R4 R4 K11 ["minMax"]
       29 CALL                             R3 1 1
       30 DUPCLOSURE                       R4 K12 [PROTO_1]
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R3
       33 RETURN                           R4 1
