PROTO_0:
        0 GETUPVAL                         R9 0
        1 MOVE                             R10 R0
        2 CALL                             R9 1 1
        3 GETUPVAL                         R10 1
        4 MOVE                             R11 R0
        5 CALL                             R10 1 1
        6 JUMPIFNOT                        R8 ; [+25]
        7 JUMPIF                           R7 ; [+3]
        8 LOADN                            R11 2
        9 JUMPIFNOTLE                      R11 R10 ; [+22]
       11 GETUPVAL                         R12 2
       12 GETTABLE                         R11 R12 R0
       13 JUMPIF                           R11 ; [+18]
       14 GETUPVAL                         R11 2
       15 LOADB                            R12 1
       16 SETTABLE                         R12 R11 R0
       17 GETUPVAL                         R11 3
       18 GETTABLEKS                       R11 R11 K0 ["warn"]
       20 LOADK                            R13 K1 ["Blox: a hydrating For cannot defer this child's effects (tier %*%*). "]
       21 MOVE                             R15 R10
       22 JUMPIFNOT                        R7 ; [+2]
       23 LOADK                            R16 K2 [", scheduled"]
       24 JUMP                             ; [+1]
       25 LOADK                            R16 K3 [""]
       26 NAMECALL                         R13 R13 K4 ["format"]
       28 CALL                             R13 3 1
       29 LOADK                            R14 K5 ["They will subscribe at mount instead of on hydrate. Make the child tier 1 to defer it."]
       30 CONCAT                           R12 R13 R14
       31 CALL                             R11 1 0
       32 JUMPIFNOT                        R7 ; [+13]
       33 GETUPVAL                         R11 4
       34 GETTABLEKS                       R11 R11 K6 ["schedule"]
       36 MOVE                             R12 R9
       37 MOVE                             R13 R1
       38 MOVE                             R14 R2
       39 MOVE                             R15 R3
       40 MOVE                             R16 R4
       41 MOVE                             R17 R5
       42 MOVE                             R18 R6
       43 LOADB                            R19 1
       44 CALL                             R11 8 -1
       45 RETURN                           R11 -1
       46 JUMPIFNOTEQKN                    R10 K7 [0] ; [+10]
       48 MOVE                             R11 R9
       49 MOVE                             R12 R1
       50 MOVE                             R13 R2
       51 MOVE                             R14 R3
       52 MOVE                             R15 R4
       53 MOVE                             R16 R5
       54 MOVE                             R17 R6
       55 CALL                             R11 6 -1
       56 RETURN                           R11 -1
       57 JUMPIFNOTEQKN                    R10 K8 [1] ; [+25]
       59 MOVE                             R11 R8
       60 JUMPIF                           R11 ; [+13]
       61 GETUPVAL                         R11 5
       62 GETTABLEKS                       R11 R11 K9 ["createScope"]
       64 JUMPIFNOT                        R4 ; [+4]
       65 GETTABLEKS                       R14 R4 K10 ["depth"]
       67 ORK                              R13 R14 K7 [0]
       68 JUMP                             ; [+1]
       69 LOADN                            R13 0
       70 ADDK                             R12 R13 K8 [1]
       71 MOVE                             R13 R6
       72 MOVE                             R14 R4
       73 CALL                             R11 3 1
       74 MOVE                             R12 R9
       75 MOVE                             R13 R1
       76 MOVE                             R14 R2
       77 MOVE                             R15 R3
       78 MOVE                             R16 R11
       79 MOVE                             R17 R5
       80 MOVE                             R18 R6
       81 CALL                             R12 6 -1
       82 RETURN                           R12 -1
       83 GETUPVAL                         R11 4
       84 GETTABLEKS                       R11 R11 K11 ["mountImmediate"]
       86 MOVE                             R12 R9
       87 MOVE                             R13 R1
       88 MOVE                             R14 R2
       89 MOVE                             R15 R3
       90 MOVE                             R16 R4
       91 MOVE                             R17 R5
       92 MOVE                             R18 R6
       93 CALL                             R11 7 -1
       94 RETURN                           R11 -1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["scheduled"]
        2 JUMPIF                           R1 ; [+10]
        3 LOADB                            R1 1
        4 SETTABLEKS                       R1 R0 K0 ["scheduled"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R3 R0 K1 ["depth"]
        9 MOVE                             R4 R0
       10 NAMECALL                         R1 R1 K2 ["enqueue"]
       12 CALL                             R1 3 0
       13 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["visit"]
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["visit"]
        5 GETUPVAL                         R2 0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0
        8 GETTABLEKS                       R1 R0 K1 ["alive"]
       10 JUMPIFEQKNIL                     R1 ; [+8]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K2 ["visitHandle"]
       15 MOVE                             R2 R0
       16 GETUPVAL                         R3 0
       17 CALL                             R1 2 0
       18 RETURN                           R0 0
       19 GETTABLEKS                       R1 R0 K3 ["effects"]
       21 JUMPIFNOT                        R1 ; [+8]
       22 LOADB                            R1 0
       23 SETTABLEKS                       R1 R0 K4 ["scheduled"]
       25 GETUPVAL                         R1 2
       26 GETTABLEKS                       R1 R1 K5 ["flushScope"]
       28 MOVE                             R2 R0
       29 CALL                             R1 1 0
       30 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["alive"]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["unmountHandle"]
        7 GETUPVAL                         R1 0
        8 GETUPVAL                         R2 2
        9 CALL                             R0 2 0
       10 GETUPVAL                         R0 3
       11 NAMECALL                         R0 R0 K2 ["stop"]
       13 CALL                             R0 1 0
       14 GETUPVAL                         R0 3
       15 LOADNIL                          R1
       16 SETTABLEKS                       R1 R0 K3 ["_rootHandle"]
       18 RETURN                           R0 0

PROTO_4:
        0 LOADNIL                          R3
        1 NEWCLOSURE                       R4 P0
        2 CAPTURE                          REF R3
        3 GETUPVAL                         R5 0
        4 GETTABLEKS                       R5 R5 K0 ["createHandle"]
        6 LOADN                            R6 0
        7 LOADNIL                          R7
        8 MOVE                             R8 R2
        9 LOADN                            R9 0
       10 MOVE                             R10 R4
       11 CALL                             R5 5 1
       12 GETUPVAL                         R6 1
       13 MOVE                             R7 R0
       14 CALL                             R6 1 1
       15 SETTABLEKS                       R6 R5 K1 ["mountFn"]
       17 SETTABLEKS                       R1 R5 K2 ["props"]
       19 GETUPVAL                         R6 2
       20 GETTABLEKS                       R6 R6 K3 ["new"]
       22 LOADK                            R7 K4 ["imperative-mount"]
       23 LOADN                            R8 1
       24 NEWCLOSURE                       R9 P1
       25 CAPTURE                          VAL R4
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          UPVAL U3
       28 CALL                             R6 3 1
       29 MOVE                             R3 R6
       30 SETTABLEKS                       R5 R3 K5 ["_rootHandle"]
       32 GETTABLEKS                       R6 R5 K6 ["scheduled"]
       34 JUMPIF                           R6 ; [+9]
       35 LOADB                            R6 1
       36 SETTABLEKS                       R6 R5 K6 ["scheduled"]
       38 GETTABLEKS                       R8 R5 K7 ["depth"]
       40 MOVE                             R9 R5
       41 NAMECALL                         R6 R3 K8 ["enqueue"]
       43 CALL                             R6 3 0
       44 NAMECALL                         R6 R3 K9 ["start"]
       46 CALL                             R6 1 0
       47 GETUPVAL                         R6 4
       48 GETTABLEKS                       R6 R6 K10 ["PRE_RENDER_FLUSH"]
       50 JUMPIFNOT                        R6 ; [+3]
       51 NAMECALL                         R6 R3 K11 ["enablePreRenderFlush"]
       53 CALL                             R6 1 0
       54 NEWCLOSURE                       R6 P2
       55 CAPTURE                          VAL R5
       56 CAPTURE                          UPVAL U0
       57 CAPTURE                          VAL R4
       58 CAPTURE                          REF R3
       59 MOVE                             R7 R6
       60 MOVE                             R8 R3
       61 CLOSEUPVALS                      R3
       62 RETURN                           R7 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETIMPORT                        R1 K4 [require]
        7 GETTABLEKS                       R2 R0 K5 ["Debug"]
        9 CALL                             R1 1 1
       10 GETIMPORT                        R2 K4 [require]
       12 GETTABLEKS                       R3 R0 K6 ["data"]
       14 GETTABLEKS                       R3 R3 K7 ["WorkQueue"]
       16 CALL                             R2 1 1
       17 GETIMPORT                        R3 K4 [require]
       19 GETIMPORT                        R4 K1 [script]
       21 GETTABLEKS                       R4 R4 K8 ["Component"]
       23 CALL                             R3 1 1
       24 GETIMPORT                        R4 K4 [require]
       26 GETIMPORT                        R5 K1 [script]
       28 GETTABLEKS                       R5 R5 K9 ["Scope"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K4 [require]
       33 GETIMPORT                        R6 K1 [script]
       35 GETTABLEKS                       R6 R6 K10 ["Handle"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K4 [require]
       40 GETIMPORT                        R7 K1 [script]
       42 GETTABLEKS                       R7 R7 K11 ["runIf"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K4 [require]
       47 GETIMPORT                        R8 K1 [script]
       49 GETTABLEKS                       R8 R8 K12 ["runFor"]
       51 CALL                             R7 1 1
       52 GETIMPORT                        R8 K4 [require]
       54 GETIMPORT                        R9 K1 [script]
       56 GETTABLEKS                       R9 R9 K13 ["runPut"]
       58 CALL                             R8 1 1
       59 GETIMPORT                        R9 K4 [require]
       61 GETIMPORT                        R10 K1 [script]
       63 GETTABLEKS                       R10 R10 K14 ["runPortal"]
       65 CALL                             R9 1 1
       66 GETIMPORT                        R10 K4 [require]
       68 GETIMPORT                        R11 K1 [script]
       70 GETTABLEKS                       R11 R11 K15 ["runProvide"]
       72 CALL                             R10 1 1
       73 GETIMPORT                        R11 K4 [require]
       75 GETIMPORT                        R12 K1 [script]
       77 GETTABLEKS                       R12 R12 K16 ["runVirtualList"]
       79 CALL                             R11 1 1
       80 GETTABLEKS                       R12 R3 K17 ["getComponentMount"]
       82 GETTABLEKS                       R13 R3 K18 ["getComponentTier"]
       84 NEWTABLE                         R15 0 0
       86 DUPTABLE                         R16 K21 [{["__mode"] = "k"}]
       87 FASTCALL2                        SETMETATABLE R15 R16 ; [+3]
       89 GETIMPORT                        R14 K23 [setmetatable]
       91 CALL                             R14 2 1
       92 DUPCLOSURE                       R15 K24 [PROTO_0]
       93 CAPTURE                          VAL R12
       94 CAPTURE                          VAL R13
       95 CAPTURE                          VAL R14
       96 CAPTURE                          VAL R1
       97 CAPTURE                          VAL R5
       98 CAPTURE                          VAL R4
       99 DUPCLOSURE                       R16 K25 [PROTO_4]
      100 CAPTURE                          VAL R5
      101 CAPTURE                          VAL R12
      102 CAPTURE                          VAL R2
      103 CAPTURE                          VAL R4
      104 CAPTURE                          VAL R1
      105 DUPTABLE                         R17 K43 [{"createScope", "createLazyScope", "scopedEffect", "scopedReadEffect", "hydrateScope", "flushScope", "createHandle", "handleEffect", "handleReadEffect", "flushHandle", "unmountHandle", "visitHandle", "runIf", "runFor", "runPut", "runPortal", "runProvide", "runVirtualList", "schedule", "mountImmediate", "component", "getComponentTier", "mountComponent", "mountImperative"}]
      106 GETTABLEKS                       R18 R4 K26 ["createScope"]
      108 SETTABLEKS                       R18 R17 K26 ["createScope"]
      110 GETTABLEKS                       R18 R4 K27 ["createLazyScope"]
      112 SETTABLEKS                       R18 R17 K27 ["createLazyScope"]
      114 GETTABLEKS                       R18 R4 K28 ["scopedEffect"]
      116 SETTABLEKS                       R18 R17 K28 ["scopedEffect"]
      118 GETTABLEKS                       R18 R4 K29 ["scopedReadEffect"]
      120 SETTABLEKS                       R18 R17 K29 ["scopedReadEffect"]
      122 GETTABLEKS                       R18 R4 K30 ["hydrateScope"]
      124 SETTABLEKS                       R18 R17 K30 ["hydrateScope"]
      126 GETTABLEKS                       R18 R4 K31 ["flushScope"]
      128 SETTABLEKS                       R18 R17 K31 ["flushScope"]
      130 GETTABLEKS                       R18 R5 K32 ["createHandle"]
      132 SETTABLEKS                       R18 R17 K32 ["createHandle"]
      134 GETTABLEKS                       R18 R5 K33 ["handleEffect"]
      136 SETTABLEKS                       R18 R17 K33 ["handleEffect"]
      138 GETTABLEKS                       R18 R5 K34 ["handleReadEffect"]
      140 SETTABLEKS                       R18 R17 K34 ["handleReadEffect"]
      142 GETTABLEKS                       R18 R5 K35 ["flushHandle"]
      144 SETTABLEKS                       R18 R17 K35 ["flushHandle"]
      146 GETTABLEKS                       R18 R5 K36 ["unmountHandle"]
      148 SETTABLEKS                       R18 R17 K36 ["unmountHandle"]
      150 GETTABLEKS                       R18 R5 K37 ["visitHandle"]
      152 SETTABLEKS                       R18 R17 K37 ["visitHandle"]
      154 SETTABLEKS                       R6 R17 K11 ["runIf"]
      156 SETTABLEKS                       R7 R17 K12 ["runFor"]
      158 SETTABLEKS                       R8 R17 K13 ["runPut"]
      160 SETTABLEKS                       R9 R17 K14 ["runPortal"]
      162 SETTABLEKS                       R10 R17 K15 ["runProvide"]
      164 SETTABLEKS                       R11 R17 K16 ["runVirtualList"]
      166 GETTABLEKS                       R18 R5 K38 ["schedule"]
      168 SETTABLEKS                       R18 R17 K38 ["schedule"]
      170 GETTABLEKS                       R18 R5 K39 ["mountImmediate"]
      172 SETTABLEKS                       R18 R17 K39 ["mountImmediate"]
      174 GETTABLEKS                       R18 R3 K40 ["component"]
      176 SETTABLEKS                       R18 R17 K40 ["component"]
      178 SETTABLEKS                       R13 R17 K18 ["getComponentTier"]
      180 SETTABLEKS                       R15 R17 K41 ["mountComponent"]
      182 SETTABLEKS                       R16 R17 K42 ["mountImperative"]
      184 RETURN                           R17 1
