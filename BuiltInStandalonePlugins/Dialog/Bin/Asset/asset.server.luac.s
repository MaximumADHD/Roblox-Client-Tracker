MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Dialog"]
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
       25 GETTABLEKS                       R3 R2 K13 ["launch"]
       27 LOADK                            R4 K2 ["Dialog"]
       28 GETTABLEKS                       R5 R0 K14 ["Src"]
       30 CALL                             R3 2 0
       31 GETTABLEKS                       R3 R2 K15 ["isCli"]
       33 CALL                             R3 0 1
       34 JUMPIFNOT                        R3 ; [+1]
       35 RETURN                           R0 0
       36 GETIMPORT                        R3 K10 [require]
       38 GETTABLEKS                       R4 R0 K14 ["Src"]
       40 GETTABLEKS                       R4 R4 K16 ["Flags"]
       42 GETTABLEKS                       R4 R4 K17 ["getFFlagDebugEnableDialogStorybook"]
       44 CALL                             R3 1 1
       45 MOVE                             R4 R3
       46 CALL                             R4 0 1
       47 JUMPIFNOT                        R4 ; [+42]
       48 GETIMPORT                        R5 K19 [game]
       50 LOADK                            R7 K20 ["ReplicatedStorage"]
       51 NAMECALL                         R5 R5 K21 ["GetService"]
       53 CALL                             R5 2 1
       54 LOADK                            R8 K2 ["Dialog"]
       55 NAMECALL                         R6 R5 K7 ["FindFirstChild"]
       57 CALL                             R6 2 1
       58 JUMPIFNOT                        R6 ; [+3]
       59 NAMECALL                         R7 R6 K22 ["Destroy"]
       61 CALL                             R7 1 0
       62 GETTABLEKS                       R8 R0 K11 ["Packages"]
       64 GETTABLEKS                       R8 R8 K24 ["_Index"]
       66 GETTABLEKS                       R8 R8 K25 ["DeveloperFramework"]
       68 GETTABLEKS                       R8 R8 K25 ["DeveloperFramework"]
       70 GETTABLEKS                       R7 R8 K23 ["DeveloperFramework.storybook"]
       72 NAMECALL                         R7 R7 K22 ["Destroy"]
       74 CALL                             R7 1 0
       75 SETTABLEKS                       R5 R0 K8 ["Parent"]
       77 GETIMPORT                        R7 K28 [Instance.new]
       79 LOADK                            R8 K29 ["ObjectValue"]
       80 CALL                             R7 1 1
       81 LOADK                            R8 K30 ["Plugin"]
       82 SETTABLEKS                       R8 R7 K31 ["Name"]
       84 GETIMPORT                        R8 K5 [plugin]
       86 SETTABLEKS                       R8 R7 K32 ["Value"]
       88 SETTABLEKS                       R0 R7 K8 ["Parent"]
       90 GETIMPORT                        R5 K10 [require]
       92 GETTABLEKS                       R6 R0 K33 ["Bin"]
       94 GETTABLEKS                       R6 R6 K34 ["Common"]
       96 GETTABLEKS                       R6 R6 K35 ["defineLuaFlags"]
       98 CALL                             R5 1 0
       99 GETIMPORT                        R5 K10 [require]
      101 GETTABLEKS                       R6 R0 K33 ["Bin"]
      103 GETTABLEKS                       R6 R6 K34 ["Common"]
      105 GETTABLEKS                       R6 R6 K36 ["pluginType"]
      107 CALL                             R5 1 1
      108 GETTABLEKS                       R6 R5 K37 ["get"]
      110 CALL                             R6 0 1
      111 GETTABLEKS                       R7 R5 K38 ["Asset"]
      113 JUMPIFEQ                         R6 R7 ; [+2]
      115 RETURN                           R0 0
      116 GETIMPORT                        R6 K10 [require]
      118 GETTABLEKS                       R7 R0 K33 ["Bin"]
      120 GETTABLEKS                       R7 R7 K34 ["Common"]
      122 GETTABLEKS                       R7 R7 K39 ["setup"]
      124 CALL                             R6 1 1
      125 MOVE                             R7 R6
      126 GETIMPORT                        R8 K5 [plugin]
      128 CALL                             R7 1 0
      129 RETURN                           R0 0
