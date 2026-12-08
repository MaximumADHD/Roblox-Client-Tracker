PROTO_0:
        0 GETTABLEKS                       R4 R3 K0 ["inset"]
        2 GETTABLEKS                       R5 R3 K1 ["gap"]
        4 GETTABLEKS                       R6 R3 K2 ["markerSize"]
        6 GETTABLEKS                       R8 R3 K3 ["maxWidth"]
        8 LOADN                            R10 0
        9 GETTABLEKS                       R12 R1 K4 ["X"]
       11 MULK                             R13 R4 K5 [2]
       12 SUB                              R11 R12 R13
       13 FASTCALL2                        MATH_MAX R10 R11 ; [+3]
       15 GETIMPORT                        R9 K8 [math.max]
       17 CALL                             R9 2 1
       18 FASTCALL2                        MATH_MIN R8 R9 ; [+3]
       20 GETIMPORT                        R7 K10 [math.min]
       22 CALL                             R7 2 1
       23 GETTABLEKS                       R12 R1 K4 ["X"]
       25 SUB                              R11 R12 R7
       26 SUB                              R10 R11 R4
       27 FASTCALL2                        MATH_MAX R4 R10 ; [+4]
       29 MOVE                             R9 R4
       30 GETIMPORT                        R8 K8 [math.max]
       32 CALL                             R8 2 1
       33 GETTABLEKS                       R13 R1 K11 ["Y"]
       35 SUB                              R12 R13 R2
       36 GETTABLEKS                       R13 R3 K12 ["bottomInset"]
       38 SUB                              R11 R12 R13
       39 FASTCALL2                        MATH_MAX R4 R11 ; [+4]
       41 MOVE                             R10 R4
       42 GETIMPORT                        R9 K8 [math.max]
       44 CALL                             R9 2 1
       45 GETTABLEKS                       R13 R0 K4 ["X"]
       47 ADD                              R12 R13 R6
       48 ADD                              R11 R12 R5
       49 FASTCALL3                        MATH_CLAMP R11 R4 R8
       51 MOVE                             R12 R4
       52 MOVE                             R13 R8
       53 GETIMPORT                        R10 K14 [math.clamp]
       55 CALL                             R10 3 1
       56 GETTABLEKS                       R13 R0 K11 ["Y"]
       58 SUB                              R12 R13 R6
       59 FASTCALL3                        MATH_CLAMP R12 R4 R9
       61 MOVE                             R13 R4
       62 MOVE                             R14 R9
       63 GETIMPORT                        R11 K14 [math.clamp]
       65 CALL                             R11 3 1
       66 GETTABLEKS                       R14 R0 K4 ["X"]
       68 ADD                              R13 R14 R6
       69 ADD                              R12 R13 R5
       70 JUMPIFNOTLT                      R10 R12 ; [+51]
       72 ADD                              R12 R10 R7
       73 GETTABLEKS                       R14 R0 K4 ["X"]
       75 SUB                              R13 R14 R5
       76 JUMPIFNOTLT                      R13 R12 ; [+45]
       78 GETTABLEKS                       R13 R0 K11 ["Y"]
       80 ADD                              R12 R13 R5
       81 JUMPIFNOTLT                      R11 R12 ; [+40]
       83 ADD                              R12 R11 R2
       84 GETTABLEKS                       R15 R0 K11 ["Y"]
       86 SUB                              R14 R15 R6
       87 SUB                              R13 R14 R5
       88 JUMPIFNOTLT                      R13 R12 ; [+33]
       90 GETTABLEKS                       R14 R0 K4 ["X"]
       92 SUB                              R13 R14 R7
       93 SUB                              R12 R13 R5
       94 JUMPIFNOTLE                      R4 R12 ; [+6]
       96 GETTABLEKS                       R13 R0 K4 ["X"]
       98 SUB                              R12 R13 R7
       99 SUB                              R10 R12 R5
      100 JUMP                             ; [+21]
      101 GETTABLEKS                       R13 R0 K11 ["Y"]
      103 ADD                              R12 R13 R5
      104 JUMPIFNOTLE                      R12 R9 ; [+5]
      106 GETTABLEKS                       R12 R0 K11 ["Y"]
      108 ADD                              R11 R12 R5
      109 JUMP                             ; [+12]
      110 GETTABLEKS                       R15 R0 K11 ["Y"]
      112 SUB                              R14 R15 R2
      113 SUB                              R13 R14 R6
      114 SUB                              R12 R13 R5
      115 JUMPIFNOTLE                      R4 R12 ; [+6]
      117 GETTABLEKS                       R14 R0 K11 ["Y"]
      119 SUB                              R13 R14 R2
      120 SUB                              R12 R13 R6
      121 SUB                              R11 R12 R5
      122 DUPTABLE                         R12 K17 [{"composer", "width"}]
      123 GETIMPORT                        R13 K20 [Vector2.new]
      125 MOVE                             R14 R10
      126 MOVE                             R15 R11
      127 CALL                             R13 2 1
      128 SETTABLEKS                       R13 R12 K15 ["composer"]
      130 SETTABLEKS                       R7 R12 K16 ["width"]
      132 RETURN                           R12 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 RETURN                           R0 1
