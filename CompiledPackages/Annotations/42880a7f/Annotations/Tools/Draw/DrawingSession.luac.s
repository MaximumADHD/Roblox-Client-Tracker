PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 MOVE                             R6 R4
        5 MOVE                             R7 R0
        6 CALL                             R6 1 0
        7 FORGLOOP                         R1 1 ; [-4]
        9 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R0 K2 [table.clone]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 JUMPIFNOT                        R1 ; [+19]
        6 GETIMPORT                        R1 K2 [table.clone]
        8 GETUPVAL                         R2 1
        9 CALL                             R1 1 1
       10 GETIMPORT                        R2 K2 [table.clone]
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K3 ["points"]
       15 CALL                             R2 1 1
       16 SETTABLEKS                       R2 R1 K3 ["points"]
       18 FASTCALL2                        TABLE_INSERT R0 R1 ; [+5]
       20 MOVE                             R3 R0
       21 MOVE                             R4 R1
       22 GETIMPORT                        R2 K5 [table.insert]
       24 CALL                             R2 2 0
       25 RETURN                           R0 1

PROTO_2:
        0 DUPTABLE                         R3 K3 [{[1] = "append", ["segment"]}]
        1 DUPTABLE                         R4 K8 [{"previous", "point", "color", "width"}]
        2 SETTABLEKS                       R0 R4 K4 ["previous"]
        4 SETTABLEKS                       R1 R4 K5 ["point"]
        6 GETTABLEKS                       R5 R2 K6 ["color"]
        8 SETTABLEKS                       R5 R4 K6 ["color"]
       10 GETTABLEKS                       R5 R2 K7 ["width"]
       12 SETTABLEKS                       R5 R4 K7 ["width"]
       14 SETTABLEKS                       R4 R3 K2 ["segment"]
       16 GETUPVAL                         R4 0
       17 LOADNIL                          R5
       18 LOADNIL                          R6
       19 FORGPREP                         R4
       20 MOVE                             R9 R7
       21 MOVE                             R10 R3
       22 CALL                             R9 1 0
       23 FORGLOOP                         R4 1 ; [-4]
       25 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+2]
        2 LOADB                            R2 0
        3 RETURN                           R2 1
        4 DUPTABLE                         R2 K5 [{[1], ["points"], ["color"], ["width"] = 3}]
        5 GETUPVAL                         R3 1
        6 LOADB                            R5 0
        7 NAMECALL                         R3 R3 K6 ["GenerateGUID"]
        9 CALL                             R3 2 1
       10 SETTABLEKS                       R3 R2 K0 ["id"]
       12 NEWTABLE                         R3 0 1
       14 DIV                              R4 R0 R1
       15 SETLIST                          R3 R4 1 [1]
       17 SETTABLEKS                       R3 R2 K1 ["points"]
       19 GETUPVAL                         R3 2
       20 SETTABLEKS                       R3 R2 K2 ["color"]
       22 SETUPVAL                         R2 0
       23 SETUPVAL                         R0 3
       24 GETUPVAL                         R3 4
       25 DIV                              R4 R0 R1
       26 DIV                              R5 R0 R1
       27 MOVE                             R6 R2
       28 CALL                             R3 3 0
       29 LOADB                            R3 1
       30 RETURN                           R3 1

PROTO_4:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+10]
        2 GETUPVAL                         R5 1
        3 SUB                              R4 R0 R5
        4 GETTABLEKS                       R4 R4 K0 ["Magnitude"]
        6 JUMPIFNOT                        R2 ; [+2]
        7 LOADK                            R5 K1 [0.01]
        8 JUMP                             ; [+1]
        9 LOADN                            R5 4
       10 JUMPIFNOTLT                      R4 R5 ; [+3]
       12 LOADB                            R4 0
       13 RETURN                           R4 1
       14 GETTABLEKS                       R5 R3 K2 ["points"]
       16 GETTABLEKS                       R7 R3 K2 ["points"]
       18 LENGTH                           R6 R7
       19 GETTABLE                         R4 R5 R6
       20 DIV                              R5 R0 R1
       21 GETTABLEKS                       R7 R3 K2 ["points"]
       23 FASTCALL2                        TABLE_INSERT R7 R5 ; [+4]
       25 MOVE                             R8 R5
       26 GETIMPORT                        R6 K5 [table.insert]
       28 CALL                             R6 2 0
       29 SETUPVAL                         R0 1
       30 GETUPVAL                         R6 2
       31 MOVE                             R7 R4
       32 MOVE                             R8 R5
       33 MOVE                             R9 R3
       34 CALL                             R6 3 0
       35 LOADB                            R6 1
       36 RETURN                           R6 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+19]
        2 GETIMPORT                        R0 K2 [table.freeze]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K3 ["points"]
        7 CALL                             R0 1 0
        8 GETIMPORT                        R0 K2 [table.freeze]
       10 GETUPVAL                         R1 0
       11 CALL                             R0 1 0
       12 GETUPVAL                         R1 1
       13 GETUPVAL                         R2 0
       14 FASTCALL2                        TABLE_INSERT R1 R2 ; [+3]
       16 GETIMPORT                        R0 K5 [table.insert]
       18 CALL                             R0 2 0
       19 LOADNIL                          R0
       20 SETUPVAL                         R0 0
       21 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKNIL                  R1 ; [+2]
        3 LOADB                            R0 0 +1
        4 LOADB                            R0 1
        5 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 LENGTH                           R1 R2
        2 GETUPVAL                         R3 1
        3 JUMPIFNOT                        R3 ; [+2]
        4 LOADN                            R2 1
        5 JUMP                             ; [+1]
        6 LOADN                            R2 0
        7 ADD                              R0 R1 R2
        8 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 LOADNIL                          R0
        3 SETUPVAL                         R0 0
        4 JUMP                             ; [+4]
        5 GETIMPORT                        R0 K2 [table.remove]
        7 GETUPVAL                         R1 1
        8 CALL                             R0 1 0
        9 DUPTABLE                         R0 K6 [{["kind"] = "redraw", ["strokes"]}]
       10 GETIMPORT                        R1 K8 [table.clone]
       12 GETUPVAL                         R2 1
       13 CALL                             R1 1 1
       14 GETUPVAL                         R2 0
       15 JUMPIFNOT                        R2 ; [+19]
       16 GETIMPORT                        R2 K8 [table.clone]
       18 GETUPVAL                         R3 0
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K8 [table.clone]
       22 GETUPVAL                         R4 0
       23 GETTABLEKS                       R4 R4 K9 ["points"]
       25 CALL                             R3 1 1
       26 SETTABLEKS                       R3 R2 K9 ["points"]
       28 FASTCALL2                        TABLE_INSERT R1 R2 ; [+5]
       30 MOVE                             R4 R1
       31 MOVE                             R5 R2
       32 GETIMPORT                        R3 K11 [table.insert]
       34 CALL                             R3 2 0
       35 SETTABLEKS                       R1 R0 K5 ["strokes"]
       37 GETUPVAL                         R1 2
       38 LOADNIL                          R2
       39 LOADNIL                          R3
       40 FORGPREP                         R1
       41 MOVE                             R6 R4
       42 MOVE                             R7 R0
       43 CALL                             R6 1 0
       44 FORGLOOP                         R1 1 ; [-4]
       46 RETURN                           R0 0

