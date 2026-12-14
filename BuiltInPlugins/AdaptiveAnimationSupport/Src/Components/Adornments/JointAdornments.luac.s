PROTO_0:
        0 GETIMPORT                        R0 K1 [settings]
        2 CALL                             R0 0 1
        3 GETTABLEKS                       R0 R0 K2 ["Studio"]
        5 RETURN                           R0 1

PROTO_1:
        0 DUPCLOSURE                       R1 K0 [PROTO_0]
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K2 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R0 ; [+1]
        6 JUMPIF                           R1 ; [+2]
        7 LOADK                            R2 K3 ["Dark"]
        8 RETURN                           R2 1
        9 GETTABLEKS                       R2 R1 K4 ["Theme"]
       11 JUMPIFNOT                        R2 ; [+3]
       12 GETTABLEKS                       R3 R2 K5 ["Name"]
       14 RETURN                           R3 1
       15 LOADK                            R3 K3 ["Dark"]
       16 RETURN                           R3 1

PROTO_2:
        0 GETIMPORT                        R0 K1 [settings]
        2 CALL                             R0 0 1
        3 GETTABLEKS                       R0 R0 K2 ["Studio"]
        5 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R3 K0 [PROTO_0]
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R2 K2 [pcall]
        5 CALL                             R2 1 2
        6 JUMPIFNOT                        R2 ; [+1]
        7 JUMPIF                           R3 ; [+2]
        8 LOADK                            R1 K3 ["Dark"]
        9 JUMP                             ; [+7]
       10 GETTABLEKS                       R4 R3 K4 ["Theme"]
       12 JUMPIFNOT                        R4 ; [+3]
       13 GETTABLEKS                       R1 R4 K5 ["Name"]
       15 JUMP                             ; [+1]
       16 LOADK                            R1 K3 ["Dark"]
       17 CALL                             R0 1 0
       18 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 DUPCLOSURE                       R1 K0 [PROTO_2]
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K2 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R0 ; [+1]
        6 JUMPIF                           R1 ; [+1]
        7 RETURN                           R0 0
        8 GETTABLEKS                       R2 R1 K3 ["ThemeChanged"]
       10 NEWCLOSURE                       R4 P1
       11 CAPTURE                          UPVAL U0
       12 NAMECALL                         R2 R2 K4 ["Connect"]
       14 CALL                             R2 2 1
       15 NEWCLOSURE                       R3 P2
       16 CAPTURE                          VAL R2
       17 RETURN                           R3 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 2
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["useEffect"]
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R2
       10 NEWTABLE                         R5 0 0
       12 CALL                             R3 2 0
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K2 ["createElement"]
       16 GETUPVAL                         R4 2
       17 GETTABLEKS                       R4 R4 K3 ["FoundationProvider"]
       19 DUPTABLE                         R5 K5 [{"theme"}]
       20 SETTABLEKS                       R1 R5 K4 ["theme"]
       22 GETTABLEKS                       R6 R0 K6 ["children"]
       24 CALL                             R3 3 -1
       25 RETURN                           R3 -1

