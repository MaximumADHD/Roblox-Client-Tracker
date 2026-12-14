PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["previewOverride"]
        2 GETTABLEKS                       R3 R0 K1 ["variant"]
        4 JUMPIFNOT                        R3 ; [+5]
        5 GETTABLEKS                       R2 R0 K1 ["variant"]
        7 GETTABLEKS                       R2 R2 K2 ["Name"]
        9 JUMP                             ; [+1]
       10 LOADNIL                          R2
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K3 ["createElement"]
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K4 ["Components"]
       17 GETTABLEKS                       R4 R4 K5 ["MaterialPreview"]
       19 DUPTABLE                         R5 K15 [{"material", "variant", "color", "transparency", "geometryType", "backgroundColor", "backgroundTransparency", "cornerRadius", "initialDistance", "Size"}]
       20 JUMPIFNOT                        R1 ; [+3]
       21 GETTABLEKS                       R6 R1 K6 ["material"]
       23 JUMP                             ; [+2]
       24 GETTABLEKS                       R6 R0 K6 ["material"]
       26 SETTABLEKS                       R6 R5 K6 ["material"]
       28 JUMPIFNOT                        R1 ; [+2]
       29 LOADNIL                          R6
       30 JUMP                             ; [+1]
       31 MOVE                             R6 R2
       32 SETTABLEKS                       R6 R5 K1 ["variant"]
       34 JUMPIFNOT                        R1 ; [+3]
       35 GETTABLEKS                       R6 R1 K7 ["color"]
       37 JUMP                             ; [+2]
       38 GETTABLEKS                       R6 R0 K7 ["color"]
       40 SETTABLEKS                       R6 R5 K7 ["color"]
       42 JUMPIFNOT                        R1 ; [+3]
       43 GETTABLEKS                       R6 R1 K8 ["transparency"]
       45 JUMP                             ; [+1]
       46 LOADNIL                          R6
       47 SETTABLEKS                       R6 R5 K8 ["transparency"]
       49 GETUPVAL                         R6 2
       50 GETTABLEKS                       R6 R6 K16 ["CubeCornerOn"]
       52 SETTABLEKS                       R6 R5 K9 ["geometryType"]
       54 GETTABLEKS                       R6 R0 K10 ["backgroundColor"]
       56 SETTABLEKS                       R6 R5 K10 ["backgroundColor"]
       58 GETTABLEKS                       R6 R0 K11 ["backgroundTransparency"]
       60 SETTABLEKS                       R6 R5 K11 ["backgroundTransparency"]
       62 GETTABLEKS                       R6 R0 K12 ["cornerRadius"]
       64 SETTABLEKS                       R6 R5 K12 ["cornerRadius"]
       66 GETTABLEKS                       R6 R0 K13 ["initialDistance"]
       68 SETTABLEKS                       R6 R5 K13 ["initialDistance"]
       70 GETTABLEKS                       R6 R0 K14 ["Size"]
       72 SETTABLEKS                       R6 R5 K14 ["Size"]
       74 CALL                             R3 2 -1
       75 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["MaterialFramework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Util"]
       25 GETTABLEKS                       R4 R4 K10 ["airWaterOverride"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K11 ["Enums"]
       30 GETTABLEKS                       R4 R4 K12 ["MaterialPreviewGeometryType"]
       32 DUPCLOSURE                       R5 K13 [PROTO_0]
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R4
       36 RETURN                           R5 1
