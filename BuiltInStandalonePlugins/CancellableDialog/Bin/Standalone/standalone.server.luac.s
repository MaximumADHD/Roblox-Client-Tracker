MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["CancellableDialog"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [plugin]
        9 LOADK                            R3 K6 ["__RBX_PreInit"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstChild"]
       12 CALL                             R1 2 1
       13 JUMPIFEQKNIL                     R1 ; [+4]
       15 LOADNIL                          R2
       16 SETTABLEKS                       R2 R1 K8 ["Parent"]
       18 GETIMPORT                        R2 K10 [require]
       20 GETTABLEKS                       R3 R0 K11 ["Packages"]
       22 GETTABLEKS                       R3 R3 K12 ["TestLoader"]
       24 CALL                             R2 1 1
       25 GETTABLEKS                       R3 R2 K13 ["isCli"]
       27 CALL                             R3 0 1
       28 JUMPIFNOT                        R3 ; [+5]
       29 GETIMPORT                        R3 K15 [error]
       31 LOADK                            R4 K16 ["roblox-cli should not be loading standalone plugins"]
       32 CALL                             R3 1 0
       33 RETURN                           R0 0
       34 GETIMPORT                        R3 K10 [require]
       36 GETTABLEKS                       R4 R0 K17 ["Bin"]
       38 GETTABLEKS                       R4 R4 K18 ["Common"]
       40 GETTABLEKS                       R4 R4 K19 ["pluginType"]
       42 CALL                             R3 1 1
       43 GETTABLEKS                       R4 R3 K20 ["get"]
       45 CALL                             R4 0 1
       46 GETTABLEKS                       R5 R3 K21 ["Standalone"]
       48 JUMPIFEQ                         R4 R5 ; [+2]
       50 RETURN                           R0 0
       51 GETIMPORT                        R4 K10 [require]
       53 GETTABLEKS                       R5 R0 K22 ["Src"]
       55 GETTABLEKS                       R5 R5 K23 ["Flags"]
       57 GETTABLEKS                       R5 R5 K24 ["getFFlagNewOpenPlaceDialog"]
       59 CALL                             R4 1 1
       60 MOVE                             R5 R4
       61 CALL                             R5 0 1
       62 JUMPIFNOT                        R5 ; [+1]
       63 RETURN                           R0 0
       64 GETIMPORT                        R5 K10 [require]
       66 GETTABLEKS                       R6 R0 K17 ["Bin"]
       68 GETTABLEKS                       R6 R6 K18 ["Common"]
       70 GETTABLEKS                       R6 R6 K25 ["setup"]
       72 CALL                             R5 1 1
       73 GETIMPORT                        R6 K10 [require]
       75 GETTABLEKS                       R7 R0 K17 ["Bin"]
       77 GETTABLEKS                       R7 R7 K18 ["Common"]
       79 GETTABLEKS                       R7 R7 K26 ["setupMain"]
       81 CALL                             R6 1 1
       82 MOVE                             R7 R5
       83 GETIMPORT                        R8 K5 [plugin]
       85 MOVE                             R9 R6
       86 CALL                             R7 2 0
       87 RETURN                           R0 0
