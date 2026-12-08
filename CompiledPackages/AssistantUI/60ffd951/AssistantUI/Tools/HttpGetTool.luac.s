PROTO_0:
        0 LOADB                            R1 1
        1 JUMPIFEQKS                       R0 K0 ["/llms.txt"] ; [+10]
        3 GETIMPORT                        R2 K3 [string.match]
        5 MOVE                             R3 R0
        6 LOADK                            R4 K4 ["^/.+%.md$"]
        7 CALL                             R2 2 1
        8 JUMPIFNOTEQKNIL                  R2 ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_1:
        0 LOADN                            R4 1
        1 LENGTH                           R5 R1
        2 FASTCALL3                        STRING_SUB R0 R4 R5
        4 MOVE                             R3 R0
        5 GETIMPORT                        R2 K2 [string.sub]
        7 CALL                             R2 3 1
        8 JUMPIFEQ                         R2 R1 ; [+3]
       10 LOADB                            R2 0
       11 RETURN                           R2 1
       12 LENGTH                           R5 R1
       13 ADDK                             R4 R5 K3 [1]
       14 LENGTH                           R6 R1
       15 ADDK                             R5 R6 K3 [1]
       16 FASTCALL3                        STRING_SUB R0 R4 R5
       18 MOVE                             R3 R0
       19 GETIMPORT                        R2 K2 [string.sub]
       21 CALL                             R2 3 1
       22 LOADB                            R3 1
       23 JUMPIFEQKS                       R2 K4 [""] ; [+11]
       25 LOADB                            R3 1
       26 JUMPIFEQKS                       R2 K5 ["/"] ; [+8]
       28 LOADB                            R3 1
       29 JUMPIFEQKS                       R2 K6 ["?"] ; [+5]
       31 JUMPIFEQKS                       R2 K7 ["#"] ; [+2]
       33 LOADB                            R3 0 +1
       34 LOADB                            R3 1
       35 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R7 R5 K0 ["base"]
        6 LOADN                            R10 1
        7 LENGTH                           R11 R7
        8 FASTCALL3                        STRING_SUB R0 R10 R11
       10 MOVE                             R9 R0
       11 GETIMPORT                        R8 K3 [string.sub]
       13 CALL                             R8 3 1
       14 JUMPIFEQ                         R8 R7 ; [+3]
       16 LOADB                            R6 0
       17 JUMP                             ; [+23]
       18 LENGTH                           R11 R7
       19 ADDK                             R10 R11 K4 [1]
       20 LENGTH                           R12 R7
       21 ADDK                             R11 R12 K4 [1]
       22 FASTCALL3                        STRING_SUB R0 R10 R11
       24 MOVE                             R9 R0
       25 GETIMPORT                        R8 K3 [string.sub]
       27 CALL                             R8 3 1
       28 LOADB                            R6 1
       29 JUMPIFEQKS                       R8 K5 [""] ; [+11]
       31 LOADB                            R6 1
       32 JUMPIFEQKS                       R8 K6 ["/"] ; [+8]
       34 LOADB                            R6 1
       35 JUMPIFEQKS                       R8 K7 ["?"] ; [+5]
       37 JUMPIFEQKS                       R8 K8 ["#"] ; [+2]
       39 LOADB                            R6 0 +1
       40 LOADB                            R6 1
       41 JUMPIFNOT                        R6 ; [+20]
       42 GETTABLEKS                       R6 R5 K9 ["validate"]
       44 JUMPIFNOT                        R6 ; [+15]
       45 GETTABLEKS                       R10 R5 K0 ["base"]
       47 LENGTH                           R9 R10
       48 ADDK                             R8 R9 K4 [1]
       49 FASTCALL2                        STRING_SUB R0 R8 ; [+4]
       51 MOVE                             R7 R0
       52 GETIMPORT                        R6 K3 [string.sub]
       54 CALL                             R6 2 1
       55 GETTABLEKS                       R7 R5 K9 ["validate"]
       57 MOVE                             R8 R6
       58 CALL                             R7 1 -1
       59 RETURN                           R7 -1
       60 LOADB                            R6 1
       61 RETURN                           R6 1
       62 FORGLOOP                         R1 2 ; [-59]
       64 LOADB                            R1 0
       65 RETURN                           R1 1

