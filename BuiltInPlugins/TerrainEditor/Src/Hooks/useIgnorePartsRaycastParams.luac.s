PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIF                           R0 ; [+3]
        4 GETIMPORT                        R0 K3 [RaycastParams.new]
        6 CALL                             R0 0 1
        7 GETUPVAL                         R1 0
        8 SETTABLEKS                       R0 R1 K0 ["current"]
       10 NEWTABLE                         R1 0 1
       12 GETUPVAL                         R2 1
       13 SETLIST                          R1 R2 1 [1]
       15 GETUPVAL                         R2 2
       16 LOADK                            R4 K4 ["Baseplate"]
       17 NAMECALL                         R2 R2 K5 ["FindFirstChild"]
       19 CALL                             R2 2 1
       20 JUMPIFNOT                        R2 ; [+7]
       21 FASTCALL2                        TABLE_INSERT R1 R2 ; [+5]
       23 MOVE                             R4 R1
       24 MOVE                             R5 R2
       25 GETIMPORT                        R3 K8 [table.insert]
       27 CALL                             R3 2 0
       28 SETTABLEKS                       R1 R0 K9 ["IncludeInstances"]
       30 GETUPVAL                         R3 3
       31 GETTABLEKS                       R3 R3 K0 ["current"]
       33 JUMPIFNOT                        R3 ; [+10]
       34 GETUPVAL                         R3 1
       35 NAMECALL                         R3 R3 K10 ["GetChildren"]
       37 CALL                             R3 1 1
       38 SETTABLEKS                       R3 R0 K11 ["ExcludeInstances"]
       40 GETUPVAL                         R3 3
       41 LOADB                            R4 0
       42 SETTABLEKS                       R4 R3 K0 ["current"]
       44 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 0
        4 LOADB                            R3 1
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 1
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          VAL R2
        9 NEWTABLE                         R5 0 0
       11 CALL                             R3 2 1
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R5 R0 K0 ["ChildAdded"]
       15 MOVE                             R6 R3
       16 NEWTABLE                         R7 0 0
       18 CALL                             R4 3 0
       19 GETUPVAL                         R4 2
       20 GETTABLEKS                       R5 R0 K1 ["ChildRemoved"]
       22 MOVE                             R6 R3
       23 NEWTABLE                         R7 0 0
       25 CALL                             R4 3 0
       26 GETUPVAL                         R4 1
       27 NEWCLOSURE                       R5 P1
       28 CAPTURE                          VAL R1
       29 CAPTURE                          VAL R0
       30 CAPTURE                          UPVAL U3
       31 CAPTURE                          VAL R2
       32 NEWTABLE                         R6 0 1
       34 MOVE                             R7 R0
       35 SETLIST                          R6 R7 1 [1]
       37 CALL                             R4 2 -1
       38 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["useCallback"]
       16 GETTABLEKS                       R3 R1 K9 ["useRef"]
       18 GETIMPORT                        R4 K5 [require]
       20 GETTABLEKS                       R5 R0 K10 ["Src"]
       22 GETTABLEKS                       R5 R5 K11 ["Hooks"]
       24 GETTABLEKS                       R5 R5 K12 ["useEventConnection"]
       26 CALL                             R4 1 1
       27 GETIMPORT                        R5 K14 [game]
       29 LOADK                            R7 K15 ["Workspace"]
       30 NAMECALL                         R5 R5 K16 ["GetService"]
       32 CALL                             R5 2 1
       33 DUPCLOSURE                       R6 K17 [PROTO_2]
       34 CAPTURE                          VAL R3
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R4
       37 CAPTURE                          VAL R5
       38 RETURN                           R6 1
