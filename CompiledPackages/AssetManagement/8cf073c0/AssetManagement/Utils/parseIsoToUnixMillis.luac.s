PROTO_0:
        0 LOADN                            R3 2
        1 JUMPIFNOTLE                      R1 R3 ; [+3]
        3 SUBK                             R0 R0 K0 [1]
        4 JUMP                             ; [0]
        5 LOADN                            R6 0
        6 JUMPIFNOTLE                      R6 R0 ; [+3]
        8 MOVE                             R5 R0
        9 JUMP                             ; [+1]
       10 SUBK                             R5 R0 K2 [399]
       11 DIVK                             R4 R5 K1 [400]
       12 FASTCALL1                        MATH_FLOOR R4 ; [+2]
       13 GETIMPORT                        R3 K5 [math.floor]
       15 CALL                             R3 1 1
       16 MULK                             R5 R3 K1 [400]
       17 SUB                              R4 R0 R5
       18 LOADN                            R6 2
       19 JUMPIFNOTLT                      R6 R1 ; [+3]
       21 SUBK                             R5 R1 K6 [3]
       22 JUMP                             ; [+1]
       23 ADDK                             R5 R1 K7 [9]
       24 MULK                             R11 R5 K10 [153]
       25 ADDK                             R10 R11 K9 [2]
       26 DIVK                             R9 R10 K8 [5]
       27 FASTCALL1                        MATH_FLOOR R9 ; [+2]
       28 GETIMPORT                        R8 K5 [math.floor]
       30 CALL                             R8 1 1
       31 ADD                              R7 R8 R2
       32 SUBK                             R6 R7 K0 [1]
       33 MULK                             R10 R4 K11 [365]
       34 DIVK                             R12 R4 K12 [4]
       35 FASTCALL1                        MATH_FLOOR R12 ; [+2]
       36 GETIMPORT                        R11 K5 [math.floor]
       38 CALL                             R11 1 1
       39 ADD                              R9 R10 R11
       40 DIVK                             R11 R4 K13 [100]
       41 FASTCALL1                        MATH_FLOOR R11 ; [+2]
       42 GETIMPORT                        R10 K5 [math.floor]
       44 CALL                             R10 1 1
       45 SUB                              R8 R9 R10
       46 ADD                              R7 R8 R6
       47 MULK                             R10 R3 K15 [146097]
       48 ADD                              R9 R10 R7
       49 SUBK                             R8 R9 K14 [719468]
       50 RETURN                           R8 1