PROTO_7:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
        8 MOVE                             R9 R2
        9 MOVE                             R10 R7
       10 GETIMPORT                        R8 K2 [table.insert]
       12 CALL                             R8 2 0
       13 FORGLOOP                         R3 2 ; [-8]
       15 LENGTH                           R3 R2
       16 LOADN                            R4 0
       17 JUMPIFNOTLT                      R4 R3 ; [+27]
       19 GETIMPORT                        R3 K4 [table.remove]
       21 MOVE                             R4 R2
       22 CALL                             R3 1 1
       23 JUMPIFNOT                        R3 ; [+5]
       24 GETTABLEKS                       R4 R3 K5 ["joint"]
       26 JUMPIFNOTEQ                      R4 R1 ; [+2]
       28 RETURN                           R3 1
       29 JUMPIFNOT                        R3 ; [+14]
       30 GETTABLEKS                       R4 R3 K6 ["children"]
       32 LOADNIL                          R5
       33 LOADNIL                          R6
       34 FORGPREP                         R4
       35 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       37 MOVE                             R10 R2
       38 MOVE                             R11 R8
       39 GETIMPORT                        R9 K2 [table.insert]
       41 CALL                             R9 2 0
       42 FORGLOOP                         R4 2 ; [-8]
       44 JUMPBACK                         ; [-30]
       45 LOADNIL                          R3
       46 RETURN                           R3 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 JUMPIF                           R2 ; [+3]
        5 NEWTABLE                         R3 0 0
        7 RETURN                           R3 1
        8 NEWTABLE                         R3 0 0
       10 GETTABLEKS                       R4 R2 K0 ["children"]
       12 LOADNIL                          R5
       13 LOADNIL                          R6
       14 FORGPREP                         R4
       15 GETTABLEKS                       R11 R8 K1 ["joint"]
       17 GETTABLEKS                       R11 R11 K2 ["Name"]
       19 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       21 MOVE                             R10 R3
       22 GETIMPORT                        R9 K5 [table.insert]
       24 CALL                             R9 2 0
       25 FORGLOOP                         R4 2 ; [-11]
       27 RETURN                           R3 1

PROTO_9:
        0 LOADNIL                          R1
        1 LOADK                            R2 K0 [Infinity]
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 JUMPIFNOTLT                      R7 R2 ; [+3]
        8 MOVE                             R1 R6
        9 MOVE                             R2 R7
       10 FORGLOOP                         R3 2 ; [-5]
       12 RETURN                           R1 1

PROTO_10:
        0 JUMPIFNOT                        R3 ; [+10]
        1 MOVE                             R4 R0
        2 LOADNIL                          R5
        3 LOADNIL                          R6
        4 FORGPREP                         R4
        5 JUMPIFEQ                         R7 R1 ; [+3]
        7 LOADNIL                          R9
        8 SETTABLE                         R9 R0 R7
        9 FORGLOOP                         R4 2 ; [-5]
       11 SETTABLE                         R2 R0 R1
       12 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R2 R0 K0 ["X"]
        2 GETTABLEKS                       R3 R0 K1 ["Y"]
        4 GETTABLEKS                       R4 R0 K2 ["Z"]
        6 FASTCALL                         MATH_MAX ; [+2]
        7 GETIMPORT                        R1 K5 [math.max]
        9 CALL                             R1 3 1
       10 LOADN                            R2 0
       11 JUMPIFNOTLT                      R2 R1 ; [+10]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K6 ["RADIUS_SCALE"]
       16 GETUPVAL                         R5 0
       17 GETTABLEKS                       R5 R5 K7 ["RADIUS_REFERENCE_HEIGHT"]
       19 DIV                              R4 R1 R5
       20 MUL                              R2 R3 R4
       21 RETURN                           R2 1
       22 GETUPVAL                         R2 0
       23 GETTABLEKS                       R2 R2 K6 ["RADIUS_SCALE"]
       25 RETURN                           R2 1