PROTO_9:
        0 LOADNIL                          R0
        1 SETUPVAL                         R0 0
        2 GETIMPORT                        R0 K2 [table.clear]
        4 GETUPVAL                         R1 1
        5 CALL                             R0 1 0
        6 DUPTABLE                         R0 K6 [{["kind"] = "redraw", ["strokes"]}]
        7 NEWTABLE                         R1 0 0
        9 SETTABLEKS                       R1 R0 K5 ["strokes"]
       11 GETUPVAL                         R1 2
       12 LOADNIL                          R2
       13 LOADNIL                          R3
       14 FORGPREP                         R1
       15 MOVE                             R6 R4
       16 MOVE                             R7 R0
       17 CALL                             R6 1 0
       18 FORGLOOP                         R1 1 ; [-4]
       20 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 SETTABLE                         R2 R0 R1
        4 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 SETTABLE                         R2 R1 R0
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R0
        6 RETURN                           R1 1

PROTO_12:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETIMPORT                        R1 K2 [table.clone]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMP                             ; [+2]
        6 NEWTABLE                         R1 0 0
        8 LOADNIL                          R2
        9 GETIMPORT                        R3 K5 [Vector2.zero]
       11 NEWTABLE                         R4 0 0
       13 NEWCLOSURE                       R5 P0
       14 CAPTURE                          VAL R4
       15 NEWCLOSURE                       R6 P1
       16 CAPTURE                          VAL R1
       17 CAPTURE                          REF R2
       18 NEWCLOSURE                       R7 P2
       19 CAPTURE                          VAL R4
       20 DUPTABLE                         R8 K15 [{"begin", "sample", "finish", "isDrawing", "getStrokes", "getStrokeCount", "undo", "clear", "subscribe"}]
       21 NEWCLOSURE                       R9 P3
       22 CAPTURE                          REF R2
       23 CAPTURE                          UPVAL U0
       24 CAPTURE                          UPVAL U1
       25 CAPTURE                          REF R3
       26 CAPTURE                          VAL R7
       27 SETTABLEKS                       R9 R8 K6 ["begin"]
       29 NEWCLOSURE                       R9 P4
       30 CAPTURE                          REF R2
       31 CAPTURE                          REF R3
       32 CAPTURE                          VAL R7
       33 SETTABLEKS                       R9 R8 K7 ["sample"]
       35 NEWCLOSURE                       R9 P5
       36 CAPTURE                          REF R2
       37 CAPTURE                          VAL R1
       38 SETTABLEKS                       R9 R8 K8 ["finish"]
       40 NEWCLOSURE                       R9 P6
       41 CAPTURE                          REF R2
       42 SETTABLEKS                       R9 R8 K9 ["isDrawing"]
       44 SETTABLEKS                       R6 R8 K10 ["getStrokes"]
       46 NEWCLOSURE                       R9 P7
       47 CAPTURE                          VAL R1
       48 CAPTURE                          REF R2
       49 SETTABLEKS                       R9 R8 K11 ["getStrokeCount"]
       51 NEWCLOSURE                       R9 P8
       52 CAPTURE                          REF R2
       53 CAPTURE                          VAL R1
       54 CAPTURE                          VAL R4
       55 SETTABLEKS                       R9 R8 K12 ["undo"]
       57 NEWCLOSURE                       R9 P9
       58 CAPTURE                          REF R2
       59 CAPTURE                          VAL R1
       60 CAPTURE                          VAL R4
       61 SETTABLEKS                       R9 R8 K13 ["clear"]
       63 NEWCLOSURE                       R9 P10
       64 CAPTURE                          VAL R4
       65 SETTABLEKS                       R9 R8 K14 ["subscribe"]
       67 CLOSEUPVALS                      R2
       68 RETURN                           R8 1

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
       28 DUPCLOSURE                       R4 K16 [PROTO_12]
       29 CAPTURE                          VAL R0
       30 CAPTURE                          VAL R3
       31 DUPTABLE                         R5 K18 [{"create"}]
       32 SETTABLEKS                       R4 R5 K17 ["create"]
       34 RETURN                           R5 1
