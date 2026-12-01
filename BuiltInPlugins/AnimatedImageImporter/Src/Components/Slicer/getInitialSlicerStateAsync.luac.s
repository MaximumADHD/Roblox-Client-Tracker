PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R3 R0 K0 ["content"]
        3 NAMECALL                         R1 R1 K1 ["CreateEditableImageAsync"]
        5 CALL                             R1 2 1
        6 DUPTABLE                         R2 K7 [{"source", "title", "imageSize", "grid", "fps"}]
        7 SETTABLEKS                       R0 R2 K2 ["source"]
        9 GETTABLEKS                       R3 R0 K3 ["title"]
       11 JUMPIF                           R3 ; [+4]
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R4 R0 K8 ["filename"]
       15 CALL                             R3 1 1
       16 SETTABLEKS                       R3 R2 K3 ["title"]
       18 GETTABLEKS                       R3 R1 K9 ["Size"]
       20 SETTABLEKS                       R3 R2 K4 ["imageSize"]
       22 GETUPVAL                         R3 2
       23 MOVE                             R4 R1
       24 CALL                             R3 1 1
       25 JUMPIF                           R3 ; [+5]
       26 GETIMPORT                        R3 K12 [Vector2.new]
       28 LOADN                            R4 4
       29 LOADN                            R5 4
       30 CALL                             R3 2 1
       31 SETTABLEKS                       R3 R2 K5 ["grid"]
       33 GETUPVAL                         R3 3
       34 GETTABLEKS                       R3 R3 K13 ["defaultFps"]
       36 SETTABLEKS                       R3 R2 K6 ["fps"]
       38 NAMECALL                         R3 R1 K14 ["Destroy"]
       40 CALL                             R3 1 0
       41 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AssetService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimatedImageImporter"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Src"]
       17 GETTABLEKS                       R3 R3 K11 ["Constants"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Src"]
       24 GETTABLEKS                       R4 R4 K12 ["Types"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Src"]
       31 GETTABLEKS                       R5 R5 K13 ["Libraries"]
       33 GETTABLEKS                       R5 R5 K14 ["getFileStem"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R1 K10 ["Src"]
       40 GETTABLEKS                       R6 R6 K15 ["Components"]
       42 GETTABLEKS                       R6 R6 K16 ["Slicer"]
       44 GETTABLEKS                       R6 R6 K17 ["guessGrid"]
       46 CALL                             R5 1 1
       47 DUPCLOSURE                       R6 K18 [PROTO_0]
       48 CAPTURE                          VAL R0
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R5
       51 CAPTURE                          VAL R2
       52 RETURN                           R6 1