PROTO_3:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 LOADK                            R8 K0 ["- %* (%*)"]
        7 GETTABLEKS                       R10 R5 K1 ["base"]
        9 GETTABLEKS                       R11 R5 K2 ["description"]
       11 NAMECALL                         R8 R8 K3 ["format"]
       13 CALL                             R8 3 1
       14 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       16 MOVE                             R7 R0
       17 GETIMPORT                        R6 K6 [table.insert]
       19 CALL                             R6 2 0
       20 FORGLOOP                         R1 2 ; [-15]
       22 GETIMPORT                        R1 K8 [table.concat]
       24 MOVE                             R2 R0
       25 LOADK                            R3 K9 ["\n"]
       26 CALL                             R1 2 -1
       27 RETURN                           R1 -1

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 LOADK                            R4 K0 ["([^\r\n]*)\r?\n?"]
        3 NAMECALL                         R2 R0 K1 ["gmatch"]
        5 CALL                             R2 2 3
        6 FORGPREP                         R2
        7 FASTCALL2                        TABLE_INSERT R1 R5 ; [+5]
        9 MOVE                             R8 R1
       10 MOVE                             R9 R5
       11 GETIMPORT                        R7 K4 [table.insert]
       13 CALL                             R7 2 0
       14 FORGLOOP                         R2 1 ; [-8]
       16 LENGTH                           R2 R1
       17 LOADN                            R3 0
       18 JUMPIFNOTLT                      R3 R2 ; [+9]
       20 LENGTH                           R3 R1
       21 GETTABLE                         R2 R1 R3
       22 JUMPIFNOTEQKS                    R2 K5 [""] ; [+5]
       24 GETIMPORT                        R2 K7 [table.remove]
       26 MOVE                             R3 R1
       27 CALL                             R2 1 0
       28 RETURN                           R1 1

PROTO_5:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R4 R0
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 LOADN                            R10 1
        7 SUB                              R11 R8 R1
        8 FASTCALL2                        MATH_MAX R10 R11 ; [+3]
       10 GETIMPORT                        R9 K2 [math.max]
       12 CALL                             R9 2 1
       13 ADD                              R12 R8 R1
       14 FASTCALL2                        MATH_MIN R2 R12 ; [+4]
       16 MOVE                             R11 R2
       17 GETIMPORT                        R10 K4 [math.min]
       19 CALL                             R10 2 1
       20 LENGTH                           R11 R3
       21 LOADN                            R12 0
       22 JUMPIFNOTLT                      R12 R11 ; [+11]
       24 LENGTH                           R14 R3
       25 GETTABLE                         R13 R3 R14
       26 GETTABLEN                        R12 R13 2
       27 ADDK                             R11 R12 K5 [1]
       28 JUMPIFNOTLE                      R9 R11 ; [+5]
       30 LENGTH                           R12 R3
       31 GETTABLE                         R11 R3 R12
       32 SETTABLEN                        R10 R11 2
       33 JUMP                             ; [+12]
       34 NEWTABLE                         R13 0 2
       36 MOVE                             R14 R9
       37 MOVE                             R15 R10
       38 SETLIST                          R13 R14 2 [1]
       40 FASTCALL2                        TABLE_INSERT R3 R13 ; [+4]
       42 MOVE                             R12 R3
       43 GETIMPORT                        R11 K8 [table.insert]
       45 CALL                             R11 2 0
       46 FORGLOOP                         R4 2 ; [-41]
       48 LOADN                            R4 0
       49 MOVE                             R5 R3
       50 LOADNIL                          R6
       51 LOADNIL                          R7
       52 FORGPREP                         R5
       53 GETTABLEN                        R12 R9 2
       54 GETTABLEN                        R13 R9 1
       55 SUB                              R11 R12 R13
       56 ADDK                             R10 R11 K5 [1]
       57 ADD                              R4 R4 R10
       58 FORGLOOP                         R5 2 ; [-6]
       60 RETURN                           R3 2

PROTO_6:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R1
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 NEWTABLE                         R8 0 0
        8 GETTABLEN                        R11 R7 1
        9 GETTABLEN                        R9 R7 2
       10 LOADN                            R10 1
       11 FORNPREP                         R9
       12 GETTABLE                         R14 R0 R11
       13 FASTCALL2                        TABLE_INSERT R8 R14 ; [+4]
       15 MOVE                             R13 R8
       16 GETIMPORT                        R12 K2 [table.insert]
       18 CALL                             R12 2 0
       19 FORNLOOP                         R9
       20 MOVE                             R10 R2
       21 GETIMPORT                        R11 K4 [table.concat]
       23 MOVE                             R12 R8
       24 LOADK                            R13 K5 ["\n"]
       25 CALL                             R11 2 -1
       26 FASTCALL                         TABLE_INSERT ; [+2]
       27 GETIMPORT                        R9 K2 [table.insert]
       29 CALL                             R9 -1 0
       30 FORGLOOP                         R3 2 ; [-25]
       32 GETIMPORT                        R3 K4 [table.concat]
       34 MOVE                             R4 R2
       35 LOADK                            R5 K6 ["\n\n---\n\n"]
       36 CALL                             R3 2 -1
       37 RETURN                           R3 -1

