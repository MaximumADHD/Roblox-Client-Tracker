PROTO_0:
        0 JUMPIF                           R1 ; [+8]
        1 GETTABLEKS                       R2 R0 K0 ["KeyCode"]
        3 GETIMPORT                        R3 K3 [Enum.KeyCode.Escape]
        5 JUMPIFNOTEQ                      R2 R3 ; [+3]
        7 GETUPVAL                         R2 0
        8 CALL                             R2 0 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R2 K1 ["Y"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["onClose"]
        2 GETTABLEKS                       R2 R0 K1 ["width"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R4 R0 K2 ["box"]
        7 CALL                             R3 1 1
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K3 ["useState"]
       11 LOADN                            R5 200
       12 CALL                             R4 1 2
       13 JUMPIFNOT                        R3 ; [+39]
       14 GETIMPORT                        R6 K6 [UDim2.fromOffset]
       16 GETTABLEKS                       R11 R3 K8 ["min"]
       18 GETTABLEKS                       R11 R11 K9 ["X"]
       20 GETTABLEKS                       R12 R3 K10 ["max"]
       22 GETTABLEKS                       R12 R12 K9 ["X"]
       24 ADD                              R10 R11 R12
       25 DIVK                             R9 R10 K7 [2]
       26 DIVK                             R10 R2 K7 [2]
       27 SUB                              R8 R9 R10
       28 FASTCALL1                        MATH_FLOOR R8 ; [+2]
       29 GETIMPORT                        R7 K13 [math.floor]
       31 CALL                             R7 1 1
       32 GETTABLEKS                       R10 R3 K8 ["min"]
       34 GETTABLEKS                       R10 R10 K14 ["Y"]
       36 GETTABLEKS                       R13 R3 K10 ["max"]
       38 GETTABLEKS                       R13 R13 K14 ["Y"]
       40 GETTABLEKS                       R14 R3 K8 ["min"]
       42 GETTABLEKS                       R14 R14 K14 ["Y"]
       44 SUB                              R12 R13 R14
       45 MULK                             R11 R12 K15 [0.9]
       46 ADD                              R9 R10 R11
       47 FASTCALL1                        MATH_FLOOR R9 ; [+2]
       48 GETIMPORT                        R8 K13 [math.floor]
       50 CALL                             R8 1 1
       51 CALL                             R6 2 1
       52 JUMP                             ; [+3]
       53 GETIMPORT                        R6 K17 [UDim2.new]
       55 CALL                             R6 0 1
       56 GETUPVAL                         R7 2
       57 MOVE                             R8 R6
       58 MOVE                             R9 R2
       59 MOVE                             R10 R4
       60 CALL                             R7 3 1
       61 GETUPVAL                         R8 3
       62 GETTABLEKS                       R8 R8 K18 ["useEventConnection"]
       64 GETUPVAL                         R9 4
       65 GETTABLEKS                       R9 R9 K19 ["InputBegan"]
       67 NEWCLOSURE                       R10 P0
       68 CAPTURE                          VAL R1
       69 NEWTABLE                         R11 0 1
       71 MOVE                             R12 R1
       72 SETLIST                          R11 R12 1 [1]
       74 CALL                             R8 3 0
       75 GETUPVAL                         R8 1
       76 GETTABLEKS                       R8 R8 K20 ["createElement"]
       78 LOADK                            R9 K21 ["Frame"]
       79 NEWTABLE                         R10 8 0
       81 LOADB                            R11 1
       82 SETTABLEKS                       R11 R10 K22 ["Active"]
       84 JUMPIFNOTEQKNIL                  R3 ; [+2]
       86 LOADB                            R11 0 +1
       87 LOADB                            R11 1
       88 SETTABLEKS                       R11 R10 K23 ["Visible"]
       90 LOADN                            R11 1
       91 SETTABLEKS                       R11 R10 K24 ["BackgroundTransparency"]
       93 SETTABLEKS                       R7 R10 K25 ["Position"]
       95 GETIMPORT                        R11 K6 [UDim2.fromOffset]
       97 MOVE                             R12 R2
       98 LOADN                            R13 0
       99 CALL                             R11 2 1
      100 SETTABLEKS                       R11 R10 K26 ["Size"]
      102 GETIMPORT                        R11 K29 [Enum.AutomaticSize.Y]
      104 SETTABLEKS                       R11 R10 K28 ["AutomaticSize"]
      106 GETUPVAL                         R11 1
      107 GETTABLEKS                       R11 R11 K30 ["Change"]
      109 GETTABLEKS                       R11 R11 K31 ["AbsoluteSize"]
      111 NEWCLOSURE                       R12 P1
      112 CAPTURE                          VAL R5
      113 SETTABLE                         R12 R10 R11
      114 GETUPVAL                         R11 1
      115 GETTABLEKS                       R11 R11 K20 ["createElement"]
      117 GETUPVAL                         R12 1
      118 GETTABLEKS                       R12 R12 K32 ["Fragment"]
      120 DUPTABLE                         R13 K34 [{"key"}]
      121 GETTABLEKS                       R14 R0 K35 ["sessionId"]
      123 SETTABLEKS                       R14 R13 K33 ["key"]
      125 GETTABLEKS                       R14 R0 K36 ["children"]
      127 CALL                             R11 3 -1
      128 CALL                             R8 -1 -1
      129 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["UserInputService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["ReactUtils"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K13 ["Src"]
       31 GETTABLEKS                       R5 R5 K14 ["Hooks"]
       33 GETTABLEKS                       R5 R5 K15 ["useInstanceScreenBounds"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R1 K13 ["Src"]
       40 GETTABLEKS                       R6 R6 K14 ["Hooks"]
       42 GETTABLEKS                       R6 R6 K16 ["useViewportPosition"]
       44 CALL                             R5 1 1
       45 DUPCLOSURE                       R6 K17 [PROTO_2]
       46 CAPTURE                          VAL R4
       47 CAPTURE                          VAL R2
       48 CAPTURE                          VAL R5
       49 CAPTURE                          VAL R3
       50 CAPTURE                          VAL R0
       51 RETURN                           R6 1
