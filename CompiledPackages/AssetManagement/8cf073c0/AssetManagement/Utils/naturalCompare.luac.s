PROTO_0:
        0 LOADN                            R1 65
        1 JUMPIFNOTLE                      R1 R0 ; [+6]
        3 LOADN                            R1 90
        4 JUMPIFNOTLE                      R0 R1 ; [+3]
        6 ADDK                             R1 R0 K0 [32]
        7 RETURN                           R1 1
        8 LOADN                            R1 192
        9 JUMPIFNOTLE                      R1 R0 ; [+8]
       11 LOADN                            R1 222
       12 JUMPIFNOTLE                      R0 R1 ; [+5]
       14 JUMPIFEQKN                       R0 K1 [215] ; [+3]
       16 ADDK                             R1 R0 K0 [32]
       17 RETURN                           R1 1
       18 RETURN                           R0 1

PROTO_1:
        0 JUMPIFNOTEQ                      R0 R1 ; [+3]
        2 LOADN                            R2 0
        3 RETURN                           R2 1
        4 LENGTH                           R2 R0
        5 LENGTH                           R3 R1
        6 LOADN                            R4 1
        7 LOADN                            R5 1
        8 JUMPIFNOTLE                      R4 R2 ; [+207]
       10 JUMPIFNOTLE                      R5 R3 ; [+205]
       12 FASTCALL2                        STRING_BYTE R0 R4 ; [+5]
       14 MOVE                             R7 R0
       15 MOVE                             R8 R4
       16 GETIMPORT                        R6 K2 [string.byte]
       18 CALL                             R6 2 1
       19 LOADN                            R8 128
       20 JUMPIFNOTLT                      R6 R8 ; [+3]
       22 MOVE                             R7 R6
       23 JUMP                             ; [+5]
       24 GETIMPORT                        R7 K5 [utf8.codepoint]
       26 MOVE                             R8 R0
       27 MOVE                             R9 R4
       28 CALL                             R7 2 1
       29 FASTCALL2                        STRING_BYTE R1 R5 ; [+5]
       31 MOVE                             R9 R1
       32 MOVE                             R10 R5
       33 GETIMPORT                        R8 K2 [string.byte]
       35 CALL                             R8 2 1
       36 LOADN                            R10 128
       37 JUMPIFNOTLT                      R8 R10 ; [+3]
       39 MOVE                             R9 R8
       40 JUMP                             ; [+5]
       41 GETIMPORT                        R9 K5 [utf8.codepoint]
       43 MOVE                             R10 R1
       44 MOVE                             R11 R5
       45 CALL                             R9 2 1
       46 LOADN                            R10 48
       47 JUMPIFNOTLE                      R10 R7 ; [+93]
       49 LOADN                            R10 57
       50 JUMPIFNOTLE                      R7 R10 ; [+90]
       52 LOADN                            R10 48
       53 JUMPIFNOTLE                      R10 R9 ; [+87]
       55 LOADN                            R10 57
       56 JUMPIFNOTLE                      R9 R10 ; [+84]
       58 MOVE                             R10 R4
       59 MOVE                             R11 R5
       60 ADDK                             R4 R4 K6 [1]
       61 JUMPIFLT                         R2 R4 ; [+16]
       63 FASTCALL2                        STRING_BYTE R0 R4 ; [+5]
       65 MOVE                             R13 R0
       66 MOVE                             R14 R4
       67 GETIMPORT                        R12 K2 [string.byte]
       69 CALL                             R12 2 1
       70 MOVE                             R7 R12
       71 LOADN                            R12 48
       72 JUMPIFLT                         R7 R12 ; [+5]
       74 LOADN                            R12 57
       75 JUMPIFLT                         R12 R7 ; [+2]
       77 JUMPBACK                         ; [-18]
       78 ADDK                             R5 R5 K6 [1]
       79 JUMPIFLT                         R3 R5 ; [+16]
       81 FASTCALL2                        STRING_BYTE R1 R5 ; [+5]
       83 MOVE                             R13 R1
       84 MOVE                             R14 R5
       85 GETIMPORT                        R12 K2 [string.byte]
       87 CALL                             R12 2 1
       88 MOVE                             R9 R12
       89 LOADN                            R12 48
       90 JUMPIFLT                         R9 R12 ; [+5]
       92 LOADN                            R12 57
       93 JUMPIFLT                         R12 R9 ; [+2]
       95 JUMPBACK                         ; [-18]
       96 GETIMPORT                        R13 K9 [string.match]
       98 SUBK                             R17 R4 K6 [1]
       99 FASTCALL3                        STRING_SUB R0 R10 R17
      101 MOVE                             R15 R0
      102 MOVE                             R16 R10
      103 GETIMPORT                        R14 K11 [string.sub]
      105 CALL                             R14 3 1
      106 LOADK                            R15 K12 ["^0*(.*)"]
      107 CALL                             R13 2 1
      108 ORK                              R12 R13 K7 [""]
      109 GETIMPORT                        R14 K9 [string.match]
      111 SUBK                             R18 R5 K6 [1]
      112 FASTCALL3                        STRING_SUB R1 R11 R18
      114 MOVE                             R16 R1
      115 MOVE                             R17 R11
      116 GETIMPORT                        R15 K11 [string.sub]
      118 CALL                             R15 3 1
      119 LOADK                            R16 K12 ["^0*(.*)"]
      120 CALL                             R14 2 1
      121 ORK                              R13 R14 K7 [""]
      122 LENGTH                           R14 R12
      123 LENGTH                           R15 R13
      124 JUMPIFEQ                         R14 R15 ; [+7]
      126 JUMPIFNOTLT                      R14 R15 ; [+3]
      128 LOADN                            R16 -1
      129 RETURN                           R16 1
      130 LOADN                            R16 1
      131 RETURN                           R16 1
      132 JUMPIFEQ                         R12 R13 ; [+82]
      134 JUMPIFNOTLT                      R12 R13 ; [+3]
      136 LOADN                            R16 -1
      137 RETURN                           R16 1
      138 LOADN                            R16 1
      139 RETURN                           R16 1
      140 JUMP                             ; [+74]
      141 LOADN                            R12 65
      142 JUMPIFNOTLE                      R12 R7 ; [+6]
      144 LOADN                            R12 90
      145 JUMPIFNOTLE                      R7 R12 ; [+3]
      147 ADDK                             R10 R7 K13 [32]
      148 JUMP                             ; [+11]
      149 LOADN                            R12 192
      150 JUMPIFNOTLE                      R12 R7 ; [+8]
      152 LOADN                            R12 222
      153 JUMPIFNOTLE                      R7 R12 ; [+5]
      155 JUMPIFEQKN                       R7 K14 [215] ; [+3]
      157 ADDK                             R10 R7 K13 [32]
      158 JUMP                             ; [+1]
      159 MOVE                             R10 R7
      160 LOADN                            R13 65
      161 JUMPIFNOTLE                      R13 R9 ; [+6]
      163 LOADN                            R13 90
      164 JUMPIFNOTLE                      R9 R13 ; [+3]
      166 ADDK                             R11 R9 K13 [32]
      167 JUMP                             ; [+11]
      168 LOADN                            R13 192
      169 JUMPIFNOTLE                      R13 R9 ; [+8]
      171 LOADN                            R13 222
      172 JUMPIFNOTLE                      R9 R13 ; [+5]
      174 JUMPIFEQKN                       R9 K14 [215] ; [+3]
      176 ADDK                             R11 R9 K13 [32]
      177 JUMP                             ; [+1]
      178 MOVE                             R11 R9
      179 JUMPIFEQ                         R10 R11 ; [+7]
      181 JUMPIFNOTLT                      R10 R11 ; [+3]
      183 LOADN                            R12 -1
      184 RETURN                           R12 1
      185 LOADN                            R12 1
      186 RETURN                           R12 1
      187 LOADN                            R12 128
      188 JUMPIFNOTLT                      R6 R12 ; [+3]
      190 ADDK                             R4 R4 K6 [1]
      191 JUMP                             ; [+9]
      192 GETIMPORT                        R12 K16 [utf8.offset]
      194 MOVE                             R13 R0
      195 LOADN                            R14 2
      196 MOVE                             R15 R4
      197 CALL                             R12 3 1
      198 JUMPIF                           R12 ; [+1]
      199 ADDK                             R12 R2 K6 [1]
      200 MOVE                             R4 R12
      201 LOADN                            R12 128
      202 JUMPIFNOTLT                      R8 R12 ; [+3]
      204 ADDK                             R5 R5 K6 [1]
      205 JUMP                             ; [+9]
      206 GETIMPORT                        R12 K16 [utf8.offset]
      208 MOVE                             R13 R1
      209 LOADN                            R14 2
      210 MOVE                             R15 R5
      211 CALL                             R12 3 1
      212 JUMPIF                           R12 ; [+1]
      213 ADDK                             R12 R3 K6 [1]
      214 MOVE                             R5 R12
      215 JUMPBACK                         ; [-208]
      216 JUMPIFNOTEQ                      R2 R3 ; [+3]
      218 LOADN                            R6 0
      219 RETURN                           R6 1
      220 JUMPIFNOTLT                      R2 R3 ; [+3]
      222 LOADN                            R6 -1
      223 RETURN                           R6 1
      224 LOADN                            R6 1
      225 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 DUPCLOSURE                       R1 K1 [PROTO_1]
        3 RETURN                           R1 1
