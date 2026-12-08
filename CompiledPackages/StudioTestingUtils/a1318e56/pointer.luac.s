PROTO_0:
        0 GETTABLEKS                       R3 R1 K0 ["applyInset"]
        2 JUMPIFNOT                        R3 ; [+6]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["withInset"]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 RETURN                           R2 1
        9 MOVE                             R2 R0
       10 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R3 R1 K0 ["position"]
        2 JUMPIFNOT                        R3 ; [+8]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["getPositionIn"]
        6 MOVE                             R3 R0
        7 GETTABLEKS                       R4 R1 K0 ["position"]
        9 CALL                             R2 2 1
       10 JUMP                             ; [+5]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K2 ["getCenter"]
       14 MOVE                             R3 R0
       15 CALL                             R2 1 1
       16 GETTABLEKS                       R4 R1 K3 ["applyInset"]
       18 JUMPIFNOT                        R4 ; [+6]
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K4 ["withInset"]
       22 MOVE                             R4 R2
       23 CALL                             R3 1 1
       24 RETURN                           R3 1
       25 MOVE                             R3 R2
       26 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["WaitForInputEventsProcessed"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R6 R0 K0 ["X"]
        3 GETTABLEKS                       R7 R0 K1 ["Y"]
        5 MOVE                             R8 R1
        6 MOVE                             R9 R2
        7 GETTABLEKS                       R10 R3 K2 ["window"]
        9 LOADN                            R11 0
       10 NAMECALL                         R4 R4 K3 ["SendMouseButtonEvent"]
       12 CALL                             R4 7 0
       13 GETUPVAL                         R4 0
       14 NAMECALL                         R4 R4 K4 ["WaitForInputEventsProcessed"]
       16 CALL                             R4 1 0
       17 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R4 R0 K0 ["X"]
        3 GETTABLEKS                       R5 R0 K1 ["Y"]
        5 GETTABLEKS                       R6 R1 K2 ["window"]
        7 NAMECALL                         R2 R2 K3 ["SendMouseMoveEvent"]
        9 CALL                             R2 4 0
       10 GETUPVAL                         R2 0
       11 NAMECALL                         R2 R2 K4 ["WaitForInputEventsProcessed"]
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R2 R1 K0 ["scrollIntoView"]
        2 JUMPIFEQKB                       R2 FALSE ; [+9]
        4 GETUPVAL                         R3 0
        5 MOVE                             R4 R0
        6 GETTABLEKS                       R5 R0 K1 ["Parent"]
        8 FASTPCALL                        pcall 3 ; [+2]
        9 GETIMPORT                        R2 K3 [pcall]
       11 CALL                             R2 3 0
       12 RETURN                           R0 0

PROTO_6:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R3 R2 K0 ["scrollIntoView"]
        6 JUMPIFEQKB                       R3 FALSE ; [+9]
        8 GETUPVAL                         R4 0
        9 MOVE                             R5 R0
       10 GETTABLEKS                       R6 R0 K1 ["Parent"]
       12 FASTPCALL                        pcall 3 ; [+2]
       13 GETIMPORT                        R3 K3 [pcall]
       15 CALL                             R3 3 0
       16 GETUPVAL                         R3 1
       17 NAMECALL                         R3 R3 K4 ["WaitForInputEventsProcessed"]
       19 CALL                             R3 1 0
       20 GETTABLEKS                       R5 R2 K5 ["position"]
       22 JUMPIFNOT                        R5 ; [+8]
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K6 ["getPositionIn"]
       26 MOVE                             R5 R0
       27 GETTABLEKS                       R6 R2 K5 ["position"]
       29 CALL                             R4 2 1
       30 JUMP                             ; [+5]
       31 GETUPVAL                         R4 2
       32 GETTABLEKS                       R4 R4 K7 ["getCenter"]
       34 MOVE                             R5 R0
       35 CALL                             R4 1 1
       36 GETTABLEKS                       R5 R2 K8 ["applyInset"]
       38 JUMPIFNOT                        R5 ; [+7]
       39 GETUPVAL                         R5 2
       40 GETTABLEKS                       R5 R5 K9 ["withInset"]
       42 MOVE                             R6 R4
       43 CALL                             R5 1 1
       44 MOVE                             R3 R5
       45 JUMP                             ; [+1]
       46 MOVE                             R3 R4
       47 GETUPVAL                         R4 1
       48 GETTABLEKS                       R6 R3 K10 ["X"]
       50 GETTABLEKS                       R7 R3 K11 ["Y"]
       52 GETTABLEKS                       R8 R2 K12 ["window"]
       54 NAMECALL                         R4 R4 K13 ["SendMouseMoveEvent"]
       56 CALL                             R4 4 0
       57 GETUPVAL                         R4 1
       58 NAMECALL                         R4 R4 K4 ["WaitForInputEventsProcessed"]
       60 CALL                             R4 1 0
       61 RETURN                           R0 0

PROTO_7:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R4 R2 K0 ["applyInset"]
        6 JUMPIFNOT                        R4 ; [+6]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K1 ["withInset"]
       10 MOVE                             R4 R0
       11 CALL                             R3 1 1
       12 JUMP                             ; [+1]
       13 MOVE                             R3 R0
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R6 R3 K2 ["X"]
       17 GETTABLEKS                       R7 R3 K3 ["Y"]
       19 GETTABLEKS                       R8 R2 K4 ["window"]
       21 NAMECALL                         R4 R4 K5 ["SendMouseMoveEvent"]
       23 CALL                             R4 4 0
       24 GETUPVAL                         R4 1
       25 NAMECALL                         R4 R4 K6 ["WaitForInputEventsProcessed"]
       27 CALL                             R4 1 0
       28 RETURN                           R0 0

PROTO_8:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R4 R2 K0 ["applyInset"]
        6 JUMPIFNOT                        R4 ; [+6]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K1 ["withInset"]
       10 MOVE                             R4 R0
       11 CALL                             R3 1 1
       12 JUMP                             ; [+1]
       13 MOVE                             R3 R0
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R6 R3 K2 ["X"]
       17 GETTABLEKS                       R7 R3 K3 ["Y"]
       19 LOADN                            R8 0
       20 LOADB                            R9 0
       21 GETTABLEKS                       R10 R2 K4 ["window"]
       23 LOADN                            R11 0
       24 NAMECALL                         R4 R4 K5 ["SendMouseButtonEvent"]
       26 CALL                             R4 7 0
       27 GETUPVAL                         R4 1
       28 NAMECALL                         R4 R4 K6 ["WaitForInputEventsProcessed"]
       30 CALL                             R4 1 0
       31 RETURN                           R0 0

PROTO_9:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+2]
        2 NEWTABLE                         R3 0 0
        4 GETTABLEKS                       R4 R3 K0 ["scrollIntoView"]
        6 JUMPIFEQKB                       R4 FALSE ; [+9]
        8 GETUPVAL                         R5 0
        9 MOVE                             R6 R0
       10 GETTABLEKS                       R7 R0 K1 ["Parent"]
       12 FASTPCALL                        pcall 3 ; [+2]
       13 GETIMPORT                        R4 K3 [pcall]
       15 CALL                             R4 3 0
       16 GETUPVAL                         R4 1
       17 NAMECALL                         R4 R4 K4 ["WaitForInputEventsProcessed"]
       19 CALL                             R4 1 0
       20 GETTABLEKS                       R6 R3 K5 ["position"]
       22 JUMPIFNOT                        R6 ; [+8]
       23 GETUPVAL                         R5 2
       24 GETTABLEKS                       R5 R5 K6 ["getPositionIn"]
       26 MOVE                             R6 R0
       27 GETTABLEKS                       R7 R3 K5 ["position"]
       29 CALL                             R5 2 1
       30 JUMP                             ; [+5]
       31 GETUPVAL                         R5 2
       32 GETTABLEKS                       R5 R5 K7 ["getCenter"]
       34 MOVE                             R6 R0
       35 CALL                             R5 1 1
       36 GETTABLEKS                       R6 R3 K8 ["applyInset"]
       38 JUMPIFNOT                        R6 ; [+7]
       39 GETUPVAL                         R6 2
       40 GETTABLEKS                       R6 R6 K9 ["withInset"]
       42 MOVE                             R7 R5
       43 CALL                             R6 1 1
       44 MOVE                             R4 R6
       45 JUMP                             ; [+1]
       46 MOVE                             R4 R5
       47 ADD                              R5 R4 R1
       48 LOADN                            R7 1
       49 GETTABLEKS                       R9 R3 K11 ["dragSteps"]
       51 ORK                              R8 R9 K10 [12]
       52 FASTCALL2                        MATH_MAX R7 R8 ; [+3]
       54 GETIMPORT                        R6 K14 [math.max]
       56 CALL                             R6 2 1
       57 GETUPVAL                         R7 1
       58 GETTABLEKS                       R9 R4 K15 ["X"]
       60 GETTABLEKS                       R10 R4 K16 ["Y"]
       62 GETTABLEKS                       R11 R3 K17 ["window"]
       64 NAMECALL                         R7 R7 K18 ["SendMouseMoveEvent"]
       66 CALL                             R7 4 0
       67 GETUPVAL                         R7 1
       68 NAMECALL                         R7 R7 K4 ["WaitForInputEventsProcessed"]
       70 CALL                             R7 1 0
       71 GETUPVAL                         R7 1
       72 GETTABLEKS                       R9 R4 K15 ["X"]
       74 GETTABLEKS                       R10 R4 K16 ["Y"]
       76 LOADN                            R11 0
       77 LOADB                            R12 1
       78 GETTABLEKS                       R13 R3 K17 ["window"]
       80 LOADN                            R14 0
       81 NAMECALL                         R7 R7 K19 ["SendMouseButtonEvent"]
       83 CALL                             R7 7 0
       84 GETUPVAL                         R7 1
       85 NAMECALL                         R7 R7 K4 ["WaitForInputEventsProcessed"]
       87 CALL                             R7 1 0
       88 LOADN                            R9 1
       89 MOVE                             R7 R6
       90 LOADN                            R8 1
       91 FORNPREP                         R7
       92 MOVE                             R12 R5
       93 DIV                              R13 R9 R6
       94 NAMECALL                         R10 R4 K20 ["Lerp"]
       96 CALL                             R10 3 1
       97 GETUPVAL                         R11 1
       98 GETTABLEKS                       R13 R10 K15 ["X"]
      100 GETTABLEKS                       R14 R10 K16 ["Y"]
      102 GETTABLEKS                       R15 R3 K17 ["window"]
      104 NAMECALL                         R11 R11 K18 ["SendMouseMoveEvent"]
      106 CALL                             R11 4 0
      107 GETUPVAL                         R11 1
      108 NAMECALL                         R11 R11 K4 ["WaitForInputEventsProcessed"]
      110 CALL                             R11 1 0
      111 FORNLOOP                         R7
      112 GETUPVAL                         R7 1
      113 GETTABLEKS                       R9 R5 K15 ["X"]
      115 GETTABLEKS                       R10 R5 K16 ["Y"]
      117 GETTABLEKS                       R11 R3 K17 ["window"]
      119 NAMECALL                         R7 R7 K18 ["SendMouseMoveEvent"]
      121 CALL                             R7 4 0
      122 GETUPVAL                         R7 1
      123 NAMECALL                         R7 R7 K4 ["WaitForInputEventsProcessed"]
      125 CALL                             R7 1 0
      126 GETUPVAL                         R7 1
      127 GETTABLEKS                       R9 R5 K15 ["X"]
      129 GETTABLEKS                       R10 R5 K16 ["Y"]
      131 LOADN                            R11 0
      132 LOADB                            R12 0
      133 GETTABLEKS                       R13 R3 K17 ["window"]
      135 LOADN                            R14 0
      136 NAMECALL                         R7 R7 K19 ["SendMouseButtonEvent"]
      138 CALL                             R7 7 0
      139 GETUPVAL                         R7 1
      140 NAMECALL                         R7 R7 K4 ["WaitForInputEventsProcessed"]
      142 CALL                             R7 1 0
      143 RETURN                           R0 0