PROTO_1:
        0 MODK                             R2 R0 K0 [4]
        1 JUMPIFNOTEQKN                    R2 K1 [0] ; [+5]
        3 LOADB                            R1 1
        4 MODK                             R2 R0 K2 [100]
        5 JUMPIFNOTEQKN                    R2 K1 [0] ; [+6]
        7 MODK                             R2 R0 K3 [400]
        8 JUMPIFEQKN                       R2 K1 [0] ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_2:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["string"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 GETIMPORT                        R1 K4 [string.match]
       11 MOVE                             R2 R0
       12 LOADK                            R3 K5 ["^(%d%d%d%d)%-(%d%d)%-(%d%d)[Tt ](%d%d):(%d%d):(%d%d)(.*)$"]
       13 CALL                             R1 2 7
       14 JUMPIFNOTEQKNIL                  R1 ; [+3]
       16 LOADNIL                          R8
       17 RETURN                           R8 1
       18 FASTCALL1                        TONUMBER R1 ; [+3]
       19 MOVE                             R9 R1
       20 GETIMPORT                        R8 K7 [tonumber]
       22 CALL                             R8 1 1
       23 FASTCALL1                        TONUMBER R2 ; [+3]
       24 MOVE                             R10 R2
       25 GETIMPORT                        R9 K7 [tonumber]
       27 CALL                             R9 1 1
       28 FASTCALL1                        TONUMBER R3 ; [+3]
       29 MOVE                             R11 R3
       30 GETIMPORT                        R10 K7 [tonumber]
       32 CALL                             R10 1 1
       33 FASTCALL1                        TONUMBER R4 ; [+3]
       34 MOVE                             R12 R4
       35 GETIMPORT                        R11 K7 [tonumber]
       37 CALL                             R11 1 1
       38 FASTCALL1                        TONUMBER R5 ; [+3]
       39 MOVE                             R13 R5
       40 GETIMPORT                        R12 K7 [tonumber]
       42 CALL                             R12 1 1
       43 FASTCALL1                        TONUMBER R6 ; [+3]
       44 MOVE                             R14 R6
       45 GETIMPORT                        R13 K7 [tonumber]
       47 CALL                             R13 1 1
       48 LOADN                            R14 1
       49 JUMPIFLT                         R9 R14 ; [+16]
       51 LOADN                            R14 12
       52 JUMPIFLT                         R14 R9 ; [+13]
       54 LOADN                            R14 1
       55 JUMPIFLT                         R10 R14 ; [+10]
       57 LOADN                            R14 23
       58 JUMPIFLT                         R14 R11 ; [+7]
       60 LOADN                            R14 59
       61 JUMPIFLT                         R14 R12 ; [+4]
       63 LOADN                            R14 59
       64 JUMPIFNOTLT                      R14 R13 ; [+3]
       66 LOADNIL                          R14
       67 RETURN                           R14 1
       68 JUMPIFNOTEQKN                    R9 K8 [2] ; [+16]
       70 MODK                             R16 R8 K9 [4]
       71 JUMPIFNOTEQKN                    R16 K10 [0] ; [+5]
       73 LOADB                            R15 1
       74 MODK                             R16 R8 K11 [100]
       75 JUMPIFNOTEQKN                    R16 K10 [0] ; [+6]
       77 MODK                             R16 R8 K12 [400]
       78 JUMPIFEQKN                       R16 K10 [0] ; [+2]
       80 LOADB                            R15 0 +1
       81 LOADB                            R15 1
       82 JUMPIFNOT                        R15 ; [+2]
       83 LOADN                            R14 29
       84 JUMP                             ; [+2]
       85 GETUPVAL                         R15 0
       86 GETTABLE                         R14 R15 R9
       87 JUMPIFNOTLT                      R14 R10 ; [+3]
       89 LOADNIL                          R15
       90 RETURN                           R15 1
       91 LOADN                            R15 0
       92 GETIMPORT                        R16 K4 [string.match]
       94 MOVE                             R17 R7
       95 LOADK                            R18 K13 ["^%.(%d+)(.*)$"]
       96 CALL                             R16 2 2
       97 JUMPIFEQKNIL                     R16 ; [+24]
       99 LOADN                            R20 1
      100 LOADN                            R21 3
      101 FASTCALL3                        STRING_SUB R16 R20 R21
      103 MOVE                             R19 R16
      104 GETIMPORT                        R18 K15 [string.sub]
      106 CALL                             R18 3 1
      107 MOVE                             R19 R18
      108 GETIMPORT                        R20 K17 [string.rep]
      110 LOADK                            R21 K18 ["0"]
      111 LENGTH                           R23 R18
      112 SUBRK                            R22 K19 [3] R23
      113 CALL                             R20 2 1
      114 CONCAT                           R18 R19 R20
      115 FASTCALL1                        TONUMBER R18 ; [+3]
      116 MOVE                             R20 R18
      117 GETIMPORT                        R19 K7 [tonumber]
      119 CALL                             R19 1 1
      120 MOVE                             R15 R19
      121 MOVE                             R7 R17
      122 LOADN                            R18 0
      123 JUMPIFEQKS                       R7 K20 [""] ; [+40]
      125 JUMPIFEQKS                       R7 K21 ["Z"] ; [+38]
      127 JUMPIFEQKS                       R7 K22 ["z"] ; [+36]
      129 GETIMPORT                        R19 K4 [string.match]
      131 MOVE                             R20 R7
      132 LOADK                            R21 K23 ["^([%+%-])(%d%d):?(%d%d)$"]
      133 CALL                             R19 2 3
      134 JUMPIFNOTEQKNIL                  R19 ; [+3]
      136 LOADNIL                          R22
      137 RETURN                           R22 1
      138 FASTCALL1                        TONUMBER R20 ; [+3]
      139 MOVE                             R23 R20
      140 GETIMPORT                        R22 K7 [tonumber]
      142 CALL                             R22 1 1
      143 FASTCALL1                        TONUMBER R21 ; [+3]
      144 MOVE                             R24 R21
      145 GETIMPORT                        R23 K7 [tonumber]
      147 CALL                             R23 1 1
      148 LOADN                            R24 23
      149 JUMPIFLT                         R24 R22 ; [+4]
      151 LOADN                            R24 59
      152 JUMPIFNOTLT                      R24 R23 ; [+3]
      154 LOADNIL                          R24
      155 RETURN                           R24 1
      156 MULK                             R25 R22 K24 [3600]
      157 MULK                             R26 R23 K25 [60]
      158 ADD                              R24 R25 R26
      159 JUMPIFNOTEQKS                    R19 K26 ["-"] ; [+3]
      161 MINUS                            R18 R24
      162 JUMP                             ; [+1]
      163 MOVE                             R18 R24
      164 GETUPVAL                         R19 1
      165 MOVE                             R20 R8
      166 MOVE                             R21 R9
      167 MOVE                             R22 R10
      168 CALL                             R19 3 1
      169 MULK                             R22 R11 K24 [3600]
      170 MULK                             R23 R12 K25 [60]
      171 ADD                              R21 R22 R23
      172 ADD                              R20 R21 R13
      173 MULK                             R23 R19 K27 [86400]
      174 ADD                              R22 R23 R20
      175 SUB                              R21 R22 R18
      176 MULK                             R23 R21 K28 [1000]
      177 ADD                              R22 R23 R15
      178 RETURN                           R22 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFEQKNIL                     R1 ; [+2]
        5 RETURN                           R1 1
        6 GETIMPORT                        R2 K2 [DateTime.fromIsoDate]
        8 MOVE                             R3 R0
        9 CALL                             R2 1 1
       10 JUMPIFNOT                        R2 ; [+3]
       11 GETTABLEKS                       R3 R2 K3 ["UnixTimestampMillis"]
       13 RETURN                           R3 1
       14 LOADN                            R3 0
       15 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 NEWTABLE                         R1 0 12
        4 LOADN                            R2 31
        5 LOADN                            R3 28
        6 LOADN                            R4 31
        7 LOADN                            R5 30
        8 LOADN                            R6 31
        9 LOADN                            R7 30
       10 LOADN                            R8 31
       11 LOADN                            R9 31
       12 LOADN                            R10 30
       13 LOADN                            R11 31
       14 LOADN                            R12 30
       15 LOADN                            R13 31
       16 SETLIST                          R1 R2 12 [1]
       18 DUPCLOSURE                       R2 K1 [PROTO_1]
       19 DUPCLOSURE                       R3 K2 [PROTO_2]
       20 CAPTURE                          VAL R1
       21 CAPTURE                          VAL R0
       22 DUPCLOSURE                       R4 K3 [PROTO_3]
       23 CAPTURE                          VAL R3
       24 RETURN                           R4 1