PROTO_7:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 LOADK                            R5 K0 ["[%w_%.:]+"]
        5 NAMECALL                         R3 R0 K1 ["gmatch"]
        7 CALL                             R3 2 3
        8 FORGPREP                         R3
        9 LOADK                            R10 K2 ["^[%.:]+"]
       10 LOADK                            R11 K3 [""]
       11 NAMECALL                         R8 R6 K4 ["gsub"]
       13 CALL                             R8 3 1
       14 LOADK                            R10 K5 ["[%.:]+$"]
       15 LOADK                            R11 K3 [""]
       16 NAMECALL                         R8 R8 K4 ["gsub"]
       18 CALL                             R8 3 1
       19 LENGTH                           R9 R8
       20 LOADN                            R10 3
       21 JUMPIFNOTLE                      R10 R9 ; [+12]
       23 GETTABLE                         R9 R2 R8
       24 JUMPIF                           R9 ; [+9]
       25 LOADB                            R9 1
       26 SETTABLE                         R9 R2 R8
       27 FASTCALL2                        TABLE_INSERT R1 R8 ; [+5]
       29 MOVE                             R10 R1
       30 MOVE                             R11 R8
       31 GETIMPORT                        R9 K8 [table.insert]
       33 CALL                             R9 2 0
       34 FORGLOOP                         R3 1 ; [-26]
       36 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 LENGTH                           R2 R3
        3 GETUPVAL                         R5 0
        4 GETTABLE                         R4 R5 R1
        5 LENGTH                           R3 R4
        6 JUMPIFEQ                         R2 R3 ; [+12]
        8 GETUPVAL                         R5 0
        9 GETTABLE                         R4 R5 R0
       10 LENGTH                           R3 R4
       11 GETUPVAL                         R6 0
       12 GETTABLE                         R5 R6 R1
       13 LENGTH                           R4 R5
       14 JUMPIFLT                         R3 R4 ; [+2]
       16 LOADB                            R2 0 +1
       17 LOADB                            R2 1
       18 RETURN                           R2 1
       19 GETUPVAL                         R4 1
       20 GETTABLE                         R3 R4 R0
       21 GETUPVAL                         R5 1
       22 GETTABLE                         R4 R5 R1
       23 JUMPIFLT                         R3 R4 ; [+2]
       25 LOADB                            R2 0 +1
       26 LOADB                            R2 1
       27 RETURN                           R2 1

