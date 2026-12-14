PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 SETTABLEKS                       R1 R0 K0 ["Parent"]
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["CurrentCamera"]
        3 JUMPIFNOT                        R2 ; [+10]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["computeDropCFrame"]
        7 MOVE                             R4 R2
        8 GETTABLEKS                       R5 R0 K2 ["size"]
       10 GETTABLEKS                       R6 R0 K3 ["placement"]
       12 CALL                             R3 3 1
       13 JUMP                             ; [+14]
       14 GETIMPORT                        R3 K6 [CFrame.new]
       16 LOADN                            R5 0
       17 GETTABLEKS                       R7 R0 K2 ["size"]
       19 GETTABLEKS                       R7 R7 K8 ["Y"]
       21 DIVK                             R6 R7 K7 [2]
       22 LOADN                            R7 0
       23 FASTCALL                         VECTOR ; [+2]
       24 GETIMPORT                        R4 K10 [Vector3.new]
       26 CALL                             R4 3 1
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R5 R0 K11 ["avoidParts"]
       30 JUMPIFNOT                        R5 ; [+17]
       31 GETUPVAL                         R4 1
       32 GETTABLEKS                       R4 R4 K12 ["computeClearCFrame"]
       34 MOVE                             R5 R3
       35 GETTABLEKS                       R6 R0 K2 ["size"]
       37 JUMPIFNOT                        R2 ; [+5]
       38 GETTABLEKS                       R7 R2 K4 ["CFrame"]
       40 GETTABLEKS                       R7 R7 K13 ["RightVector"]
       42 JUMP                             ; [+1]
       43 LOADK                            R7 K14 [{1, 0, 0}]
       44 GETTABLEKS                       R8 R0 K11 ["avoidParts"]
       46 CALL                             R4 4 1
       47 JUMP                             ; [+1]
       48 MOVE                             R4 R3
       49 GETIMPORT                        R5 K16 [Instance.new]
       51 LOADK                            R6 K17 ["Part"]
       52 CALL                             R5 1 1
       53 GETTABLEKS                       R6 R0 K18 ["name"]
       55 SETTABLEKS                       R6 R5 K19 ["Name"]
       57 LOADB                            R6 1
       58 SETTABLEKS                       R6 R5 K20 ["Anchored"]
       60 LOADB                            R6 0
       61 SETTABLEKS                       R6 R5 K21 ["CanCollide"]
       63 LOADB                            R6 0
       64 SETTABLEKS                       R6 R5 K22 ["CanTouch"]
       66 LOADB                            R6 0
       67 SETTABLEKS                       R6 R5 K23 ["CanQuery"]
       69 LOADN                            R6 1
       70 SETTABLEKS                       R6 R5 K24 ["Transparency"]
       72 GETTABLEKS                       R7 R0 K25 ["transient"]
       74 NOT                              R6 R7
       75 SETTABLEKS                       R6 R5 K26 ["Archivable"]
       77 GETTABLEKS                       R6 R0 K2 ["size"]
       79 SETTABLEKS                       R6 R5 K27 ["Size"]
       81 SETTABLEKS                       R4 R5 K4 ["CFrame"]
       83 GETTABLEKS                       R6 R0 K28 ["tag"]
       85 JUMPIFNOT                        R6 ; [+11]
       86 GETTABLEKS                       R6 R0 K28 ["tag"]
       88 LOADNIL                          R7
       89 LOADNIL                          R8
       90 FORGPREP                         R6
       91 MOVE                             R13 R10
       92 NAMECALL                         R11 R5 K29 ["AddTag"]
       94 CALL                             R11 2 0
       95 FORGLOOP                         R6 2 ; [-5]
       97 GETTABLEKS                       R6 R0 K30 ["attributes"]
       99 JUMPIFNOT                        R6 ; [+12]
      100 GETTABLEKS                       R6 R0 K30 ["attributes"]
      102 LOADNIL                          R7
      103 LOADNIL                          R8
      104 FORGPREP                         R6
      105 MOVE                             R13 R9
      106 MOVE                             R14 R10
      107 NAMECALL                         R11 R5 K31 ["SetAttribute"]
      109 CALL                             R11 3 0
      110 FORGLOOP                         R6 2 ; [-6]
      112 GETTABLEKS                       R6 R1 K32 ["recordInsert"]
      114 NEWCLOSURE                       R7 P0
      115 CAPTURE                          VAL R5
      116 CAPTURE                          UPVAL U0
      117 CALL                             R6 1 0
      118 JUMPIFNOT                        R2 ; [+14]
      119 GETUPVAL                         R6 2
      120 GETTABLEKS                       R6 R6 K33 ["_isZoomRequired"]
      122 MOVE                             R7 R2
      123 MOVE                             R8 R5
      124 CALL                             R6 2 1
      125 JUMPIFNOT                        R6 ; [+7]
      126 GETTABLEKS                       R8 R5 K4 ["CFrame"]
      128 GETTABLEKS                       R9 R5 K27 ["Size"]
      130 NAMECALL                         R6 R2 K34 ["ZoomToExtents"]
      132 CALL                             R6 3 0
      133 GETTABLEKS                       R6 R1 K35 ["setSelection"]
      135 NEWTABLE                         R7 0 1
      137 MOVE                             R8 R5
      138 SETLIST                          R7 R8 1 [1]
      140 CALL                             R6 1 0
      141 GETTABLEKS                       R6 R1 K36 ["activateScaleTool"]
      143 CALL                             R6 0 0
      144 RETURN                           R5 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["Parent"]
        4 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R2 R1 K0 ["recordRemoval"]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R4 R1 K0 ["Position"]
        2 NAMECALL                         R2 R0 K1 ["WorldToViewportPoint"]
        4 CALL                             R2 2 2
        5 NOT                              R4 R3
        6 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Workspace"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K7 [script]
       11 GETTABLEKS                       R2 R2 K8 ["Parent"]
       13 GETTABLEKS                       R2 R2 K9 ["PlacementOps"]
       15 CALL                             R1 1 1
       16 NEWTABLE                         R2 4 0
       18 DUPCLOSURE                       R3 K10 [PROTO_1]
       19 CAPTURE                          VAL R0
       20 CAPTURE                          VAL R1
       21 CAPTURE                          VAL R2
       22 SETTABLEKS                       R3 R2 K11 ["spawn"]
       24 DUPCLOSURE                       R3 K12 [PROTO_3]
       25 SETTABLEKS                       R3 R2 K13 ["remove"]
       27 DUPCLOSURE                       R3 K14 [PROTO_4]
       28 SETTABLEKS                       R3 R2 K15 ["_isZoomRequired"]
       30 RETURN                           R2 1