PROTO_10:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+2]
        2 NEWTABLE                         R3 0 0
        4 GETTABLEKS                       R5 R3 K0 ["applyInset"]
        6 JUMPIFNOT                        R5 ; [+6]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K1 ["withInset"]
       10 MOVE                             R5 R0
       11 CALL                             R4 1 1
       12 JUMP                             ; [+1]
       13 MOVE                             R4 R0
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R7 R4 K2 ["X"]
       17 GETTABLEKS                       R8 R4 K3 ["Y"]
       19 MOVE                             R9 R1
       20 GETTABLEKS                       R10 R3 K4 ["window"]
       22 NAMECALL                         R5 R5 K5 ["SendMouseWheelEvent"]
       24 CALL                             R5 5 0
       25 GETUPVAL                         R5 1
       26 NAMECALL                         R5 R5 K6 ["WaitForInputEventsProcessed"]
       28 CALL                             R5 1 0
       29 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["VirtualInputManager"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K7 [script]
       11 GETTABLEKS                       R2 R2 K8 ["Parent"]
       13 GETTABLEKS                       R2 R2 K9 ["geometry"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETIMPORT                        R3 K7 [script]
       20 GETTABLEKS                       R3 R3 K8 ["Parent"]
       22 GETTABLEKS                       R3 R3 K10 ["scrollIntoView"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETIMPORT                        R4 K7 [script]
       29 GETTABLEKS                       R4 R4 K8 ["Parent"]
       31 GETTABLEKS                       R4 R4 K11 ["types"]
       33 CALL                             R3 1 1
       34 NEWTABLE                         R4 8 0
       36 DUPCLOSURE                       R5 K12 [PROTO_0]
       37 CAPTURE                          VAL R1
       38 DUPCLOSURE                       R6 K13 [PROTO_1]
       39 CAPTURE                          VAL R1
       40 DUPCLOSURE                       R7 K14 [PROTO_2]
       41 CAPTURE                          VAL R0
       42 DUPCLOSURE                       R8 K15 [PROTO_3]
       43 CAPTURE                          VAL R0
       44 DUPCLOSURE                       R9 K16 [PROTO_4]
       45 CAPTURE                          VAL R0
       46 DUPCLOSURE                       R10 K17 [PROTO_5]
       47 CAPTURE                          VAL R2
       48 DUPCLOSURE                       R11 K18 [PROTO_6]
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R0
       51 CAPTURE                          VAL R1
       52 SETTABLEKS                       R11 R4 K19 ["hoverElement"]
       54 DUPCLOSURE                       R11 K20 [PROTO_7]
       55 CAPTURE                          VAL R1
       56 CAPTURE                          VAL R0
       57 SETTABLEKS                       R11 R4 K21 ["moveMouse"]
       59 DUPCLOSURE                       R11 K22 [PROTO_8]
       60 CAPTURE                          VAL R1
       61 CAPTURE                          VAL R0
       62 SETTABLEKS                       R11 R4 K23 ["mouseUpAt"]
       64 DUPCLOSURE                       R11 K24 [PROTO_9]
       65 CAPTURE                          VAL R2
       66 CAPTURE                          VAL R0
       67 CAPTURE                          VAL R1
       68 SETTABLEKS                       R11 R4 K25 ["dragElementBy"]
       70 DUPCLOSURE                       R11 K26 [PROTO_10]
       71 CAPTURE                          VAL R1
       72 CAPTURE                          VAL R0
       73 SETTABLEKS                       R11 R4 K27 ["scrollWheel"]
       75 RETURN                           R4 1
