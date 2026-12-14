PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["usePreviewPlacement"]
        3 GETTABLEKS                       R2 R0 K1 ["pointerRef"]
        5 GETTABLEKS                       R3 R0 K2 ["editorUiRefs"]
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["createElement"]
       11 GETUPVAL                         R3 2
       12 DUPTABLE                         R4 K5 [{"placement"}]
       13 SETTABLEKS                       R1 R4 K4 ["placement"]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Tools"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Tools"]
       25 GETTABLEKS                       R4 R4 K10 ["Comment"]
       27 GETTABLEKS                       R4 R4 K11 ["UI"]
       29 GETTABLEKS                       R4 R4 K12 ["CommentSurfaceRing"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Tools"]
       36 GETTABLEKS                       R5 R5 K10 ["Comment"]
       38 GETTABLEKS                       R5 R5 K13 ["CommentPlacement"]
       40 CALL                             R4 1 1
       41 DUPCLOSURE                       R5 K14 [PROTO_0]
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R1
       44 CAPTURE                          VAL R3
       45 RETURN                           R5 1
