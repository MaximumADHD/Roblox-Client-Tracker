PROTO_0:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["clear"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["useEffect"]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          VAL R1
        7 NEWTABLE                         R4 0 1
        9 MOVE                             R5 R1
       10 SETLIST                          R4 R5 1 [1]
       12 CALL                             R2 2 0
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K2 ["createElement"]
       16 GETTABLEKS                       R3 R0 K3 ["Session"]
       18 DUPTABLE                         R4 K10 [{"sessionId", "attributes", "focused", "report", "remove", "close"}]
       19 GETTABLEKS                       R5 R0 K4 ["sessionId"]
       21 SETTABLEKS                       R5 R4 K4 ["sessionId"]
       23 GETTABLEKS                       R5 R0 K5 ["attributes"]
       25 SETTABLEKS                       R5 R4 K5 ["attributes"]
       27 GETTABLEKS                       R5 R0 K6 ["focused"]
       29 SETTABLEKS                       R5 R4 K6 ["focused"]
       31 GETTABLEKS                       R5 R0 K7 ["report"]
       33 SETTABLEKS                       R5 R4 K7 ["report"]
       35 GETTABLEKS                       R5 R0 K8 ["remove"]
       37 SETTABLEKS                       R5 R4 K8 ["remove"]
       39 GETTABLEKS                       R5 R0 K9 ["close"]
       41 SETTABLEKS                       R5 R4 K9 ["close"]
       43 CALL                             R2 2 -1
       44 RETURN                           R2 -1

PROTO_2:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R9 R7 K0 ["sessionId"]
        8 GETTABLE                         R8 R1 R9
        9 JUMPIF                           R8 ; [+7]
       10 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       12 MOVE                             R9 R2
       13 MOVE                             R10 R7
       14 GETIMPORT                        R8 K3 [table.insert]
       16 CALL                             R8 2 0
       17 FORGLOOP                         R3 2 ; [-12]
       19 RETURN                           R2 1

PROTO_3:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 GETTABLEKS                       R6 R5 K0 ["sessionId"]
        8 LOADB                            R7 1
        9 SETTABLE                         R7 R0 R6
       10 FORGLOOP                         R1 2 ; [-5]
       12 GETIMPORT                        R1 K3 [table.clone]
       14 GETUPVAL                         R2 0
       15 CALL                             R1 1 1
       16 GETUPVAL                         R2 1
       17 GETUPVAL                         R3 2
       18 MOVE                             R4 R0
       19 CALL                             R2 2 3
       20 FORGPREP                         R2
       21 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       23 MOVE                             R8 R1
       24 MOVE                             R9 R6
       25 GETIMPORT                        R7 K5 [table.insert]
       27 CALL                             R7 2 0
       28 FORGLOOP                         R2 2 ; [-8]
       30 RETURN                           R1 1

PROTO_4:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 GETTABLEKS                       R6 R5 K0 ["sessionId"]
        8 LOADB                            R7 1
        9 SETTABLE                         R7 R0 R6
       10 FORGLOOP                         R1 2 ; [-5]
       12 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 CALL                             R1 2 1
        4 RETURN                           R1 1

PROTO_6:
        0 JUMPIFEQKNIL                     R0 ; [+4]
        2 GETUPVAL                         R2 0
        3 GETTABLE                         R1 R2 R0
        4 JUMPIFNOT                        R1 ; [+1]
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K0 ["current"]
        9 LOADNIL                          R2
       10 LOADNIL                          R3
       11 FORGPREP                         R1
       12 GETTABLEKS                       R6 R5 K1 ["sessionId"]
       14 JUMPIFNOTEQ                      R6 R0 ; [+2]
       16 RETURN                           R0 1
       17 FORGLOOP                         R1 2 ; [-6]
       19 LOADNIL                          R1
       20 RETURN                           R1 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["editSessionId"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 0
        6 NEWTABLE                         R1 0 0
        8 GETTABLEKS                       R2 R0 K1 ["boxes"]
       10 LOADNIL                          R3
       11 LOADNIL                          R4
       12 FORGPREP                         R2
       13 GETTABLEKS                       R7 R6 K2 ["sessionId"]
       15 LOADB                            R8 1
       16 SETTABLE                         R8 R1 R7
       17 FORGLOOP                         R2 2 ; [-5]
       19 GETUPVAL                         R2 1
       20 GETTABLEKS                       R3 R0 K1 ["boxes"]
       22 CALL                             R2 1 0
       23 GETUPVAL                         R2 2
       24 NEWCLOSURE                       R3 P0
       25 CAPTURE                          UPVAL U3
       26 CAPTURE                          VAL R1
       27 CALL                             R2 1 0
       28 GETUPVAL                         R2 4
       29 NEWCLOSURE                       R3 P1
       30 CAPTURE                          VAL R1
       31 CAPTURE                          UPVAL U5
       32 CALL                             R2 1 0
       33 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["Model"]
        8 GETTABLEKS                       R0 R0 K1 ["subscribeBoxes"]
       10 GETUPVAL                         R1 2
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U6
       17 CAPTURE                          UPVAL U7
       18 CALL                             R0 2 -1
       19 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 NEWTABLE                         R3 1 0
        4 GETUPVAL                         R4 1
        5 LOADB                            R5 1
        6 SETTABLE                         R5 R3 R4
        7 CALL                             R1 2 1
        8 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOTEQ                      R0 R2 ; [+3]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 MOVE                             R1 R0
        6 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Model"]
        3 GETTABLEKS                       R1 R1 K1 ["sendCommand"]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K2 ["Remove"]
        9 MOVE                             R4 R0
       10 CALL                             R1 3 0
       11 GETUPVAL                         R1 3
       12 NEWCLOSURE                       R2 P0
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          VAL R0
       15 CALL                             R1 1 0
       16 GETUPVAL                         R1 5
       17 NEWCLOSURE                       R2 P1
       18 CAPTURE                          VAL R0
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_13:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 DUPTABLE                         R4 K5 [{"sessionId", "attributes"}]
        5 GETUPVAL                         R5 0
        6 SETTABLEKS                       R5 R4 K3 ["sessionId"]
        8 GETUPVAL                         R5 1
        9 SETTABLEKS                       R5 R4 K4 ["attributes"]
       11 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       13 MOVE                             R3 R1
       14 GETIMPORT                        R2 K7 [table.insert]
       16 CALL                             R2 2 0
       17 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 NAMECALL                         R0 R0 K0 ["GenerateGUID"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["NewAttributes"]
        8 GETUPVAL                         R2 2
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          VAL R0
       11 CAPTURE                          VAL R1
       12 CALL                             R2 1 0
       13 GETUPVAL                         R2 3
       14 MOVE                             R3 R0
       15 CALL                             R2 1 0
       16 GETUPVAL                         R2 4
       17 GETTABLEKS                       R2 R2 K2 ["Model"]
       19 GETTABLEKS                       R2 R2 K3 ["sendCommand"]
       21 GETUPVAL                         R3 5
       22 GETUPVAL                         R4 6
       23 GETTABLEKS                       R4 R4 K4 ["Spawn"]
       25 MOVE                             R5 R0
       26 MOVE                             R6 R1
       27 CALL                             R2 4 0
       28 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["current"]
        3 GETTABLE                         R2 R3 R0
        4 JUMPIFNOT                        R2 ; [+4]
        5 GETTABLEKS                       R3 R2 K1 ["onAction"]
        7 MOVE                             R4 R1
        8 CALL                             R3 1 0
        9 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETTABLE                         R1 R2 R0
        4 JUMPIFNOT                        R1 ; [+3]
        5 GETUPVAL                         R1 1
        6 MOVE                             R2 R0
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_18:
        0 NEWTABLE                         R0 0 3
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["Model"]
        5 GETTABLEKS                       R1 R1 K1 ["onIntent"]
        7 GETUPVAL                         R2 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["Action"]
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          UPVAL U3
       13 CALL                             R1 3 1
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K0 ["Model"]
       17 GETTABLEKS                       R2 R2 K1 ["onIntent"]
       19 GETUPVAL                         R3 1
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K3 ["Focus"]
       23 NEWCLOSURE                       R5 P1
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          UPVAL U5
       26 CALL                             R2 3 1
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K0 ["Model"]
       30 GETTABLEKS                       R3 R3 K1 ["onIntent"]
       32 GETUPVAL                         R4 1
       33 GETUPVAL                         R5 2
       34 GETTABLEKS                       R5 R5 K4 ["Close"]
       36 GETUPVAL                         R6 6
       37 CALL                             R3 3 -1
       38 SETLIST                          R0 R1 -1 [1]
       40 NEWCLOSURE                       R1 P2
       41 CAPTURE                          VAL R0
       42 RETURN                           R1 1

PROTO_19:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 GETUPVAL                         R7 1
        7 GETTABLEKS                       R8 R5 K0 ["sessionId"]
        9 GETTABLE                         R6 R7 R8
       10 JUMPIFNOT                        R6 ; [+19]
       11 DUPTABLE                         R9 K4 [{"id", "box", "attributes"}]
       12 GETTABLEKS                       R10 R5 K0 ["sessionId"]
       14 SETTABLEKS                       R10 R9 K1 ["id"]
       16 GETTABLEKS                       R10 R6 K2 ["box"]
       18 SETTABLEKS                       R10 R9 K2 ["box"]
       20 GETTABLEKS                       R10 R6 K3 ["attributes"]
       22 SETTABLEKS                       R10 R9 K3 ["attributes"]
       24 FASTCALL2                        TABLE_INSERT R0 R9 ; [+4]
       26 MOVE                             R8 R0
       27 GETIMPORT                        R7 K7 [table.insert]
       29 CALL                             R7 2 0
       30 FORGLOOP                         R1 2 ; [-25]
       32 GETUPVAL                         R1 2
       33 GETTABLEKS                       R1 R1 K8 ["Model"]
       35 GETTABLEKS                       R1 R1 K9 ["publish"]
       37 GETUPVAL                         R2 3
       38 DUPTABLE                         R3 K13 [{"sessions", "focusedSessionId", "editSessionId"}]
       39 SETTABLEKS                       R0 R3 K10 ["sessions"]
       41 GETUPVAL                         R4 4
       42 SETTABLEKS                       R4 R3 K11 ["focusedSessionId"]
       44 GETUPVAL                         R4 5
       45 SETTABLEKS                       R4 R3 K12 ["editSessionId"]
       47 CALL                             R1 2 0
       48 GETUPVAL                         R2 4
       49 JUMPIFNOT                        R2 ; [+4]
       50 GETUPVAL                         R2 1
       51 GETUPVAL                         R3 4
       52 GETTABLE                         R1 R2 R3
       53 JUMP                             ; [+1]
       54 LOADNIL                          R1
       55 GETUPVAL                         R2 6
       56 GETUPVAL                         R3 4
       57 JUMPIFNOT                        R1 ; [+3]
       58 GETTABLEKS                       R4 R1 K14 ["panel"]
       60 JUMP                             ; [+1]
       61 LOADNIL                          R4
       62 CALL                             R2 2 0
       63 RETURN                           R0 0

PROTO_20:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 JUMPIFNOT                        R2 ; [+4]
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 0
        8 SETTABLE                         R3 R1 R2
        9 RETURN                           R1 1
       10 GETUPVAL                         R2 1
       11 LOADNIL                          R3
       12 SETTABLE                         R3 R1 R2
       13 RETURN                           R1 1

PROTO_21:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          VAL R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 CALL                             R2 1 0
        6 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R3
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R3
        5 CAPTURE                          VAL R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_25:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETTABLEKS                       R2 R0 K1 ["Channel"]
        4 GETTABLEKS                       R3 R0 K2 ["EditSessionId"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["useState"]
        9 GETUPVAL                         R5 1
       10 CALL                             R4 1 2
       11 GETUPVAL                         R6 0
       12 GETTABLEKS                       R6 R6 K3 ["useState"]
       14 GETUPVAL                         R7 1
       15 CALL                             R6 1 2
       16 GETUPVAL                         R8 2
       17 GETTABLEKS                       R8 R8 K4 ["useRefToState"]
       19 MOVE                             R9 R6
       20 CALL                             R8 1 1
       21 GETUPVAL                         R9 0
       22 GETTABLEKS                       R9 R9 K3 ["useState"]
       24 LOADNIL                          R10
       25 CALL                             R9 1 2
       26 GETUPVAL                         R11 0
       27 GETTABLEKS                       R11 R11 K3 ["useState"]
       29 NEWTABLE                         R12 0 0
       31 CALL                             R11 1 2
       32 GETUPVAL                         R13 2
       33 GETTABLEKS                       R13 R13 K4 ["useRefToState"]
       35 MOVE                             R14 R11
       36 CALL                             R13 1 1
       37 GETUPVAL                         R14 0
       38 GETTABLEKS                       R14 R14 K5 ["useRef"]
       40 NEWTABLE                         R15 0 0
       42 CALL                             R14 1 1
       43 GETUPVAL                         R15 0
       44 GETTABLEKS                       R15 R15 K6 ["useMemo"]
       46 NEWCLOSURE                       R16 P0
       47 CAPTURE                          VAL R4
       48 CAPTURE                          UPVAL U3
       49 CAPTURE                          VAL R6
       50 NEWTABLE                         R17 0 2
       52 MOVE                             R18 R4
       53 MOVE                             R19 R6
       54 SETLIST                          R17 R18 2 [1]
       56 CALL                             R15 2 1
       57 GETUPVAL                         R16 0
       58 GETTABLEKS                       R16 R16 K6 ["useMemo"]
       60 NEWCLOSURE                       R17 P1
       61 CAPTURE                          VAL R15
       62 NEWTABLE                         R18 0 1
       64 MOVE                             R19 R15
       65 SETLIST                          R18 R19 1 [1]
       67 CALL                             R16 2 1
       68 GETUPVAL                         R17 2
       69 GETTABLEKS                       R17 R17 K4 ["useRefToState"]
       71 MOVE                             R18 R16
       72 CALL                             R17 1 1
       73 JUMPIFNOT                        R9 ; [+4]
       74 GETTABLE                         R19 R16 R9
       75 JUMPIFNOT                        R19 ; [+2]
       76 MOVE                             R18 R9
       77 JUMP                             ; [+1]
       78 LOADNIL                          R18
       79 GETUPVAL                         R19 0
       80 GETTABLEKS                       R19 R19 K7 ["useEffect"]
       82 NEWCLOSURE                       R20 P2
       83 CAPTURE                          VAL R3
       84 CAPTURE                          VAL R2
       85 CAPTURE                          VAL R1
       86 CAPTURE                          VAL R5
       87 CAPTURE                          VAL R7
       88 CAPTURE                          UPVAL U3
       89 CAPTURE                          VAL R10
       90 CAPTURE                          VAL R8
       91 NEWTABLE                         R21 0 3
       93 MOVE                             R22 R1
       94 MOVE                             R23 R2
       95 MOVE                             R24 R3
       96 SETLIST                          R21 R22 3 [1]
       98 CALL                             R19 2 0
       99 GETUPVAL                         R19 0
      100 GETTABLEKS                       R19 R19 K8 ["useCallback"]
      102 NEWCLOSURE                       R20 P3
      103 CAPTURE                          VAL R2
      104 CAPTURE                          VAL R1
      105 CAPTURE                          UPVAL U4
      106 CAPTURE                          VAL R7
      107 CAPTURE                          UPVAL U3
      108 CAPTURE                          VAL R10
      109 NEWTABLE                         R21 0 2
      111 MOVE                             R22 R1
      112 MOVE                             R23 R2
      113 SETLIST                          R21 R22 2 [1]
      115 CALL                             R19 2 1
      116 GETUPVAL                         R20 0
      117 GETTABLEKS                       R20 R20 K8 ["useCallback"]
      119 NEWCLOSURE                       R21 P4
      120 CAPTURE                          VAL R10
      121 NEWTABLE                         R22 0 0
      123 CALL                             R20 2 1
      124 GETUPVAL                         R21 2
      125 GETTABLEKS                       R21 R21 K9 ["useEventConnection"]
      127 GETTABLEKS                       R22 R0 K10 ["StartTriggered"]
      129 NEWCLOSURE                       R23 P5
      130 CAPTURE                          UPVAL U5
      131 CAPTURE                          VAL R0
      132 CAPTURE                          VAL R7
      133 CAPTURE                          VAL R10
      134 CAPTURE                          VAL R2
      135 CAPTURE                          VAL R1
      136 CAPTURE                          UPVAL U4
      137 NEWTABLE                         R24 0 3
      139 MOVE                             R25 R1
      140 MOVE                             R26 R2
      141 GETTABLEKS                       R27 R0 K11 ["NewAttributes"]
      143 SETLIST                          R24 R25 3 [1]
      145 CALL                             R21 3 0
      146 GETUPVAL                         R21 0
      147 GETTABLEKS                       R21 R21 K7 ["useEffect"]
      149 NEWCLOSURE                       R22 P6
      150 CAPTURE                          VAL R2
      151 CAPTURE                          VAL R1
      152 CAPTURE                          UPVAL U6
      153 CAPTURE                          VAL R13
      154 CAPTURE                          VAL R17
      155 CAPTURE                          VAL R10
      156 CAPTURE                          VAL R20
      157 NEWTABLE                         R23 0 3
      159 MOVE                             R24 R1
      160 MOVE                             R25 R2
      161 MOVE                             R26 R20
      162 SETLIST                          R23 R24 3 [1]
      164 CALL                             R21 2 0
      165 GETTABLEKS                       R21 R0 K12 ["PublishPanel"]
      167 GETUPVAL                         R22 0
      168 GETTABLEKS                       R22 R22 K7 ["useEffect"]
      170 NEWCLOSURE                       R23 P7
      171 CAPTURE                          VAL R15
      172 CAPTURE                          VAL R11
      173 CAPTURE                          VAL R2
      174 CAPTURE                          VAL R1
      175 CAPTURE                          VAL R18
      176 CAPTURE                          VAL R3
      177 CAPTURE                          VAL R21
      178 NEWTABLE                         R24 0 7
      180 MOVE                             R25 R1
      181 MOVE                             R26 R2
      182 MOVE                             R27 R15
      183 MOVE                             R28 R11
      184 MOVE                             R29 R18
      185 MOVE                             R30 R3
      186 MOVE                             R31 R21
      187 SETLIST                          R24 R25 7 [1]
      189 CALL                             R22 2 0
      190 NEWCLOSURE                       R22 P8
      191 CAPTURE                          VAL R12
      192 NEWTABLE                         R23 0 0
      194 MOVE                             R24 R15
      195 LOADNIL                          R25
      196 LOADNIL                          R26
      197 FORGPREP                         R24
      198 GETTABLEKS                       R29 R28 K13 ["sessionId"]
      200 GETTABLEKS                       R31 R14 K14 ["current"]
      202 GETTABLE                         R30 R31 R29
      203 JUMPIFNOTEQKNIL                  R30 ; [+21]
      205 DUPTABLE                         R31 K18 [{"report", "remove", "clear"}]
      206 NEWCLOSURE                       R32 P9
      207 CAPTURE                          VAL R29
      208 CAPTURE                          VAL R12
      209 SETTABLEKS                       R32 R31 K15 ["report"]
      211 NEWCLOSURE                       R32 P10
      212 CAPTURE                          VAL R19
      213 CAPTURE                          VAL R29
      214 SETTABLEKS                       R32 R31 K16 ["remove"]
      216 NEWCLOSURE                       R32 P11
      217 CAPTURE                          VAL R29
      218 CAPTURE                          VAL R12
      219 SETTABLEKS                       R32 R31 K17 ["clear"]
      221 MOVE                             R30 R31
      222 GETTABLEKS                       R31 R14 K14 ["current"]
      224 SETTABLE                         R30 R31 R29
      225 GETUPVAL                         R31 0
      226 GETTABLEKS                       R31 R31 K19 ["createElement"]
      228 GETUPVAL                         R32 7
      229 DUPTABLE                         R33 K24 [{"Session", "clear", "sessionId", "attributes", "focused", "report", "remove", "close"}]
      230 GETTABLEKS                       R34 R0 K20 ["Session"]
      232 SETTABLEKS                       R34 R33 K20 ["Session"]
      234 GETTABLEKS                       R34 R30 K17 ["clear"]
      236 SETTABLEKS                       R34 R33 K17 ["clear"]
      238 SETTABLEKS                       R29 R33 K13 ["sessionId"]
      240 GETTABLEKS                       R34 R28 K21 ["attributes"]
      242 SETTABLEKS                       R34 R33 K21 ["attributes"]
      244 JUMPIFEQ                         R29 R18 ; [+2]
      246 LOADB                            R34 0 +1
      247 LOADB                            R34 1
      248 SETTABLEKS                       R34 R33 K22 ["focused"]
      250 GETTABLEKS                       R34 R30 K15 ["report"]
      252 SETTABLEKS                       R34 R33 K15 ["report"]
      254 GETTABLEKS                       R34 R30 K16 ["remove"]
      256 SETTABLEKS                       R34 R33 K16 ["remove"]
      258 SETTABLEKS                       R20 R33 K23 ["close"]
      260 CALL                             R31 2 1
      261 SETTABLE                         R31 R23 R29
      262 FORGLOOP                         R24 2 ; [-65]
      264 GETUPVAL                         R24 0
      265 GETTABLEKS                       R24 R24 K19 ["createElement"]
      267 GETUPVAL                         R25 0
      268 GETTABLEKS                       R25 R25 K25 ["Fragment"]
      270 LOADNIL                          R26
      271 MOVE                             R27 R23
      272 CALL                             R24 3 -1
      273 RETURN                           R24 -1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["Fragment"]
        6 DUPTABLE                         R3 K3 [{"key"}]
        7 GETTABLEKS                       R4 R0 K4 ["EditSessionId"]
        9 SETTABLEKS                       R4 R3 K2 ["key"]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K0 ["createElement"]
       14 GETUPVAL                         R5 1
       15 MOVE                             R6 R0
       16 CALL                             R4 2 -1
       17 CALL                             R1 -1 -1
       18 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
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
       31 GETTABLEKS                       R5 R5 K14 ["Util"]
       33 GETTABLEKS                       R5 R5 K15 ["BoxSessionsViewModel"]
       35 CALL                             R4 1 1
       36 GETTABLEKS                       R5 R4 K16 ["Commands"]
       38 GETTABLEKS                       R6 R4 K17 ["Intents"]
       40 DUPCLOSURE                       R7 K18 [PROTO_1]
       41 CAPTURE                          VAL R2
       42 GETIMPORT                        R8 K21 [table.freeze]
       44 NEWTABLE                         R9 0 0
       46 CALL                             R8 1 1
       47 DUPCLOSURE                       R9 K22 [PROTO_2]
       48 DUPCLOSURE                       R10 K23 [PROTO_25]
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R8
       51 CAPTURE                          VAL R3
       52 CAPTURE                          VAL R9
       53 CAPTURE                          VAL R5
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R6
       56 CAPTURE                          VAL R7
       57 DUPCLOSURE                       R11 K24 [PROTO_26]
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R10
       60 RETURN                           R11 1