PROTO_9:
        0 NEWTABLE                         R5 0 0
        2 GETUPVAL                         R6 0
        3 NAMECALL                         R7 R2 K0 ["lower"]
        5 CALL                             R7 1 -1
        6 CALL                             R6 -1 3
        7 FORGPREP                         R6
        8 MOVE                             R13 R10
        9 LOADN                            R14 1
       10 LOADB                            R15 1
       11 NAMECALL                         R11 R1 K1 ["find"]
       13 CALL                             R11 4 1
       14 JUMPIFNOT                        R11 ; [+7]
       15 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       17 MOVE                             R12 R5
       18 MOVE                             R13 R10
       19 GETIMPORT                        R11 K4 [table.insert]
       21 CALL                             R11 2 0
       22 FORGLOOP                         R6 2 ; [-15]
       24 LENGTH                           R6 R5
       25 JUMPIFNOTEQKN                    R6 K5 [0] ; [+4]
       27 LOADB                            R6 0
       28 LOADK                            R7 K6 [""]
       29 RETURN                           R6 2
       30 GETUPVAL                         R6 1
       31 MOVE                             R7 R0
       32 CALL                             R6 1 1
       33 JUMPIF                           R4 ; [+4]
       34 LENGTH                           R7 R6
       35 LOADN                            R8 60
       36 JUMPIFNOTLE                      R7 R8 ; [+4]
       38 LOADB                            R7 1
       39 MOVE                             R8 R0
       40 RETURN                           R7 2
       41 GETUPVAL                         R7 1
       42 MOVE                             R8 R1
       43 CALL                             R7 1 1
       44 NEWTABLE                         R8 0 0
       46 NEWTABLE                         R9 0 0
       48 MOVE                             R10 R5
       49 LOADNIL                          R11
       50 LOADNIL                          R12
       51 FORGPREP                         R10
       52 NEWTABLE                         R15 0 0
       54 MOVE                             R16 R7
       55 LOADNIL                          R17
       56 LOADNIL                          R18
       57 FORGPREP                         R16
       58 MOVE                             R23 R14
       59 LOADN                            R24 1
       60 LOADB                            R25 1
       61 NAMECALL                         R21 R20 K1 ["find"]
       63 CALL                             R21 4 1
       64 JUMPIFNOT                        R21 ; [+7]
       65 FASTCALL2                        TABLE_INSERT R15 R19 ; [+5]
       67 MOVE                             R22 R15
       68 MOVE                             R23 R19
       69 GETIMPORT                        R21 K4 [table.insert]
       71 CALL                             R21 2 0
       72 FORGLOOP                         R16 2 ; [-15]
       74 SETTABLE                         R15 R8 R14
       75 SETTABLE                         R13 R9 R14
       76 FORGLOOP                         R10 2 ; [-25]
       78 GETIMPORT                        R10 K8 [table.sort]
       80 MOVE                             R11 R5
       81 NEWCLOSURE                       R12 P0
       82 CAPTURE                          VAL R8
       83 CAPTURE                          VAL R9
       84 CALL                             R10 2 0
       85 NEWTABLE                         R10 0 0
       87 NEWTABLE                         R11 0 0
       89 NEWTABLE                         R12 0 0
       91 NEWTABLE                         R13 0 0
       93 NEWTABLE                         R14 0 0
       95 LOADN                            R15 0
       96 MOVE                             R16 R5
       97 LOADNIL                          R17
       98 LOADNIL                          R18
       99 FORGPREP                         R16
      100 GETIMPORT                        R21 K10 [table.clone]
      102 MOVE                             R22 R10
      103 CALL                             R21 1 1
      104 GETTABLE                         R22 R8 R20
      105 LOADNIL                          R23
      106 LOADNIL                          R24
      107 FORGPREP                         R22
      108 LOADB                            R27 1
      109 SETTABLE                         R27 R21 R26
      110 FORGLOOP                         R22 2 ; [-3]
      112 NEWTABLE                         R22 0 0
      114 LOADN                            R25 1
      115 LENGTH                           R23 R6
      116 LOADN                            R24 1
      117 FORNPREP                         R23
      118 GETTABLE                         R26 R21 R25
      119 JUMPIFNOT                        R26 ; [+7]
      120 FASTCALL2                        TABLE_INSERT R22 R25 ; [+5]
      122 MOVE                             R27 R22
      123 MOVE                             R28 R25
      124 GETIMPORT                        R26 K4 [table.insert]
      126 CALL                             R26 2 0
      127 FORNLOOP                         R23
      128 GETUPVAL                         R23 2
      129 MOVE                             R24 R22
      130 MOVE                             R25 R3
      131 LENGTH                           R26 R6
      132 CALL                             R23 3 2
      133 LOADN                            R25 0
      134 MOVE                             R26 R23
      135 LOADNIL                          R27
      136 LOADNIL                          R28
      137 FORGPREP                         R26
      138 GETTABLEN                        R33 R30 1
      139 GETTABLEN                        R31 R30 2
      140 LOADN                            R32 1
      141 FORNPREP                         R31
      142 GETTABLE                         R36 R6 R33
      143 LENGTH                           R35 R36
      144 ADDK                             R34 R35 K11 [1]
      145 ADD                              R25 R25 R34
      146 FORNLOOP                         R31
      147 FORGLOOP                         R26 2 ; [-10]
      149 LENGTH                           R26 R11
      150 JUMPIFEQKN                       R26 K5 [0] ; [+4]
      152 LOADN                            R26 6000
      153 JUMPIFNOTLE                      R25 R26 ; [+13]
      155 MOVE                             R10 R21
      156 MOVE                             R13 R22
      157 MOVE                             R14 R23
      158 MOVE                             R15 R24
      159 FASTCALL2                        TABLE_INSERT R11 R20 ; [+5]
      161 MOVE                             R27 R11
      162 MOVE                             R28 R20
      163 GETIMPORT                        R26 K4 [table.insert]
      165 CALL                             R26 2 0
      166 JUMP                             ; [+7]
      167 FASTCALL2                        TABLE_INSERT R12 R20 ; [+5]
      169 MOVE                             R27 R12
      170 MOVE                             R28 R20
      171 GETIMPORT                        R26 K4 [table.insert]
      173 CALL                             R26 2 0
      174 FORGLOOP                         R16 2 ; [-75]
      176 GETIMPORT                        R16 K14 [string.format]
      178 LOADK                            R17 K15 ["No exact match for '%s'. Showing %d line(s) that match any of: %s (%d/%d lines shown).\n"]
      179 MOVE                             R18 R2
      180 LENGTH                           R19 R13
      181 GETIMPORT                        R20 K17 [table.concat]
      183 MOVE                             R21 R11
      184 LOADK                            R22 K18 [", "]
      185 CALL                             R20 2 1
      186 MOVE                             R21 R15
      187 LENGTH                           R22 R6
      188 CALL                             R16 6 1
      189 LENGTH                           R17 R12
      190 LOADN                            R18 0
      191 JUMPIFNOTLT                      R18 R17 ; [+12]
      193 MOVE                             R17 R16
      194 LOADK                            R18 K19 ["Left out because they match too many lines: %*.\n"]
      195 GETIMPORT                        R20 K17 [table.concat]
      197 MOVE                             R21 R12
      198 LOADK                            R22 K18 [", "]
      199 CALL                             R20 2 1
      200 NAMECALL                         R18 R18 K13 ["format"]
      202 CALL                             R18 2 1
      203 CONCAT                           R16 R17 R18
      204 LOADB                            R17 1
      205 MOVE                             R19 R16
      206 LOADK                            R20 K20 ["\n"]
      207 GETUPVAL                         R21 3
      208 MOVE                             R22 R6
      209 MOVE                             R23 R14
      210 CALL                             R21 2 1
      211 CONCAT                           R18 R19 R21
      212 RETURN                           R17 2

