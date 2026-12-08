PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+5]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["getTokens"]
        5 CALL                             R0 0 1
        6 SETUPVAL                         R0 0
        7 GETUPVAL                         R0 0
        8 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOT                        R2 ; [+8]
        3 GETTABLEKS                       R3 R2 K0 ["icon"]
        5 GETTABLEKS                       R3 R3 K1 ["update"]
        7 GETTABLEKS                       R4 R2 K2 ["iconProps"]
        9 MOVE                             R5 R1
       10 CALL                             R3 2 0
       11 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R0 K1 [next]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 1
        4 JUMPIFNOTEQKNIL                  R0 ; [+2]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 1
        8 JUMPIF                           R1 ; [+5]
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R1 R1 K2 ["getTokens"]
       12 CALL                             R1 0 1
       13 SETUPVAL                         R1 1
       14 GETUPVAL                         R0 1
       15 GETUPVAL                         R1 0
       16 LOADNIL                          R2
       17 LOADNIL                          R3
       18 FORGPREP                         R1
       19 GETUPVAL                         R6 0
       20 LOADNIL                          R7
       21 SETTABLE                         R7 R6 R4
       22 GETUPVAL                         R7 3
       23 GETTABLE                         R6 R7 R4
       24 JUMPIFNOT                        R6 ; [+8]
       25 GETTABLEKS                       R7 R6 K3 ["icon"]
       27 GETTABLEKS                       R7 R7 K4 ["update"]
       29 GETTABLEKS                       R8 R6 K5 ["iconProps"]
       31 MOVE                             R9 R0
       32 CALL                             R7 2 0
       33 FORGLOOP                         R1 1 ; [-15]
       35 RETURN                           R0 0

