PROTO_0:
        0 GETIMPORT                        R1 K2 [RaycastParams.new]
        2 CALL                             R1 0 1
        3 LOADK                            R2 K3 ["StudioSelectable"]
        4 SETTABLEKS                       R2 R1 K4 ["CollisionGroup"]
        6 LOADB                            R2 1
        7 SETTABLEKS                       R2 R1 K5 ["BruteForceAllSlow"]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R4 R0 K6 ["Origin"]
       12 GETTABLEKS                       R6 R0 K8 ["Direction"]
       14 MULK                             R5 R6 K7 [10000]
       15 MOVE                             R6 R1
       16 NAMECALL                         R2 R2 K9 ["Raycast"]
       18 CALL                             R2 4 1
       19 JUMPIFNOT                        R2 ; [+31]
       20 GETTABLEKS                       R3 R2 K10 ["Instance"]
       22 LOADK                            R5 K11 ["Terrain"]
       23 NAMECALL                         R3 R3 K12 ["IsA"]
       25 CALL                             R3 2 1
       26 JUMPIF                           R3 ; [+24]
       27 GETTABLEKS                       R3 R2 K10 ["Instance"]
       29 GETTABLEKS                       R3 R3 K13 ["Transparency"]
       31 LOADN                            R4 1
       32 JUMPIFNOTLE                      R4 R3 ; [+18]
       34 GETTABLEKS                       R5 R2 K10 ["Instance"]
       36 NAMECALL                         R3 R1 K14 ["AddToFilter"]
       38 CALL                             R3 2 0
       39 GETUPVAL                         R3 0
       40 GETTABLEKS                       R5 R0 K6 ["Origin"]
       42 GETTABLEKS                       R7 R0 K8 ["Direction"]
       44 MULK                             R6 R7 K7 [10000]
       45 MOVE                             R7 R1
       46 NAMECALL                         R3 R3 K9 ["Raycast"]
       48 CALL                             R3 4 1
       49 MOVE                             R2 R3
       50 JUMPBACK                         ; [-32]
       51 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["ViewportSize"]
        2 GETTABLEKS                       R3 R1 K1 ["X"]
        4 LOADN                            R4 0
        5 JUMPIFLT                         R3 R4 ; [+18]
        7 GETTABLEKS                       R3 R1 K2 ["Y"]
        9 LOADN                            R4 0
       10 JUMPIFLT                         R3 R4 ; [+13]
       12 GETTABLEKS                       R3 R1 K1 ["X"]
       14 GETTABLEKS                       R4 R2 K1 ["X"]
       16 JUMPIFLE                         R4 R3 ; [+7]
       18 GETTABLEKS                       R3 R1 K2 ["Y"]
       20 GETTABLEKS                       R4 R2 K2 ["Y"]
       22 JUMPIFNOTLE                      R4 R3 ; [+3]
       24 LOADNIL                          R3
       25 RETURN                           R3 1
       26 GETTABLEKS                       R5 R1 K1 ["X"]
       28 GETTABLEKS                       R6 R1 K2 ["Y"]
       30 NAMECALL                         R3 R0 K3 ["ViewportPointToRay"]
       32 CALL                             R3 3 -1
       33 RETURN                           R3 -1

