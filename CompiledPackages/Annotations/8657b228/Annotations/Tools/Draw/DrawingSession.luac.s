PROTO_0:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+2]
        2 LOADB                            R2 0
        3 RETURN                           R2 1
        4 GETIMPORT                        R2 K2 [table.clone]
        6 GETUPVAL                         R3 1
        7 CALL                             R2 1 1
        8 DUPTABLE                         R5 K8 [{["id"], ["points"], ["color"], ["width"] = 3}]
        9 GETUPVAL                         R6 2
       10 LOADB                            R8 0
       11 NAMECALL                         R6 R6 K9 ["GenerateGUID"]
       13 CALL                             R6 2 1
       14 SETTABLEKS                       R6 R5 K3 ["id"]
       16 NEWTABLE                         R6 0 1
       18 DIV                              R7 R0 R1
       19 SETLIST                          R6 R7 1 [1]
       21 SETTABLEKS                       R6 R5 K4 ["points"]
       23 GETUPVAL                         R6 3
       24 SETTABLEKS                       R6 R5 K5 ["color"]
       26 FASTCALL2                        TABLE_INSERT R2 R5 ; [+4]
       28 MOVE                             R4 R2
       29 GETIMPORT                        R3 K11 [table.insert]
       31 CALL                             R3 2 0
       32 SETUPVAL                         R2 1
       33 SETUPVAL                         R0 4
       34 LOADB                            R3 1
       35 SETUPVAL                         R3 0
       36 LOADB                            R3 1
       37 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 JUMPIF                           R3 ; [+2]
        2 LOADB                            R3 0
        3 RETURN                           R3 1
        4 GETUPVAL                         R4 1
        5 GETUPVAL                         R6 1
        6 LENGTH                           R5 R6
        7 GETTABLE                         R3 R4 R5
        8 GETUPVAL                         R5 2
        9 SUB                              R4 R0 R5
       10 GETTABLEKS                       R4 R4 K0 ["Magnitude"]
       12 JUMPIFNOT                        R2 ; [+2]
       13 LOADK                            R5 K1 [0.01]
       14 JUMP                             ; [+1]
       15 LOADN                            R5 4
       16 JUMPIFNOTLT                      R4 R5 ; [+3]
       18 LOADB                            R4 0
       19 RETURN                           R4 1
       20 GETIMPORT                        R4 K4 [table.clone]
       22 MOVE                             R5 R3
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K4 [table.clone]
       26 GETTABLEKS                       R6 R3 K5 ["points"]
       28 CALL                             R5 1 1
       29 SETTABLEKS                       R5 R4 K5 ["points"]
       31 GETTABLEKS                       R6 R4 K5 ["points"]
       33 DIV                              R7 R0 R1
       34 FASTCALL2                        TABLE_INSERT R6 R7 ; [+3]
       36 GETIMPORT                        R5 K7 [table.insert]
       38 CALL                             R5 2 0
       39 GETIMPORT                        R5 K4 [table.clone]
       41 GETUPVAL                         R6 1
       42 CALL                             R5 1 1
       43 SETUPVAL                         R5 1
       44 GETUPVAL                         R5 1
       45 GETUPVAL                         R7 1
       46 LENGTH                           R6 R7
       47 SETTABLE                         R4 R5 R6
       48 SETUPVAL                         R0 2
       49 LOADB                            R5 1
       50 RETURN                           R5 1

PROTO_2:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_5:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETIMPORT                        R0 K2 [table.clone]
        4 GETUPVAL                         R1 1
        5 CALL                             R0 1 1
        6 SETUPVAL                         R0 1
        7 GETIMPORT                        R0 K4 [table.remove]
        9 GETUPVAL                         R1 1
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_6:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 NEWTABLE                         R0 0 0
        4 SETUPVAL                         R0 1
        5 RETURN                           R0 0

PROTO_7:
        0 NEWTABLE                         R0 0 0
        2 LOADB                            R1 0
        3 GETIMPORT                        R2 K2 [Vector2.zero]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          REF R1
        7 CAPTURE                          REF R0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          REF R2
       11 NEWCLOSURE                       R4 P1
       12 CAPTURE                          REF R1
       13 CAPTURE                          REF R0
       14 CAPTURE                          REF R2
       15 DUPTABLE                         R5 K10 [{"begin", "sample", "finish", "isDrawing", "getStrokes", "undo", "clear"}]
       16 SETTABLEKS                       R3 R5 K3 ["begin"]
       18 SETTABLEKS                       R4 R5 K4 ["sample"]
       20 NEWCLOSURE                       R6 P2
       21 CAPTURE                          REF R1
       22 SETTABLEKS                       R6 R5 K5 ["finish"]
       24 NEWCLOSURE                       R6 P3
       25 CAPTURE                          REF R1
       26 SETTABLEKS                       R6 R5 K6 ["isDrawing"]
       28 NEWCLOSURE                       R6 P4
       29 CAPTURE                          REF R0
       30 SETTABLEKS                       R6 R5 K7 ["getStrokes"]
       32 NEWCLOSURE                       R6 P5
       33 CAPTURE                          REF R1
       34 CAPTURE                          REF R0
       35 SETTABLEKS                       R6 R5 K8 ["undo"]
       37 NEWCLOSURE                       R6 P6
       38 CAPTURE                          REF R1
       39 CAPTURE                          REF R0
       40 SETTABLEKS                       R6 R5 K9 ["clear"]
       42 CLOSEUPVALS                      R0
       43 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Tools"]
       17 GETTABLEKS                       R3 R3 K11 ["Draw"]
       19 GETTABLEKS                       R3 R3 K12 ["Types"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K15 [Color3.fromRGB]
       24 LOADN                            R4 235
       25 LOADN                            R5 40
       26 LOADN                            R6 40
       27 CALL                             R3 3 1
       28 DUPCLOSURE                       R4 K16 [PROTO_7]
       29 CAPTURE                          VAL R0
       30 CAPTURE                          VAL R3
       31 DUPTABLE                         R5 K18 [{"create"}]
       32 SETTABLEKS                       R4 R5 K17 ["create"]
       34 RETURN                           R5 1
