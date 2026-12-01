MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [plugin]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R0 K3 [script]
        7 LOADK                            R2 K4 ["SystemMenu"]
        8 NAMECALL                         R0 R0 K5 ["FindFirstAncestor"]
       10 CALL                             R0 2 1
       11 GETIMPORT                        R1 K7 [require]
       13 GETTABLEKS                       R2 R0 K8 ["Bin"]
       15 GETTABLEKS                       R2 R2 K9 ["Common"]
       17 GETTABLEKS                       R2 R2 K10 ["defineLuaFlags"]
       19 CALL                             R1 1 1
       20 GETIMPORT                        R2 K7 [require]
       22 GETTABLEKS                       R3 R0 K11 ["Packages"]
       24 GETTABLEKS                       R3 R3 K12 ["TestLoader"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K7 [require]
       29 GETTABLEKS                       R4 R0 K8 ["Bin"]
       31 GETTABLEKS                       R4 R4 K9 ["Common"]
       33 GETTABLEKS                       R4 R4 K13 ["pluginType"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K7 [require]
       38 GETTABLEKS                       R5 R0 K8 ["Bin"]
       40 GETTABLEKS                       R5 R5 K9 ["Common"]
       42 GETTABLEKS                       R5 R5 K14 ["setup"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K7 [require]
       47 GETTABLEKS                       R6 R0 K8 ["Bin"]
       49 GETTABLEKS                       R6 R6 K9 ["Common"]
       51 GETTABLEKS                       R6 R6 K15 ["setupMain"]
       53 CALL                             R5 1 1
       54 GETTABLEKS                       R6 R2 K16 ["launch"]
       56 LOADK                            R7 K4 ["SystemMenu"]
       57 GETTABLEKS                       R8 R0 K17 ["Src"]
       59 CALL                             R6 2 0
       60 GETTABLEKS                       R6 R2 K18 ["isCli"]
       62 CALL                             R6 0 1
       63 JUMPIFNOT                        R6 ; [+1]
       64 RETURN                           R0 0
       65 GETTABLEKS                       R6 R1 K19 ["getFFlagEnableLuauSystemMenu"]
       67 CALL                             R6 0 1
       68 JUMPIF                           R6 ; [+9]
       69 GETTABLEKS                       R6 R1 K20 ["getFFlagEnableSystemMenuDebugLogging"]
       71 CALL                             R6 0 1
       72 JUMPIFNOT                        R6 ; [+4]
       73 GETIMPORT                        R6 K22 [print]
       75 LOADK                            R7 K23 ["[SystemMenu] Asset setup skipped: EnableLuauSystemMenu2 is disabled"]
       76 CALL                             R6 1 0
       77 RETURN                           R0 0
       78 GETTABLEKS                       R6 R3 K24 ["get"]
       80 CALL                             R6 0 1
       81 GETTABLEKS                       R7 R3 K25 ["Asset"]
       83 JUMPIFEQ                         R6 R7 ; [+10]
       85 GETTABLEKS                       R6 R1 K20 ["getFFlagEnableSystemMenuDebugLogging"]
       87 CALL                             R6 0 1
       88 JUMPIFNOT                        R6 ; [+4]
       89 GETIMPORT                        R6 K22 [print]
       91 LOADK                            R7 K26 ["[SystemMenu] Asset setup skipped: plugin type is standalone"]
       92 CALL                             R6 1 0
       93 RETURN                           R0 0
       94 GETTABLEKS                       R6 R1 K20 ["getFFlagEnableSystemMenuDebugLogging"]
       96 CALL                             R6 0 1
       97 JUMPIFNOT                        R6 ; [+4]
       98 GETIMPORT                        R6 K22 [print]
      100 LOADK                            R7 K27 ["[SystemMenu] Starting asset setup"]
      101 CALL                             R6 1 0
      102 MOVE                             R6 R4
      103 GETIMPORT                        R7 K1 [plugin]
      105 MOVE                             R8 R5
      106 CALL                             R6 2 0
      107 RETURN                           R0 0