PROTO_2:
        0 JUMPIFNOT                        R0 ; [+7]
        1 LOADK                            R1 K0 ["Comment on %*"]
        2 GETTABLEKS                       R3 R0 K1 ["name"]
        4 NAMECALL                         R1 R1 K2 ["format"]
        6 CALL                             R1 2 1
        7 RETURN                           R1 1
        8 LOADK                            R1 K3 ["Comment in empty space"]
        9 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CurrentCamera"]
        3 JUMPIF                           R1 ; [+2]
        4 LOADNIL                          R2
        5 RETURN                           R2 1
        6 GETTABLEKS                       R3 R1 K1 ["ViewportSize"]
        8 GETTABLEKS                       R4 R0 K2 ["X"]
       10 LOADN                            R5 0
       11 JUMPIFLT                         R4 R5 ; [+18]
       13 GETTABLEKS                       R4 R0 K3 ["Y"]
       15 LOADN                            R5 0
       16 JUMPIFLT                         R4 R5 ; [+13]
       18 GETTABLEKS                       R4 R0 K2 ["X"]
       20 GETTABLEKS                       R5 R3 K2 ["X"]
       22 JUMPIFLE                         R5 R4 ; [+7]
       24 GETTABLEKS                       R4 R0 K3 ["Y"]
       26 GETTABLEKS                       R5 R3 K3 ["Y"]
       28 JUMPIFNOTLE                      R5 R4 ; [+3]
       30 LOADNIL                          R2
       31 JUMP                             ; [+8]
       32 GETTABLEKS                       R6 R0 K2 ["X"]
       34 GETTABLEKS                       R7 R0 K3 ["Y"]
       36 NAMECALL                         R4 R1 K4 ["ViewportPointToRay"]
       38 CALL                             R4 3 1
       39 MOVE                             R2 R4
       40 JUMPIF                           R2 ; [+2]
       41 LOADNIL                          R3
       42 RETURN                           R3 1
       43 GETTABLEKS                       R3 R1 K1 ["ViewportSize"]
       45 GETUPVAL                         R4 1
       46 MOVE                             R5 R2
       47 CALL                             R4 1 1
       48 LOADNIL                          R5
       49 DUPTABLE                         R6 K9 [{["kind"] = "screen", ["position"], ["viewportSize"]}]
       50 SETTABLEKS                       R0 R6 K7 ["position"]
       52 SETTABLEKS                       R3 R6 K8 ["viewportSize"]
       54 JUMPIFNOT                        R4 ; [+65]
       55 GETTABLEKS                       R7 R4 K10 ["Instance"]
       57 LOADK                            R11 K11 ["Terrain"]
       58 NAMECALL                         R9 R7 K12 ["IsA"]
       60 CALL                             R9 2 1
       61 JUMPIFNOT                        R9 ; [+2]
       62 LOADNIL                          R8
       63 JUMP                             ; [+7]
       64 GETTABLEKS                       R8 R7 K13 ["CFrame"]
       66 GETTABLEKS                       R10 R4 K14 ["Position"]
       68 NAMECALL                         R8 R8 K15 ["PointToObjectSpace"]
       70 CALL                             R8 2 1
       71 DUPTABLE                         R9 K23 [{"target", "name", "className", "path", "position", "normal", "localPosition", "localNormal"}]
       72 SETTABLEKS                       R7 R9 K16 ["target"]
       74 GETTABLEKS                       R10 R7 K24 ["Name"]
       76 SETTABLEKS                       R10 R9 K17 ["name"]
       78 GETTABLEKS                       R10 R7 K25 ["ClassName"]
       80 SETTABLEKS                       R10 R9 K18 ["className"]
       82 NAMECALL                         R10 R7 K26 ["GetFullName"]
       84 CALL                             R10 1 1
       85 SETTABLEKS                       R10 R9 K19 ["path"]
       87 GETTABLEKS                       R10 R4 K14 ["Position"]
       89 SETTABLEKS                       R10 R9 K7 ["position"]
       91 GETTABLEKS                       R10 R4 K27 ["Normal"]
       93 SETTABLEKS                       R10 R9 K20 ["normal"]
       95 SETTABLEKS                       R8 R9 K21 ["localPosition"]
       97 JUMPIFNOT                        R8 ; [+8]
       98 GETTABLEKS                       R10 R7 K13 ["CFrame"]
      100 GETTABLEKS                       R12 R4 K27 ["Normal"]
      102 NAMECALL                         R10 R10 K28 ["VectorToObjectSpace"]
      104 CALL                             R10 2 1
      105 JUMP                             ; [+1]
      106 LOADNIL                          R10
      107 SETTABLEKS                       R10 R9 K22 ["localNormal"]
      109 MOVE                             R5 R9
      110 DUPTABLE                         R9 K31 [{["kind"] = "world", ["position"], ["part"], ["localPosition"]}]
      111 GETTABLEKS                       R10 R4 K14 ["Position"]
      113 SETTABLEKS                       R10 R9 K7 ["position"]
      115 SETTABLEKS                       R7 R9 K30 ["part"]
      117 SETTABLEKS                       R8 R9 K21 ["localPosition"]
      119 MOVE                             R6 R9
      120 DUPTABLE                         R7 K38 [{["context"], ["anchor"], ["requiresScreenshot"] = True, ["label"], ["anchorsNote"] = True}]
      121 DUPTABLE                         R8 K42 [{["kind"] = "comment", ["point"], ["hit"]}]
      122 DIV                              R9 R0 R3
      123 SETTABLEKS                       R9 R8 K40 ["point"]
      125 SETTABLEKS                       R5 R8 K41 ["hit"]
      127 SETTABLEKS                       R8 R7 K32 ["context"]
      129 SETTABLEKS                       R6 R7 K33 ["anchor"]
      131 JUMPIFNOT                        R5 ; [+8]
      132 LOADK                            R10 K43 ["Comment on %*"]
      133 GETTABLEKS                       R12 R5 K17 ["name"]
      135 NAMECALL                         R10 R10 K44 ["format"]
      137 CALL                             R10 2 1
      138 MOVE                             R8 R10
      139 JUMP                             ; [+1]
      140 LOADK                            R8 K45 ["Comment in empty space"]
      141 SETTABLEKS                       R8 R7 K36 ["label"]
      143 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Workspace"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Tools"]
       17 GETTABLEKS                       R3 R3 K11 ["Types"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Tools"]
       24 GETTABLEKS                       R4 R4 K12 ["Comment"]
       26 GETTABLEKS                       R4 R4 K11 ["Types"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K13 ["Viewport"]
       33 GETTABLEKS                       R5 R5 K11 ["Types"]
       35 CALL                             R4 1 1
       36 DUPCLOSURE                       R5 K14 [PROTO_0]
       37 CAPTURE                          VAL R0
       38 DUPCLOSURE                       R6 K15 [PROTO_1]
       39 DUPCLOSURE                       R7 K16 [PROTO_2]
       40 DUPCLOSURE                       R8 K17 [PROTO_3]
       41 CAPTURE                          VAL R0
       42 CAPTURE                          VAL R5
       43 DUPTABLE                         R9 K21 [{"capture", "rayAtPoint", "raycastVisibleSurface"}]
       44 SETTABLEKS                       R8 R9 K18 ["capture"]
       46 SETTABLEKS                       R6 R9 K19 ["rayAtPoint"]
       48 SETTABLEKS                       R5 R9 K20 ["raycastVisibleSurface"]
       50 RETURN                           R9 1