PROTO_3:
        0 JUMPIFNOT                        R1 ; [+9]
        1 GETUPVAL                         R2 0
        2 DUPTABLE                         R3 K2 [{"instance", "billboard"}]
        3 SETTABLEKS                       R1 R3 K0 ["instance"]
        5 GETUPVAL                         R4 1
        6 SETTABLEKS                       R4 R3 K1 ["billboard"]
        8 SETTABLE                         R3 R2 R0
        9 RETURN                           R0 0
       10 GETUPVAL                         R2 0
       11 LOADNIL                          R3
       12 SETTABLE                         R3 R2 R0
       13 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["create"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["ROWS_MAX_HEIGHT"]
        6 LOADK                            R4 K2 [0.3]
        7 NEWCLOSURE                       R5 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          VAL R0
       10 CALL                             R2 3 1
       11 GETTABLEKS                       R3 R2 K3 ["instance"]
       13 GETTABLEKS                       R4 R1 K4 ["gui"]
       15 GETTABLEKS                       R4 R4 K5 ["namesHost"]
       17 SETTABLEKS                       R4 R3 K6 ["Parent"]
       19 SETTABLEKS                       R2 R1 K7 ["namesPanel"]
       21 GETTABLEKS                       R3 R1 K8 ["hitAreas"]
       23 GETTABLEKS                       R4 R2 K3 ["instance"]
       25 SETTABLEKS                       R4 R3 K7 ["namesPanel"]
       27 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIF                           R2 ; [+1]
        3 RETURN                           R0 0
        4 GETTABLEKS                       R3 R2 K0 ["nameEntries"]
        6 GETTABLEKS                       R4 R2 K1 ["namesPanel"]
        8 JUMPIFNOT                        R3 ; [+44]
        9 LENGTH                           R5 R3
       10 LOADN                            R6 0
       11 JUMPIFNOTLT                      R6 R5 ; [+41]
       13 MOVE                             R5 R4
       14 JUMPIF                           R5 ; [+27]
       15 GETUPVAL                         R5 1
       16 GETTABLEKS                       R5 R5 K2 ["create"]
       18 GETUPVAL                         R6 2
       19 GETTABLEKS                       R6 R6 K3 ["ROWS_MAX_HEIGHT"]
       21 LOADK                            R7 K4 [0.3]
       22 NEWCLOSURE                       R8 P0
       23 CAPTURE                          UPVAL U3
       24 CAPTURE                          VAL R0
       25 CALL                             R5 3 1
       26 GETTABLEKS                       R6 R5 K5 ["instance"]
       28 GETTABLEKS                       R7 R2 K6 ["gui"]
       30 GETTABLEKS                       R7 R7 K7 ["namesHost"]
       32 SETTABLEKS                       R7 R6 K8 ["Parent"]
       34 SETTABLEKS                       R5 R2 K1 ["namesPanel"]
       36 GETTABLEKS                       R6 R2 K9 ["hitAreas"]
       38 GETTABLEKS                       R7 R5 K5 ["instance"]
       40 SETTABLEKS                       R7 R6 K1 ["namesPanel"]
       42 GETTABLEKS                       R6 R5 K10 ["update"]
       44 DUPTABLE                         R7 K13 [{"entries", "forceHoveredInstance"}]
       45 SETTABLEKS                       R3 R7 K11 ["entries"]
       47 GETUPVAL                         R8 4
       48 SETTABLEKS                       R8 R7 K12 ["forceHoveredInstance"]
       50 MOVE                             R8 R1
       51 CALL                             R6 2 0
       52 RETURN                           R0 0
       53 JUMPIFNOT                        R4 ; [+11]
       54 GETTABLEKS                       R5 R4 K14 ["destroy"]
       56 CALL                             R5 0 0
       57 LOADNIL                          R5
       58 SETTABLEKS                       R5 R2 K1 ["namesPanel"]
       60 GETTABLEKS                       R5 R2 K9 ["hitAreas"]
       62 LOADNIL                          R6
       63 SETTABLEKS                       R6 R5 K1 ["namesPanel"]
       65 RETURN                           R0 0

PROTO_6:
        0 GETIMPORT                        R0 K1 [next]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 1
        4 JUMPIFNOTEQKNIL                  R0 ; [+2]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 1
        8 JUMPIF                           R1 ; [+5]
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R1 R1 K2 ["getTokens"]
       12 CALL                             R1 0 1
       13 SETUPVAL                         R1 1
       14 GETUPVAL                         R0 1
       15 GETUPVAL                         R1 0
       16 LOADNIL                          R2
       17 LOADNIL                          R3
       18 FORGPREP                         R1
       19 GETUPVAL                         R6 0
       20 LOADNIL                          R7
       21 SETTABLE                         R7 R6 R4
       22 GETUPVAL                         R6 3
       23 MOVE                             R7 R4
       24 MOVE                             R8 R0
       25 CALL                             R6 2 0
       26 FORGLOOP                         R1 1 ; [-8]
       28 RETURN                           R0 0

PROTO_7:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 JUMPIFEQKNIL                     R2 ; [+3]
        4 GETUPVAL                         R2 0
        5 GETTABLE                         R1 R2 R0
        6 RETURN                           R1 1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["members"]
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 LOADB                            R6 0
        6 GETUPVAL                         R7 0
        7 JUMPIFEQKNIL                     R7 ; [+3]
        9 GETUPVAL                         R7 0
       10 GETTABLE                         R6 R7 R5
       11 JUMPIFNOT                        R6 ; [+2]
       12 LOADB                            R6 1
       13 RETURN                           R6 1
       14 FORGLOOP                         R1 2 ; [-10]
       16 LOADB                            R1 0
       17 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKNIL                  R1 ; [+3]
        3 LOADB                            R1 0
        4 RETURN                           R1 1
        5 GETTABLEKS                       R1 R0 K0 ["billboard"]
        7 GETUPVAL                         R2 0
        8 JUMPIFNOTEQ                      R1 R2 ; [+3]
       10 LOADB                            R1 1
       11 RETURN                           R1 1
       12 GETUPVAL                         R2 1
       13 GETUPVAL                         R3 0
       14 GETTABLE                         R1 R2 R3
       15 JUMPIFNOT                        R1 ; [+3]
       16 GETTABLEKS                       R2 R1 K1 ["cluster"]
       18 JUMP                             ; [+1]
       19 LOADNIL                          R2
       20 LOADB                            R3 0
       21 JUMPIFEQKNIL                     R2 ; [+11]
       23 GETIMPORT                        R4 K4 [table.find]
       25 MOVE                             R5 R2
       26 GETTABLEKS                       R6 R0 K0 ["billboard"]
       28 CALL                             R4 2 1
       29 JUMPIFNOTEQKNIL                  R4 ; [+2]
       31 LOADB                            R3 0 +1
       32 LOADB                            R3 1
       33 RETURN                           R3 1

PROTO_10:
        0 LOADB                            R2 1
        1 GETUPVAL                         R4 0
        2 GETTABLE                         R3 R4 R0
        3 JUMPIFNOTEQKNIL                  R3 ; [+41]
        5 LOADB                            R2 0
        6 GETUPVAL                         R3 1
        7 JUMPIFEQKNIL                     R3 ; [+3]
        9 GETUPVAL                         R3 1
       10 GETTABLE                         R2 R3 R0
       11 JUMPIF                           R2 ; [+33]
       12 GETUPVAL                         R3 2
       13 JUMPIFNOTEQKNIL                  R3 ; [+3]
       15 LOADB                            R2 0
       16 RETURN                           R2 1
       17 GETTABLEKS                       R3 R1 K0 ["billboard"]
       19 GETUPVAL                         R4 2
       20 JUMPIFNOTEQ                      R3 R4 ; [+3]
       22 LOADB                            R2 1
       23 RETURN                           R2 1
       24 GETUPVAL                         R4 3
       25 GETUPVAL                         R5 2
       26 GETTABLE                         R3 R4 R5
       27 JUMPIFNOT                        R3 ; [+3]
       28 GETTABLEKS                       R4 R3 K1 ["cluster"]
       30 JUMP                             ; [+1]
       31 LOADNIL                          R4
       32 LOADB                            R2 0
       33 JUMPIFEQKNIL                     R4 ; [+11]
       35 GETIMPORT                        R5 K4 [table.find]
       37 MOVE                             R6 R4
       38 GETTABLEKS                       R7 R1 K0 ["billboard"]
       40 CALL                             R5 2 1
       41 JUMPIFNOTEQKNIL                  R5 ; [+2]
       43 LOADB                            R2 0 +1
       44 LOADB                            R2 1
       45 RETURN                           R2 1

PROTO_11:
        0 LOADB                            R2 1
        1 SETTABLE                         R2 R0 R1
        2 GETUPVAL                         R3 0
        3 GETTABLE                         R2 R3 R1
        4 JUMPIFNOT                        R2 ; [+3]
        5 GETTABLEKS                       R3 R2 K0 ["representative"]
        7 JUMP                             ; [+1]
        8 LOADNIL                          R3
        9 JUMPIFNOT                        R3 ; [+4]
       10 JUMPIFEQ                         R3 R1 ; [+3]
       12 LOADB                            R4 1
       13 SETTABLE                         R4 R0 R3
       14 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R5 1
        5 LOADB                            R6 1
        6 SETTABLE                         R6 R5 R3
        7 FORGLOOP                         R0 1 ; [-4]
        9 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R2 R0 K0 ["soloed"]
        2 GETTABLEKS                       R3 R1 K0 ["soloed"]
        4 JUMPIFEQ                         R2 R3 ; [+4]
        6 GETTABLEKS                       R2 R0 K0 ["soloed"]
        8 RETURN                           R2 1
        9 GETTABLEKS                       R2 R0 K1 ["rank"]
       11 GETTABLEKS                       R3 R1 K1 ["rank"]
       13 JUMPIFEQ                         R2 R3 ; [+10]
       15 GETTABLEKS                       R3 R0 K1 ["rank"]
       17 GETTABLEKS                       R4 R1 K1 ["rank"]
       19 JUMPIFLT                         R3 R4 ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 RETURN                           R2 1
       24 GETTABLEKS                       R3 R0 K2 ["key"]
       26 GETTABLEKS                       R4 R1 K2 ["key"]
       28 JUMPIFLT                         R3 R4 ; [+2]
       30 LOADB                            R2 0 +1
       31 LOADB                            R2 1
       32 RETURN                           R2 1

PROTO_14:
        0 NEWTABLE                         R2 0 0
        2 LOADNIL                          R3
        3 GETTABLEKS                       R4 R1 K0 ["representative"]
        5 LOADB                            R5 0
        6 JUMPIFEQKNIL                     R4 ; [+5]
        8 JUMPIFNOTEQ                      R4 R0 ; [+2]
       10 LOADB                            R5 0 +1
       11 LOADB                            R5 1
       12 NOT                              R6 R5
       13 JUMPIFNOT                        R6 ; [+6]
       14 GETTABLEKS                       R7 R1 K1 ["occluded"]
       16 JUMPIFNOTEQKB                    R7 TRUE ; [+2]
       18 LOADB                            R6 0 +1
       19 LOADB                            R6 1
       20 GETTABLEKS                       R7 R1 K2 ["cluster"]
       22 JUMPIF                           R7 ; [+5]
       23 NEWTABLE                         R7 0 1
       25 MOVE                             R8 R0
       26 SETLIST                          R7 R8 1 [1]
       28 MOVE                             R8 R7
       29 LOADNIL                          R9
       30 LOADNIL                          R10
       31 FORGPREP                         R8
       32 GETUPVAL                         R14 0
       33 GETTABLE                         R13 R14 R12
       34 JUMPIFNOT                        R13 ; [+123]
       35 GETTABLEKS                       R14 R13 K3 ["members"]
       37 LOADNIL                          R15
       38 LOADNIL                          R16
       39 FORGPREP                         R14
       40 GETUPVAL                         R20 1
       41 GETTABLE                         R19 R20 R18
       42 JUMPIFNOT                        R19 ; [+113]
       43 GETTABLEKS                       R20 R19 K4 ["nameKey"]
       45 JUMPIFNOT                        R20 ; [+110]
       46 LOADB                            R20 1
       47 GETUPVAL                         R22 2
       48 GETTABLE                         R21 R22 R18
       49 JUMPIFNOTEQKNIL                  R21 ; [+41]
       51 LOADB                            R20 0
       52 GETUPVAL                         R21 3
       53 JUMPIFEQKNIL                     R21 ; [+3]
       55 GETUPVAL                         R21 3
       56 GETTABLE                         R20 R21 R18
       57 JUMPIF                           R20 ; [+33]
       58 GETUPVAL                         R21 4
       59 JUMPIFNOTEQKNIL                  R21 ; [+3]
       61 LOADB                            R20 0
       62 JUMP                             ; [+28]
       63 GETTABLEKS                       R21 R19 K5 ["billboard"]
       65 GETUPVAL                         R22 4
       66 JUMPIFNOTEQ                      R21 R22 ; [+3]
       68 LOADB                            R20 1
       69 JUMP                             ; [+21]
       70 GETUPVAL                         R22 0
       71 GETUPVAL                         R23 4
       72 GETTABLE                         R21 R22 R23
       73 JUMPIFNOT                        R21 ; [+3]
       74 GETTABLEKS                       R22 R21 K2 ["cluster"]
       76 JUMP                             ; [+1]
       77 LOADNIL                          R22
       78 LOADB                            R20 0
       79 JUMPIFEQKNIL                     R22 ; [+11]
       81 GETIMPORT                        R23 K8 [table.find]
       83 MOVE                             R24 R22
       84 GETTABLEKS                       R25 R19 K5 ["billboard"]
       86 CALL                             R23 2 1
       87 JUMPIFNOTEQKNIL                  R23 ; [+2]
       89 LOADB                            R20 0 +1
       90 LOADB                            R20 1
       91 JUMPIFNOT                        R20 ; [+64]
       92 GETUPVAL                         R21 2
       93 GETTABLE                         R20 R21 R18
       94 JUMPIFNOT                        R20 ; [+11]
       95 JUMPIFNOT                        R3 ; [+9]
       96 FASTCALL2                        MATH_MAX R3 R20 ; [+5]
       98 MOVE                             R22 R3
       99 MOVE                             R23 R20
      100 GETIMPORT                        R21 K11 [math.max]
      102 CALL                             R21 2 1
      103 MOVE                             R3 R21
      104 JUMP                             ; [+1]
      105 MOVE                             R3 R20
      106 JUMPIFNOT                        R6 ; [+49]
      107 GETUPVAL                         R21 5
      108 GETTABLEKS                       R21 R21 K12 ["meterVariant"]
      110 MOVE                             R22 R20
      111 CALL                             R21 1 1
      112 GETTABLEKS                       R22 R19 K4 ["nameKey"]
      114 DUPTABLE                         R25 K17 [{"entry", "soloed", "rank", "key"}]
      115 DUPTABLE                         R26 K23 [{["key"], ["name"], ["order"] = 0, ["variant"], ["instance"]}]
      116 FASTCALL1                        TOSTRING R22 ; [+3]
      117 MOVE                             R28 R22
      118 GETIMPORT                        R27 K25 [tostring]
      120 CALL                             R27 1 1
      121 SETTABLEKS                       R27 R26 K16 ["key"]
      123 GETTABLEKS                       R27 R18 K26 ["Name"]
      125 SETTABLEKS                       R27 R26 K18 ["name"]
      127 SETTABLEKS                       R21 R26 K21 ["variant"]
      129 SETTABLEKS                       R18 R26 K22 ["instance"]
      131 SETTABLEKS                       R26 R25 K13 ["entry"]
      133 LOADB                            R26 0
      134 GETUPVAL                         R27 3
      135 JUMPIFEQKNIL                     R27 ; [+3]
      137 GETUPVAL                         R27 3
      138 GETTABLE                         R26 R27 R18
      139 SETTABLEKS                       R26 R25 K14 ["soloed"]
      141 GETUPVAL                         R26 5
      142 GETTABLEKS                       R26 R26 K27 ["variantRank"]
      144 MOVE                             R27 R21
      145 CALL                             R26 1 1
      146 SETTABLEKS                       R26 R25 K15 ["rank"]
      148 SETTABLEKS                       R22 R25 K16 ["key"]
      150 FASTCALL2                        TABLE_INSERT R2 R25 ; [+4]
      152 MOVE                             R24 R2
      153 GETIMPORT                        R23 K29 [table.insert]
      155 CALL                             R23 2 0
      156 FORGLOOP                         R14 2 ; [-117]
      158 FORGLOOP                         R8 2 ; [-127]
      160 GETIMPORT                        R8 K31 [table.sort]
      162 MOVE                             R9 R2
      163 GETUPVAL                         R10 6
      164 CALL                             R8 2 0
      165 NEWTABLE                         R8 0 0
      167 LOADK                            R9 K32 [""]
      168 MOVE                             R10 R2
      169 LOADNIL                          R11
      170 LOADNIL                          R12
      171 FORGPREP                         R10
      172 GETTABLEKS                       R15 R14 K13 ["entry"]
      174 SETTABLEKS                       R13 R15 K19 ["order"]
      176 FASTCALL2                        TABLE_INSERT R8 R15 ; [+5]
      178 MOVE                             R17 R8
      179 MOVE                             R18 R15
      180 GETIMPORT                        R16 K29 [table.insert]
      182 CALL                             R16 2 0
      183 MOVE                             R16 R9
      184 LOADK                            R17 K33 ["%*|%*|%*|%*;"]
      185 GETTABLEKS                       R19 R15 K16 ["key"]
      187 GETTABLEKS                       R20 R15 K18 ["name"]
      189 MOVE                             R21 R13
      190 GETTABLEKS                       R22 R15 K21 ["variant"]
      192 NAMECALL                         R17 R17 K34 ["format"]
      194 CALL                             R17 5 1
      195 CONCAT                           R9 R16 R17
      196 FORGLOOP                         R10 2 ; [-25]
      198 MOVE                             R10 R8
      199 MOVE                             R11 R9
      200 MOVE                             R12 R3
      201 RETURN                           R10 3

PROTO_15:
        0 GETIMPORT                        R0 K1 [next]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 1
        4 JUMPIFNOTEQKNIL                  R0 ; [+2]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 0
        8 LOADNIL                          R1
        9 LOADNIL                          R2
       10 FORGPREP                         R0
       11 GETUPVAL                         R5 0
       12 LOADNIL                          R6
       13 SETTABLE                         R6 R5 R3
       14 GETUPVAL                         R6 1
       15 GETTABLE                         R5 R6 R3
       16 JUMPIFNOT                        R5 ; [+33]
       17 GETUPVAL                         R6 2
       18 MOVE                             R7 R3
       19 MOVE                             R8 R5
       20 CALL                             R6 2 3
       21 GETTABLEKS                       R9 R5 K2 ["nameSignature"]
       23 JUMPIFEQ                         R9 R7 ; [+8]
       25 SETTABLEKS                       R7 R5 K2 ["nameSignature"]
       27 SETTABLEKS                       R6 R5 K3 ["nameEntries"]
       29 GETUPVAL                         R9 3
       30 LOADB                            R10 1
       31 SETTABLE                         R10 R9 R3
       32 GETUPVAL                         R9 4
       33 GETTABLEKS                       R9 R9 K4 ["meterVariant"]
       35 MOVE                             R10 R8
       36 CALL                             R9 1 1
       37 GETTABLEKS                       R10 R5 K5 ["iconProps"]
       39 GETTABLEKS                       R10 R10 K6 ["variant"]
       41 JUMPIFEQ                         R10 R9 ; [+8]
       43 GETTABLEKS                       R10 R5 K5 ["iconProps"]
       45 SETTABLEKS                       R9 R10 K6 ["variant"]
       47 GETUPVAL                         R10 5
       48 LOADB                            R11 1
       49 SETTABLE                         R11 R10 R3
       50 FORGLOOP                         R0 1 ; [-40]
       52 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 2
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_17:
        0 LOADNIL                          R0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 LOADNIL                          R1
        4 LOADNIL                          R2
        5 FORGPREP                         R0
        6 GETUPVAL                         R5 2
        7 LOADB                            R6 1
        8 SETTABLE                         R6 R5 R3
        9 GETUPVAL                         R5 3
       10 LOADB                            R6 1
       11 SETTABLE                         R6 R5 R3
       12 FORGLOOP                         R0 1 ; [-7]
       14 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETTABLEKS                       R5 R4 K0 ["iconProps"]
        6 GETTABLEKS                       R7 R4 K1 ["members"]
        8 LOADNIL                          R8
        9 LOADNIL                          R9
       10 FORGPREP                         R7
       11 LOADB                            R12 0
       12 GETUPVAL                         R13 1
       13 JUMPIFEQKNIL                     R13 ; [+3]
       15 GETUPVAL                         R13 1
       16 GETTABLE                         R12 R13 R11
       17 JUMPIFNOT                        R12 ; [+2]
       18 LOADB                            R6 1
       19 JUMP                             ; [+3]
       20 FORGLOOP                         R7 2 ; [-10]
       22 LOADB                            R6 0
       23 GETUPVAL                         R8 2
       24 JUMPIFEQ                         R8 R3 ; [+2]
       26 LOADB                            R7 0 +1
       27 LOADB                            R7 1
       28 GETTABLEKS                       R8 R5 K2 ["selected"]
       30 JUMPIFNOTEQ                      R8 R6 ; [+5]
       32 GETTABLEKS                       R8 R5 K3 ["hovered"]
       34 JUMPIFEQ                         R8 R7 ; [+8]
       36 SETTABLEKS                       R6 R5 K2 ["selected"]
       38 SETTABLEKS                       R7 R5 K3 ["hovered"]
       40 GETUPVAL                         R8 3
       41 LOADB                            R9 1
       42 SETTABLE                         R9 R8 R3
       43 FORGLOOP                         R0 2 ; [-40]
       45 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQ                      R1 R0 ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 0
        5 JUMPIFNOT                        R1 ; [+4]
        6 GETUPVAL                         R1 0
        7 LOADB                            R2 0
        8 SETTABLEKS                       R2 R1 K0 ["Active"]
       10 SETUPVAL                         R0 0
       11 JUMPIFNOT                        R0 ; [+3]
       12 LOADB                            R1 1
       13 SETTABLEKS                       R1 R0 K0 ["Active"]
       15 RETURN                           R0 0

PROTO_20:
        0 SETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 0
        3 GETUPVAL                         R1 2
        4 LOADNIL                          R2
        5 LOADNIL                          R3
        6 FORGPREP                         R1
        7 GETUPVAL                         R6 3
        8 LOADB                            R7 1
        9 SETTABLE                         R7 R6 R4
       10 FORGLOOP                         R1 1 ; [-4]
       12 RETURN                           R0 0

PROTO_21:
        0 LOADB                            R1 1
        1 GETUPVAL                         R3 0
        2 GETTABLE                         R2 R3 R0
        3 JUMPIFNOTEQKNIL                  R2 ; [+7]
        5 GETUPVAL                         R3 1
        6 GETTABLE                         R2 R3 R0
        7 JUMPIFNOTEQKNIL                  R2 ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 RETURN                           R1 1

PROTO_22:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOT                        R2 ; [+1]
        3 RETURN                           R2 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["getEmissionPosition"]
        7 MOVE                             R4 R1
        8 CALL                             R3 1 1
        9 GETUPVAL                         R4 2
       10 GETTABLEKS                       R4 R4 K1 ["create"]
       12 GETUPVAL                         R5 3
       13 ORK                              R6 R3 K2 [{0, 0, 0}]
       14 CALL                             R4 2 1
       15 GETTABLEKS                       R5 R4 K3 ["billboard"]
       17 JUMPIFNOTEQKNIL                  R3 ; [+2]
       19 LOADB                            R6 0 +1
       20 LOADB                            R6 1
       21 SETTABLEKS                       R6 R5 K4 ["Enabled"]
       23 GETUPVAL                         R5 4
       24 GETTABLEKS                       R5 R5 K1 ["create"]
       26 GETUPVAL                         R6 5
       27 GETTABLEKS                       R6 R6 K5 ["get"]
       29 CALL                             R6 0 -1
       30 CALL                             R5 -1 1
       31 GETTABLEKS                       R6 R5 K6 ["instance"]
       33 GETTABLEKS                       R7 R4 K7 ["iconHost"]
       35 SETTABLEKS                       R7 R6 K8 ["Parent"]
       37 GETUPVAL                         R6 6
       38 ADDK                             R6 R6 K9 [1]
       39 SETUPVAL                         R6 6
       40 GETTABLEKS                       R6 R4 K3 ["billboard"]
       42 GETUPVAL                         R7 7
       43 DUPTABLE                         R8 K17 [{"gui", "source", "members", "key", "icon", "iconProps", "hitAreas"}]
       44 SETTABLEKS                       R4 R8 K10 ["gui"]
       46 SETTABLEKS                       R0 R8 K11 ["source"]
       48 NEWTABLE                         R9 0 0
       50 SETTABLEKS                       R9 R8 K12 ["members"]
       52 GETUPVAL                         R9 6
       53 SETTABLEKS                       R9 R8 K13 ["key"]
       55 SETTABLEKS                       R5 R8 K14 ["icon"]
       57 DUPTABLE                         R9 K27 [{["merged"] = False, ["selected"] = False, ["hovered"] = False, ["count"] = 0, ["transparency"] = 0.3, ["variant"]}]
       58 GETUPVAL                         R10 8
       59 GETTABLEKS                       R10 R10 K28 ["Standard"]
       61 SETTABLEKS                       R10 R9 K26 ["variant"]
       63 SETTABLEKS                       R9 R8 K15 ["iconProps"]
       65 DUPTABLE                         R9 K30 [{"iconHost", "namesHost"}]
       66 GETTABLEKS                       R10 R4 K7 ["iconHost"]
       68 SETTABLEKS                       R10 R9 K7 ["iconHost"]
       70 GETTABLEKS                       R10 R4 K29 ["namesHost"]
       72 SETTABLEKS                       R10 R9 K29 ["namesHost"]
       74 SETTABLEKS                       R9 R8 K16 ["hitAreas"]
       76 SETTABLE                         R8 R7 R6
       77 GETUPVAL                         R7 0
       78 SETTABLE                         R6 R7 R0
       79 GETUPVAL                         R7 9
       80 LOADB                            R8 1
       81 SETTABLE                         R8 R7 R6
       82 RETURN                           R6 1

PROTO_23:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 MOVE                             R4 R0
        3 CALL                             R2 2 1
        4 GETUPVAL                         R4 1
        5 GETTABLE                         R3 R4 R2
        6 GETTABLEKS                       R3 R3 K0 ["members"]
        8 GETIMPORT                        R4 K3 [table.find]
       10 MOVE                             R5 R3
       11 MOVE                             R6 R0
       12 CALL                             R4 2 1
       13 JUMPIF                           R4 ; [+7]
       14 FASTCALL2                        TABLE_INSERT R3 R0 ; [+5]
       16 MOVE                             R5 R3
       17 MOVE                             R6 R0
       18 GETIMPORT                        R4 K5 [table.insert]
       20 CALL                             R4 2 0
       21 GETUPVAL                         R5 2
       22 GETTABLE                         R4 R5 R0
       23 JUMPIFNOT                        R4 ; [+3]
       24 SETTABLEKS                       R2 R4 K6 ["billboard"]
       26 JUMP                             ; [+5]
       27 GETUPVAL                         R5 2
       28 DUPTABLE                         R6 K7 [{"billboard"}]
       29 SETTABLEKS                       R2 R6 K6 ["billboard"]
       31 SETTABLE                         R6 R5 R0
       32 GETUPVAL                         R5 3
       33 LOADB                            R6 1
       34 SETTABLE                         R6 R5 R2
       35 GETUPVAL                         R7 1
       36 GETTABLE                         R6 R7 R2
       37 JUMPIFNOT                        R6 ; [+3]
       38 GETTABLEKS                       R7 R6 K8 ["representative"]
       40 JUMP                             ; [+1]
       41 LOADNIL                          R7
       42 JUMPIFNOT                        R7 ; [+4]
       43 JUMPIFEQ                         R7 R2 ; [+3]
       45 LOADB                            R8 1
       46 SETTABLE                         R8 R5 R7
       47 RETURN                           R2 1

PROTO_24:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 GETUPVAL                         R2 0
        3 LOADNIL                          R3
        4 SETTABLE                         R3 R2 R0
        5 GETUPVAL                         R2 1
        6 LOADNIL                          R3
        7 SETTABLE                         R3 R2 R0
        8 GETUPVAL                         R2 2
        9 JUMPIFNOTEQ                      R2 R0 ; [+3]
       11 LOADNIL                          R2
       12 SETUPVAL                         R2 2
       13 JUMPIF                           R1 ; [+1]
       14 RETURN                           R0 0
       15 GETTABLEKS                       R2 R1 K0 ["billboard"]
       17 GETUPVAL                         R3 3
       18 LOADB                            R4 1
       19 SETTABLE                         R4 R3 R2
       20 GETUPVAL                         R5 4
       21 GETTABLE                         R4 R5 R2
       22 JUMPIFNOT                        R4 ; [+3]
       23 GETTABLEKS                       R5 R4 K1 ["representative"]
       25 JUMP                             ; [+1]
       26 LOADNIL                          R5
       27 JUMPIFNOT                        R5 ; [+4]
       28 JUMPIFEQ                         R5 R2 ; [+3]
       30 LOADB                            R6 1
       31 SETTABLE                         R6 R3 R5
       32 GETUPVAL                         R4 4
       33 GETTABLE                         R3 R4 R2
       34 JUMPIFNOT                        R3 ; [+88]
       35 GETIMPORT                        R4 K4 [table.find]
       37 GETTABLEKS                       R5 R3 K5 ["members"]
       39 MOVE                             R6 R0
       40 CALL                             R4 2 1
       41 JUMPIFNOT                        R4 ; [+6]
       42 GETIMPORT                        R5 K7 [table.remove]
       44 GETTABLEKS                       R6 R3 K5 ["members"]
       46 MOVE                             R7 R4
       47 CALL                             R5 2 0
       48 GETTABLEKS                       R6 R3 K5 ["members"]
       50 LENGTH                           R5 R6
       51 JUMPIFNOTEQKN                    R5 K8 [0] ; [+71]
       53 GETUPVAL                         R6 5
       54 GETTABLEKS                       R7 R3 K9 ["source"]
       56 GETTABLE                         R5 R6 R7
       57 JUMPIFNOTEQ                      R5 R2 ; [+6]
       59 GETUPVAL                         R5 5
       60 GETTABLEKS                       R6 R3 K9 ["source"]
       62 LOADNIL                          R7
       63 SETTABLE                         R7 R5 R6
       64 GETTABLEKS                       R5 R3 K10 ["icon"]
       66 GETTABLEKS                       R5 R5 K11 ["destroy"]
       68 CALL                             R5 0 0
       69 GETTABLEKS                       R5 R3 K12 ["namesPanel"]
       71 JUMPIFNOT                        R5 ; [+5]
       72 GETTABLEKS                       R5 R3 K12 ["namesPanel"]
       74 GETTABLEKS                       R5 R5 K11 ["destroy"]
       76 CALL                             R5 0 0
       77 GETUPVAL                         R5 4
       78 LOADNIL                          R6
       79 SETTABLE                         R6 R5 R2
       80 GETUPVAL                         R5 6
       81 JUMPIFNOTEQ                      R5 R2 ; [+5]
       83 LOADNIL                          R5
       84 SETUPVAL                         R5 6
       85 LOADB                            R5 0
       86 SETUPVAL                         R5 7
       87 GETUPVAL                         R5 8
       88 JUMPIFNOTEQ                      R5 R2 ; [+13]
       90 GETUPVAL                         R5 8
       91 JUMPIFNOTEQKNIL                  R5 ; [+2]
       93 JUMP                             ; [+8]
       94 GETUPVAL                         R5 8
       95 JUMPIFNOT                        R5 ; [+4]
       96 GETUPVAL                         R5 8
       97 LOADB                            R6 0
       98 SETTABLEKS                       R6 R5 K13 ["Active"]
      100 LOADNIL                          R5
      101 SETUPVAL                         R5 8
      102 GETTABLEKS                       R5 R3 K14 ["gui"]
      104 GETTABLEKS                       R5 R5 K11 ["destroy"]
      106 CALL                             R5 0 0
      107 GETTABLEKS                       R5 R3 K15 ["cluster"]
      109 JUMPIFNOT                        R5 ; [+13]
      110 GETTABLEKS                       R5 R3 K15 ["cluster"]
      112 LOADNIL                          R6
      113 LOADNIL                          R7
      114 FORGPREP                         R5
      115 GETUPVAL                         R11 4
      116 GETTABLE                         R10 R11 R9
      117 JUMPIFNOT                        R10 ; [+3]
      118 LOADNIL                          R11
      119 SETTABLEKS                       R11 R10 K1 ["representative"]
      121 FORGLOOP                         R5 2 ; [-7]
      123 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R2 0
        1 SETTABLE                         R1 R2 R0
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["meterVariant"]
        5 MOVE                             R3 R1
        6 CALL                             R2 1 1
        7 GETUPVAL                         R4 2
        8 GETTABLE                         R3 R4 R0
        9 JUMPIFNOT                        R3 ; [+26]
       10 GETTABLEKS                       R4 R3 K1 ["nameKey"]
       12 JUMPIFNOT                        R4 ; [+23]
       13 GETTABLEKS                       R4 R3 K0 ["meterVariant"]
       15 JUMPIFEQ                         R4 R2 ; [+20]
       17 SETTABLEKS                       R2 R3 K0 ["meterVariant"]
       19 GETUPVAL                         R4 3
       20 GETTABLEKS                       R5 R3 K2 ["billboard"]
       22 LOADB                            R6 1
       23 SETTABLE                         R6 R4 R5
       24 GETUPVAL                         R7 4
       25 GETTABLE                         R6 R7 R5
       26 JUMPIFNOT                        R6 ; [+3]
       27 GETTABLEKS                       R7 R6 K3 ["representative"]
       29 JUMP                             ; [+1]
       30 LOADNIL                          R7
       31 JUMPIFNOT                        R7 ; [+4]
       32 JUMPIFEQ                         R7 R5 ; [+3]
       34 LOADB                            R8 1
       35 SETTABLE                         R8 R4 R7
       36 RETURN                           R0 0

PROTO_26:
        0 GETTABLEKS                       R1 R0 K0 ["members"]
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 GETUPVAL                         R6 0
        6 GETTABLEKS                       R6 R6 K1 ["getEmissionPosition"]
        8 MOVE                             R7 R5
        9 CALL                             R6 1 1
       10 JUMPIFNOT                        R6 ; [+1]
       11 RETURN                           R6 1
       12 FORGLOOP                         R1 2 ; [-8]
       14 LOADNIL                          R1
       15 RETURN                           R1 1

PROTO_27:
        0 GETTABLEKS                       R3 R1 K0 ["occluded"]
        2 JUMPIFEQ                         R3 R2 ; [+18]
        4 SETTABLEKS                       R2 R1 K0 ["occluded"]
        6 GETUPVAL                         R3 0
        7 LOADB                            R4 1
        8 SETTABLE                         R4 R3 R0
        9 GETUPVAL                         R5 1
       10 GETTABLE                         R4 R5 R0
       11 JUMPIFNOT                        R4 ; [+3]
       12 GETTABLEKS                       R5 R4 K1 ["representative"]
       14 JUMP                             ; [+1]
       15 LOADNIL                          R5
       16 JUMPIFNOT                        R5 ; [+4]
       17 JUMPIFEQ                         R5 R0 ; [+3]
       19 LOADB                            R6 1
       20 SETTABLE                         R6 R3 R5
       21 JUMPIFNOT                        R2 ; [+2]
       22 LOADK                            R3 K2 [0.7]
       23 JUMP                             ; [+1]
       24 LOADK                            R3 K3 [0.3]
       25 GETTABLEKS                       R4 R1 K4 ["iconProps"]
       27 GETTABLEKS                       R4 R4 K5 ["transparency"]
       29 JUMPIFEQ                         R4 R3 ; [+8]
       31 GETTABLEKS                       R4 R1 K4 ["iconProps"]
       33 SETTABLEKS                       R3 R4 K5 ["transparency"]
       35 GETUPVAL                         R4 2
       36 LOADB                            R5 1
       37 SETTABLE                         R5 R4 R0
       38 RETURN                           R0 0

PROTO_28:
        0 LOADB                            R3 0
        1 SUB                              R4 R1 R2
        2 GETTABLEKS                       R4 R4 K0 ["Magnitude"]
        4 LOADN                            R5 30
        5 JUMPIFNOTLT                      R5 R4 ; [+9]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K1 ["isOccluded"]
       10 MOVE                             R4 R2
       11 MOVE                             R5 R1
       12 GETTABLEKS                       R6 R0 K2 ["source"]
       14 CALL                             R3 3 1
       15 RETURN                           R3 1

PROTO_29:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R6 1
        2 GETTABLE                         R5 R6 R0
        3 GETTABLE                         R3 R4 R5
        4 GETTABLEKS                       R3 R3 K0 ["key"]
        6 GETUPVAL                         R5 0
        7 GETUPVAL                         R7 1
        8 GETTABLE                         R6 R7 R1
        9 GETTABLE                         R4 R5 R6
       10 GETTABLEKS                       R4 R4 K0 ["key"]
       12 JUMPIFLT                         R3 R4 ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 RETURN                           R2 1

PROTO_30:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 GETTABLEKS                       R3 R0 K0 ["CFrame"]
        4 GETTABLEKS                       R3 R3 K1 ["Position"]
        6 NEWTABLE                         R4 0 0
        8 NEWTABLE                         R5 0 0
       10 GETUPVAL                         R6 0
       11 LOADNIL                          R7
       12 LOADNIL                          R8
       13 FORGPREP                         R6
       14 LOADNIL                          R11
       15 SETTABLEKS                       R11 R10 K2 ["cluster"]
       17 LOADNIL                          R11
       18 SETTABLEKS                       R11 R10 K3 ["representative"]
       20 GETTABLEKS                       R12 R10 K4 ["members"]
       22 LOADNIL                          R13
       23 LOADNIL                          R14
       24 FORGPREP                         R12
       25 LOADB                            R17 0
       26 GETUPVAL                         R18 1
       27 JUMPIFEQKNIL                     R18 ; [+3]
       29 GETUPVAL                         R18 1
       30 GETTABLE                         R17 R18 R16
       31 JUMPIFNOT                        R17 ; [+2]
       32 LOADB                            R11 1
       33 JUMP                             ; [+3]
       34 FORGLOOP                         R12 2 ; [-10]
       36 LOADB                            R11 0
       37 JUMPIF                           R11 ; [+26]
       38 GETTABLE                         R11 R2 R9
       39 JUMPIFNOT                        R11 ; [+24]
       40 DUPTABLE                         R14 K7 [{"center", "cameraDistance"}]
       41 GETTABLEKS                       R15 R11 K5 ["center"]
       43 SETTABLEKS                       R15 R14 K5 ["center"]
       45 GETTABLE                         R16 R1 R9
       46 SUB                              R15 R16 R3
       47 GETTABLEKS                       R15 R15 K8 ["Magnitude"]
       49 SETTABLEKS                       R15 R14 K6 ["cameraDistance"]
       51 FASTCALL2                        TABLE_INSERT R4 R14 ; [+4]
       53 MOVE                             R13 R4
       54 GETIMPORT                        R12 K11 [table.insert]
       56 CALL                             R12 2 0
       57 FASTCALL2                        TABLE_INSERT R5 R9 ; [+5]
       59 MOVE                             R13 R5
       60 MOVE                             R14 R9
       61 GETIMPORT                        R12 K11 [table.insert]
       63 CALL                             R12 2 0
       64 FORGLOOP                         R6 2 ; [-51]
       66 NEWTABLE                         R6 0 0
       68 NEWTABLE                         R7 0 0
       70 GETUPVAL                         R8 2
       71 GETTABLEKS                       R8 R8 K12 ["findClusters"]
       73 MOVE                             R9 R4
       74 CALL                             R8 1 3
       75 FORGPREP                         R8
       76 LENGTH                           R13 R12
       77 LOADN                            R14 2
       78 JUMPIFLT                         R13 R14 ; [+69]
       80 GETUPVAL                         R13 2
       81 GETTABLEKS                       R13 R13 K13 ["centroid"]
       83 MOVE                             R14 R4
       84 MOVE                             R15 R12
       85 CALL                             R13 2 1
       86 GETIMPORT                        R14 K15 [table.sort]
       88 MOVE                             R15 R12
       89 NEWCLOSURE                       R16 P0
       90 CAPTURE                          UPVAL U0
       91 CAPTURE                          VAL R5
       92 CALL                             R14 2 0
       93 GETTABLEN                        R14 R12 1
       94 GETTABLE                         R15 R5 R14
       95 NEWTABLE                         R16 0 0
       97 NEWTABLE                         R17 0 0
       99 MOVE                             R18 R12
      100 LOADNIL                          R19
      101 LOADNIL                          R20
      102 FORGPREP                         R18
      103 GETTABLE                         R23 R5 R22
      104 FASTCALL2                        TABLE_INSERT R16 R23 ; [+5]
      106 MOVE                             R25 R16
      107 MOVE                             R26 R23
      108 GETIMPORT                        R24 K11 [table.insert]
      110 CALL                             R24 2 0
      111 GETUPVAL                         R27 0
      112 GETTABLE                         R26 R27 R23
      113 GETTABLEKS                       R26 R26 K16 ["key"]
      115 FASTCALL2                        TABLE_INSERT R17 R26 ; [+4]
      117 MOVE                             R25 R17
      118 GETIMPORT                        R24 K11 [table.insert]
      120 CALL                             R24 2 0
      121 FORGLOOP                         R18 2 ; [-19]
      123 GETIMPORT                        R18 K18 [table.concat]
      125 MOVE                             R19 R17
      126 LOADK                            R20 K19 [","]
      127 CALL                             R18 2 1
      128 GETUPVAL                         R20 0
      129 GETTABLE                         R19 R20 R15
      130 SETTABLEKS                       R16 R19 K2 ["cluster"]
      132 GETTABLE                         R20 R4 R14
      133 GETTABLEKS                       R20 R20 K5 ["center"]
      135 SUB                              R19 R13 R20
      136 SETTABLE                         R19 R7 R15
      137 MOVE                             R19 R16
      138 LOADNIL                          R20
      139 LOADNIL                          R21
      140 FORGPREP                         R19
      141 GETUPVAL                         R25 0
      142 GETTABLE                         R24 R25 R23
      143 SETTABLEKS                       R15 R24 K3 ["representative"]
      145 SETTABLE                         R18 R6 R23
      146 FORGLOOP                         R19 2 ; [-6]
      148 FORGLOOP                         R8 2 ; [-73]
      150 GETUPVAL                         R8 0
      151 LOADNIL                          R9
      152 LOADNIL                          R10
      153 FORGPREP                         R8
      154 GETTABLE                         R13 R7 R11
      155 JUMPIF                           R13 ; [+2]
      156 GETIMPORT                        R13 K22 [Vector2.zero]
      158 GETTABLEKS                       R14 R12 K23 ["iconOffset"]
      160 JUMPIF                           R14 ; [+2]
      161 GETIMPORT                        R14 K22 [Vector2.zero]
      163 JUMPIFEQ                         R14 R13 ; [+9]
      165 SETTABLEKS                       R13 R12 K23 ["iconOffset"]
      167 GETTABLEKS                       R14 R12 K24 ["gui"]
      169 GETTABLEKS                       R14 R14 K25 ["setOffset"]
      171 MOVE                             R15 R13
      172 CALL                             R14 1 0
      173 LOADB                            R14 0
      174 GETTABLEKS                       R15 R12 K3 ["representative"]
      176 JUMPIFEQKNIL                     R15 ; [+7]
      178 GETTABLEKS                       R15 R12 K3 ["representative"]
      180 JUMPIFNOTEQ                      R15 R11 ; [+2]
      182 LOADB                            R14 0 +1
      183 LOADB                            R14 1
      184 GETTABLEKS                       R16 R12 K26 ["iconHidden"]
      186 JUMPIFEQKB                       R16 TRUE ; [+2]
      188 LOADB                            R15 0 +1
      189 LOADB                            R15 1
      190 JUMPIFEQ                         R15 R14 ; [+10]
      192 SETTABLEKS                       R14 R12 K26 ["iconHidden"]
      194 GETTABLEKS                       R15 R12 K24 ["gui"]
      196 GETTABLEKS                       R15 R15 K27 ["iconHost"]
      198 NOT                              R16 R14
      199 SETTABLEKS                       R16 R15 K28 ["Visible"]
      201 GETTABLE                         R16 R6 R11
      202 ORK                              R15 R16 K29 [""]
      203 GETTABLEKS                       R16 R12 K30 ["clusterSignature"]
      205 JUMPIFEQ                         R16 R15 ; [+6]
      207 SETTABLEKS                       R15 R12 K30 ["clusterSignature"]
      209 GETUPVAL                         R16 3
      210 LOADB                            R17 1
      211 SETTABLE                         R17 R16 R11
      212 GETTABLEKS                       R16 R12 K31 ["iconProps"]
      214 GETTABLEKS                       R18 R12 K2 ["cluster"]
      216 JUMPIFNOT                        R18 ; [+4]
      217 GETTABLEKS                       R18 R12 K2 ["cluster"]
      219 LENGTH                           R17 R18
      220 JUMP                             ; [+1]
      221 LOADN                            R17 0
      222 GETTABLEKS                       R18 R16 K32 ["count"]
      224 JUMPIFEQ                         R18 R17 ; [+13]
      226 LOADN                            R19 0
      227 JUMPIFLT                         R19 R17 ; [+2]
      229 LOADB                            R18 0 +1
      230 LOADB                            R18 1
      231 SETTABLEKS                       R18 R16 K33 ["merged"]
      233 SETTABLEKS                       R17 R16 K32 ["count"]
      235 GETUPVAL                         R18 4
      236 LOADB                            R19 1
      237 SETTABLE                         R19 R18 R11
      238 FORGLOOP                         R8 2 ; [-85]
      240 RETURN                           R0 0

PROTO_31:
        0 LOADNIL                          R1
        1 GETTABLEKS                       R2 R0 K0 ["cluster"]
        3 JUMPIFNOT                        R2 ; [+20]
        4 NEWTABLE                         R2 0 0
        6 GETTABLEKS                       R3 R0 K0 ["cluster"]
        8 LOADNIL                          R4
        9 LOADNIL                          R5
       10 FORGPREP                         R3
       11 GETUPVAL                         R9 0
       12 GETTABLE                         R8 R9 R7
       13 JUMPIFNOT                        R8 ; [+7]
       14 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       16 MOVE                             R10 R2
       17 MOVE                             R11 R8
       18 GETIMPORT                        R9 K3 [table.insert]
       20 CALL                             R9 2 0
       21 FORGLOOP                         R3 2 ; [-11]
       23 MOVE                             R1 R2
       24 DUPTABLE                         R2 K7 [{"source", "members", "soloed", "cluster"}]
       25 GETTABLEKS                       R3 R0 K4 ["source"]
       27 SETTABLEKS                       R3 R2 K4 ["source"]
       29 GETTABLEKS                       R3 R0 K5 ["members"]
       31 SETTABLEKS                       R3 R2 K5 ["members"]
       33 GETTABLEKS                       R4 R0 K5 ["members"]
       35 LOADNIL                          R5
       36 LOADNIL                          R6
       37 FORGPREP                         R4
       38 LOADB                            R9 0
       39 GETUPVAL                         R10 1
       40 JUMPIFEQKNIL                     R10 ; [+3]
       42 GETUPVAL                         R10 1
       43 GETTABLE                         R9 R10 R8
       44 JUMPIFNOT                        R9 ; [+2]
       45 LOADB                            R3 1
       46 JUMP                             ; [+3]
       47 FORGLOOP                         R4 2 ; [-10]
       49 LOADB                            R3 0
       50 SETTABLEKS                       R3 R2 K6 ["soloed"]
       52 SETTABLEKS                       R1 R2 K0 ["cluster"]
       54 RETURN                           R2 1

PROTO_32:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R2 R1 K0 ["hitAreas"]
        5 RETURN                           R2 1
        6 LOADNIL                          R2
        7 RETURN                           R2 1

PROTO_33:
        0 JUMPIFNOT                        R0 ; [+3]
        1 GETUPVAL                         R4 0
        2 GETTABLE                         R3 R4 R0
        3 JUMP                             ; [+1]
        4 LOADNIL                          R3
        5 JUMPIFNOT                        R3 ; [+3]
        6 GETTABLEKS                       R4 R3 K0 ["namesPanel"]
        8 JUMP                             ; [+1]
        9 LOADNIL                          R4
       10 JUMPIFNOT                        R0 ; [+2]
       11 GETTABLE                         R5 R1 R0
       12 JUMP                             ; [+1]
       13 LOADNIL                          R5
       14 JUMPIFNOT                        R3 ; [+19]
       15 JUMPIFNOT                        R4 ; [+18]
       16 JUMPIFNOT                        R5 ; [+17]
       17 JUMPIFNOT                        R2 ; [+16]
       18 GETTABLEKS                       R6 R4 K1 ["canScroll"]
       20 CALL                             R6 0 1
       21 JUMPIFNOT                        R6 ; [+12]
       22 GETTABLEKS                       R6 R4 K2 ["instance"]
       24 GETTABLEKS                       R6 R6 K3 ["Visible"]
       26 JUMPIFNOT                        R6 ; [+7]
       27 GETTABLEKS                       R6 R3 K4 ["hitAreas"]
       29 GETTABLEKS                       R6 R6 K5 ["namesHost"]
       31 GETTABLEKS                       R6 R6 K3 ["Visible"]
       33 JUMPIF                           R6 ; [+3]
       34 LOADNIL                          R6
       35 LOADNIL                          R7
       36 RETURN                           R6 2
       37 GETUPVAL                         R6 1
       38 JUMPIFNOT                        R6 ; [+10]
       39 GETUPVAL                         R6 2
       40 GETTABLEKS                       R6 R6 K6 ["isScrollableGuiAtPoint"]
       42 MOVE                             R7 R2
       43 GETUPVAL                         R8 3
       44 CALL                             R6 2 1
       45 JUMPIFNOT                        R6 ; [+3]
       46 LOADNIL                          R6
       47 LOADNIL                          R7
       48 RETURN                           R6 2
       49 GETUPVAL                         R6 2
       50 GETTABLEKS                       R6 R6 K7 ["getChildScreenRect"]
       52 GETTABLEKS                       R7 R4 K2 ["instance"]
       54 MOVE                             R8 R5
       55 CALL                             R6 2 -1
       56 RETURN                           R6 -1

PROTO_34:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getHoverPoint"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 2
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 LOADB                            R6 0
        8 JUMPIFNOT                        R2 ; [+21]
        9 GETUPVAL                         R7 0
       10 GETTABLEKS                       R7 R7 K1 ["hitTest"]
       12 MOVE                             R8 R2
       13 MOVE                             R9 R1
       14 DUPTABLE                         R10 K5 [{"rows", "getHitAreas", "iconBottomPadding"}]
       15 GETUPVAL                         R11 1
       16 SETTABLEKS                       R11 R10 K2 ["rows"]
       18 GETUPVAL                         R11 2
       19 SETTABLEKS                       R11 R10 K3 ["getHitAreas"]
       21 GETUPVAL                         R11 3
       22 GETTABLEKS                       R11 R11 K6 ["ICON_HIT_BOTTOM_PADDING"]
       24 SETTABLEKS                       R11 R10 K4 ["iconBottomPadding"]
       26 CALL                             R7 3 3
       27 MOVE                             R4 R7
       28 MOVE                             R5 R8
       29 MOVE                             R6 R9
       30 JUMPIFNOT                        R3 ; [+2]
       31 LOADNIL                          R7
       32 JUMP                             ; [+1]
       33 MOVE                             R7 R4
       34 GETUPVAL                         R8 4
       35 JUMPIFNOTEQ                      R8 R7 ; [+2]
       37 JUMP                             ; [+11]
       38 GETUPVAL                         R8 4
       39 JUMPIFNOT                        R8 ; [+4]
       40 GETUPVAL                         R8 4
       41 LOADB                            R9 0
       42 SETTABLEKS                       R9 R8 K7 ["Active"]
       44 SETUPVAL                         R7 4
       45 JUMPIFNOT                        R7 ; [+3]
       46 LOADB                            R8 1
       47 SETTABLEKS                       R8 R7 K7 ["Active"]
       49 GETUPVAL                         R7 5
       50 JUMPIFNOT                        R7 ; [+11]
       51 GETUPVAL                         R7 6
       52 JUMPIFNOT                        R7 ; [+9]
       53 GETUPVAL                         R7 6
       54 GETTABLEKS                       R7 R7 K8 ["setRect"]
       56 GETUPVAL                         R8 7
       57 MOVE                             R9 R4
       58 MOVE                             R10 R1
       59 MOVE                             R11 R2
       60 CALL                             R8 3 -1
       61 CALL                             R7 -1 0
       62 GETUPVAL                         R7 8
       63 JUMPIFEQ                         R7 R4 ; [+36]
       65 GETUPVAL                         R7 8
       66 JUMPIFNOT                        R7 ; [+16]
       67 GETUPVAL                         R7 9
       68 GETUPVAL                         R8 8
       69 LOADB                            R9 1
       70 SETTABLE                         R9 R7 R8
       71 GETUPVAL                         R10 10
       72 GETTABLE                         R9 R10 R8
       73 JUMPIFNOT                        R9 ; [+3]
       74 GETTABLEKS                       R10 R9 K9 ["representative"]
       76 JUMP                             ; [+1]
       77 LOADNIL                          R10
       78 JUMPIFNOT                        R10 ; [+4]
       79 JUMPIFEQ                         R10 R8 ; [+3]
       81 LOADB                            R11 1
       82 SETTABLE                         R11 R7 R10
       83 JUMPIFNOT                        R4 ; [+15]
       84 GETUPVAL                         R7 9
       85 LOADB                            R9 1
       86 SETTABLE                         R9 R7 R4
       87 GETUPVAL                         R10 10
       88 GETTABLE                         R9 R10 R4
       89 JUMPIFNOT                        R9 ; [+3]
       90 GETTABLEKS                       R10 R9 K9 ["representative"]
       92 JUMP                             ; [+1]
       93 LOADNIL                          R10
       94 JUMPIFNOT                        R10 ; [+4]
       95 JUMPIFEQ                         R10 R4 ; [+3]
       97 LOADB                            R11 1
       98 SETTABLE                         R11 R7 R10
       99 SETUPVAL                         R4 8
      100 SETUPVAL                         R6 11
      101 GETUPVAL                         R7 12
      102 JUMPIFEQ                         R7 R5 ; [+50]
      104 GETUPVAL                         R8 12
      105 JUMPIFNOT                        R8 ; [+4]
      106 GETUPVAL                         R8 13
      107 GETUPVAL                         R9 12
      108 GETTABLE                         R7 R8 R9
      109 JUMP                             ; [+1]
      110 LOADNIL                          R7
      111 JUMPIFNOT                        R5 ; [+3]
      112 GETUPVAL                         R9 13
      113 GETTABLE                         R8 R9 R5
      114 JUMP                             ; [+1]
      115 LOADNIL                          R8
      116 SETUPVAL                         R5 12
      117 JUMPIFNOT                        R7 ; [+17]
      118 GETUPVAL                         R9 14
      119 GETTABLEKS                       R10 R7 K10 ["billboard"]
      121 LOADB                            R11 1
      122 SETTABLE                         R11 R9 R10
      123 GETUPVAL                         R12 10
      124 GETTABLE                         R11 R12 R10
      125 JUMPIFNOT                        R11 ; [+3]
      126 GETTABLEKS                       R12 R11 K9 ["representative"]
      128 JUMP                             ; [+1]
      129 LOADNIL                          R12
      130 JUMPIFNOT                        R12 ; [+4]
      131 JUMPIFEQ                         R12 R10 ; [+3]
      133 LOADB                            R13 1
      134 SETTABLE                         R13 R9 R12
      135 JUMPIFNOT                        R8 ; [+17]
      136 GETUPVAL                         R9 14
      137 GETTABLEKS                       R10 R8 K10 ["billboard"]
      139 LOADB                            R11 1
      140 SETTABLE                         R11 R9 R10
      141 GETUPVAL                         R12 10
      142 GETTABLE                         R11 R12 R10
      143 JUMPIFNOT                        R11 ; [+3]
      144 GETTABLEKS                       R12 R11 K9 ["representative"]
      146 JUMP                             ; [+1]
      147 LOADNIL                          R12
      148 JUMPIFNOT                        R12 ; [+4]
      149 JUMPIFEQ                         R12 R10 ; [+3]
      151 LOADB                            R13 1
      152 SETTABLE                         R13 R9 R12
      153 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CurrentCamera"]
        3 NEWTABLE                         R1 0 0
        5 NEWTABLE                         R2 0 0
        7 GETUPVAL                         R3 1
        8 LOADNIL                          R4
        9 LOADNIL                          R5
       10 FORGPREP                         R3
       11 GETTABLEKS                       R9 R7 K1 ["members"]
       13 LOADNIL                          R10
       14 LOADNIL                          R11
       15 FORGPREP                         R9
       16 GETUPVAL                         R14 2
       17 GETTABLEKS                       R14 R14 K2 ["getEmissionPosition"]
       19 MOVE                             R15 R13
       20 CALL                             R14 1 1
       21 JUMPIFNOT                        R14 ; [+2]
       22 MOVE                             R8 R14
       23 JUMP                             ; [+3]
       24 FORGLOOP                         R9 2 ; [-9]
       26 LOADNIL                          R8
       27 JUMPIFNOT                        R8 ; [+13]
       28 SETTABLE                         R8 R1 R6
       29 JUMPIFNOT                        R0 ; [+8]
       30 GETUPVAL                         R9 3
       31 GETTABLEKS                       R9 R9 K3 ["projectBillboard"]
       33 MOVE                             R10 R6
       34 MOVE                             R11 R8
       35 MOVE                             R12 R0
       36 CALL                             R9 3 1
       37 JUMP                             ; [+1]
       38 LOADNIL                          R9
       39 JUMPIFNOT                        R9 ; [+1]
       40 SETTABLE                         R9 R2 R6
       41 FORGLOOP                         R3 2 ; [-31]
       43 GETUPVAL                         R3 4
       44 MOVE                             R4 R0
       45 MOVE                             R5 R2
       46 CALL                             R3 2 0
       47 JUMPIFNOT                        R0 ; [+5]
       48 GETTABLEKS                       R3 R0 K4 ["CFrame"]
       50 GETTABLEKS                       R3 R3 K5 ["Position"]
       52 JUMP                             ; [+1]
       53 LOADNIL                          R3
       54 GETUPVAL                         R4 1
       55 LOADNIL                          R5
       56 LOADNIL                          R6
       57 FORGPREP                         R4
       58 GETTABLE                         R9 R1 R7
       59 JUMPIFNOTEQKNIL                  R9 ; [+2]
       61 LOADB                            R10 0 +1
       62 LOADB                            R10 1
       63 SETTABLEKS                       R10 R7 K6 ["Enabled"]
       65 JUMPIFNOT                        R9 ; [+6]
       66 GETTABLEKS                       R10 R8 K7 ["gui"]
       68 GETTABLEKS                       R10 R10 K8 ["setWorldPosition"]
       70 MOVE                             R11 R9
       71 CALL                             R10 1 0
       72 GETTABLE                         R10 R2 R7
       73 JUMPIFNOT                        R9 ; [+1]
       74 JUMPIF                           R3 ; [+37]
       75 GETTABLEKS                       R11 R8 K9 ["occluded"]
       77 JUMPIFEQKB                       R11 FALSE ; [+19]
       79 LOADB                            R11 0
       80 SETTABLEKS                       R11 R8 K9 ["occluded"]
       82 GETUPVAL                         R11 5
       83 LOADB                            R12 1
       84 SETTABLE                         R12 R11 R7
       85 GETUPVAL                         R13 1
       86 GETTABLE                         R12 R13 R7
       87 JUMPIFNOT                        R12 ; [+3]
       88 GETTABLEKS                       R13 R12 K10 ["representative"]
       90 JUMP                             ; [+1]
       91 LOADNIL                          R13
       92 JUMPIFNOT                        R13 ; [+4]
       93 JUMPIFEQ                         R13 R7 ; [+3]
       95 LOADB                            R14 1
       96 SETTABLE                         R14 R11 R13
       97 GETTABLEKS                       R11 R8 K11 ["iconProps"]
       99 GETTABLEKS                       R11 R11 K12 ["transparency"]
      101 JUMPIFEQKN                       R11 K13 [0.3] ; [+87]
      103 GETTABLEKS                       R11 R8 K11 ["iconProps"]
      105 LOADK                            R12 K13 [0.3]
      106 SETTABLEKS                       R12 R11 K12 ["transparency"]
      108 GETUPVAL                         R11 6
      109 LOADB                            R12 1
      110 SETTABLE                         R12 R11 R7
      111 JUMP                             ; [+77]
      112 JUMPIFNOT                        R10 ; [+76]
      113 LOADB                            R11 0
      114 GETUPVAL                         R12 7
      115 JUMPIFEQ                         R12 R7 ; [+35]
      117 GETTABLEKS                       R13 R8 K1 ["members"]
      119 LOADNIL                          R14
      120 LOADNIL                          R15
      121 FORGPREP                         R13
      122 LOADB                            R18 0
      123 GETUPVAL                         R19 8
      124 JUMPIFEQKNIL                     R19 ; [+3]
      126 GETUPVAL                         R19 8
      127 GETTABLE                         R18 R19 R17
      128 JUMPIFNOT                        R18 ; [+2]
      129 LOADB                            R12 1
      130 JUMP                             ; [+3]
      131 FORGLOOP                         R13 2 ; [-10]
      133 LOADB                            R12 0
      134 NOT                              R11 R12
      135 JUMPIFNOT                        R11 ; [+15]
      136 LOADB                            R11 0
      137 SUB                              R12 R9 R3
      138 GETTABLEKS                       R12 R12 K14 ["Magnitude"]
      140 LOADN                            R13 30
      141 JUMPIFNOTLT                      R13 R12 ; [+9]
      143 GETUPVAL                         R11 9
      144 GETTABLEKS                       R11 R11 K15 ["isOccluded"]
      146 MOVE                             R12 R3
      147 MOVE                             R13 R9
      148 GETTABLEKS                       R14 R8 K16 ["source"]
      150 CALL                             R11 3 1
      151 GETTABLEKS                       R12 R8 K9 ["occluded"]
      153 JUMPIFEQ                         R12 R11 ; [+18]
      155 SETTABLEKS                       R11 R8 K9 ["occluded"]
      157 GETUPVAL                         R12 5
      158 LOADB                            R13 1
      159 SETTABLE                         R13 R12 R7
      160 GETUPVAL                         R14 1
      161 GETTABLE                         R13 R14 R7
      162 JUMPIFNOT                        R13 ; [+3]
      163 GETTABLEKS                       R14 R13 K10 ["representative"]
      165 JUMP                             ; [+1]
      166 LOADNIL                          R14
      167 JUMPIFNOT                        R14 ; [+4]
      168 JUMPIFEQ                         R14 R7 ; [+3]
      170 LOADB                            R15 1
      171 SETTABLE                         R15 R12 R14
      172 JUMPIFNOT                        R11 ; [+2]
      173 LOADK                            R12 K17 [0.7]
      174 JUMP                             ; [+1]
      175 LOADK                            R12 K13 [0.3]
      176 GETTABLEKS                       R13 R8 K11 ["iconProps"]
      178 GETTABLEKS                       R13 R13 K12 ["transparency"]
      180 JUMPIFEQ                         R13 R12 ; [+8]
      182 GETTABLEKS                       R13 R8 K11 ["iconProps"]
      184 SETTABLEKS                       R12 R13 K12 ["transparency"]
      186 GETUPVAL                         R13 6
      187 LOADB                            R14 1
      188 SETTABLE                         R14 R13 R7
      189 FORGLOOP                         R4 2 ; [-132]
      191 GETUPVAL                         R4 10
      192 MOVE                             R5 R0
      193 MOVE                             R6 R1
      194 MOVE                             R7 R2
      195 CALL                             R4 3 0
      196 GETUPVAL                         R4 11
      197 CALL                             R4 0 0
      198 GETUPVAL                         R4 12
      199 CALL                             R4 0 0
      200 GETUPVAL                         R4 13
      201 CALL                             R4 0 0
      202 GETUPVAL                         R4 14
      203 CALL                             R4 0 0
      204 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 JUMPIFNOT                        R3 ; [+3]
        3 GETTABLEKS                       R4 R3 K0 ["billboard"]
        5 JUMP                             ; [+1]
        6 LOADNIL                          R4
        7 JUMPIFNOT                        R4 ; [+3]
        8 GETUPVAL                         R6 1
        9 GETTABLE                         R5 R6 R4
       10 JUMP                             ; [+1]
       11 LOADNIL                          R5
       12 JUMPIFNOT                        R5 ; [+3]
       13 GETTABLEKS                       R6 R5 K1 ["source"]
       15 JUMP                             ; [+1]
       16 LOADNIL                          R6
       17 GETTABLEKS                       R7 R1 K2 ["Source"]
       19 GETTABLEKS                       R8 R1 K3 ["Path"]
       21 GETTABLEKS                       R9 R2 K3 ["Path"]
       23 JUMPIFNOTEQ                      R8 R9 ; [+3]
       25 JUMPIFEQ                         R6 R7 ; [+22]
       27 JUMPIFNOT                        R7 ; [+3]
       28 GETUPVAL                         R9 2
       29 GETTABLE                         R8 R9 R7
       30 JUMP                             ; [+1]
       31 LOADNIL                          R8
       32 JUMPIFNOT                        R4 ; [+2]
       33 JUMPIFEQ                         R4 R8 ; [+14]
       35 JUMPIFNOT                        R4 ; [+5]
       36 GETUPVAL                         R9 3
       37 GETTABLEKS                       R9 R9 K4 ["removeInstance"]
       39 MOVE                             R10 R0
       40 CALL                             R9 1 0
       41 JUMPIFNOT                        R7 ; [+6]
       42 GETUPVAL                         R9 4
       43 JUMPIFNOT                        R9 ; [+4]
       44 GETUPVAL                         R9 5
       45 MOVE                             R10 R0
       46 MOVE                             R11 R7
       47 CALL                             R9 2 0
       48 GETUPVAL                         R9 0
       49 GETTABLE                         R8 R9 R0
       50 JUMPIF                           R8 ; [+1]
       51 RETURN                           R0 0
       52 GETTABLEKS                       R9 R1 K3 ["Path"]
       54 GETTABLEKS                       R10 R2 K3 ["Path"]
       56 JUMPIFEQ                         R9 R10 ; [+18]
       58 GETUPVAL                         R9 6
       59 GETTABLEKS                       R10 R8 K0 ["billboard"]
       61 LOADB                            R11 1
       62 SETTABLE                         R11 R9 R10
       63 GETUPVAL                         R12 1
       64 GETTABLE                         R11 R12 R10
       65 JUMPIFNOT                        R11 ; [+3]
       66 GETTABLEKS                       R12 R11 K5 ["representative"]
       68 JUMP                             ; [+1]
       69 LOADNIL                          R12
       70 JUMPIFNOT                        R12 ; [+4]
       71 JUMPIFEQ                         R12 R10 ; [+3]
       73 LOADB                            R13 1
       74 SETTABLE                         R13 R9 R12
       75 GETTABLEKS                       R9 R8 K6 ["nameKey"]
       77 JUMPIF                           R9 ; [+23]
       78 GETUPVAL                         R9 7
       79 ADDK                             R9 R9 K7 [1]
       80 SETUPVAL                         R9 7
       81 GETUPVAL                         R9 7
       82 SETTABLEKS                       R9 R8 K6 ["nameKey"]
       84 GETUPVAL                         R9 6
       85 GETTABLEKS                       R10 R8 K0 ["billboard"]
       87 LOADB                            R11 1
       88 SETTABLE                         R11 R9 R10
       89 GETUPVAL                         R12 1
       90 GETTABLE                         R11 R12 R10
       91 JUMPIFNOT                        R11 ; [+3]
       92 GETTABLEKS                       R12 R11 K5 ["representative"]
       94 JUMP                             ; [+1]
       95 LOADNIL                          R12
       96 JUMPIFNOT                        R12 ; [+4]
       97 JUMPIFEQ                         R12 R10 ; [+3]
       99 LOADB                            R13 1
      100 SETTABLE                         R13 R9 R12
      101 RETURN                           R0 0

PROTO_37:
        0 GETIMPORT                        R0 K1 [settings]
        2 CALL                             R0 0 1
        3 GETTABLEKS                       R0 R0 K2 ["Studio"]
        5 GETTABLEKS                       R0 R0 K3 ["ThemeChanged"]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K4 ["refreshTheme"]
       10 NAMECALL                         R0 R0 K5 ["Connect"]
       12 CALL                             R0 2 -1
       13 RETURN                           R0 -1

PROTO_38:
        0 GETTABLEKS                       R2 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFEQ                         R2 R3 ; [+2]
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K4 ["cancel"]
       10 CALL                             R2 0 0
       11 GETUPVAL                         R2 1
       12 JUMPIFNOT                        R2 ; [+6]
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K5 ["selectBillboardRow"]
       16 GETUPVAL                         R3 1
       17 CALL                             R2 1 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R2 3
       20 JUMPIFNOT                        R2 ; [+14]
       21 GETUPVAL                         R3 4
       22 GETUPVAL                         R4 3
       23 GETTABLE                         R2 R3 R4
       24 JUMPIFNOT                        R2 ; [+20]
       25 GETUPVAL                         R3 5
       26 JUMPIFNOT                        R3 ; [+18]
       27 GETUPVAL                         R3 2
       28 GETTABLEKS                       R3 R3 K6 ["selectBillboardIcon"]
       30 GETUPVAL                         R4 6
       31 MOVE                             R5 R2
       32 CALL                             R4 1 1
       33 CALL                             R3 1 0
       34 RETURN                           R0 0
       35 GETUPVAL                         R2 7
       36 JUMPIFNOT                        R2 ; [+8]
       37 JUMPIF                           R1 ; [+7]
       38 GETUPVAL                         R2 0
       39 GETTABLEKS                       R2 R2 K7 ["press"]
       41 GETTABLEKS                       R3 R0 K8 ["Position"]
       43 GETUPVAL                         R4 8
       44 CALL                             R2 2 0
       45 RETURN                           R0 0

PROTO_39:
        0 GETTABLEKS                       R2 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFEQ                         R2 R3 ; [+2]
        6 RETURN                           R0 0
        7 JUMPIFNOT                        R1 ; [+5]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K4 ["cancel"]
       11 CALL                             R2 0 0
       12 RETURN                           R0 0
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K5 ["release"]
       16 GETTABLEKS                       R3 R0 K6 ["Position"]
       18 CALL                             R2 1 0
       19 RETURN                           R0 0

PROTO_40:
        0 GETTABLEKS                       R2 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseWheel]
        4 JUMPIFEQ                         R2 R3 ; [+2]
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 0
        8 JUMPIFNOT                        R2 ; [+26]
        9 GETIMPORT                        R3 K6 [Vector2.new]
       11 GETTABLEKS                       R4 R0 K7 ["Position"]
       13 GETTABLEKS                       R4 R4 K8 ["X"]
       15 GETTABLEKS                       R5 R0 K7 ["Position"]
       17 GETTABLEKS                       R5 R5 K9 ["Y"]
       19 CALL                             R3 2 1
       20 GETUPVAL                         R4 1
       21 NAMECALL                         R4 R4 K10 ["GetGuiInset"]
       23 CALL                             R4 1 1
       24 ADD                              R2 R3 R4
       25 GETUPVAL                         R3 2
       26 JUMPIFNOT                        R3 ; [+6]
       27 GETUPVAL                         R3 2
       28 GETTABLEKS                       R3 R3 K11 ["isBlockingAtPoint"]
       30 MOVE                             R4 R2
       31 CALL                             R3 1 1
       32 JUMPIF                           R3 ; [+4]
       33 RETURN                           R0 0
       34 JUMP                             ; [+2]
       35 JUMPIFNOT                        R1 ; [+1]
       36 RETURN                           R0 0
       37 GETUPVAL                         R3 3
       38 JUMPIFNOT                        R3 ; [+4]
       39 GETUPVAL                         R3 4
       40 GETUPVAL                         R4 3
       41 GETTABLE                         R2 R3 R4
       42 JUMP                             ; [+1]
       43 LOADNIL                          R2
       44 JUMPIFNOT                        R2 ; [+23]
       45 GETTABLEKS                       R3 R2 K12 ["namesPanel"]
       47 JUMPIFNOT                        R3 ; [+20]
       48 GETTABLEKS                       R4 R0 K7 ["Position"]
       50 GETTABLEKS                       R4 R4 K13 ["Z"]
       52 MINUS                            R3 R4
       53 GETUPVAL                         R4 0
       54 JUMPIFNOT                        R4 ; [+7]
       55 GETTABLEKS                       R4 R2 K12 ["namesPanel"]
       57 GETTABLEKS                       R4 R4 K14 ["scrollByRows"]
       59 MOVE                             R5 R3
       60 CALL                             R4 1 0
       61 RETURN                           R0 0
       62 GETTABLEKS                       R4 R2 K12 ["namesPanel"]
       64 GETTABLEKS                       R4 R4 K15 ["scrollBy"]
       66 MULK                             R5 R3 K16 [24]
       67 CALL                             R4 1 0
       68 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["create"]
        3 LOADK                            R2 K1 ["Billboards"]
        4 CALL                             R1 1 1
        5 SETUPVAL                         R1 1
        6 LOADB                            R2 0
        7 JUMPIFEQKNIL                     R0 ; [+9]
        9 GETTABLEKS                       R3 R0 K2 ["HostDataModelType"]
       11 GETIMPORT                        R4 K6 [Enum.StudioDataModelType.PlayClient]
       13 JUMPIFEQ                         R3 R4 ; [+2]
       15 LOADB                            R2 0 +1
       16 LOADB                            R2 1
       17 SETUPVAL                         R2 2
       18 GETUPVAL                         R2 4
       19 CALL                             R2 0 1
       20 SETUPVAL                         R2 3
       21 GETUPVAL                         R2 3
       22 JUMPIFNOT                        R2 ; [+6]
       23 GETUPVAL                         R2 6
       24 GETTABLEKS                       R2 R2 K0 ["create"]
       26 MOVE                             R3 R1
       27 CALL                             R2 1 1
       28 SETUPVAL                         R2 5
       29 DUPCLOSURE                       R3 K7 [PROTO_37]
       30 CAPTURE                          UPVAL U7
       31 FASTPCALL                        pcall 1 ; [+2]
       32 GETIMPORT                        R2 K9 [pcall]
       34 CALL                             R2 1 2
       35 JUMPIFNOT                        R2 ; [+7]
       36 GETUPVAL                         R5 8
       37 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       39 MOVE                             R6 R3
       40 GETIMPORT                        R4 K12 [table.insert]
       42 CALL                             R4 2 0
       43 GETUPVAL                         R5 8
       44 GETUPVAL                         R6 9
       45 GETTABLEKS                       R6 R6 K13 ["InputBegan"]
       47 NEWCLOSURE                       R8 P1
       48 CAPTURE                          UPVAL U10
       49 CAPTURE                          UPVAL U11
       50 CAPTURE                          UPVAL U12
       51 CAPTURE                          UPVAL U13
       52 CAPTURE                          UPVAL U14
       53 CAPTURE                          UPVAL U15
       54 CAPTURE                          UPVAL U16
       55 CAPTURE                          UPVAL U2
       56 CAPTURE                          UPVAL U17
       57 NAMECALL                         R6 R6 K14 ["Connect"]
       59 CALL                             R6 2 -1
       60 FASTCALL                         TABLE_INSERT ; [+2]
       61 GETIMPORT                        R4 K12 [table.insert]
       63 CALL                             R4 -1 0
       64 GETUPVAL                         R5 8
       65 GETUPVAL                         R6 9
       66 GETTABLEKS                       R6 R6 K15 ["InputEnded"]
       68 DUPCLOSURE                       R8 K16 [PROTO_39]
       69 CAPTURE                          UPVAL U10
       70 NAMECALL                         R6 R6 K14 ["Connect"]
       72 CALL                             R6 2 -1
       73 FASTCALL                         TABLE_INSERT ; [+2]
       74 GETIMPORT                        R4 K12 [table.insert]
       76 CALL                             R4 -1 0
       77 GETUPVAL                         R5 8
       78 GETUPVAL                         R6 9
       79 GETTABLEKS                       R6 R6 K17 ["InputChanged"]
       81 NEWCLOSURE                       R8 P3
       82 CAPTURE                          UPVAL U3
       83 CAPTURE                          UPVAL U18
       84 CAPTURE                          UPVAL U5
       85 CAPTURE                          UPVAL U13
       86 CAPTURE                          UPVAL U14
       87 NAMECALL                         R6 R6 K14 ["Connect"]
       89 CALL                             R6 2 -1
       90 FASTCALL                         TABLE_INSERT ; [+2]
       91 GETIMPORT                        R4 K12 [table.insert]
       93 CALL                             R4 -1 0
       94 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 NEWTABLE                         R0 0 0
       11 SETUPVAL                         R0 0
       12 GETUPVAL                         R0 1
       13 JUMPIFNOTEQKNIL                  R0 ; [+2]
       15 JUMP                             ; [+8]
       16 GETUPVAL                         R0 1
       17 JUMPIFNOT                        R0 ; [+4]
       18 GETUPVAL                         R0 1
       19 LOADB                            R1 0
       20 SETTABLEKS                       R1 R0 K1 ["Active"]
       22 LOADNIL                          R0
       23 SETUPVAL                         R0 1
       24 GETUPVAL                         R0 2
       25 JUMPIFNOT                        R0 ; [+6]
       26 GETUPVAL                         R0 2
       27 GETTABLEKS                       R0 R0 K2 ["destroy"]
       29 CALL                             R0 0 0
       30 LOADNIL                          R0
       31 SETUPVAL                         R0 2
       32 NEWTABLE                         R0 0 0
       34 SETUPVAL                         R0 3
       35 LOADNIL                          R0
       36 SETUPVAL                         R0 4
       37 LOADNIL                          R0
       38 SETUPVAL                         R0 5
       39 LOADB                            R0 0
       40 SETUPVAL                         R0 6
       41 LOADB                            R0 0
       42 SETUPVAL                         R0 7
       43 GETUPVAL                         R0 8
       44 GETTABLEKS                       R0 R0 K3 ["cancel"]
       46 CALL                             R0 0 0
       47 GETUPVAL                         R0 9
       48 LOADNIL                          R1
       49 LOADNIL                          R2
       50 FORGPREP                         R0
       51 GETTABLEKS                       R5 R4 K4 ["namesPanel"]
       53 JUMPIFNOT                        R5 ; [+5]
       54 GETTABLEKS                       R5 R4 K4 ["namesPanel"]
       56 GETTABLEKS                       R5 R5 K2 ["destroy"]
       58 CALL                             R5 0 0
       59 FORGLOOP                         R0 2 ; [-9]
       61 NEWTABLE                         R0 0 0
       63 SETUPVAL                         R0 9
       64 NEWTABLE                         R0 0 0
       66 SETUPVAL                         R0 10
       67 NEWTABLE                         R0 0 0
       69 SETUPVAL                         R0 11
       70 NEWTABLE                         R0 0 0
       72 SETUPVAL                         R0 12
       73 LOADN                            R0 0
       74 SETUPVAL                         R0 13
       75 LOADNIL                          R0
       76 SETUPVAL                         R0 14
       77 LOADNIL                          R0
       78 SETUPVAL                         R0 15
       79 NEWTABLE                         R0 0 0
       81 SETUPVAL                         R0 16
       82 NEWTABLE                         R0 0 0
       84 SETUPVAL                         R0 17
       85 NEWTABLE                         R0 0 0
       87 SETUPVAL                         R0 18
       88 GETUPVAL                         R0 19
       89 JUMPIFNOT                        R0 ; [+7]
       90 GETUPVAL                         R0 20
       91 GETTABLEKS                       R0 R0 K2 ["destroy"]
       93 GETUPVAL                         R1 19
       94 CALL                             R0 1 0
       95 LOADNIL                          R0
       96 SETUPVAL                         R0 19
       97 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AudioViewportVisualizations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Src"]
       18 GETTABLEKS                       R3 R3 K8 ["Util"]
       20 GETTABLEKS                       R3 R3 K9 ["MeteringUtil"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Src"]
       27 GETTABLEKS                       R4 R4 K8 ["Util"]
       29 GETTABLEKS                       R4 R4 K10 ["SoundEmitterUtil"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Src"]
       36 GETTABLEKS                       R5 R5 K11 ["Components"]
       38 GETTABLEKS                       R5 R5 K12 ["AudioIcon"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K6 ["Src"]
       45 GETTABLEKS                       R6 R6 K11 ["Components"]
       47 GETTABLEKS                       R6 R6 K13 ["Billboard"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Src"]
       54 GETTABLEKS                       R7 R7 K11 ["Components"]
       56 GETTABLEKS                       R7 R7 K14 ["NamesPanel"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K6 ["Src"]
       63 GETTABLEKS                       R8 R8 K8 ["Util"]
       65 GETTABLEKS                       R8 R8 K15 ["ContainersUtil"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K6 ["Src"]
       72 GETTABLEKS                       R9 R9 K8 ["Util"]
       74 GETTABLEKS                       R9 R9 K16 ["BillboardUtils"]
       76 GETTABLEKS                       R9 R9 K17 ["BillboardInput"]
       78 CALL                             R8 1 1
       79 GETIMPORT                        R9 K5 [require]
       81 GETTABLEKS                       R10 R0 K6 ["Src"]
       83 GETTABLEKS                       R10 R10 K8 ["Util"]
       85 GETTABLEKS                       R10 R10 K16 ["BillboardUtils"]
       87 GETTABLEKS                       R10 R10 K18 ["IconClustering"]
       89 CALL                             R9 1 1
       90 GETIMPORT                        R10 K5 [require]
       92 GETTABLEKS                       R11 R0 K6 ["Src"]
       94 GETTABLEKS                       R11 R11 K8 ["Util"]
       96 GETTABLEKS                       R11 R11 K16 ["BillboardUtils"]
       98 GETTABLEKS                       R11 R11 K19 ["OcclusionUtil"]
      100 CALL                             R10 1 1
      101 GETIMPORT                        R11 K5 [require]
      103 GETTABLEKS                       R12 R0 K6 ["Src"]
      105 GETTABLEKS                       R12 R12 K11 ["Components"]
      107 GETTABLEKS                       R12 R12 K20 ["WheelBlocker"]
      109 CALL                             R11 1 1
      110 GETIMPORT                        R12 K5 [require]
      112 GETTABLEKS                       R13 R0 K6 ["Src"]
      114 GETTABLEKS                       R13 R13 K8 ["Util"]
      116 GETTABLEKS                       R13 R13 K21 ["StudioColorsUtil"]
      118 CALL                             R12 1 1
      119 GETIMPORT                        R13 K5 [require]
      121 GETTABLEKS                       R14 R0 K6 ["Src"]
      123 GETTABLEKS                       R14 R14 K22 ["Resources"]
      125 GETTABLEKS                       R14 R14 K23 ["Localization"]
      127 GETTABLEKS                       R14 R14 K23 ["Localization"]
      129 CALL                             R13 1 1
      130 GETIMPORT                        R14 K5 [require]
      132 GETTABLEKS                       R15 R0 K24 ["Packages"]
      134 GETTABLEKS                       R15 R15 K25 ["Foundation"]
      136 CALL                             R14 1 1
      137 GETIMPORT                        R15 K5 [require]
      139 GETTABLEKS                       R16 R0 K26 ["Bin"]
      141 GETTABLEKS                       R16 R16 K27 ["Common"]
      143 GETTABLEKS                       R16 R16 K28 ["defineLuaFlags"]
      145 CALL                             R15 1 1
      146 GETTABLEKS                       R15 R15 K29 ["getFFlagAudioViewportVisualizationsFixScrolling"]
      148 MOVE                             R16 R15
      149 CALL                             R16 0 1
      150 GETTABLEKS                       R17 R14 K30 ["Enums"]
      152 GETTABLEKS                       R17 R17 K31 ["StatusBadgeVariant"]
      154 GETIMPORT                        R18 K33 [game]
      156 LOADK                            R20 K34 ["Workspace"]
      157 NAMECALL                         R18 R18 K35 ["GetService"]
      159 CALL                             R18 2 1
      160 GETIMPORT                        R19 K33 [game]
      162 LOADK                            R21 K36 ["GuiService"]
      163 NAMECALL                         R19 R19 K35 ["GetService"]
      165 CALL                             R19 2 1
      166 GETIMPORT                        R20 K33 [game]
      168 LOADK                            R22 K37 ["UserInputService"]
      169 NAMECALL                         R20 R20 K35 ["GetService"]
      171 CALL                             R20 2 1
      172 NEWTABLE                         R21 8 0
      174 NEWTABLE                         R22 0 0
      176 NEWTABLE                         R23 0 0
      178 NEWTABLE                         R24 0 0
      180 LOADNIL                          R25
      181 LOADN                            R26 0
      182 NEWTABLE                         R27 0 0
      184 NEWTABLE                         R28 0 0
      186 NEWTABLE                         R29 0 0
      188 LOADNIL                          R30
      189 NEWTABLE                         R31 0 0
      191 NEWTABLE                         R32 0 0
      193 NEWTABLE                         R33 0 0
      195 LOADNIL                          R34
      196 LOADNIL                          R35
      197 LOADB                            R36 0
      198 LOADNIL                          R37
      199 LOADNIL                          R38
      200 LOADB                            R39 0
      201 GETTABLEKS                       R40 R8 K38 ["createClickAway"]
      203 CALL                             R40 0 1
      204 LOADNIL                          R41
      205 NEWCLOSURE                       R42 P0
      206 CAPTURE                          REF R30
      207 CAPTURE                          VAL R12
      208 NEWCLOSURE                       R43 P1
      209 CAPTURE                          REF R22
      210 NEWCLOSURE                       R44 P2
      211 CAPTURE                          REF R29
      212 CAPTURE                          REF R30
      213 CAPTURE                          VAL R12
      214 CAPTURE                          REF R22
      215 NEWCLOSURE                       R45 P3
      216 CAPTURE                          VAL R6
      217 CAPTURE                          VAL R5
      218 CAPTURE                          REF R33
      219 NEWCLOSURE                       R46 P4
      220 CAPTURE                          REF R22
      221 CAPTURE                          VAL R6
      222 CAPTURE                          VAL R5
      223 CAPTURE                          REF R33
      224 CAPTURE                          REF R34
      225 NEWCLOSURE                       R47 P5
      226 CAPTURE                          REF R28
      227 CAPTURE                          REF R30
      228 CAPTURE                          VAL R12
      229 CAPTURE                          VAL R46
      230 NEWCLOSURE                       R48 P6
      231 CAPTURE                          REF R38
      232 NEWCLOSURE                       R49 P7
      233 CAPTURE                          REF R38
      234 NEWCLOSURE                       R50 P8
      235 CAPTURE                          REF R35
      236 CAPTURE                          REF R22
      237 NEWCLOSURE                       R51 P9
      238 CAPTURE                          REF R32
      239 CAPTURE                          REF R38
      240 CAPTURE                          REF R35
      241 CAPTURE                          REF R22
      242 NEWCLOSURE                       R52 P10
      243 CAPTURE                          REF R22
      244 NEWCLOSURE                       R53 P11
      245 CAPTURE                          REF R22
      246 CAPTURE                          REF R27
      247 DUPCLOSURE                       R54 K39 [PROTO_13]
      248 NEWCLOSURE                       R55 P13
      249 CAPTURE                          REF R22
      250 CAPTURE                          REF R23
      251 CAPTURE                          REF R32
      252 CAPTURE                          REF R38
      253 CAPTURE                          REF R35
      254 CAPTURE                          VAL R2
      255 CAPTURE                          VAL R54
      256 NEWCLOSURE                       R56 P14
      257 CAPTURE                          REF R27
      258 CAPTURE                          REF R22
      259 CAPTURE                          VAL R55
      260 CAPTURE                          REF R28
      261 CAPTURE                          VAL R2
      262 CAPTURE                          REF R29
      263 DUPCLOSURE                       R57 K40 [PROTO_16]
      264 CAPTURE                          VAL R56
      265 CAPTURE                          VAL R47
      266 CAPTURE                          VAL R44
      267 NEWCLOSURE                       R58 P16
      268 CAPTURE                          REF R30
      269 CAPTURE                          REF R22
      270 CAPTURE                          REF R28
      271 CAPTURE                          REF R29
      272 SETTABLEKS                       R58 R21 K41 ["refreshTheme"]
      274 NEWCLOSURE                       R58 P17
      275 CAPTURE                          REF R22
      276 CAPTURE                          REF R38
      277 CAPTURE                          REF R35
      278 CAPTURE                          REF R29
      279 NEWCLOSURE                       R59 P18
      280 CAPTURE                          REF R37
      281 NEWCLOSURE                       R60 P19
      282 CAPTURE                          REF R38
      283 CAPTURE                          VAL R58
      284 CAPTURE                          REF R22
      285 CAPTURE                          REF R27
      286 SETTABLEKS                       R60 R21 K42 ["setSoloedInstances"]
      288 NEWCLOSURE                       R60 P20
      289 CAPTURE                          REF R23
      290 CAPTURE                          REF R24
      291 NEWCLOSURE                       R61 P21
      292 CAPTURE                          REF R24
      293 CAPTURE                          VAL R3
      294 CAPTURE                          VAL R5
      295 CAPTURE                          REF R25
      296 CAPTURE                          VAL R4
      297 CAPTURE                          VAL R13
      298 CAPTURE                          REF R26
      299 CAPTURE                          REF R22
      300 CAPTURE                          VAL R17
      301 CAPTURE                          REF R29
      302 NEWCLOSURE                       R62 P22
      303 CAPTURE                          VAL R61
      304 CAPTURE                          REF R22
      305 CAPTURE                          REF R23
      306 CAPTURE                          REF R27
      307 NEWCLOSURE                       R63 P23
      308 CAPTURE                          REF R23
      309 CAPTURE                          REF R32
      310 CAPTURE                          REF R34
      311 CAPTURE                          REF R27
      312 CAPTURE                          REF R22
      313 CAPTURE                          REF R24
      314 CAPTURE                          REF R35
      315 CAPTURE                          REF R36
      316 CAPTURE                          REF R37
      317 SETTABLEKS                       R63 R21 K43 ["removeInstance"]
      319 NEWCLOSURE                       R63 P24
      320 CAPTURE                          REF R32
      321 CAPTURE                          VAL R2
      322 CAPTURE                          REF R23
      323 CAPTURE                          REF R27
      324 CAPTURE                          REF R22
      325 SETTABLEKS                       R63 R21 K44 ["setMeter"]
      327 DUPCLOSURE                       R63 K45 [PROTO_26]
      328 CAPTURE                          VAL R3
      329 NEWCLOSURE                       R64 P26
      330 CAPTURE                          REF R27
      331 CAPTURE                          REF R22
      332 CAPTURE                          REF R29
      333 DUPCLOSURE                       R65 K46 [PROTO_28]
      334 CAPTURE                          VAL R10
      335 NEWCLOSURE                       R66 P28
      336 CAPTURE                          REF R22
      337 CAPTURE                          REF R38
      338 CAPTURE                          VAL R9
      339 CAPTURE                          REF R27
      340 CAPTURE                          REF R29
      341 NEWCLOSURE                       R67 P29
      342 CAPTURE                          REF R22
      343 CAPTURE                          REF R38
      344 NEWCLOSURE                       R68 P30
      345 CAPTURE                          REF R22
      346 NEWCLOSURE                       R69 P31
      347 CAPTURE                          REF R22
      348 CAPTURE                          REF R16
      349 CAPTURE                          VAL R8
      350 CAPTURE                          REF R25
      351 NEWCLOSURE                       R70 P32
      352 CAPTURE                          VAL R8
      353 CAPTURE                          REF R33
      354 CAPTURE                          VAL R68
      355 CAPTURE                          VAL R5
      356 CAPTURE                          REF R37
      357 CAPTURE                          REF R16
      358 CAPTURE                          REF R41
      359 CAPTURE                          VAL R69
      360 CAPTURE                          REF R35
      361 CAPTURE                          REF R27
      362 CAPTURE                          REF R22
      363 CAPTURE                          REF R36
      364 CAPTURE                          REF R34
      365 CAPTURE                          REF R23
      366 CAPTURE                          REF R28
      367 NEWCLOSURE                       R71 P33
      368 CAPTURE                          VAL R18
      369 CAPTURE                          REF R22
      370 CAPTURE                          VAL R3
      371 CAPTURE                          VAL R8
      372 CAPTURE                          VAL R70
      373 CAPTURE                          REF R27
      374 CAPTURE                          REF R29
      375 CAPTURE                          REF R35
      376 CAPTURE                          REF R38
      377 CAPTURE                          VAL R10
      378 CAPTURE                          VAL R66
      379 CAPTURE                          VAL R58
      380 CAPTURE                          VAL R56
      381 CAPTURE                          VAL R47
      382 CAPTURE                          VAL R44
      383 SETTABLEKS                       R71 R21 K47 ["updateBillboards"]
      385 NEWCLOSURE                       R71 P34
      386 CAPTURE                          REF R23
      387 CAPTURE                          REF R22
      388 CAPTURE                          REF R24
      389 CAPTURE                          VAL R21
      390 CAPTURE                          REF R25
      391 CAPTURE                          VAL R62
      392 CAPTURE                          REF R27
      393 CAPTURE                          REF R26
      394 SETTABLEKS                       R71 R21 K48 ["update"]
      396 NEWCLOSURE                       R71 P35
      397 CAPTURE                          VAL R7
      398 CAPTURE                          REF R25
      399 CAPTURE                          REF R39
      400 CAPTURE                          REF R16
      401 CAPTURE                          VAL R15
      402 CAPTURE                          REF R41
      403 CAPTURE                          VAL R11
      404 CAPTURE                          VAL R21
      405 CAPTURE                          REF R31
      406 CAPTURE                          VAL R20
      407 CAPTURE                          VAL R40
      408 CAPTURE                          REF R34
      409 CAPTURE                          VAL R8
      410 CAPTURE                          REF R35
      411 CAPTURE                          REF R22
      412 CAPTURE                          REF R36
      413 CAPTURE                          VAL R67
      414 CAPTURE                          VAL R60
      415 CAPTURE                          VAL R19
      416 SETTABLEKS                       R71 R21 K49 ["onOpenView"]
      418 NEWCLOSURE                       R71 P36
      419 CAPTURE                          REF R31
      420 CAPTURE                          REF R37
      421 CAPTURE                          REF R41
      422 CAPTURE                          REF R33
      423 CAPTURE                          REF R34
      424 CAPTURE                          REF R35
      425 CAPTURE                          REF R36
      426 CAPTURE                          REF R39
      427 CAPTURE                          VAL R40
      428 CAPTURE                          REF R22
      429 CAPTURE                          REF R23
      430 CAPTURE                          REF R32
      431 CAPTURE                          REF R24
      432 CAPTURE                          REF R26
      433 CAPTURE                          REF R30
      434 CAPTURE                          REF R38
      435 CAPTURE                          REF R27
      436 CAPTURE                          REF R28
      437 CAPTURE                          REF R29
      438 CAPTURE                          REF R25
      439 CAPTURE                          VAL R7
      440 SETTABLEKS                       R71 R21 K50 ["onCloseView"]
      442 CLOSEUPVALS                      R16
      443 RETURN                           R21 1