PROTO_12:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 MOVE                             R4 R0
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 FORGPREP                         R4
        8 JUMPIFNOT                        R8 ; [+9]
        9 DUPTABLE                         R11 K3 [{[1], ["parentJoint"] = }]
       10 SETTABLEKS                       R8 R11 K0 ["node"]
       12 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       14 MOVE                             R10 R3
       15 GETIMPORT                        R9 K6 [table.insert]
       17 CALL                             R9 2 0
       18 FORGLOOP                         R4 2 ; [-11]
       20 LENGTH                           R4 R3
       21 LOADN                            R5 0
       22 JUMPIFNOTLT                      R5 R4 ; [+59]
       24 GETIMPORT                        R4 K8 [table.remove]
       26 MOVE                             R5 R3
       27 CALL                             R4 1 1
       28 JUMPIFNOT                        R4 ; [+52]
       29 GETTABLEKS                       R5 R4 K0 ["node"]
       31 JUMPIFNOT                        R5 ; [+49]
       32 GETTABLEKS                       R6 R5 K9 ["joint"]
       34 GETTABLEKS                       R7 R4 K1 ["parentJoint"]
       36 GETTABLE                         R8 R1 R6
       37 NEWTABLE                         R9 0 0
       39 GETTABLEKS                       R10 R5 K10 ["children"]
       41 LOADNIL                          R11
       42 LOADNIL                          R12
       43 FORGPREP                         R10
       44 JUMPIFNOT                        R14 ; [+19]
       45 GETTABLEKS                       R17 R14 K9 ["joint"]
       47 FASTCALL2                        TABLE_INSERT R9 R17 ; [+4]
       49 MOVE                             R16 R9
       50 GETIMPORT                        R15 K6 [table.insert]
       52 CALL                             R15 2 0
       53 DUPTABLE                         R17 K11 [{"node", "parentJoint"}]
       54 SETTABLEKS                       R14 R17 K0 ["node"]
       56 SETTABLEKS                       R6 R17 K1 ["parentJoint"]
       58 FASTCALL2                        TABLE_INSERT R3 R17 ; [+4]
       60 MOVE                             R16 R3
       61 GETIMPORT                        R15 K6 [table.insert]
       63 CALL                             R15 2 0
       64 FORGLOOP                         R10 2 ; [-21]
       66 DUPTABLE                         R12 K15 [{"jointInstance", "parentJoint", "label", "childJoints"}]
       67 SETTABLEKS                       R6 R12 K12 ["jointInstance"]
       69 SETTABLEKS                       R7 R12 K1 ["parentJoint"]
       71 SETTABLEKS                       R8 R12 K13 ["label"]
       73 SETTABLEKS                       R9 R12 K14 ["childJoints"]
       75 FASTCALL2                        TABLE_INSERT R2 R12 ; [+4]
       77 MOVE                             R11 R2
       78 GETIMPORT                        R10 K6 [table.insert]
       80 CALL                             R10 2 0
       81 JUMPBACK                         ; [-62]
       82 RETURN                           R2 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K0 ["current"]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["current"]
        8 JUMPIFNOT                        R0 ; [+10]
        9 GETIMPORT                        R0 K3 [task.cancel]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K0 ["current"]
       14 CALL                             R0 1 0
       15 GETUPVAL                         R0 1
       16 LOADNIL                          R1
       17 SETTABLEKS                       R1 R0 K0 ["current"]
       19 GETUPVAL                         R0 2
       20 LOADNIL                          R1
       21 SETTABLEKS                       R1 R0 K0 ["current"]
       23 GETUPVAL                         R0 3
       24 LOADNIL                          R1
       25 CALL                             R0 1 0
       26 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["current"]
        7 LOADNIL                          R0
        8 LOADK                            R2 K1 [Infinity]
        9 MOVE                             R3 R1
       10 LOADNIL                          R4
       11 LOADNIL                          R5
       12 FORGPREP                         R3
       13 JUMPIFNOTLT                      R7 R2 ; [+3]
       15 MOVE                             R0 R6
       16 MOVE                             R2 R7
       17 FORGLOOP                         R3 2 ; [-5]
       19 JUMPIFNOTEQKNIL                  R0 ; [+8]
       21 GETUPVAL                         R0 2
       22 LOADNIL                          R1
       23 SETTABLEKS                       R1 R0 K0 ["current"]
       25 GETUPVAL                         R0 3
       26 LOADNIL                          R1
       27 CALL                             R0 1 0
       28 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 LOADNIL                          R0
        4 LOADK                            R2 K1 [Infinity]
        5 MOVE                             R3 R1
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 JUMPIFNOTLT                      R7 R2 ; [+3]
       11 MOVE                             R0 R6
       12 MOVE                             R2 R7
       13 FORGLOOP                         R3 2 ; [-5]
       15 JUMPIFEQKNIL                     R0 ; [+22]
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R1 R1 K0 ["current"]
       20 JUMPIFNOT                        R1 ; [+10]
       21 GETIMPORT                        R1 K4 [task.cancel]
       23 GETUPVAL                         R2 1
       24 GETTABLEKS                       R2 R2 K0 ["current"]
       26 CALL                             R1 1 0
       27 GETUPVAL                         R1 1
       28 LOADNIL                          R2
       29 SETTABLEKS                       R2 R1 K0 ["current"]
       31 GETUPVAL                         R1 2
       32 SETTABLEKS                       R0 R1 K0 ["current"]
       34 GETUPVAL                         R1 3
       35 MOVE                             R2 R0
       36 CALL                             R1 1 0
       37 RETURN                           R0 0
       38 GETUPVAL                         R1 1
       39 GETIMPORT                        R2 K6 [task.defer]
       41 NEWCLOSURE                       R3 P0
       42 CAPTURE                          UPVAL U1
       43 CAPTURE                          UPVAL U0
       44 CAPTURE                          UPVAL U2
       45 CAPTURE                          UPVAL U3
       46 CALL                             R2 1 1
       47 SETTABLEKS                       R2 R1 K0 ["current"]
       49 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onHoveredJointChanged"]
        3 JUMPIFNOT                        R0 ; [+5]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["onHoveredJointChanged"]
        7 GETUPVAL                         R1 1
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 MOVE                             R3 R2
        4 LOADNIL                          R4
        5 LOADNIL                          R5
        6 FORGPREP                         R3
        7 JUMPIFEQ                         R6 R0 ; [+3]
        9 LOADNIL                          R8
       10 SETTABLE                         R8 R2 R6
       11 FORGLOOP                         R3 2 ; [-5]
       13 SETTABLE                         R1 R2 R0
       14 GETUPVAL                         R2 1
       15 CALL                             R2 0 0
       16 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 LOADNIL                          R2
        4 SETTABLE                         R2 R1 R0
        5 GETUPVAL                         R1 1
        6 CALL                             R1 0 0
        7 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+30]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["GetBoundingBox"]
        5 CALL                             R0 1 2
        6 GETTABLEKS                       R4 R1 K1 ["X"]
        8 GETTABLEKS                       R5 R1 K2 ["Y"]
       10 GETTABLEKS                       R6 R1 K3 ["Z"]
       12 FASTCALL                         MATH_MAX ; [+2]
       13 GETIMPORT                        R3 K6 [math.max]
       15 CALL                             R3 3 1
       16 LOADN                            R4 0
       17 JUMPIFNOTLT                      R4 R3 ; [+10]
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K7 ["RADIUS_SCALE"]
       22 GETUPVAL                         R6 1
       23 GETTABLEKS                       R6 R6 K8 ["RADIUS_REFERENCE_HEIGHT"]
       25 DIV                              R5 R3 R6
       26 MUL                              R2 R4 R5
       27 RETURN                           R2 1
       28 GETUPVAL                         R2 1
       29 GETTABLEKS                       R2 R2 K7 ["RADIUS_SCALE"]
       31 RETURN                           R2 1
       32 GETUPVAL                         R0 1
       33 GETTABLEKS                       R0 R0 K7 ["RADIUS_SCALE"]
       35 RETURN                           R0 1