PROTO_10:
        0 NAMECALL                         R4 R0 K0 ["lower"]
        2 CALL                             R4 1 1
        3 NAMECALL                         R5 R1 K0 ["lower"]
        5 CALL                             R5 1 1
        6 MOVE                             R8 R5
        7 LOADN                            R9 1
        8 LOADB                            R10 1
        9 NAMECALL                         R6 R4 K1 ["find"]
       11 CALL                             R6 4 1
       12 JUMPIF                           R6 ; [+15]
       13 GETUPVAL                         R6 0
       14 GETTABLEKS                       R6 R6 K2 ["FFlagAssistantHttpGetAnyTermQuery"]
       16 JUMPIFNOT                        R6 ; [+8]
       17 GETUPVAL                         R6 1
       18 MOVE                             R7 R0
       19 MOVE                             R8 R4
       20 MOVE                             R9 R1
       21 MOVE                             R10 R2
       22 MOVE                             R11 R3
       23 CALL                             R6 5 -1
       24 RETURN                           R6 -1
       25 LOADB                            R6 0
       26 LOADK                            R7 K3 [""]
       27 RETURN                           R6 2
       28 GETUPVAL                         R6 2
       29 MOVE                             R7 R0
       30 CALL                             R6 1 1
       31 JUMPIF                           R3 ; [+4]
       32 LENGTH                           R7 R6
       33 LOADN                            R8 60
       34 JUMPIFNOTLE                      R7 R8 ; [+4]
       36 LOADB                            R7 1
       37 MOVE                             R8 R0
       38 RETURN                           R7 2
       39 GETUPVAL                         R7 2
       40 MOVE                             R8 R4
       41 CALL                             R7 1 1
       42 NEWTABLE                         R8 0 0
       44 MOVE                             R9 R7
       45 LOADNIL                          R10
       46 LOADNIL                          R11
       47 FORGPREP                         R9
       48 MOVE                             R16 R5
       49 LOADN                            R17 1
       50 LOADB                            R18 1
       51 NAMECALL                         R14 R13 K1 ["find"]
       53 CALL                             R14 4 1
       54 JUMPIFNOT                        R14 ; [+7]
       55 FASTCALL2                        TABLE_INSERT R8 R12 ; [+5]
       57 MOVE                             R15 R8
       58 MOVE                             R16 R12
       59 GETIMPORT                        R14 K6 [table.insert]
       61 CALL                             R14 2 0
       62 FORGLOOP                         R9 2 ; [-15]
       64 GETUPVAL                         R9 3
       65 MOVE                             R10 R8
       66 MOVE                             R11 R2
       67 LENGTH                           R12 R6
       68 CALL                             R9 3 2
       69 GETIMPORT                        R11 K9 [string.format]
       71 LOADK                            R12 K10 ["Found %d match(es) for '%s' (%d/%d lines shown):\n"]
       72 LENGTH                           R13 R8
       73 MOVE                             R14 R1
       74 MOVE                             R15 R10
       75 LENGTH                           R16 R6
       76 CALL                             R11 5 1
       77 LOADB                            R12 1
       78 MOVE                             R14 R11
       79 LOADK                            R15 K11 ["\n"]
       80 GETUPVAL                         R16 4
       81 MOVE                             R17 R6
       82 MOVE                             R18 R9
       83 CALL                             R16 2 1
       84 CONCAT                           R13 R14 R16
       85 RETURN                           R12 2

