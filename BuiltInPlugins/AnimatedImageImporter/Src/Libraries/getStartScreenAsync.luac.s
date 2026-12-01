PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["content"]
        4 NAMECALL                         R0 R0 K1 ["CreateEditableImageAsync"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R3 K4 [Vector2.zero]
        9 GETTABLEKS                       R4 R0 K5 ["Size"]
       11 NAMECALL                         R1 R0 K6 ["ReadPixelsBuffer"]
       13 CALL                             R1 3 1
       14 NAMECALL                         R2 R0 K7 ["Destroy"]
       16 CALL                             R2 1 0
       17 GETUPVAL                         R2 2
       18 MOVE                             R3 R1
       19 CALL                             R2 1 -1
       20 RETURN                           R2 -1

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R1 K1 [pcall]
        7 CALL                             R1 1 2
        8 JUMPIF                           R1 ; [+12]
        9 GETIMPORT                        R3 K3 [warn]
       11 LOADK                            R4 K4 ["Error looking at imported image %*: %*"]
       12 GETTABLEKS                       R6 R0 K5 ["filename"]
       14 MOVE                             R7 R2
       15 NAMECALL                         R4 R4 K6 ["format"]
       17 CALL                             R4 3 1
       18 CALL                             R3 1 0
       19 LOADB                            R3 0
       20 RETURN                           R3 1
       21 NOT                              R3 R2
       22 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 LENGTH                           R1 R2
        3 JUMPIFNOTLE                      R0 R1 ; [+32]
        5 GETUPVAL                         R0 0
        6 GETUPVAL                         R1 0
        7 ADDK                             R1 R1 K0 [1]
        8 SETUPVAL                         R1 0
        9 GETUPVAL                         R1 2
       10 GETUPVAL                         R4 1
       11 GETTABLE                         R3 R4 R0
       12 NEWCLOSURE                       R5 P0
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          VAL R3
       15 CAPTURE                          UPVAL U4
       16 FASTPCALL                        pcall 1 ; [+2]
       17 GETIMPORT                        R4 K2 [pcall]
       19 CALL                             R4 1 2
       20 JUMPIF                           R4 ; [+12]
       21 GETIMPORT                        R6 K4 [warn]
       23 LOADK                            R7 K5 ["Error looking at imported image %*: %*"]
       24 GETTABLEKS                       R9 R3 K6 ["filename"]
       26 MOVE                             R10 R5
       27 NAMECALL                         R7 R7 K7 ["format"]
       29 CALL                             R7 3 1
       30 CALL                             R6 1 0
       31 LOADB                            R2 0
       32 JUMP                             ; [+1]
       33 NOT                              R2 R5
       34 SETTABLE                         R2 R1 R0
       35 JUMPBACK                         ; [-36]
       36 GETUPVAL                         R0 5
       37 SUBK                             R0 R0 K0 [1]
       38 SETUPVAL                         R0 5
       39 GETUPVAL                         R0 5
       40 JUMPIFNOTEQKN                    R0 K8 [0] ; [+7]
       42 GETUPVAL                         R0 6
       43 JUMPIFNOT                        R0 ; [+4]
       44 GETIMPORT                        R0 K11 [task.spawn]
       46 GETUPVAL                         R1 7
       47 CALL                             R0 1 0
       48 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R2 K2 [table.create]
        2 LENGTH                           R3 R0
        3 LOADB                            R4 0
        4 CALL                             R2 2 1
        5 LOADN                            R3 1
        6 ORK                              R5 R1 K3 [1]
        7 LENGTH                           R6 R0
        8 FASTCALL2                        MATH_MIN R5 R6 ; [+3]
       10 GETIMPORT                        R4 K6 [math.min]
       12 CALL                             R4 2 1
       13 GETIMPORT                        R5 K9 [coroutine.running]
       15 CALL                             R5 0 1
       16 LOADB                            R6 0
       17 LOADN                            R9 1
       18 MOVE                             R7 R4
       19 LOADN                            R8 1
       20 FORNPREP                         R7
       21 GETIMPORT                        R10 K12 [task.spawn]
       23 NEWCLOSURE                       R11 P0
       24 CAPTURE                          REF R3
       25 CAPTURE                          VAL R0
       26 CAPTURE                          VAL R2
       27 CAPTURE                          UPVAL U0
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          REF R4
       30 CAPTURE                          REF R6
       31 CAPTURE                          VAL R5
       32 CALL                             R10 1 0
       33 FORNLOOP                         R7
       34 LOADN                            R7 0
       35 JUMPIFNOTLT                      R7 R4 ; [+5]
       37 LOADB                            R6 1
       38 GETIMPORT                        R7 K14 [coroutine.yield]
       40 CALL                             R7 0 0
       41 NEWTABLE                         R7 0 0
       43 MOVE                             R8 R0
       44 LOADNIL                          R9
       45 LOADNIL                          R10
       46 FORGPREP                         R8
       47 GETTABLE                         R13 R2 R11
       48 JUMPIFNOT                        R13 ; [+7]
       49 FASTCALL2                        TABLE_INSERT R7 R12 ; [+5]
       51 MOVE                             R14 R7
       52 MOVE                             R15 R12
       53 GETIMPORT                        R13 K16 [table.insert]
       55 CALL                             R13 2 0
       56 FORGLOOP                         R8 2 ; [-10]
       58 LENGTH                           R8 R7
       59 JUMPIFNOTEQKN                    R8 K17 [0] ; [+4]
       61 LOADNIL                          R8
       62 CLOSEUPVALS                      R3
       63 RETURN                           R8 1
       64 LENGTH                           R8 R7
       65 JUMPIFNOTEQKN                    R8 K3 [1] ; [+7]
       67 DUPTABLE                         R8 K21 [{["type"] = "slicer", ["source"]}]
       68 GETTABLEN                        R9 R7 1
       69 SETTABLEKS                       R9 R8 K20 ["source"]
       71 CLOSEUPVALS                      R3
       72 RETURN                           R8 1
       73 DUPTABLE                         R8 K25 [{["type"] = "importer", ["sources"], ["fps"]}]
       74 SETTABLEKS                       R7 R8 K23 ["sources"]
       76 GETUPVAL                         R9 2
       77 GETTABLEKS                       R9 R9 K26 ["defaultFps"]
       79 SETTABLEKS                       R9 R8 K24 ["fps"]
       81 CLOSEUPVALS                      R3
       82 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AssetService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimatedImageImporter"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Src"]
       17 GETTABLEKS                       R3 R3 K11 ["Constants"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Src"]
       24 GETTABLEKS                       R4 R4 K12 ["Types"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Src"]
       31 GETTABLEKS                       R5 R5 K13 ["Libraries"]
       33 GETTABLEKS                       R5 R5 K14 ["isInvisible"]
       35 CALL                             R4 1 1
       36 DUPCLOSURE                       R5 K15 [PROTO_1]
       37 CAPTURE                          VAL R0
       38 CAPTURE                          VAL R4
       39 DUPCLOSURE                       R6 K16 [PROTO_3]
       40 CAPTURE                          VAL R0
       41 CAPTURE                          VAL R4
       42 CAPTURE                          VAL R2
       43 RETURN                           R6 1
