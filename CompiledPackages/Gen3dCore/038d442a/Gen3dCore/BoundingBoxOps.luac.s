PROTO_0:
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
       28 GETIMPORT                        R4 K12 [Instance.new]
       30 LOADK                            R5 K13 ["Part"]
       31 CALL                             R4 1 1
       32 GETTABLEKS                       R5 R0 K14 ["name"]
       34 SETTABLEKS                       R5 R4 K15 ["Name"]
       36 LOADB                            R5 1
       37 SETTABLEKS                       R5 R4 K16 ["Anchored"]
       39 LOADB                            R5 0
       40 SETTABLEKS                       R5 R4 K17 ["CanCollide"]
       42 LOADB                            R5 0
       43 SETTABLEKS                       R5 R4 K18 ["CanTouch"]
       45 LOADB                            R5 0
       46 SETTABLEKS                       R5 R4 K19 ["CanQuery"]
       48 LOADN                            R5 1
       49 SETTABLEKS                       R5 R4 K20 ["Transparency"]
       51 GETTABLEKS                       R6 R0 K21 ["transient"]
       53 NOT                              R5 R6
       54 SETTABLEKS                       R5 R4 K22 ["Archivable"]
       56 GETTABLEKS                       R5 R0 K2 ["size"]
       58 SETTABLEKS                       R5 R4 K23 ["Size"]
       60 SETTABLEKS                       R3 R4 K4 ["CFrame"]
       62 GETTABLEKS                       R5 R0 K24 ["tag"]
       64 JUMPIFNOT                        R5 ; [+11]
       65 GETTABLEKS                       R5 R0 K24 ["tag"]
       67 LOADNIL                          R6
       68 LOADNIL                          R7
       69 FORGPREP                         R5
       70 MOVE                             R12 R9
       71 NAMECALL                         R10 R4 K25 ["AddTag"]
       73 CALL                             R10 2 0
       74 FORGLOOP                         R5 2 ; [-5]
       76 GETTABLEKS                       R5 R0 K26 ["attributes"]
       78 JUMPIFNOT                        R5 ; [+12]
       79 GETTABLEKS                       R5 R0 K26 ["attributes"]
       81 LOADNIL                          R6
       82 LOADNIL                          R7
       83 FORGPREP                         R5
       84 MOVE                             R12 R8
       85 MOVE                             R13 R9
       86 NAMECALL                         R10 R4 K27 ["SetAttribute"]
       88 CALL                             R10 3 0
       89 FORGLOOP                         R5 2 ; [-6]
       91 GETUPVAL                         R5 0
       92 SETTABLEKS                       R5 R4 K28 ["Parent"]
       94 JUMPIFNOT                        R2 ; [+7]
       95 GETTABLEKS                       R7 R4 K4 ["CFrame"]
       97 GETTABLEKS                       R8 R4 K23 ["Size"]
       99 NAMECALL                         R5 R2 K29 ["ZoomToExtents"]
      101 CALL                             R5 3 0
      102 GETTABLEKS                       R5 R1 K30 ["setSelection"]
      104 NEWTABLE                         R6 0 1
      106 MOVE                             R7 R4
      107 SETLIST                          R6 R7 1 [1]
      109 CALL                             R5 1 0
      110 GETTABLEKS                       R5 R1 K31 ["activateScaleTool"]
      112 CALL                             R5 0 0
      113 RETURN                           R4 1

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
       16 NEWTABLE                         R2 1 0
       18 DUPCLOSURE                       R3 K10 [PROTO_0]
       19 CAPTURE                          VAL R0
       20 CAPTURE                          VAL R1
       21 SETTABLEKS                       R3 R2 K11 ["spawn"]
       23 RETURN                           R2 1