PROTO_21:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onJointClicked"]
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["current"]
        8 JUMPIFNOT                        R1 ; [+5]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K1 ["current"]
       12 GETTABLE                         R2 R3 R1
       13 JUMP                             ; [+1]
       14 LOADNIL                          R2
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K0 ["onJointClicked"]
       18 OR                               R4 R2 R0
       19 CALL                             R3 1 0
       20 RETURN                           R0 0

PROTO_22:
        0 GETTABLEKS                       R1 R0 K0 ["rigModel"]
        2 GETTABLEKS                       R2 R0 K1 ["rigDescriptor"]
        4 GETTABLEKS                       R3 R0 K2 ["selectedJointInstance"]
        6 GETUPVAL                         R4 0
        7 MOVE                             R5 R1
        8 CALL                             R4 1 1
        9 GETUPVAL                         R5 1
       10 MOVE                             R6 R2
       11 GETTABLEKS                       R7 R0 K3 ["overrideLabels"]
       13 CALL                             R5 2 1
       14 GETTABLEKS                       R6 R5 K4 ["labelMap"]
       16 LOADNIL                          R7
       17 LOADNIL                          R8
       18 GETUPVAL                         R9 2
       19 CALL                             R9 0 1
       20 JUMPIFNOT                        R9 ; [+25]
       21 GETTABLEKS                       R9 R0 K5 ["isMappingMode"]
       23 JUMPIFNOT                        R9 ; [+5]
       24 GETTABLEKS                       R7 R5 K6 ["mapped"]
       26 GETTABLEKS                       R8 R5 K7 ["otherMapped"]
       28 JUMP                             ; [+21]
       29 GETIMPORT                        R9 K10 [table.clone]
       31 GETTABLEKS                       R10 R5 K6 ["mapped"]
       33 CALL                             R9 1 1
       34 GETTABLEKS                       R10 R5 K7 ["otherMapped"]
       36 LOADNIL                          R11
       37 LOADNIL                          R12
       38 FORGPREP                         R10
       39 LOADB                            R15 1
       40 SETTABLE                         R15 R9 R13
       41 FORGLOOP                         R10 1 ; [-3]
       43 MOVE                             R7 R9
       44 LOADNIL                          R8
       45 JUMP                             ; [+4]
       46 GETTABLEKS                       R7 R5 K6 ["mapped"]
       48 GETTABLEKS                       R8 R5 K7 ["otherMapped"]
       50 GETUPVAL                         R9 3
       51 MOVE                             R10 R1
       52 CALL                             R9 1 0
       53 NEWTABLE                         R9 0 0
       55 GETUPVAL                         R10 4
       56 GETTABLEKS                       R10 R10 K11 ["useRef"]
       58 NEWTABLE                         R11 0 0
       60 CALL                             R10 1 1
       61 GETUPVAL                         R11 4
       62 GETTABLEKS                       R11 R11 K11 ["useRef"]
       64 LOADNIL                          R12
       65 CALL                             R11 1 1
       66 GETUPVAL                         R12 4
       67 GETTABLEKS                       R12 R12 K11 ["useRef"]
       69 LOADNIL                          R13
       70 CALL                             R12 1 1
       71 GETUPVAL                         R13 4
       72 GETTABLEKS                       R13 R13 K11 ["useRef"]
       74 NEWTABLE                         R14 0 0
       76 CALL                             R13 1 1
       77 GETUPVAL                         R14 4
       78 GETTABLEKS                       R14 R14 K12 ["useState"]
       80 LOADNIL                          R15
       81 CALL                             R14 1 2
       82 NEWCLOSURE                       R16 P0
       83 CAPTURE                          VAL R12
       84 CAPTURE                          VAL R15
       85 GETUPVAL                         R17 4
       86 GETTABLEKS                       R17 R17 K13 ["useEffect"]
       88 NEWCLOSURE                       R18 P1
       89 CAPTURE                          VAL R10
       90 CAPTURE                          VAL R11
       91 CAPTURE                          VAL R12
       92 CAPTURE                          VAL R15
       93 NEWTABLE                         R19 0 2
       95 MOVE                             R20 R1
       96 MOVE                             R21 R2
       97 SETLIST                          R19 R20 2 [1]
       99 CALL                             R17 2 0
      100 GETUPVAL                         R17 4
      101 GETTABLEKS                       R17 R17 K14 ["useCallback"]
      103 NEWCLOSURE                       R18 P2
      104 CAPTURE                          VAL R10
      105 CAPTURE                          VAL R11
      106 CAPTURE                          VAL R12
      107 CAPTURE                          VAL R15
      108 NEWTABLE                         R19 0 0
      110 CALL                             R17 2 1
      111 GETUPVAL                         R18 4
      112 GETTABLEKS                       R18 R18 K13 ["useEffect"]
      114 NEWCLOSURE                       R19 P3
      115 CAPTURE                          VAL R0
      116 CAPTURE                          VAL R14
      117 NEWTABLE                         R20 0 2
      119 MOVE                             R21 R14
      120 GETTABLEKS                       R22 R0 K15 ["onHoveredJointChanged"]
      122 SETLIST                          R20 R21 2 [1]
      124 CALL                             R18 2 0
      125 GETUPVAL                         R18 4
      126 GETTABLEKS                       R18 R18 K14 ["useCallback"]
      128 NEWCLOSURE                       R19 P4
      129 CAPTURE                          VAL R10
      130 CAPTURE                          VAL R17
      131 NEWTABLE                         R20 0 1
      133 MOVE                             R21 R17
      134 SETLIST                          R20 R21 1 [1]
      136 CALL                             R18 2 1
      137 GETUPVAL                         R19 4
      138 GETTABLEKS                       R19 R19 K14 ["useCallback"]
      140 NEWCLOSURE                       R20 P5
      141 CAPTURE                          VAL R10
      142 CAPTURE                          VAL R17
      143 NEWTABLE                         R21 0 1
      145 MOVE                             R22 R17
      146 SETLIST                          R21 R22 1 [1]
      148 CALL                             R19 2 1
      149 GETUPVAL                         R20 4
      150 GETTABLEKS                       R20 R20 K16 ["useMemo"]
      152 NEWCLOSURE                       R21 P6
      153 CAPTURE                          VAL R1
      154 CAPTURE                          UPVAL U5
      155 NEWTABLE                         R22 0 1
      157 MOVE                             R23 R1
      158 SETLIST                          R22 R23 1 [1]
      160 CALL                             R20 2 1
      161 GETUPVAL                         R21 4
      162 GETTABLEKS                       R21 R21 K14 ["useCallback"]
      164 NEWCLOSURE                       R22 P7
      165 CAPTURE                          VAL R0
      166 CAPTURE                          VAL R12
      167 CAPTURE                          VAL R13
      168 NEWTABLE                         R23 0 1
      170 GETTABLEKS                       R24 R0 K17 ["onJointClicked"]
      172 SETLIST                          R23 R24 1 [1]
      174 CALL                             R21 2 1
      175 GETUPVAL                         R22 6
      176 MOVE                             R23 R4
      177 MOVE                             R24 R6
      178 CALL                             R22 2 1
      179 NEWTABLE                         R23 0 0
      181 SETTABLEKS                       R23 R13 K18 ["current"]
      183 MOVE                             R23 R22
      184 LOADNIL                          R24
      185 LOADNIL                          R25
      186 FORGPREP                         R23
      187 GETTABLEKS                       R28 R13 K18 ["current"]
      189 GETTABLEKS                       R29 R27 K19 ["jointInstance"]
      191 GETTABLEKS                       R29 R29 K20 ["Name"]
      193 GETTABLEKS                       R30 R27 K19 ["jointInstance"]
      195 SETTABLE                         R30 R28 R29
      196 FORGLOOP                         R23 2 ; [-10]
      198 MOVE                             R23 R22
      199 LOADNIL                          R24
      200 LOADNIL                          R25
      201 FORGPREP                         R23
      202 GETUPVAL                         R28 4
      203 GETTABLEKS                       R28 R28 K21 ["createElement"]
      205 GETUPVAL                         R29 7
      206 DUPTABLE                         R30 K33 [{"jointInstance", "parentJoint", "DEPRECATED_jointLabel", "mappedLookup", "otherMappedLookup", "childJoints", "selectedJointInstance", "onJointClicked", "standardRadius", "updatePositions", "globalHoveredJointName", "mannequinHoveredJointName", "onJointHoverEnter", "onJointHoverLeave"}]
      207 GETTABLEKS                       R31 R27 K19 ["jointInstance"]
      209 SETTABLEKS                       R31 R30 K19 ["jointInstance"]
      211 GETTABLEKS                       R31 R27 K22 ["parentJoint"]
      213 SETTABLEKS                       R31 R30 K22 ["parentJoint"]
      215 GETTABLEKS                       R31 R27 K34 ["label"]
      217 SETTABLEKS                       R31 R30 K23 ["DEPRECATED_jointLabel"]
      219 SETTABLEKS                       R7 R30 K24 ["mappedLookup"]
      221 SETTABLEKS                       R8 R30 K25 ["otherMappedLookup"]
      223 GETTABLEKS                       R31 R27 K26 ["childJoints"]
      225 SETTABLEKS                       R31 R30 K26 ["childJoints"]
      227 SETTABLEKS                       R3 R30 K2 ["selectedJointInstance"]
      229 SETTABLEKS                       R21 R30 K17 ["onJointClicked"]
      231 SETTABLEKS                       R20 R30 K27 ["standardRadius"]
      233 GETTABLEKS                       R31 R0 K28 ["updatePositions"]
      235 SETTABLEKS                       R31 R30 K28 ["updatePositions"]
      237 SETTABLEKS                       R14 R30 K29 ["globalHoveredJointName"]
      239 GETTABLEKS                       R31 R0 K30 ["mannequinHoveredJointName"]
      241 SETTABLEKS                       R31 R30 K30 ["mannequinHoveredJointName"]
      243 SETTABLEKS                       R18 R30 K31 ["onJointHoverEnter"]
      245 SETTABLEKS                       R19 R30 K32 ["onJointHoverLeave"]
      247 CALL                             R28 2 1
      248 FASTCALL2                        TABLE_INSERT R9 R28 ; [+5]
      250 MOVE                             R30 R9
      251 MOVE                             R31 R28
      252 GETIMPORT                        R29 K36 [table.insert]
      254 CALL                             R29 2 0
      255 FORGLOOP                         R23 2 ; [-54]
      257 GETUPVAL                         R24 2
      258 CALL                             R24 0 1
      259 JUMPIFNOT                        R24 ; [+15]
      260 GETUPVAL                         R23 4
      261 GETTABLEKS                       R23 R23 K21 ["createElement"]
      263 GETUPVAL                         R24 8
      264 NEWTABLE                         R25 0 0
      266 GETUPVAL                         R26 4
      267 GETTABLEKS                       R26 R26 K21 ["createElement"]
      269 LOADK                            R27 K37 ["Folder"]
      270 LOADNIL                          R28
      271 MOVE                             R29 R9
      272 CALL                             R26 3 -1
      273 CALL                             R23 -1 1
      274 RETURN                           R23 1
      275 GETUPVAL                         R23 4
      276 GETTABLEKS                       R23 R23 K21 ["createElement"]
      278 LOADK                            R24 K37 ["Folder"]
      279 LOADNIL                          R25
      280 MOVE                             R26 R9
      281 CALL                             R23 3 1
      282 RETURN                           R23 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AdaptiveAnimationSupport"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Components"]
       27 GETTABLEKS                       R4 R4 K11 ["Hooks"]
       29 GETTABLEKS                       R4 R4 K12 ["useRig"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K9 ["Src"]
       36 GETTABLEKS                       R5 R5 K10 ["Components"]
       38 GETTABLEKS                       R5 R5 K13 ["Adornments"]
       40 GETTABLEKS                       R5 R5 K14 ["JointAdornmentComposite"]
       42 CALL                             R4 1 1
       43 GETTABLEKS                       R5 R4 K15 ["Component"]
       45 GETIMPORT                        R6 K5 [require]
       47 GETTABLEKS                       R7 R0 K9 ["Src"]
       49 GETTABLEKS                       R7 R7 K10 ["Components"]
       51 GETTABLEKS                       R7 R7 K11 ["Hooks"]
       53 GETTABLEKS                       R7 R7 K16 ["useMappedInstances"]
       55 CALL                             R6 1 1
       56 GETIMPORT                        R7 K5 [require]
       58 GETTABLEKS                       R8 R0 K9 ["Src"]
       60 GETTABLEKS                       R8 R8 K17 ["Types"]
       62 CALL                             R7 1 1
       63 GETIMPORT                        R8 K5 [require]
       65 GETTABLEKS                       R9 R0 K9 ["Src"]
       67 GETTABLEKS                       R9 R9 K18 ["Resources"]
       69 GETTABLEKS                       R9 R9 K19 ["Constants"]
       71 CALL                             R8 1 1
       72 GETIMPORT                        R9 K5 [require]
       74 GETTABLEKS                       R10 R0 K9 ["Src"]
       76 GETTABLEKS                       R10 R10 K10 ["Components"]
       78 GETTABLEKS                       R10 R10 K11 ["Hooks"]
       80 GETTABLEKS                       R10 R10 K20 ["useModelTransparency"]
       82 CALL                             R9 1 1
       83 GETIMPORT                        R10 K5 [require]
       85 GETTABLEKS                       R11 R0 K9 ["Src"]
       87 GETTABLEKS                       R11 R11 K21 ["Flags"]
       89 GETTABLEKS                       R11 R11 K22 ["getFFlagAdaptiveAnimationHandRigQoL"]
       91 CALL                             R10 1 1
       92 DUPCLOSURE                       R11 K23 [PROTO_1]
       93 DUPCLOSURE                       R12 K24 [PROTO_6]
       94 CAPTURE                          VAL R1
       95 CAPTURE                          VAL R11
       96 CAPTURE                          VAL R2
       97 DUPCLOSURE                       R13 K25 [PROTO_7]
       98 DUPCLOSURE                       R14 K26 [PROTO_8]
       99 CAPTURE                          VAL R13
      100 DUPCLOSURE                       R15 K27 [PROTO_9]
      101 DUPCLOSURE                       R16 K28 [PROTO_10]
      102 DUPCLOSURE                       R17 K29 [PROTO_11]
      103 CAPTURE                          VAL R8
      104 DUPCLOSURE                       R18 K30 [PROTO_12]
      105 DUPCLOSURE                       R19 K31 [PROTO_22]
      106 CAPTURE                          VAL R3
      107 CAPTURE                          VAL R6
      108 CAPTURE                          VAL R10
      109 CAPTURE                          VAL R9
      110 CAPTURE                          VAL R1
      111 CAPTURE                          VAL R8
      112 CAPTURE                          VAL R18
      113 CAPTURE                          VAL R5
      114 CAPTURE                          VAL R12
      115 DUPTABLE                         R20 K35 [{"JointAdornments", "getChildJointNames", "_test"}]
      116 SETTABLEKS                       R19 R20 K32 ["JointAdornments"]
      118 SETTABLEKS                       R14 R20 K33 ["getChildJointNames"]
      120 DUPTABLE                         R21 K41 [{"findNodeByJoint", "findClosestJoint", "processHoverEnter", "calculateStandardRadius", "buildCompositeEntries"}]
      121 SETTABLEKS                       R13 R21 K36 ["findNodeByJoint"]
      123 SETTABLEKS                       R15 R21 K37 ["findClosestJoint"]
      125 SETTABLEKS                       R16 R21 K38 ["processHoverEnter"]
      127 SETTABLEKS                       R17 R21 K39 ["calculateStandardRadius"]
      129 SETTABLEKS                       R18 R21 K40 ["buildCompositeEntries"]
      131 SETTABLEKS                       R21 R20 K34 ["_test"]
      133 RETURN                           R20 1
