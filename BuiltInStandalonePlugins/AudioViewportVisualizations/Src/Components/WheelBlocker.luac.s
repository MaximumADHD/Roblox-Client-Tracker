PROTO_0:
        0 JUMPIFNOT                        R0 ; [+39]
        1 JUMPIFNOT                        R1 ; [+38]
        2 GETTABLEKS                       R2 R1 K0 ["X"]
        4 LOADN                            R3 0
        5 JUMPIFNOTLT                      R3 R2 ; [+34]
        7 GETTABLEKS                       R2 R1 K1 ["Y"]
        9 LOADN                            R3 0
       10 JUMPIFNOTLT                      R3 R2 ; [+29]
       12 GETUPVAL                         R2 0
       13 GETIMPORT                        R3 K4 [UDim2.fromOffset]
       15 GETTABLEKS                       R4 R0 K0 ["X"]
       17 GETTABLEKS                       R5 R0 K1 ["Y"]
       19 CALL                             R3 2 1
       20 SETTABLEKS                       R3 R2 K5 ["Position"]
       22 GETUPVAL                         R2 0
       23 GETIMPORT                        R3 K4 [UDim2.fromOffset]
       25 GETTABLEKS                       R4 R1 K0 ["X"]
       27 GETTABLEKS                       R5 R1 K1 ["Y"]
       29 CALL                             R3 2 1
       30 SETTABLEKS                       R3 R2 K6 ["Size"]
       32 SETUPVAL                         R0 1
       33 ADD                              R2 R0 R1
       34 SETUPVAL                         R2 2
       35 GETUPVAL                         R2 3
       36 LOADB                            R3 1
       37 SETTABLEKS                       R3 R2 K7 ["Enabled"]
       39 RETURN                           R0 0
       40 LOADNIL                          R2
       41 SETUPVAL                         R2 1
       42 LOADNIL                          R2
       43 SETUPVAL                         R2 2
       44 GETUPVAL                         R2 3
       45 LOADB                            R3 0
       46 SETTABLEKS                       R3 R2 K7 ["Enabled"]
       48 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Enabled"]
        3 JUMPIFNOT                        R1 ; [+4]
        4 GETUPVAL                         R1 1
        5 JUMPIFNOT                        R1 ; [+2]
        6 GETUPVAL                         R1 2
        7 JUMPIF                           R1 ; [+2]
        8 LOADB                            R1 0
        9 RETURN                           R1 1
       10 LOADB                            R1 0
       11 GETTABLEKS                       R2 R0 K1 ["X"]
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K1 ["X"]
       16 JUMPIFNOTLE                      R3 R2 ; [+26]
       18 LOADB                            R1 0
       19 GETTABLEKS                       R2 R0 K1 ["X"]
       21 GETUPVAL                         R3 2
       22 GETTABLEKS                       R3 R3 K1 ["X"]
       24 JUMPIFNOTLE                      R2 R3 ; [+18]
       26 LOADB                            R1 0
       27 GETTABLEKS                       R2 R0 K2 ["Y"]
       29 GETUPVAL                         R3 1
       30 GETTABLEKS                       R3 R3 K2 ["Y"]
       32 JUMPIFNOTLE                      R3 R2 ; [+10]
       34 GETTABLEKS                       R2 R0 K2 ["Y"]
       36 GETUPVAL                         R3 2
       37 GETTABLEKS                       R3 R3 K2 ["Y"]
       39 JUMPIFLE                         R2 R3 ; [+2]
       41 LOADB                            R1 0 +1
       42 LOADB                            R1 1
       43 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["ScreenGui"]
        3 CALL                             R1 1 1
        4 LOADK                            R2 K4 ["WheelBlocker"]
        5 SETTABLEKS                       R2 R1 K5 ["Name"]
        7 LOADB                            R2 0
        8 SETTABLEKS                       R2 R1 K6 ["Archivable"]
       10 LOADB                            R2 0
       11 SETTABLEKS                       R2 R1 K7 ["AutoLocalize"]
       13 LOADB                            R2 1
       14 SETTABLEKS                       R2 R1 K8 ["IgnoreGuiInset"]
       16 LOADB                            R2 0
       17 SETTABLEKS                       R2 R1 K9 ["ResetOnSpawn"]
       19 LOADN                            R2 10000
       20 SETTABLEKS                       R2 R1 K10 ["DisplayOrder"]
       22 GETIMPORT                        R2 K14 [Enum.ZIndexBehavior.Sibling]
       24 SETTABLEKS                       R2 R1 K12 ["ZIndexBehavior"]
       26 LOADB                            R2 0
       27 SETTABLEKS                       R2 R1 K15 ["Enabled"]
       29 GETIMPORT                        R2 K2 [Instance.new]
       31 LOADK                            R3 K16 ["ScrollingFrame"]
       32 CALL                             R2 1 1
       33 LOADK                            R3 K17 ["Blocker"]
       34 SETTABLEKS                       R3 R2 K5 ["Name"]
       36 LOADB                            R3 0
       37 SETTABLEKS                       R3 R2 K18 ["Active"]
       39 LOADB                            R3 0
       40 SETTABLEKS                       R3 R2 K19 ["Selectable"]
       42 LOADN                            R3 1
       43 SETTABLEKS                       R3 R2 K20 ["BackgroundTransparency"]
       45 LOADN                            R3 0
       46 SETTABLEKS                       R3 R2 K21 ["BorderSizePixel"]
       48 LOADN                            R3 0
       49 SETTABLEKS                       R3 R2 K22 ["ScrollBarThickness"]
       51 GETIMPORT                        R3 K24 [UDim2.new]
       53 CALL                             R3 0 1
       54 SETTABLEKS                       R3 R2 K25 ["CanvasSize"]
       56 GETIMPORT                        R3 K28 [Enum.ScrollingDirection.Y]
       58 SETTABLEKS                       R3 R2 K26 ["ScrollingDirection"]
       60 SETTABLEKS                       R1 R2 K29 ["Parent"]
       62 SETTABLEKS                       R0 R1 K29 ["Parent"]
       64 LOADNIL                          R3
       65 LOADNIL                          R4
       66 NEWCLOSURE                       R5 P0
       67 CAPTURE                          VAL R2
       68 CAPTURE                          REF R3
       69 CAPTURE                          REF R4
       70 CAPTURE                          VAL R1
       71 NEWCLOSURE                       R6 P1
       72 CAPTURE                          VAL R1
       73 CAPTURE                          REF R3
       74 CAPTURE                          REF R4
       75 NEWCLOSURE                       R7 P2
       76 CAPTURE                          VAL R1
       77 DUPTABLE                         R8 K34 [{"instance", "setRect", "isBlockingAtPoint", "destroy"}]
       78 SETTABLEKS                       R1 R8 K30 ["instance"]
       80 SETTABLEKS                       R5 R8 K31 ["setRect"]
       82 SETTABLEKS                       R6 R8 K32 ["isBlockingAtPoint"]
       84 SETTABLEKS                       R7 R8 K33 ["destroy"]
       86 CLOSEUPVALS                      R3
       87 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_3]
        2 DUPTABLE                         R1 K2 [{"create"}]
        3 SETTABLEKS                       R0 R1 K1 ["create"]
        5 RETURN                           R1 1
