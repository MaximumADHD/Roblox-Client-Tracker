PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [plugin]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R0 K3 [script]
        7 LOADK                            R2 K4 ["PlaceVersionHistory"]
        8 NAMECALL                         R0 R0 K5 ["FindFirstAncestor"]
       10 CALL                             R0 2 1
       11 GETIMPORT                        R1 K7 [require]
       13 GETTABLEKS                       R2 R0 K8 ["Packages"]
       15 GETTABLEKS                       R2 R2 K9 ["TestLoader"]
       17 CALL                             R1 1 1
       18 GETTABLEKS                       R2 R1 K10 ["launch"]
       20 LOADK                            R3 K4 ["PlaceVersionHistory"]
       21 GETTABLEKS                       R4 R0 K11 ["Src"]
       23 CALL                             R2 2 0
       24 GETTABLEKS                       R2 R1 K12 ["isCli"]
       26 CALL                             R2 0 1
       27 JUMPIFNOT                        R2 ; [+1]
       28 RETURN                           R0 0
       29 GETIMPORT                        R2 K7 [require]
       31 GETTABLEKS                       R3 R0 K11 ["Src"]
       33 GETTABLEKS                       R3 R3 K13 ["Flags"]
       35 GETTABLEKS                       R3 R3 K14 ["getEngineFeatureStudioPlaceVersionHistoryAfterFirstPublish"]
       37 CALL                             R2 1 1
       38 GETIMPORT                        R3 K7 [require]
       40 GETTABLEKS                       R4 R0 K11 ["Src"]
       42 GETTABLEKS                       R4 R4 K15 ["Util"]
       44 GETTABLEKS                       R4 R4 K16 ["recordSessionIds"]
       46 CALL                             R3 1 1
       47 MOVE                             R4 R3
       48 GETIMPORT                        R5 K1 [plugin]
       50 GETIMPORT                        R6 K18 [game]
       52 MOVE                             R8 R2
       53 CALL                             R8 0 1
       54 JUMPIFEQKB                       R8 TRUE ; [+2]
       56 LOADB                            R7 0 +1
       57 LOADB                            R7 1
       58 CALL                             R4 3 1
       59 GETIMPORT                        R5 K1 [plugin]
       61 GETTABLEKS                       R5 R5 K19 ["Unloading"]
       63 DUPCLOSURE                       R7 K20 [PROTO_0]
       64 CAPTURE                          VAL R4
       65 NAMECALL                         R5 R5 K21 ["Connect"]
       67 CALL                             R5 2 0
       68 GETIMPORT                        R5 K7 [require]
       70 GETTABLEKS                       R6 R0 K22 ["Bin"]
       72 GETTABLEKS                       R6 R6 K23 ["Common"]
       74 GETTABLEKS                       R6 R6 K24 ["pluginType"]
       76 CALL                             R5 1 1
       77 GETTABLEKS                       R6 R5 K25 ["get"]
       79 CALL                             R6 0 1
       80 GETTABLEKS                       R7 R5 K26 ["Asset"]
       82 JUMPIFEQ                         R6 R7 ; [+2]
       84 RETURN                           R0 0
       85 GETIMPORT                        R6 K7 [require]
       87 GETTABLEKS                       R7 R0 K22 ["Bin"]
       89 GETTABLEKS                       R7 R7 K23 ["Common"]
       91 GETTABLEKS                       R7 R7 K27 ["setup"]
       93 CALL                             R6 1 1
       94 MOVE                             R7 R6
       95 GETIMPORT                        R8 K1 [plugin]
       97 CALL                             R7 1 0
       98 RETURN                           R0 0
