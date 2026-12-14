MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [plugin]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R0 K3 [script]
        7 LOADK                            R2 K4 ["CancellableDialog"]
        8 NAMECALL                         R0 R0 K5 ["FindFirstAncestor"]
       10 CALL                             R0 2 1
       11 GETIMPORT                        R1 K1 [plugin]
       13 LOADK                            R3 K6 ["__RBX_PreInit"]
       14 NAMECALL                         R1 R1 K7 ["FindFirstChild"]
       16 CALL                             R1 2 1
       17 JUMPIFEQKNIL                     R1 ; [+4]
       19 LOADNIL                          R2
       20 SETTABLEKS                       R2 R1 K8 ["Parent"]
       22 GETIMPORT                        R2 K10 [require]
       24 GETTABLEKS                       R3 R0 K11 ["Packages"]
       26 GETTABLEKS                       R3 R3 K12 ["TestLoader"]
       28 CALL                             R2 1 1
       29 GETTABLEKS                       R3 R2 K13 ["launch"]
       31 LOADK                            R4 K4 ["CancellableDialog"]
       32 GETTABLEKS                       R5 R0 K14 ["Src"]
       34 CALL                             R3 2 0
       35 GETTABLEKS                       R3 R2 K15 ["isCli"]
       37 CALL                             R3 0 1
       38 JUMPIFNOT                        R3 ; [+1]
       39 RETURN                           R0 0
       40 GETIMPORT                        R3 K10 [require]
       42 GETTABLEKS                       R4 R0 K16 ["Bin"]
       44 GETTABLEKS                       R4 R4 K17 ["Common"]
       46 GETTABLEKS                       R4 R4 K18 ["pluginType"]
       48 CALL                             R3 1 1
       49 GETTABLEKS                       R4 R3 K19 ["get"]
       51 CALL                             R4 0 1
       52 GETTABLEKS                       R5 R3 K20 ["Asset"]
       54 JUMPIFEQ                         R4 R5 ; [+2]
       56 RETURN                           R0 0
       57 GETIMPORT                        R4 K10 [require]
       59 GETTABLEKS                       R5 R0 K14 ["Src"]
       61 GETTABLEKS                       R5 R5 K21 ["Flags"]
       63 GETTABLEKS                       R5 R5 K22 ["getFFlagNewOpenPlaceDialog"]
       65 CALL                             R4 1 1
       66 MOVE                             R5 R4
       67 CALL                             R5 0 1
       68 JUMPIFNOT                        R5 ; [+1]
       69 RETURN                           R0 0
       70 GETIMPORT                        R5 K10 [require]
       72 GETTABLEKS                       R6 R0 K16 ["Bin"]
       74 GETTABLEKS                       R6 R6 K17 ["Common"]
       76 GETTABLEKS                       R6 R6 K23 ["setup"]
       78 CALL                             R5 1 1
       79 GETIMPORT                        R6 K10 [require]
       81 GETTABLEKS                       R7 R0 K16 ["Bin"]
       83 GETTABLEKS                       R7 R7 K17 ["Common"]
       85 GETTABLEKS                       R7 R7 K24 ["setupMain"]
       87 CALL                             R6 1 1
       88 MOVE                             R7 R5
       89 GETIMPORT                        R8 K1 [plugin]
       91 MOVE                             R9 R6
       92 CALL                             R7 2 0
       93 RETURN                           R0 0
