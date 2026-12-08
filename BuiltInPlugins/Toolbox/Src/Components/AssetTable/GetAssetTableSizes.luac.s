PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ASSET_ROW_COLUMNS"]
        3 NEWTABLE                         R2 8 0
        5 GETTABLEKS                       R3 R1 K1 ["ICON"]
        7 GETIMPORT                        R4 K4 [UDim2.new]
        9 LOADN                            R5 0
       10 GETUPVAL                         R6 1
       11 LOADN                            R7 1
       12 LOADN                            R8 0
       13 CALL                             R4 4 1
       14 SETTABLE                         R4 R2 R3
       15 GETTABLEKS                       R3 R1 K5 ["NAME"]
       17 GETIMPORT                        R4 K4 [UDim2.new]
       19 LOADK                            R5 K6 [0.4]
       20 GETUPVAL                         R7 1
       21 MINUS                            R6 R7
       22 LOADN                            R7 1
       23 LOADN                            R8 0
       24 CALL                             R4 4 1
       25 SETTABLE                         R4 R2 R3
       26 GETTABLEKS                       R3 R1 K7 ["CREATOR"]
       28 GETIMPORT                        R4 K9 [UDim2.fromScale]
       30 LOADK                            R5 K10 [0.2]
       31 LOADN                            R6 1
       32 CALL                             R4 2 1
       33 SETTABLE                         R4 R2 R3
       34 GETTABLEKS                       R3 R1 K11 ["DATE_UPDATED"]
       36 GETIMPORT                        R4 K9 [UDim2.fromScale]
       38 LOADK                            R5 K10 [0.2]
       39 LOADN                            R6 1
       40 CALL                             R4 2 1
       41 SETTABLE                         R4 R2 R3
       42 GETTABLEKS                       R3 R1 K12 ["DATE_CREATED"]
       44 GETIMPORT                        R4 K9 [UDim2.fromScale]
       46 LOADK                            R5 K10 [0.2]
       47 LOADN                            R6 1
       48 CALL                             R4 2 1
       49 SETTABLE                         R4 R2 R3
       50 LOADN                            R3 360
       51 JUMPIFNOTLT                      R0 R3 ; [+32]
       53 GETTABLEKS                       R3 R1 K5 ["NAME"]
       55 GETIMPORT                        R4 K4 [UDim2.new]
       57 LOADK                            R5 K6 [0.4]
       58 GETUPVAL                         R7 1
       59 MINUS                            R6 R7
       60 LOADN                            R7 1
       61 LOADN                            R8 0
       62 CALL                             R4 4 1
       63 SETTABLE                         R4 R2 R3
       64 GETTABLEKS                       R3 R1 K7 ["CREATOR"]
       66 GETIMPORT                        R4 K9 [UDim2.fromScale]
       68 LOADK                            R5 K13 [0.3]
       69 LOADN                            R6 1
       70 CALL                             R4 2 1
       71 SETTABLE                         R4 R2 R3
       72 GETTABLEKS                       R3 R1 K11 ["DATE_UPDATED"]
       74 GETIMPORT                        R4 K9 [UDim2.fromScale]
       76 LOADK                            R5 K13 [0.3]
       77 LOADN                            R6 1
       78 CALL                             R4 2 1
       79 SETTABLE                         R4 R2 R3
       80 GETTABLEKS                       R3 R1 K12 ["DATE_CREATED"]
       82 LOADNIL                          R4
       83 SETTABLE                         R4 R2 R3
       84 MOVE                             R3 R2
       85 LOADN                            R4 360
       86 RETURN                           R3 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Src"]
        9 GETTABLEKS                       R1 R1 K5 ["Util"]
       11 GETIMPORT                        R2 K7 [require]
       13 GETTABLEKS                       R3 R1 K8 ["Constants"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K7 [require]
       18 GETTABLEKS                       R4 R0 K4 ["Src"]
       20 GETTABLEKS                       R4 R4 K5 ["Util"]
       22 GETTABLEKS                       R4 R4 K9 ["SharedFlags"]
       24 GETTABLEKS                       R4 R4 K10 ["getFFlagToolboxEnableAssetRows"]
       26 CALL                             R3 1 1
       27 MOVE                             R5 R3
       28 CALL                             R5 0 1
       29 JUMPIFNOT                        R5 ; [+5]
       30 GETTABLEKS                       R4 R2 K11 ["ITEM_ROW"]
       32 GETTABLEKS                       R4 R4 K12 ["LEFT_RIGHT_PADDING"]
       34 JUMP                             ; [+1]
       35 LOADN                            R4 0
       36 MOVE                             R6 R3
       37 CALL                             R6 0 1
       38 JUMPIFNOT                        R6 ; [+11]
       39 GETTABLEKS                       R6 R2 K13 ["ASSET_ROW"]
       41 GETTABLEKS                       R6 R6 K14 ["ICON_SIZE"]
       43 GETTABLEKS                       R8 R2 K13 ["ASSET_ROW"]
       45 GETTABLEKS                       R8 R8 K15 ["LEFT_MOST_PADDING"]
       47 ADD                              R7 R4 R8
       48 ADD                              R5 R6 R7
       49 JUMP                             ; [+1]
       50 LOADN                            R5 0
       51 DUPCLOSURE                       R6 K16 [PROTO_0]
       52 CAPTURE                          VAL R2
       53 CAPTURE                          VAL R5
       54 RETURN                           R6 1
