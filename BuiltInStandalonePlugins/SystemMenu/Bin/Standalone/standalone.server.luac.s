MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SystemMenu"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Bin"]
       11 GETTABLEKS                       R2 R2 K7 ["Common"]
       13 GETTABLEKS                       R2 R2 K8 ["defineLuaFlags"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["TestLoader"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Bin"]
       27 GETTABLEKS                       R4 R4 K7 ["Common"]
       29 GETTABLEKS                       R4 R4 K11 ["pluginType"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Bin"]
       36 GETTABLEKS                       R5 R5 K7 ["Common"]
       38 GETTABLEKS                       R5 R5 K12 ["setup"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K6 ["Bin"]
       45 GETTABLEKS                       R6 R6 K7 ["Common"]
       47 GETTABLEKS                       R6 R6 K13 ["setupMain"]
       49 CALL                             R5 1 1
       50 GETTABLEKS                       R6 R1 K14 ["getFFlagEnableLuauSystemMenu"]
       52 CALL                             R6 0 1
       53 JUMPIF                           R6 ; [+9]
       54 GETTABLEKS                       R6 R1 K15 ["getFFlagEnableSystemMenuDebugLogging"]
       56 CALL                             R6 0 1
       57 JUMPIFNOT                        R6 ; [+4]
       58 GETIMPORT                        R6 K17 [print]
       60 LOADK                            R7 K18 ["[SystemMenu] Standalone setup skipped: EnableLuauSystemMenu2 is disabled"]
       61 CALL                             R6 1 0
       62 RETURN                           R0 0
       63 GETTABLEKS                       R6 R2 K19 ["isCli"]
       65 CALL                             R6 0 1
       66 JUMPIFNOT                        R6 ; [+5]
       67 GETIMPORT                        R6 K21 [error]
       69 LOADK                            R7 K22 ["roblox-cli should not be loading standalone plugins"]
       70 CALL                             R6 1 0
       71 RETURN                           R0 0
       72 GETTABLEKS                       R6 R3 K23 ["get"]
       74 CALL                             R6 0 1
       75 GETTABLEKS                       R7 R3 K24 ["Standalone"]
       77 JUMPIFEQ                         R6 R7 ; [+10]
       79 GETTABLEKS                       R6 R1 K15 ["getFFlagEnableSystemMenuDebugLogging"]
       81 CALL                             R6 0 1
       82 JUMPIFNOT                        R6 ; [+4]
       83 GETIMPORT                        R6 K17 [print]
       85 LOADK                            R7 K25 ["[SystemMenu] Standalone setup skipped: plugin type is asset"]
       86 CALL                             R6 1 0
       87 RETURN                           R0 0
       88 GETTABLEKS                       R6 R1 K15 ["getFFlagEnableSystemMenuDebugLogging"]
       90 CALL                             R6 0 1
       91 JUMPIFNOT                        R6 ; [+4]
       92 GETIMPORT                        R6 K17 [print]
       94 LOADK                            R7 K26 ["[SystemMenu] Starting standalone setup"]
       95 CALL                             R6 1 0
       96 MOVE                             R6 R4
       97 GETIMPORT                        R7 K28 [plugin]
       99 MOVE                             R8 R5
      100 CALL                             R6 2 0
      101 RETURN                           R0 0
