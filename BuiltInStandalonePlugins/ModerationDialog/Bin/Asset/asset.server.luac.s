MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [plugin]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R0 K3 [script]
        7 LOADK                            R2 K4 ["ModerationDialog"]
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
       31 LOADK                            R4 K4 ["ModerationDialog"]
       32 GETTABLEKS                       R5 R0 K14 ["Src"]
       34 CALL                             R3 2 0
       35 GETTABLEKS                       R3 R2 K15 ["isCli"]
       37 CALL                             R3 0 1
       38 JUMPIFNOT                        R3 ; [+1]
       39 RETURN                           R0 0
       40 GETIMPORT                        R3 K10 [require]
       42 GETTABLEKS                       R4 R0 K16 ["Bin"]
       44 GETTABLEKS                       R4 R4 K17 ["Common"]
       46 GETTABLEKS                       R4 R4 K18 ["defineLuaFlags"]
       48 CALL                             R3 1 1
       49 GETTABLEKS                       R4 R3 K19 ["getFFlagEnableModerationDialog"]
       51 CALL                             R4 0 1
       52 JUMPIF                           R4 ; [+1]
       53 RETURN                           R0 0
       54 GETIMPORT                        R4 K10 [require]
       56 GETTABLEKS                       R5 R0 K16 ["Bin"]
       58 GETTABLEKS                       R5 R5 K17 ["Common"]
       60 GETTABLEKS                       R5 R5 K20 ["pluginType"]
       62 CALL                             R4 1 1
       63 GETTABLEKS                       R5 R4 K21 ["get"]
       65 CALL                             R5 0 1
       66 GETTABLEKS                       R6 R4 K22 ["Asset"]
       68 JUMPIFEQ                         R5 R6 ; [+2]
       70 RETURN                           R0 0
       71 GETIMPORT                        R5 K10 [require]
       73 GETTABLEKS                       R6 R0 K16 ["Bin"]
       75 GETTABLEKS                       R6 R6 K17 ["Common"]
       77 GETTABLEKS                       R6 R6 K23 ["setup"]
       79 CALL                             R5 1 1
       80 GETIMPORT                        R6 K10 [require]
       82 GETTABLEKS                       R7 R0 K16 ["Bin"]
       84 GETTABLEKS                       R7 R7 K17 ["Common"]
       86 GETTABLEKS                       R7 R7 K24 ["setupMain"]
       88 CALL                             R6 1 1
       89 MOVE                             R7 R5
       90 GETIMPORT                        R8 K1 [plugin]
       92 MOVE                             R9 R6
       93 CALL                             R7 2 0
       94 RETURN                           R0 0
