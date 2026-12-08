MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ExplorerPlugin"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Flags"]
       13 GETTABLEKS                       R2 R2 K8 ["getFFlagExplorerOpenStringValue"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Guest"]
       22 GETTABLEKS                       R3 R3 K10 ["luaSourceContainerClassNames"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K13 [table.clone]
       27 MOVE                             R4 R2
       28 CALL                             R3 1 1
       29 FASTCALL2K                       TABLE_INSERT R3 K14 ; [+5]
       31 MOVE                             R5 R3
       32 LOADK                            R6 K14 ["TextDocument"]
       33 GETIMPORT                        R4 K16 [table.insert]
       35 CALL                             R4 2 0
       36 MOVE                             R4 R1
       37 CALL                             R4 0 1
       38 JUMPIFNOT                        R4 ; [+7]
       39 FASTCALL2K                       TABLE_INSERT R3 K17 ; [+5]
       41 MOVE                             R5 R3
       42 LOADK                            R6 K17 ["StringValue"]
       43 GETIMPORT                        R4 K16 [table.insert]
       45 CALL                             R4 2 0
       46 GETIMPORT                        R4 K19 [table.freeze]
       48 MOVE                             R5 R3
       49 CALL                             R4 1 -1
       50 RETURN                           R4 -1
