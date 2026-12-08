PROTO_0:
        0 LOADK                            R3 K0 [0.1]
        1 LOADN                            R4 1
        2 FASTCALL3                        MATH_CLAMP R0 R3 R4
        4 MOVE                             R2 R0
        5 GETIMPORT                        R1 K3 [math.clamp]
        7 CALL                             R1 3 1
        8 RETURN                           R1 1

PROTO_1:
        0 LOADNIL                          R1
        1 MOVE                             R2 R0
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETTABLEKS                       R7 R6 K0 ["position"]
        7 JUMPIFNOT                        R7 ; [+34]
        8 GETTABLEKS                       R7 R6 K1 ["size"]
       10 JUMPIFNOT                        R7 ; [+31]
       11 GETIMPORT                        R7 K4 [Rect.new]
       13 GETTABLEKS                       R8 R6 K0 ["position"]
       15 GETTABLEKS                       R10 R6 K0 ["position"]
       17 GETIMPORT                        R11 K6 [Vector2.new]
       19 GETTABLEKS                       R12 R6 K1 ["size"]
       21 GETTABLEKS                       R12 R12 K7 ["X"]
       23 GETTABLEKS                       R14 R6 K1 ["size"]
       25 GETTABLEKS                       R14 R14 K8 ["Y"]
       27 MINUS                            R13 R14
       28 CALL                             R11 2 1
       29 ADD                              R9 R10 R11
       30 CALL                             R7 2 1
       31 JUMPIFNOTEQKNIL                  R1 ; [+3]
       33 MOVE                             R1 R7
       34 JUMP                             ; [+7]
       35 GETUPVAL                         R8 0
       36 GETTABLEKS                       R8 R8 K9 ["union"]
       38 MOVE                             R9 R1
       39 MOVE                             R10 R7
       40 CALL                             R8 2 1
       41 MOVE                             R1 R8
       42 FORGLOOP                         R2 2 ; [-38]
       44 JUMPIFNOTEQKNIL                  R1 ; [+9]
       46 GETIMPORT                        R2 K4 [Rect.new]
       48 LOADN                            R3 0
       49 LOADN                            R4 0
       50 LOADN                            R5 0
       51 LOADN                            R6 0
       52 CALL                             R2 4 -1
       53 RETURN                           R2 -1
       54 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["nodeRenderInfoDispatcher"]
        3 GETTABLEKS                       R1 R1 K1 ["observeMap"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 LOADNIL                          R2
        8 MOVE                             R3 R1
        9 LOADNIL                          R4
       10 LOADNIL                          R5
       11 FORGPREP                         R3
       12 GETTABLEKS                       R8 R7 K2 ["isSelected"]
       14 JUMPIFNOT                        R8 ; [+31]
       15 GETIMPORT                        R8 K5 [Rect.new]
       17 GETTABLEKS                       R9 R7 K6 ["position"]
       19 GETTABLEKS                       R11 R7 K6 ["position"]
       21 GETIMPORT                        R12 K8 [Vector2.new]
       23 GETTABLEKS                       R13 R7 K9 ["size"]
       25 GETTABLEKS                       R13 R13 K10 ["X"]
       27 GETTABLEKS                       R15 R7 K9 ["size"]
       29 GETTABLEKS                       R15 R15 K11 ["Y"]
       31 MINUS                            R14 R15
       32 CALL                             R12 2 1
       33 ADD                              R10 R11 R12
       34 CALL                             R8 2 1
       35 JUMPIFNOTEQKNIL                  R2 ; [+3]
       37 MOVE                             R2 R8
       38 JUMP                             ; [+7]
       39 GETUPVAL                         R9 1
       40 GETTABLEKS                       R9 R9 K12 ["union"]
       42 MOVE                             R10 R2
       43 MOVE                             R11 R8
       44 CALL                             R9 2 1
       45 MOVE                             R2 R9
       46 FORGLOOP                         R3 2 ; [-35]
       48 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["nodeRenderInfoDispatcher"]
        3 GETTABLEKS                       R1 R1 K1 ["observeMap"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 1
        8 MOVE                             R3 R1
        9 CALL                             R2 1 -1
       10 RETURN                           R2 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["initialViewportPosition"]
        6 JUMPIF                           R1 ; [+3]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K2 ["Min"]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K2 ["initialZoomRatio"]
        6 ORK                              R2 R3 K1 [1]
        7 LOADK                            R5 K3 [0.1]
        8 LOADN                            R6 1
        9 FASTCALL3                        MATH_CLAMP R2 R5 R6
       11 MOVE                             R4 R2
       12 GETIMPORT                        R3 K6 [math.clamp]
       14 CALL                             R3 3 1
       15 MOVE                             R1 R3
       16 CALL                             R0 1 -1
       17 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 GETIMPORT                        R1 K3 [Vector2.zero]
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 2
        7 MOVE                             R4 R0
        8 CALL                             R3 1 1
        9 GETTABLEKS                       R5 R3 K1 ["X"]
       11 DIVK                             R4 R5 K0 [2]
       12 GETTABLEKS                       R6 R3 K2 ["Y"]
       14 DIVK                             R5 R6 K0 [2]
       15 GETIMPORT                        R6 K5 [Rect.new]
       17 GETTABLEKS                       R8 R2 K1 ["X"]
       19 SUB                              R7 R8 R4
       20 GETTABLEKS                       R9 R2 K2 ["Y"]
       22 SUB                              R8 R9 R5
       23 GETTABLEKS                       R10 R2 K1 ["X"]
       25 ADD                              R9 R10 R4
       26 GETTABLEKS                       R11 R2 K2 ["Y"]
       28 ADD                              R10 R11 R5
       29 CALL                             R6 4 1
       30 GETUPVAL                         R7 3
       31 GETTABLEKS                       R7 R7 K6 ["computeZoomedRect"]
       33 MOVE                             R8 R6
       34 MOVE                             R9 R1
       35 CALL                             R7 2 -1
       36 RETURN                           R7 -1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Experimental"]
        3 GETTABLEKS                       R0 R0 K1 ["createComputed"]
        5 NEWCLOSURE                       R1 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K0 ["union"]
        9 MOVE                             R4 R1
       10 MOVE                             R5 R2
       11 CALL                             R3 2 -1
       12 RETURN                           R3 -1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Experimental"]
        3 GETTABLEKS                       R0 R0 K1 ["createComputed"]
        5 NEWCLOSURE                       R1 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CALL                             R0 1 -1
       10 RETURN                           R0 -1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFEQKNIL                     R0 ; [+8]
        5 NAMECALL                         R1 R0 K1 ["Disconnect"]
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 LOADNIL                          R2
       10 SETTABLEKS                       R2 R1 K0 ["current"]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K0 ["current"]
       15 JUMPIFEQKNIL                     R1 ; [+16]
       17 GETUPVAL                         R2 2
       18 MOVE                             R3 R1
       19 CALL                             R2 1 0
       20 GETUPVAL                         R2 1
       21 LOADNIL                          R3
       22 SETTABLEKS                       R3 R2 K0 ["current"]
       24 GETUPVAL                         R2 3
       25 LOADB                            R3 0
       26 SETTABLEKS                       R3 R2 K0 ["current"]
       28 GETUPVAL                         R2 4
       29 LOADNIL                          R3
       30 SETTABLEKS                       R3 R2 K0 ["current"]
       32 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R4 0
        1 GETIMPORT                        R5 K2 [Vector2.new]
        3 LOADN                            R6 1
        4 LOADN                            R7 -1
        5 CALL                             R5 2 1
        6 MUL                              R3 R4 R5
        7 GETUPVAL                         R4 1
        8 DIV                              R2 R3 R4
        9 ADD                              R1 R0 R2
       10 GETUPVAL                         R5 0
       11 GETIMPORT                        R6 K2 [Vector2.new]
       13 LOADN                            R7 1
       14 LOADN                            R8 -1
       15 CALL                             R6 2 1
       16 MUL                              R4 R5 R6
       17 GETUPVAL                         R5 2
       18 DIV                              R3 R4 R5
       19 ADD                              R2 R0 R3
       20 SUB                              R4 R1 R2
       21 ADD                              R3 R0 R4
       22 RETURN                           R3 1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOTEQKNIL                  R1 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R2 1
        7 LOADB                            R3 0
        8 CALL                             R2 1 1
        9 SUB                              R3 R1 R2
       10 LOADNIL                          R4
       11 FASTCALL1                        MATH_ABS R3 ; [+3]
       12 MOVE                             R6 R3
       13 GETIMPORT                        R5 K3 [math.abs]
       15 CALL                             R5 1 1
       16 LOADK                            R6 K4 [0.001]
       17 JUMPIFNOTLT                      R5 R6 ; [+15]
       19 MOVE                             R4 R1
       20 GETUPVAL                         R5 0
       21 LOADNIL                          R6
       22 SETTABLEKS                       R6 R5 K0 ["current"]
       24 GETUPVAL                         R5 2
       25 LOADB                            R6 0
       26 SETTABLEKS                       R6 R5 K0 ["current"]
       28 GETUPVAL                         R5 3
       29 LOADNIL                          R6
       30 SETTABLEKS                       R6 R5 K0 ["current"]
       32 JUMP                             ; [+8]
       33 MULK                             R7 R0 K6 [-50]
       34 FASTCALL1                        MATH_EXP R7 ; [+2]
       35 GETIMPORT                        R6 K8 [math.exp]
       37 CALL                             R6 1 1
       38 SUBRK                            R5 K5 [1] R6
       39 MUL                              R6 R3 R5
       40 ADD                              R4 R2 R6
       41 LOADNIL                          R5
       42 GETUPVAL                         R6 2
       43 GETTABLEKS                       R6 R6 K0 ["current"]
       45 JUMPIFNOT                        R6 ; [+9]
       46 GETUPVAL                         R6 4
       47 GETTABLEKS                       R6 R6 K0 ["current"]
       49 JUMPIFEQKNIL                     R6 ; [+13]
       51 MOVE                             R7 R6
       52 CALL                             R7 0 1
       53 MOVE                             R5 R7
       54 JUMP                             ; [+8]
       55 GETUPVAL                         R6 3
       56 GETTABLEKS                       R6 R6 K0 ["current"]
       58 JUMPIFEQKNIL                     R6 ; [+4]
       60 GETUPVAL                         R6 3
       61 GETTABLEKS                       R5 R6 K0 ["current"]
       63 JUMPIFEQKNIL                     R5 ; [+7]
       65 GETUPVAL                         R6 5
       66 NEWCLOSURE                       R7 P0
       67 CAPTURE                          REF R5
       68 CAPTURE                          VAL R2
       69 CAPTURE                          REF R4
       70 CALL                             R6 1 0
       71 GETUPVAL                         R6 6
       72 MOVE                             R7 R4
       73 CALL                             R6 1 0
       74 GETUPVAL                         R6 0
       75 GETTABLEKS                       R6 R6 K0 ["current"]
       77 JUMPIFNOTEQKNIL                  R6 ; [+53]
       79 LOADK                            R6 K9 [0.1]
       80 JUMPIFLT                         R4 R6 ; [+4]
       82 LOADN                            R6 1
       83 JUMPIFNOTLT                      R6 R4 ; [+15]
       85 GETUPVAL                         R6 0
       86 MOVE                             R8 R4
       87 LOADK                            R11 K9 [0.1]
       88 LOADN                            R12 1
       89 FASTCALL3                        MATH_CLAMP R8 R11 R12
       91 MOVE                             R10 R8
       92 GETIMPORT                        R9 K11 [math.clamp]
       94 CALL                             R9 3 1
       95 MOVE                             R7 R9
       96 SETTABLEKS                       R7 R6 K0 ["current"]
       98 JUMP                             ; [+32]
       99 GETUPVAL                         R6 7
      100 GETTABLEKS                       R6 R6 K0 ["current"]
      102 JUMPIFEQKNIL                     R6 ; [+8]
      104 NAMECALL                         R7 R6 K12 ["Disconnect"]
      106 CALL                             R7 1 0
      107 GETUPVAL                         R7 7
      108 LOADNIL                          R8
      109 SETTABLEKS                       R8 R7 K0 ["current"]
      111 GETUPVAL                         R7 0
      112 GETTABLEKS                       R7 R7 K0 ["current"]
      114 JUMPIFEQKNIL                     R7 ; [+16]
      116 GETUPVAL                         R8 6
      117 MOVE                             R9 R7
      118 CALL                             R8 1 0
      119 GETUPVAL                         R8 0
      120 LOADNIL                          R9
      121 SETTABLEKS                       R9 R8 K0 ["current"]
      123 GETUPVAL                         R8 2
      124 LOADB                            R9 0
      125 SETTABLEKS                       R9 R8 K0 ["current"]
      127 GETUPVAL                         R8 3
      128 LOADNIL                          R9
      129 SETTABLEKS                       R9 R8 K0 ["current"]
      131 CLOSEUPVALS                      R4
      132 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOTEQKNIL                  R0 ; [+9]
        5 GETUPVAL                         R0 0
        6 GETUPVAL                         R1 1
        7 GETUPVAL                         R3 2
        8 NAMECALL                         R1 R1 K1 ["Connect"]
       10 CALL                             R1 2 1
       11 SETTABLEKS                       R1 R0 K0 ["current"]
       13 RETURN                           R0 0

PROTO_18:
        0 LOADNIL                          R3
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R5 R0
        3 GETIMPORT                        R4 K1 [type]
        5 CALL                             R4 1 1
        6 JUMPIFNOTEQKS                    R4 K2 ["function"] ; [+13]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K3 ["current"]
       11 JUMPIF                           R4 ; [+3]
       12 GETUPVAL                         R4 1
       13 LOADB                            R5 0
       14 CALL                             R4 1 1
       15 MOVE                             R5 R0
       16 MOVE                             R6 R4
       17 CALL                             R5 1 1
       18 MOVE                             R3 R5
       19 JUMP                             ; [+1]
       20 MOVE                             R3 R0
       21 GETUPVAL                         R4 0
       22 SETTABLEKS                       R3 R4 K3 ["current"]
       24 GETUPVAL                         R4 2
       25 JUMPIFEQKB                       R1 TRUE ; [+2]
       27 LOADB                            R5 0 +1
       28 LOADB                            R5 1
       29 SETTABLEKS                       R5 R4 K3 ["current"]
       31 GETUPVAL                         R4 3
       32 SETTABLEKS                       R2 R4 K3 ["current"]
       34 GETUPVAL                         R4 4
       35 GETTABLEKS                       R4 R4 K3 ["current"]
       37 JUMPIFNOTEQKNIL                  R4 ; [+9]
       39 GETUPVAL                         R4 4
       40 GETUPVAL                         R5 5
       41 GETUPVAL                         R7 6
       42 NAMECALL                         R5 R5 K4 ["Connect"]
       44 CALL                             R5 2 1
       45 SETTABLEKS                       R5 R4 K3 ["current"]
       47 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 LOADN                            R1 0
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 LOADK                            R1 K1 ["Playing"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_23:
        0 GETUPVAL                         R2 0
        1 ADD                              R1 R0 R2
        2 RETURN                           R1 1

PROTO_24:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 0
        2 CALL                             R1 1 1
        3 JUMPIFEQKS                       R1 K0 ["Playing"] ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 1
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          VAL R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 NAMECALL                         R0 R0 K0 ["Connect"]
       11 CALL                             R0 2 1
       12 NEWCLOSURE                       R1 P1
       13 CAPTURE                          VAL R0
       14 RETURN                           R1 1

PROTO_27:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 LOADB                            R4 0
        3 CALL                             R3 1 1
        4 DIV                              R1 R2 R3
        5 GETTABLEKS                       R4 R0 K0 ["X"]
        7 GETTABLEKS                       R5 R1 K0 ["X"]
        9 ADD                              R2 R4 R5
       10 GETTABLEKS                       R4 R0 K1 ["Y"]
       12 GETTABLEKS                       R5 R1 K1 ["Y"]
       14 SUB                              R3 R4 R5
       15 GETIMPORT                        R4 K4 [Vector2.new]
       17 MOVE                             R5 R2
       18 MOVE                             R6 R3
       19 CALL                             R4 2 -1
       20 RETURN                           R4 -1

PROTO_28:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R4 0
        1 GETIMPORT                        R5 K2 [Vector2.new]
        3 LOADN                            R6 1
        4 LOADN                            R7 -1
        5 CALL                             R5 2 1
        6 MUL                              R3 R4 R5
        7 GETUPVAL                         R4 1
        8 DIV                              R2 R3 R4
        9 ADD                              R1 R0 R2
       10 GETUPVAL                         R5 0
       11 GETIMPORT                        R6 K2 [Vector2.new]
       13 LOADN                            R7 1
       14 LOADN                            R8 -1
       15 CALL                             R6 2 1
       16 MUL                              R4 R5 R6
       17 GETUPVAL                         R5 2
       18 DIV                              R3 R4 R5
       19 ADD                              R2 R0 R3
       20 SUB                              R4 R1 R2
       21 ADD                              R3 R0 R4
       22 RETURN                           R3 1

PROTO_30:
        0 GETUPVAL                         R2 0
        1 LOADB                            R3 0
        2 CALL                             R2 1 1
        3 ADDK                             R5 R0 K0 [1]
        4 MUL                              R4 R2 R5
        5 LOADK                            R7 K1 [0.1]
        6 LOADN                            R8 1
        7 FASTCALL3                        MATH_CLAMP R4 R7 R8
        9 MOVE                             R6 R4
       10 GETIMPORT                        R5 K4 [math.clamp]
       12 CALL                             R5 3 1
       13 MOVE                             R3 R5
       14 JUMPIFEQKNIL                     R1 ; [+7]
       16 GETUPVAL                         R4 1
       17 NEWCLOSURE                       R5 P0
       18 CAPTURE                          VAL R1
       19 CAPTURE                          VAL R2
       20 CAPTURE                          VAL R3
       21 CALL                             R4 1 0
       22 GETUPVAL                         R4 2
       23 MOVE                             R5 R3
       24 CALL                             R4 1 0
       25 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 1
        3 MOVE                             R1 R0
        4 JUMPIF                           R1 ; [+3]
        5 GETUPVAL                         R1 1
        6 LOADB                            R2 0
        7 CALL                             R1 1 1
        8 GETTABLEKS                       R2 R1 K0 ["Width"]
       10 JUMPIFEQKN                       R2 K1 [0] ; [+5]
       12 GETTABLEKS                       R2 R1 K2 ["Height"]
       14 JUMPIFNOTEQKN                    R2 K1 [0] ; [+2]
       16 RETURN                           R0 0
       17 GETUPVAL                         R2 2
       18 GETTABLEKS                       R2 R2 K3 ["addPadding"]
       20 MOVE                             R3 R1
       21 LOADN                            R4 20
       22 CALL                             R2 2 1
       23 GETUPVAL                         R3 3
       24 LOADB                            R4 0
       25 CALL                             R3 1 1
       26 GETTABLEKS                       R5 R3 K4 ["X"]
       28 GETTABLEKS                       R6 R2 K0 ["Width"]
       30 DIV                              R4 R5 R6
       31 GETTABLEKS                       R6 R3 K5 ["Y"]
       33 GETTABLEKS                       R7 R2 K2 ["Height"]
       35 DIV                              R5 R6 R7
       36 FASTCALL2                        MATH_MIN R4 R5 ; [+5]
       38 MOVE                             R7 R4
       39 MOVE                             R8 R5
       40 GETIMPORT                        R6 K8 [math.min]
       42 CALL                             R6 2 1
       43 GETTABLEKS                       R8 R1 K9 ["Min"]
       45 GETTABLEKS                       R8 R8 K4 ["X"]
       47 GETTABLEKS                       R10 R1 K0 ["Width"]
       49 DIVK                             R9 R10 K10 [2]
       50 ADD                              R7 R8 R9
       51 GETTABLEKS                       R9 R1 K9 ["Min"]
       53 GETTABLEKS                       R9 R9 K5 ["Y"]
       55 GETTABLEKS                       R11 R1 K2 ["Height"]
       57 DIVK                             R10 R11 K10 [2]
       58 ADD                              R8 R9 R10
       59 GETUPVAL                         R9 4
       60 LOADK                            R12 K11 [0.1]
       61 LOADN                            R13 1
       62 FASTCALL3                        MATH_CLAMP R6 R12 R13
       64 MOVE                             R11 R6
       65 GETIMPORT                        R10 K13 [math.clamp]
       67 CALL                             R10 3 1
       68 CALL                             R9 1 0
       69 GETUPVAL                         R9 5
       70 GETIMPORT                        R10 K16 [Vector2.new]
       72 MOVE                             R11 R7
       73 MOVE                             R12 R8
       74 CALL                             R10 2 -1
       75 CALL                             R9 -1 0
       76 RETURN                           R0 0

PROTO_32:
        0 DUPTABLE                         R0 K18 [{"observeRenderedGraphRect", "observeSelectionRect", "observeViewportRect", "observeViewportPosition", "observeZoomRatio", "observeHintIsDragging", "observeElapsedTime", "observeFlowMode", "setAbsoluteSize", "panViewport", "zoomViewport", "setZoomRatio", "setViewportPosition", "frameSelection", "setHintIsDragging", "setZoomRatioTarget", "setCursorOffsetProvider", "setFlowMode"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["observeRenderedGraphRect"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["observeSelectionRect"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["observeViewportRect"]
       10 GETUPVAL                         R1 3
       11 SETTABLEKS                       R1 R0 K3 ["observeViewportPosition"]
       13 GETUPVAL                         R1 4
       14 SETTABLEKS                       R1 R0 K4 ["observeZoomRatio"]
       16 GETUPVAL                         R1 5
       17 SETTABLEKS                       R1 R0 K5 ["observeHintIsDragging"]
       19 GETUPVAL                         R1 6
       20 SETTABLEKS                       R1 R0 K6 ["observeElapsedTime"]
       22 GETUPVAL                         R1 7
       23 SETTABLEKS                       R1 R0 K7 ["observeFlowMode"]
       25 GETUPVAL                         R1 8
       26 SETTABLEKS                       R1 R0 K8 ["setAbsoluteSize"]
       28 GETUPVAL                         R1 9
       29 SETTABLEKS                       R1 R0 K9 ["panViewport"]
       31 GETUPVAL                         R1 10
       32 SETTABLEKS                       R1 R0 K10 ["zoomViewport"]
       34 GETUPVAL                         R1 11
       35 SETTABLEKS                       R1 R0 K11 ["setZoomRatio"]
       37 GETUPVAL                         R1 12
       38 SETTABLEKS                       R1 R0 K12 ["setViewportPosition"]
       40 GETUPVAL                         R1 13
       41 SETTABLEKS                       R1 R0 K13 ["frameSelection"]
       43 GETUPVAL                         R1 14
       44 SETTABLEKS                       R1 R0 K14 ["setHintIsDragging"]
       46 GETUPVAL                         R1 15
       47 SETTABLEKS                       R1 R0 K15 ["setZoomRatioTarget"]
       49 GETUPVAL                         R1 16
       50 SETTABLEKS                       R1 R0 K16 ["setCursorOffsetProvider"]
       52 GETUPVAL                         R1 17
       53 SETTABLEKS                       R1 R0 K17 ["setFlowMode"]
       55 RETURN                           R0 1

PROTO_33:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R2 R0 K2 ["initialGraphRect"]
        9 JUMPIF                           R2 ; [+7]
       10 GETIMPORT                        R2 K5 [Rect.new]
       12 GETIMPORT                        R3 K8 [Vector2.zero]
       14 GETIMPORT                        R4 K8 [Vector2.zero]
       16 CALL                             R2 2 1
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R3 R3 K9 ["useMemo"]
       20 NEWCLOSURE                       R4 P0
       21 CAPTURE                          UPVAL U2
       22 CAPTURE                          VAL R1
       23 CAPTURE                          UPVAL U3
       24 NEWTABLE                         R5 0 1
       26 GETTABLEKS                       R6 R1 K10 ["nodeRenderInfoDispatcher"]
       28 GETTABLEKS                       R6 R6 K11 ["observeMap"]
       30 SETLIST                          R5 R6 1 [1]
       32 CALL                             R3 2 1
       33 GETUPVAL                         R4 0
       34 GETTABLEKS                       R4 R4 K9 ["useMemo"]
       36 NEWCLOSURE                       R5 P1
       37 CAPTURE                          UPVAL U2
       38 CAPTURE                          VAL R1
       39 CAPTURE                          UPVAL U4
       40 NEWTABLE                         R6 0 1
       42 GETTABLEKS                       R7 R1 K10 ["nodeRenderInfoDispatcher"]
       44 GETTABLEKS                       R7 R7 K11 ["observeMap"]
       46 SETLIST                          R6 R7 1 [1]
       48 CALL                             R4 2 1
       49 GETUPVAL                         R5 0
       50 GETTABLEKS                       R5 R5 K9 ["useMemo"]
       52 NEWCLOSURE                       R6 P2
       53 CAPTURE                          UPVAL U2
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R2
       56 NEWTABLE                         R7 0 0
       58 CALL                             R5 2 2
       59 GETUPVAL                         R7 0
       60 GETTABLEKS                       R7 R7 K9 ["useMemo"]
       62 NEWCLOSURE                       R8 P3
       63 CAPTURE                          UPVAL U2
       64 CAPTURE                          VAL R0
       65 NEWTABLE                         R9 0 0
       67 CALL                             R7 2 2
       68 GETUPVAL                         R9 0
       69 GETTABLEKS                       R9 R9 K9 ["useMemo"]
       71 DUPCLOSURE                       R10 K12 [PROTO_8]
       72 CAPTURE                          UPVAL U2
       73 NEWTABLE                         R11 0 0
       75 CALL                             R9 2 2
       76 GETUPVAL                         R11 0
       77 GETTABLEKS                       R11 R11 K9 ["useMemo"]
       79 DUPCLOSURE                       R12 K13 [PROTO_9]
       80 CAPTURE                          UPVAL U2
       81 NEWTABLE                         R13 0 0
       83 CALL                             R11 2 2
       84 GETUPVAL                         R13 0
       85 GETTABLEKS                       R13 R13 K9 ["useMemo"]
       87 NEWCLOSURE                       R14 P6
       88 CAPTURE                          UPVAL U5
       89 CAPTURE                          VAL R7
       90 CAPTURE                          VAL R5
       91 CAPTURE                          VAL R11
       92 CAPTURE                          UPVAL U3
       93 NEWTABLE                         R15 0 3
       95 MOVE                             R16 R5
       96 MOVE                             R17 R11
       97 MOVE                             R18 R7
       98 SETLIST                          R15 R16 3 [1]
      100 CALL                             R13 2 1
      101 GETUPVAL                         R14 0
      102 GETTABLEKS                       R14 R14 K9 ["useMemo"]
      104 NEWCLOSURE                       R15 P7
      105 CAPTURE                          UPVAL U5
      106 CAPTURE                          VAL R4
      107 CAPTURE                          VAL R13
      108 CAPTURE                          UPVAL U3
      109 NEWTABLE                         R16 0 2
      111 MOVE                             R17 R13
      112 MOVE                             R18 R4
      113 SETLIST                          R16 R17 2 [1]
      115 CALL                             R14 2 1
      116 GETUPVAL                         R15 0
      117 GETTABLEKS                       R15 R15 K14 ["useRef"]
      119 LOADNIL                          R16
      120 CALL                             R15 1 1
      121 GETUPVAL                         R16 0
      122 GETTABLEKS                       R16 R16 K14 ["useRef"]
      124 LOADB                            R17 0
      125 CALL                             R16 1 1
      126 GETUPVAL                         R17 0
      127 GETTABLEKS                       R17 R17 K14 ["useRef"]
      129 LOADNIL                          R18
      130 CALL                             R17 1 1
      131 GETUPVAL                         R18 0
      132 GETTABLEKS                       R18 R18 K14 ["useRef"]
      134 LOADNIL                          R19
      135 CALL                             R18 1 1
      136 GETUPVAL                         R19 0
      137 GETTABLEKS                       R19 R19 K14 ["useRef"]
      139 LOADNIL                          R20
      140 CALL                             R19 1 1
      141 NEWCLOSURE                       R20 P8
      142 CAPTURE                          VAL R19
      143 CAPTURE                          VAL R15
      144 CAPTURE                          VAL R8
      145 CAPTURE                          VAL R16
      146 CAPTURE                          VAL R17
      147 NEWCLOSURE                       R21 P9
      148 CAPTURE                          VAL R15
      149 CAPTURE                          VAL R7
      150 CAPTURE                          VAL R16
      151 CAPTURE                          VAL R17
      152 CAPTURE                          VAL R18
      153 CAPTURE                          VAL R6
      154 CAPTURE                          VAL R8
      155 CAPTURE                          VAL R19
      156 GETTABLEKS                       R22 R0 K15 ["renderStepped"]
      158 JUMPIF                           R22 ; [+3]
      159 GETUPVAL                         R22 6
      160 GETTABLEKS                       R22 R22 K16 ["RenderStepped"]
      162 NEWCLOSURE                       R23 P10
      163 CAPTURE                          VAL R19
      164 CAPTURE                          VAL R22
      165 CAPTURE                          VAL R21
      166 GETUPVAL                         R24 0
      167 GETTABLEKS                       R24 R24 K17 ["useCallback"]
      169 NEWCLOSURE                       R25 P11
      170 CAPTURE                          VAL R15
      171 CAPTURE                          VAL R7
      172 CAPTURE                          VAL R16
      173 CAPTURE                          VAL R17
      174 CAPTURE                          VAL R19
      175 CAPTURE                          VAL R22
      176 CAPTURE                          VAL R21
      177 NEWTABLE                         R26 0 0
      179 CALL                             R24 2 1
      180 GETUPVAL                         R25 0
      181 GETTABLEKS                       R25 R25 K17 ["useCallback"]
      183 NEWCLOSURE                       R26 P12
      184 CAPTURE                          VAL R18
      185 NEWTABLE                         R27 0 0
      187 CALL                             R25 2 1
      188 GETUPVAL                         R26 0
      189 GETTABLEKS                       R26 R26 K18 ["useEffect"]
      191 NEWCLOSURE                       R27 P13
      192 CAPTURE                          VAL R20
      193 NEWTABLE                         R28 0 0
      195 CALL                             R26 2 0
      196 GETUPVAL                         R26 0
      197 GETTABLEKS                       R26 R26 K9 ["useMemo"]
      199 DUPCLOSURE                       R27 K19 [PROTO_21]
      200 CAPTURE                          UPVAL U2
      201 NEWTABLE                         R28 0 0
      203 CALL                             R26 2 2
      204 GETUPVAL                         R28 0
      205 GETTABLEKS                       R28 R28 K9 ["useMemo"]
      207 DUPCLOSURE                       R29 K20 [PROTO_22]
      208 CAPTURE                          UPVAL U2
      209 NEWTABLE                         R30 0 0
      211 CALL                             R28 2 2
      212 GETUPVAL                         R30 0
      213 GETTABLEKS                       R30 R30 K18 ["useEffect"]
      215 NEWCLOSURE                       R31 P16
      216 CAPTURE                          UPVAL U7
      217 CAPTURE                          VAL R22
      218 CAPTURE                          VAL R28
      219 CAPTURE                          VAL R27
      220 NEWTABLE                         R32 0 3
      222 MOVE                             R33 R22
      223 MOVE                             R34 R27
      224 MOVE                             R35 R28
      225 SETLIST                          R32 R33 3 [1]
      227 CALL                             R30 2 0
      228 GETUPVAL                         R30 0
      229 GETTABLEKS                       R30 R30 K17 ["useCallback"]
      231 NEWCLOSURE                       R31 P17
      232 CAPTURE                          VAL R6
      233 CAPTURE                          VAL R7
      234 NEWTABLE                         R32 0 2
      236 MOVE                             R33 R7
      237 MOVE                             R34 R6
      238 SETLIST                          R32 R33 2 [1]
      240 CALL                             R30 2 1
      241 GETUPVAL                         R31 0
      242 GETTABLEKS                       R31 R31 K17 ["useCallback"]
      244 NEWCLOSURE                       R32 P18
      245 CAPTURE                          VAL R7
      246 CAPTURE                          VAL R6
      247 CAPTURE                          VAL R8
      248 NEWTABLE                         R33 0 3
      250 MOVE                             R34 R6
      251 MOVE                             R35 R8
      252 MOVE                             R36 R7
      253 SETLIST                          R33 R34 3 [1]
      255 CALL                             R31 2 1
      256 GETUPVAL                         R32 0
      257 GETTABLEKS                       R32 R32 K17 ["useCallback"]
      259 NEWCLOSURE                       R33 P19
      260 CAPTURE                          VAL R3
      261 CAPTURE                          VAL R4
      262 CAPTURE                          UPVAL U3
      263 CAPTURE                          VAL R11
      264 CAPTURE                          VAL R8
      265 CAPTURE                          VAL R6
      266 NEWTABLE                         R34 0 5
      268 GETTABLEKS                       R35 R1 K10 ["nodeRenderInfoDispatcher"]
      270 MOVE                             R36 R4
      271 MOVE                             R37 R11
      272 MOVE                             R38 R8
      273 MOVE                             R39 R6
      274 SETLIST                          R34 R35 5 [1]
      276 CALL                             R32 2 1
      277 GETUPVAL                         R33 0
      278 GETTABLEKS                       R33 R33 K9 ["useMemo"]
      280 NEWCLOSURE                       R34 P20
      281 CAPTURE                          VAL R14
      282 CAPTURE                          VAL R3
      283 CAPTURE                          VAL R13
      284 CAPTURE                          VAL R5
      285 CAPTURE                          VAL R7
      286 CAPTURE                          VAL R9
      287 CAPTURE                          VAL R26
      288 CAPTURE                          VAL R28
      289 CAPTURE                          VAL R12
      290 CAPTURE                          VAL R30
      291 CAPTURE                          VAL R31
      292 CAPTURE                          VAL R8
      293 CAPTURE                          VAL R6
      294 CAPTURE                          VAL R32
      295 CAPTURE                          VAL R10
      296 CAPTURE                          VAL R24
      297 CAPTURE                          VAL R25
      298 CAPTURE                          VAL R29
      299 NEWTABLE                         R35 0 18
      301 MOVE                             R36 R14
      302 MOVE                             R37 R13
      303 MOVE                             R38 R5
      304 MOVE                             R39 R3
      305 MOVE                             R40 R7
      306 MOVE                             R41 R9
      307 MOVE                             R42 R26
      308 MOVE                             R43 R28
      309 MOVE                             R44 R12
      310 MOVE                             R45 R30
      311 MOVE                             R46 R31
      312 MOVE                             R47 R8
      313 MOVE                             R48 R6
      314 MOVE                             R49 R32
      315 MOVE                             R50 R10
      316 MOVE                             R51 R24
      317 SETLIST                          R35 R36 16 [1]
      319 MOVE                             R36 R25
      320 MOVE                             R37 R29
      321 SETLIST                          R35 R36 2 [17]
      323 CALL                             R33 2 1
      324 GETUPVAL                         R34 0
      325 GETTABLEKS                       R34 R34 K21 ["createElement"]
      327 GETUPVAL                         R35 8
      328 GETTABLEKS                       R35 R35 K22 ["Provider"]
      330 DUPTABLE                         R36 K24 [{"value"}]
      331 SETTABLEKS                       R33 R36 K23 ["value"]
      333 GETTABLEKS                       R37 R0 K25 ["children"]
      335 CALL                             R34 3 -1
      336 RETURN                           R34 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["NodeGraphing"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Components"]
       17 GETTABLEKS                       R3 R3 K11 ["GraphContext"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["NodeViewTypes"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K9 [require]
       27 GETTABLEKS                       R5 R1 K13 ["Parent"]
       29 GETTABLEKS                       R5 R5 K14 ["React"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K9 [require]
       34 GETTABLEKS                       R6 R1 K13 ["Parent"]
       36 GETTABLEKS                       R6 R6 K15 ["ReactUtils"]
       38 CALL                             R5 1 1
       39 GETIMPORT                        R6 K9 [require]
       41 GETTABLEKS                       R7 R1 K16 ["Util"]
       43 GETTABLEKS                       R7 R7 K17 ["RectUtil"]
       45 CALL                             R6 1 1
       46 GETIMPORT                        R7 K9 [require]
       48 GETTABLEKS                       R8 R1 K13 ["Parent"]
       50 GETTABLEKS                       R8 R8 K18 ["Signals"]
       52 CALL                             R7 1 1
       53 GETIMPORT                        R8 K9 [require]
       55 GETTABLEKS                       R9 R1 K13 ["Parent"]
       57 GETTABLEKS                       R9 R9 K19 ["SignalsUtils"]
       59 CALL                             R8 1 1
       60 GETIMPORT                        R9 K9 [require]
       62 GETTABLEKS                       R10 R1 K20 ["Flags"]
       64 GETTABLEKS                       R10 R10 K21 ["getFFlagAnimGraphUI_NoodleFlow"]
       66 CALL                             R9 1 1
       67 DUPTABLE                         R10 K40 [{"observeZoomRatio", "observeRenderedGraphRect", "observeViewportRect", "observeViewportPosition", "observeSelectionRect", "observeElapsedTime", "observeFlowMode", "setZoomRatio", "setAbsoluteSize", "panViewport", "zoomViewport", "setViewportPosition", "frameSelection", "observeHintIsDragging", "setHintIsDragging", "setZoomRatioTarget", "setCursorOffsetProvider", "setFlowMode"}]
       68 GETTABLEKS                       R11 R8 K41 ["of"]
       70 LOADN                            R12 1
       71 CALL                             R11 1 1
       72 SETTABLEKS                       R11 R10 K22 ["observeZoomRatio"]
       74 GETTABLEKS                       R11 R8 K41 ["of"]
       76 GETIMPORT                        R12 K44 [Rect.new]
       78 LOADN                            R13 0
       79 LOADN                            R14 0
       80 LOADN                            R15 0
       81 LOADN                            R16 0
       82 CALL                             R12 4 -1
       83 CALL                             R11 -1 1
       84 SETTABLEKS                       R11 R10 K23 ["observeRenderedGraphRect"]
       86 GETTABLEKS                       R11 R8 K41 ["of"]
       88 GETIMPORT                        R12 K44 [Rect.new]
       90 LOADN                            R13 0
       91 LOADN                            R14 0
       92 LOADN                            R15 0
       93 LOADN                            R16 0
       94 CALL                             R12 4 -1
       95 CALL                             R11 -1 1
       96 SETTABLEKS                       R11 R10 K24 ["observeViewportRect"]
       98 GETTABLEKS                       R11 R8 K41 ["of"]
      100 GETIMPORT                        R12 K47 [Vector2.zero]
      102 CALL                             R11 1 1
      103 SETTABLEKS                       R11 R10 K25 ["observeViewportPosition"]
      105 GETTABLEKS                       R11 R8 K41 ["of"]
      107 LOADNIL                          R12
      108 CALL                             R11 1 1
      109 SETTABLEKS                       R11 R10 K26 ["observeSelectionRect"]
      111 GETTABLEKS                       R11 R8 K41 ["of"]
      113 LOADN                            R12 0
      114 CALL                             R11 1 1
      115 SETTABLEKS                       R11 R10 K27 ["observeElapsedTime"]
      117 GETTABLEKS                       R11 R8 K41 ["of"]
      119 LOADK                            R12 K48 ["Playing"]
      120 CALL                             R11 1 1
      121 SETTABLEKS                       R11 R10 K28 ["observeFlowMode"]
      123 GETTABLEKS                       R11 R5 K49 ["createUnimplemented"]
      125 LOADK                            R12 K29 ["setZoomRatio"]
      126 CALL                             R11 1 1
      127 SETTABLEKS                       R11 R10 K29 ["setZoomRatio"]
      129 GETTABLEKS                       R11 R5 K49 ["createUnimplemented"]
      131 LOADK                            R12 K30 ["setAbsoluteSize"]
      132 CALL                             R11 1 1
      133 SETTABLEKS                       R11 R10 K30 ["setAbsoluteSize"]
      135 GETTABLEKS                       R11 R5 K49 ["createUnimplemented"]
      137 LOADK                            R12 K31 ["panViewport"]
      138 CALL                             R11 1 1
      139 SETTABLEKS                       R11 R10 K31 ["panViewport"]
      141 GETTABLEKS                       R11 R5 K49 ["createUnimplemented"]
      143 LOADK                            R12 K32 ["zoomViewport"]
      144 CALL                             R11 1 1
      145 SETTABLEKS                       R11 R10 K32 ["zoomViewport"]
      147 GETTABLEKS                       R11 R5 K49 ["createUnimplemented"]
      149 LOADK                            R12 K33 ["setViewportPosition"]
      150 CALL                             R11 1 1
      151 SETTABLEKS                       R11 R10 K33 ["setViewportPosition"]
      153 GETTABLEKS                       R11 R5 K49 ["createUnimplemented"]
      155 LOADK                            R12 K34 ["frameSelection"]
      156 CALL                             R11 1 1
      157 SETTABLEKS                       R11 R10 K34 ["frameSelection"]
      159 GETTABLEKS                       R11 R8 K41 ["of"]
      161 LOADB                            R12 0
      162 CALL                             R11 1 1
      163 SETTABLEKS                       R11 R10 K35 ["observeHintIsDragging"]
      165 GETTABLEKS                       R11 R5 K49 ["createUnimplemented"]
      167 LOADK                            R12 K36 ["setHintIsDragging"]
      168 CALL                             R11 1 1
      169 SETTABLEKS                       R11 R10 K36 ["setHintIsDragging"]
      171 GETTABLEKS                       R11 R5 K49 ["createUnimplemented"]
      173 LOADK                            R12 K37 ["setZoomRatioTarget"]
      174 CALL                             R11 1 1
      175 SETTABLEKS                       R11 R10 K37 ["setZoomRatioTarget"]
      177 GETTABLEKS                       R11 R5 K49 ["createUnimplemented"]
      179 LOADK                            R12 K38 ["setCursorOffsetProvider"]
      180 CALL                             R11 1 1
      181 SETTABLEKS                       R11 R10 K38 ["setCursorOffsetProvider"]
      183 GETTABLEKS                       R11 R5 K49 ["createUnimplemented"]
      185 LOADK                            R12 K39 ["setFlowMode"]
      186 CALL                             R11 1 1
      187 SETTABLEKS                       R11 R10 K39 ["setFlowMode"]
      189 GETTABLEKS                       R11 R4 K50 ["createContext"]
      191 MOVE                             R12 R10
      192 CALL                             R11 1 1
      193 DUPCLOSURE                       R12 K51 [PROTO_0]
      194 DUPCLOSURE                       R13 K52 [PROTO_1]
      195 CAPTURE                          VAL R6
      196 DUPCLOSURE                       R14 K53 [PROTO_33]
      197 CAPTURE                          VAL R4
      198 CAPTURE                          VAL R2
      199 CAPTURE                          VAL R7
      200 CAPTURE                          VAL R6
      201 CAPTURE                          VAL R13
      202 CAPTURE                          VAL R8
      203 CAPTURE                          VAL R0
      204 CAPTURE                          VAL R9
      205 CAPTURE                          VAL R11
      206 DUPTABLE                         R15 K56 [{"Context", "Provider"}]
      207 SETTABLEKS                       R11 R15 K54 ["Context"]
      209 SETTABLEKS                       R14 R15 K55 ["Provider"]
      211 RETURN                           R15 1