PROTO_11:
        0 JUMPIFNOT                        R0 ; [+2]
        1 JUMPIFNOTEQKS                    R0 K0 [""] ; [+4]
        3 LOADB                            R1 0
        4 LOADK                            R2 K1 ["url is required"]
        5 RETURN                           R1 2
        6 GETUPVAL                         R1 0
        7 MOVE                             R2 R0
        8 CALL                             R1 1 1
        9 JUMPIF                           R1 ; [+6]
       10 LOADB                            R1 0
       11 LOADK                            R3 K2 ["URL not allowed. Only these patterns are permitted:\n"]
       12 GETUPVAL                         R4 1
       13 CALL                             R4 0 1
       14 CONCAT                           R2 R3 R4
       15 RETURN                           R1 2
       16 GETUPVAL                         R2 2
       17 GETTABLEKS                       R2 R2 K3 ["http"]
       19 GETTABLEKS                       R2 R2 K4 ["requestAsync"]
       21 DUPTABLE                         R3 K8 [{["Url"], ["Method"] = "GET"}]
       22 SETTABLEKS                       R0 R3 K5 ["Url"]
       24 FASTPCALL                        pcall 2 ; [+2]
       25 GETIMPORT                        R1 K10 [pcall]
       27 CALL                             R1 2 2
       28 JUMPIF                           R1 ; [+11]
       29 LOADB                            R3 0
       30 LOADK                            R4 K11 ["HTTP GET request failed: %*"]
       31 FASTCALL1                        TOSTRING R2 ; [+3]
       32 MOVE                             R7 R2
       33 GETIMPORT                        R6 K13 [tostring]
       35 CALL                             R6 1 1
       36 NAMECALL                         R4 R4 K14 ["format"]
       38 CALL                             R4 2 1
       39 RETURN                           R3 2
       40 GETTABLEKS                       R3 R2 K15 ["Success"]
       42 JUMPIF                           R3 ; [+8]
       43 LOADB                            R3 0
       44 LOADK                            R4 K16 ["HTTP GET request failed with status %*"]
       45 GETTABLEKS                       R6 R2 K17 ["StatusCode"]
       47 NAMECALL                         R4 R4 K14 ["format"]
       49 CALL                             R4 2 1
       50 RETURN                           R3 2
       51 LOADB                            R3 1
       52 GETTABLEKS                       R4 R2 K18 ["Body"]
       54 RETURN                           R3 2

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["url"]
        3 CALL                             R1 1 2
        4 JUMPIF                           R1 ; [+22]
        5 GETUPVAL                         R3 1
        6 CALL                             R3 0 1
        7 MOVE                             R5 R2
        8 NAMECALL                         R3 R3 K1 ["addText"]
       10 CALL                             R3 2 1
       11 DUPTABLE                         R5 K2 [{"url"}]
       12 GETTABLEKS                       R6 R0 K0 ["url"]
       14 SETTABLEKS                       R6 R5 K0 ["url"]
       16 NAMECALL                         R3 R3 K3 ["setStructuredContent"]
       18 CALL                             R3 2 1
       19 LOADB                            R5 1
       20 NAMECALL                         R3 R3 K4 ["setError"]
       22 CALL                             R3 2 1
       23 NAMECALL                         R3 R3 K5 ["build"]
       25 CALL                             R3 1 -1
       26 RETURN                           R3 -1
       27 GETUPVAL                         R3 2
       28 GETTABLEKS                       R3 R3 K6 ["effectiveQuery"]
       30 GETTABLEKS                       R4 R0 K7 ["query"]
       32 CALL                             R3 1 1
       33 JUMPIF                           R3 ; [+18]
       34 GETUPVAL                         R4 1
       35 CALL                             R4 0 1
       36 MOVE                             R6 R2
       37 NAMECALL                         R4 R4 K1 ["addText"]
       39 CALL                             R4 2 1
       40 DUPTABLE                         R6 K2 [{"url"}]
       41 GETTABLEKS                       R7 R0 K0 ["url"]
       43 SETTABLEKS                       R7 R6 K0 ["url"]
       45 NAMECALL                         R4 R4 K3 ["setStructuredContent"]
       47 CALL                             R4 2 1
       48 NAMECALL                         R4 R4 K5 ["build"]
       50 CALL                             R4 1 -1
       51 RETURN                           R4 -1
       52 GETTABLEKS                       R5 R0 K9 ["context_lines"]
       54 ORK                              R4 R5 K8 [3]
       55 GETTABLEKS                       R6 R0 K11 ["return_full"]
       57 ORK                              R5 R6 K10 [False]
       58 GETUPVAL                         R6 3
       59 MOVE                             R7 R2
       60 MOVE                             R8 R3
       61 MOVE                             R9 R4
       62 MOVE                             R10 R5
       63 CALL                             R6 4 2
       64 JUMPIF                           R6 ; [+37]
       65 GETUPVAL                         R9 4
       66 GETTABLEKS                       R9 R9 K12 ["FFlagAssistantHttpGetAnyTermQuery"]
       68 JUMPIFNOT                        R9 ; [+6]
       69 GETIMPORT                        R8 K15 [string.format]
       71 LOADK                            R9 K16 ["No section matches '%s'. Try one term, or fetch the page without query."]
       72 MOVE                             R10 R3
       73 CALL                             R8 2 1
       74 JUMP                             ; [+7]
       75 GETIMPORT                        R8 K15 [string.format]
       77 LOADK                            R9 K17 ["No matches for '%s' in %s — skip this doc."]
       78 MOVE                             R10 R3
       79 GETTABLEKS                       R11 R0 K0 ["url"]
       81 CALL                             R8 3 1
       82 GETUPVAL                         R9 1
       83 CALL                             R9 0 1
       84 MOVE                             R11 R8
       85 NAMECALL                         R9 R9 K1 ["addText"]
       87 CALL                             R9 2 1
       88 DUPTABLE                         R11 K19 [{[1], ["query"], ["found"] = False}]
       89 GETTABLEKS                       R12 R0 K0 ["url"]
       91 SETTABLEKS                       R12 R11 K0 ["url"]
       93 SETTABLEKS                       R3 R11 K7 ["query"]
       95 NAMECALL                         R9 R9 K3 ["setStructuredContent"]
       97 CALL                             R9 2 1
       98 NAMECALL                         R9 R9 K5 ["build"]
      100 CALL                             R9 1 -1
      101 RETURN                           R9 -1
      102 GETUPVAL                         R8 1
      103 CALL                             R8 0 1
      104 MOVE                             R10 R7
      105 NAMECALL                         R8 R8 K1 ["addText"]
      107 CALL                             R8 2 1
      108 DUPTABLE                         R10 K21 [{[1], ["query"], ["found"] = True}]
      109 GETTABLEKS                       R11 R0 K0 ["url"]
      111 SETTABLEKS                       R11 R10 K0 ["url"]
      113 SETTABLEKS                       R3 R10 K7 ["query"]
      115 NAMECALL                         R8 R8 K3 ["setStructuredContent"]
      117 CALL                             R8 2 1
      118 NAMECALL                         R8 R8 K5 ["build"]
      120 CALL                             R8 1 -1
      121 RETURN                           R8 -1

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R1
        6 NEWCLOSURE                       R3 P1
        7 CAPTURE                          VAL R2
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 GETUPVAL                         R4 6
       13 GETTABLEKS                       R4 R4 K1 ["define"]
       15 CALL                             R4 0 1
       16 GETUPVAL                         R6 7
       17 GETTABLEKS                       R6 R6 K2 ["HttpGet"]
       19 NAMECALL                         R4 R4 K3 ["setName"]
       21 CALL                             R4 2 1
       22 GETUPVAL                         R6 7
       23 GETTABLEKS                       R6 R6 K4 ["replaceTokens"]
       25 LOADK                            R7 K5 ["Fetches the content of a URL via HTTP GET request. Returns the response body as text.\n\nOptionally searches the fetched content for a keyword (query parameter). When a query is provided:\n- Returns only the matching sections with surrounding context lines, saving context window space.\n- Returns a short \"no match\" message if the keyword isn't found.\n- Use context_lines to control how many lines of context around each match (default: 3).\n- Use return_full: true to get the entire document when the keyword matches.\n\nWithout a query, the full response body is returned.\n\nOnly the following URL patterns are allowed:\n{ALLOWED_URLS}\n\nAny URL that does not match one of the above rules will be rejected.\nOnly GET requests are supported. The full URL must be provided.\n\nExamples:\n- {ToolNames.HttpGet}(url: \"{ENGINE_DOCS_URL}/classes/Part.md\")\n- {ToolNames.HttpGet}(url: \"{ENGINE_DOCS_URL}/classes/Part.md\", query: \"Anchored\")\n- {ToolNames.HttpGet}(url: \"{ENGINE_DOCS_URL}/classes/BasePart.md\", query: \"Position\", context_lines: 10)\n- {ToolNames.HttpGet}(url: \"{ENGINE_DOCS_URL}/classes/Part.md\", query: \"Anchored\", return_full: true)\n"]
       26 DUPTABLE                         R8 K8 [{"ALLOWED_URLS", "ENGINE_DOCS_URL"}]
       27 GETUPVAL                         R9 1
       28 CALL                             R9 0 1
       29 SETTABLEKS                       R9 R8 K6 ["ALLOWED_URLS"]
       31 GETUPVAL                         R9 8
       32 SETTABLEKS                       R9 R8 K7 ["ENGINE_DOCS_URL"]
       34 CALL                             R6 2 -1
       35 NAMECALL                         R4 R4 K9 ["setDescription"]
       37 CALL                             R4 -1 1
       38 LOADK                            R6 K10 ["url"]
       39 DUPTABLE                         R7 K15 [{["type"] = "string", ["description"] = "The full URL to fetch. Must match one of the allowed URL patterns."}]
       40 NAMECALL                         R4 R4 K16 ["addArgument"]
       42 CALL                             R4 3 1
       43 LOADK                            R6 K17 ["query"]
       44 DUPTABLE                         R7 K18 [{["type"] = "string", ["description"]}]
       45 GETUPVAL                         R9 5
       46 GETTABLEKS                       R9 R9 K19 ["FFlagAssistantHttpGetAnyTermQuery"]
       48 JUMPIFNOT                        R9 ; [+2]
       49 LOADK                            R8 K20 ["Optional keyword to search for in the fetched content (case-insensitive). When provided, only matching sections are returned. If the exact text isn't found, lines that match any of its words are returned instead."]
       50 JUMP                             ; [+1]
       51 LOADK                            R8 K21 ["Optional keyword to search for in the fetched content (case-insensitive literal match). When provided, only matching sections are returned."]
       52 SETTABLEKS                       R8 R7 K13 ["description"]
       54 NAMECALL                         R4 R4 K22 ["addOptionalArgument"]
       56 CALL                             R4 3 1
       57 LOADK                            R6 K23 ["context_lines"]
       58 DUPTABLE                         R7 K26 [{["type"] = "number", ["description"] = "Lines of surrounding context per match. Only meaningful when query is provided. Default: 3."}]
       59 NAMECALL                         R4 R4 K22 ["addOptionalArgument"]
       61 CALL                             R4 3 1
       62 LOADK                            R6 K27 ["return_full"]
       63 DUPTABLE                         R7 K30 [{["type"] = "boolean", ["description"] = "If true and query matches, return the entire document instead of just matched sections. Only meaningful when query is provided. Default: false."}]
       64 NAMECALL                         R4 R4 K22 ["addOptionalArgument"]
       66 CALL                             R4 3 1
       67 LOADK                            R6 K31 ["HTTP GET"]
       68 NAMECALL                         R4 R4 K32 ["setTitle"]
       70 CALL                             R4 2 1
       71 DUPTABLE                         R6 K40 [{["title"] = "HTTP GET", ["readOnlyHint"] = True, ["destructiveHint"] = False, ["idempotentHint"] = True, ["openWorldHint"] = True}]
       72 NAMECALL                         R4 R4 K41 ["setAnnotations"]
       74 CALL                             R4 2 1
       75 MOVE                             R6 R3
       76 NAMECALL                         R4 R4 K42 ["setHandler"]
       78 CALL                             R4 2 1
       79 NAMECALL                         R4 R4 K43 ["build"]
       81 CALL                             R4 1 1
       82 DUPTABLE                         R5 K45 [{"definition"}]
       83 SETTABLEKS                       R4 R5 K44 ["definition"]
       85 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["ModelContextProtocol"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R0 K8 ["Constants"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R0 K9 ["Flags"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R0 K10 ["Util"]
       28 GETTABLEKS                       R6 R6 K11 ["HttpGetQuery"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K6 [require]
       33 GETTABLEKS                       R7 R0 K12 ["Tools"]
       35 GETTABLEKS                       R7 R7 K13 ["ToolTypes"]
       37 CALL                             R6 1 1
       38 GETTABLEKS                       R7 R2 K10 ["Util"]
       40 GETTABLEKS                       R7 R7 K14 ["ToolBuilder"]
       42 GETTABLEKS                       R8 R2 K10 ["Util"]
       44 GETTABLEKS                       R8 R8 K15 ["ToolResult"]
       46 GETTABLEKS                       R9 R6 K16 ["ToolNames"]
       48 GETTABLEKS                       R10 R3 K17 ["ROBLOX_ENGINE_DOCS_BASE_URL"]
       50 GETTABLEKS                       R11 R3 K18 ["ROBLOX_CREATOR_DOCS_BASE_URL"]
       52 DUPCLOSURE                       R12 K19 [PROTO_0]
       53 NEWTABLE                         R13 0 5
       55 DUPTABLE                         R14 K24 [{["base"], ["description"] = "Roblox Engine API docs — URLs must end with .md or be llms.txt", ["validate"]}]
       56 SETTABLEKS                       R10 R14 K20 ["base"]
       58 SETTABLEKS                       R12 R14 K23 ["validate"]
       60 DUPTABLE                         R15 K27 [{["base"] = "https://create.roblox.com/docs/cloud", ["description"] = "Roblox Cloud API docs — URLs must end with .md or be llms.txt", ["validate"]}]
       61 SETTABLEKS                       R12 R15 K23 ["validate"]
       63 DUPTABLE                         R16 K30 [{["base"] = "https://create.roblox.com/docs/performance-optimization", ["description"] = "Roblox Performance Optimization docs — URLs must end with .md or be llms.txt", ["validate"]}]
       64 SETTABLEKS                       R12 R16 K23 ["validate"]
       66 DUPTABLE                         R17 K33 [{["base"] = "https://github.com/Roblox/libmp", ["description"] = "Roblox LibMP repository — URLs must end with .md or be llms.txt", ["validate"]}]
       67 SETTABLEKS                       R12 R17 K23 ["validate"]
       69 DUPTABLE                         R18 K35 [{["base"], ["description"] = "Roblox Creator docs (guides, tutorials, etc.) — URLs must end with .md or be llms.txt", ["validate"]}]
       70 SETTABLEKS                       R11 R18 K20 ["base"]
       72 SETTABLEKS                       R12 R18 K23 ["validate"]
       74 SETLIST                          R13 R14 5 [1]
       76 DUPCLOSURE                       R14 K36 [PROTO_1]
       77 DUPCLOSURE                       R15 K37 [PROTO_2]
       78 CAPTURE                          VAL R13
       79 DUPCLOSURE                       R16 K38 [PROTO_3]
       80 CAPTURE                          VAL R13
       81 DUPCLOSURE                       R17 K39 [PROTO_4]
       82 DUPCLOSURE                       R18 K40 [PROTO_5]
       83 DUPCLOSURE                       R19 K41 [PROTO_6]
       84 DUPCLOSURE                       R20 K42 [PROTO_7]
       85 DUPCLOSURE                       R21 K43 [PROTO_9]
       86 CAPTURE                          VAL R20
       87 CAPTURE                          VAL R17
       88 CAPTURE                          VAL R18
       89 CAPTURE                          VAL R19
       90 DUPCLOSURE                       R22 K44 [PROTO_10]
       91 CAPTURE                          VAL R4
       92 CAPTURE                          VAL R21
       93 CAPTURE                          VAL R17
       94 CAPTURE                          VAL R18
       95 CAPTURE                          VAL R19
       96 DUPCLOSURE                       R23 K45 [PROTO_13]
       97 CAPTURE                          VAL R15
       98 CAPTURE                          VAL R16
       99 CAPTURE                          VAL R8
      100 CAPTURE                          VAL R5
      101 CAPTURE                          VAL R22
      102 CAPTURE                          VAL R4
      103 CAPTURE                          VAL R7
      104 CAPTURE                          VAL R9
      105 CAPTURE                          VAL R10
      106 RETURN                           R23 1
