PROTO_0:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CONCAT                           R1 R2 R3
        3 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 NEWCLOSURE                       R4 P0
        3 CAPTURE                          VAL R1
        4 CALL                             R2 2 -1
        5 RETURN                           R2 -1

PROTO_2:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["number"] ; [+13]
        7 FASTCALL1                        TYPE R1 ; [+3]
        8 MOVE                             R3 R1
        9 GETIMPORT                        R2 K1 [type]
       11 CALL                             R2 1 1
       12 JUMPIFNOTEQKS                    R2 K2 ["number"] ; [+6]
       14 JUMPIFLT                         R0 R1 ; [+2]
       16 LOADB                            R2 0 +1
       17 LOADB                            R2 1
       18 RETURN                           R2 1
       19 FASTCALL1                        TOSTRING R0 ; [+3]
       20 MOVE                             R4 R0
       21 GETIMPORT                        R3 K4 [tostring]
       23 CALL                             R3 1 1
       24 FASTCALL1                        TOSTRING R1 ; [+3]
       25 MOVE                             R5 R1
       26 GETIMPORT                        R4 K4 [tostring]
       28 CALL                             R4 1 1
       29 JUMPIFLT                         R3 R4 ; [+2]
       31 LOADB                            R2 0 +1
       32 LOADB                            R2 1
       33 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R1
        5 DUPCLOSURE                       R4 K0 [PROTO_2]
        6 CALL                             R2 2 0
        7 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K5 [{[1], ["indent"] = "\t", ["depth"] = 2}]
        2 NEWTABLE                         R4 0 0
        4 SETTABLEKS                       R4 R3 K0 ["visited"]
        6 MOVE                             R4 R0
        7 DUPTABLE                         R5 K7 [{"depth", "cycles"}]
        8 GETTABLEKS                       R7 R0 K3 ["depth"]
       10 JUMPIFNOT                        R7 ; [+4]
       11 GETTABLEKS                       R7 R0 K3 ["depth"]
       13 SUBK                             R6 R7 K8 [1]
       14 JUMPIF                           R6 ; [+1]
       15 LOADNIL                          R6
       16 SETTABLEKS                       R6 R5 K3 ["depth"]
       18 GETTABLEKS                       R6 R0 K6 ["cycles"]
       20 JUMPIF                           R6 ; [+25]
       21 GETUPVAL                         R6 1
       22 MOVE                             R7 R1
       23 GETTABLEKS                       R8 R0 K3 ["depth"]
       25 DUPTABLE                         R9 K13 [{[1], ["refs"], ["nextRef"] = 0, ["depth"], ["omit"]}]
       26 NEWTABLE                         R10 0 0
       28 SETTABLEKS                       R10 R9 K0 ["visited"]
       30 NEWTABLE                         R10 0 0
       32 SETTABLEKS                       R10 R9 K9 ["refs"]
       34 GETTABLEKS                       R10 R0 K3 ["depth"]
       36 SETTABLEKS                       R10 R9 K3 ["depth"]
       38 GETTABLEKS                       R10 R0 K12 ["omit"]
       40 JUMPIF                           R10 ; [+2]
       41 NEWTABLE                         R10 0 0
       43 SETTABLEKS                       R10 R9 K12 ["omit"]
       45 CALL                             R6 3 1
       46 SETTABLEKS                       R6 R5 K6 ["cycles"]
       48 CALL                             R2 3 1
       49 RETURN                           R2 1

PROTO_5:
        0 JUMPIFNOT                        R1 ; [+15]
        1 JUMPIFNOT                        R2 ; [+7]
        2 LENGTH                           R3 R0
        3 LENGTH                           R6 R0
        4 GETTABLE                         R5 R0 R6
        5 LOADK                            R6 K0 ["}"]
        6 CONCAT                           R4 R5 R6
        7 SETTABLE                         R4 R0 R3
        8 RETURN                           R0 0
        9 FASTCALL2K                       TABLE_INSERT R0 K0 ; [+4]
       11 MOVE                             R4 R0
       12 LOADK                            R5 K0 ["}"]
       13 GETUPVAL                         R3 0
       14 CALL                             R3 2 0
       15 RETURN                           R0 0
       16 LENGTH                           R3 R0
       17 LOADK                            R4 K1 ["%s}"]
       18 LENGTH                           R7 R0
       19 GETTABLE                         R6 R0 R7
       20 NAMECALL                         R4 R4 K2 ["format"]
       22 CALL                             R4 2 1
       23 SETTABLE                         R4 R0 R3
       24 RETURN                           R0 0

PROTO_6:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R1 R2
        5 FASTCALL1                        TYPE R0 ; [+3]
        6 MOVE                             R3 R0
        7 GETIMPORT                        R2 K1 [type]
        9 CALL                             R2 1 1
       10 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+251]
       12 GETUPVAL                         R2 0
       13 MOVE                             R3 R1
       14 MOVE                             R4 R0
       15 CALL                             R2 2 1
       16 GETTABLEKS                       R3 R2 K3 ["depth"]
       18 JUMPIFNOTEQKN                    R3 K4 [-1] ; [+7]
       20 NEWTABLE                         R3 0 1
       22 LOADK                            R4 K5 ["..."]
       23 SETLIST                          R3 R4 1 [1]
       25 RETURN                           R3 1
       26 GETTABLEKS                       R4 R2 K6 ["visited"]
       28 GETTABLE                         R3 R4 R0
       29 JUMPIFNOT                        R3 ; [+12]
       30 NEWTABLE                         R3 0 1
       32 LOADK                            R5 K7 ["&"]
       33 GETTABLEKS                       R7 R2 K8 ["cycles"]
       35 GETTABLEKS                       R7 R7 K9 ["refs"]
       37 GETTABLE                         R6 R7 R0
       38 CONCAT                           R4 R5 R6
       39 SETLIST                          R3 R4 1 [1]
       41 RETURN                           R3 1
       42 GETTABLEKS                       R3 R2 K6 ["visited"]
       44 LOADB                            R4 1
       45 SETTABLE                         R4 R3 R0
       46 GETTABLEKS                       R3 R2 K10 ["multiline"]
       48 JUMPIFNOT                        R3 ; [+2]
       49 LOADK                            R4 K11 [","]
       50 JUMP                             ; [+1]
       51 LOADK                            R4 K12 [", "]
       52 GETTABLEKS                       R6 R2 K8 ["cycles"]
       54 GETTABLEKS                       R6 R6 K9 ["refs"]
       56 GETTABLE                         R5 R6 R0
       57 JUMPIFNOT                        R5 ; [+6]
       58 LOADK                            R6 K13 ["<%s>"]
       59 MOVE                             R8 R5
       60 NAMECALL                         R6 R6 K14 ["format"]
       62 CALL                             R6 2 1
       63 JUMPIF                           R6 ; [+1]
       64 LOADK                            R6 K15 [""]
       65 NEWTABLE                         R7 0 1
       67 MOVE                             R9 R6
       68 LOADK                            R10 K16 ["{"]
       69 CONCAT                           R8 R9 R10
       70 SETLIST                          R7 R8 1 [1]
       72 GETUPVAL                         R8 1
       73 MOVE                             R9 R2
       74 DUPTABLE                         R10 K20 [{["noQuotes"] = True, ["multiline"] = False}]
       75 CALL                             R8 2 1
       76 LOADN                            R9 0
       77 LOADB                            R10 1
       78 GETUPVAL                         R11 2
       79 MOVE                             R12 R0
       80 CALL                             R11 1 1
       81 GETUPVAL                         R12 3
       82 MOVE                             R13 R11
       83 DUPCLOSURE                       R14 K21 [PROTO_2]
       84 CALL                             R12 2 0
       85 LENGTH                           R12 R0
       86 LOADN                            R13 0
       87 JUMPIFNOTLT                      R13 R12 ; [+11]
       89 GETTABLEKS                       R12 R2 K22 ["arrayLength"]
       91 JUMPIFNOT                        R12 ; [+7]
       92 LOADK                            R12 K23 ["#%d %s"]
       93 LENGTH                           R14 R0
       94 GETTABLEN                        R15 R7 1
       95 NAMECALL                         R12 R12 K14 ["format"]
       97 CALL                             R12 3 1
       98 SETTABLEN                        R12 R7 1
       99 GETIMPORT                        R12 K25 [ipairs]
      101 MOVE                             R13 R11
      102 CALL                             R12 1 3
      103 FORGPREP_INEXT                   R12
      104 FASTCALL1                        TYPE R16 ; [+3]
      105 MOVE                             R18 R16
      106 GETIMPORT                        R17 K1 [type]
      108 CALL                             R17 1 1
      109 JUMPIFNOTEQKS                    R17 K26 ["number"] ; [+5]
      111 ADDK                             R17 R9 K27 [1]
      112 JUMPIFNOTEQ                      R16 R17 ; [+2]
      114 MOVE                             R9 R16
      115 GETTABLEKS                       R17 R2 K28 ["omit"]
      117 JUMPIFNOT                        R17 ; [+6]
      118 GETUPVAL                         R17 4
      119 GETTABLEKS                       R18 R2 K28 ["omit"]
      121 MOVE                             R19 R16
      122 CALL                             R17 2 1
      123 JUMPIF                           R17 ; [+111]
      124 GETTABLE                         R17 R0 R16
      125 LOADB                            R18 0
      126 FASTCALL1                        TYPE R16 ; [+3]
      127 MOVE                             R20 R16
      128 GETIMPORT                        R19 K1 [type]
      130 CALL                             R19 1 1
      131 JUMPIFNOTEQKS                    R19 K26 ["number"] ; [+9]
      133 LOADB                            R18 0
      134 LOADN                            R19 1
      135 JUMPIFNOTLE                      R19 R16 ; [+5]
      137 JUMPIFLE                         R16 R9 ; [+2]
      139 LOADB                            R18 0 +1
      140 LOADB                            R18 1
      141 JUMPIFNOT                        R10 ; [+2]
      142 LOADB                            R10 0
      143 JUMP                             ; [+6]
      144 LENGTH                           R19 R7
      145 LENGTH                           R22 R7
      146 GETTABLE                         R21 R7 R22
      147 MOVE                             R22 R4
      148 CONCAT                           R20 R21 R22
      149 SETTABLE                         R20 R7 R19
      150 JUMPIFNOT                        R3 ; [+59]
      151 JUMPIFNOT                        R18 ; [+12]
      152 GETUPVAL                         R19 5
      153 MOVE                             R20 R7
      154 GETUPVAL                         R21 6
      155 GETUPVAL                         R22 7
      156 MOVE                             R23 R17
      157 MOVE                             R24 R2
      158 CALL                             R22 2 1
      159 GETTABLEKS                       R23 R2 K29 ["indent"]
      161 CALL                             R21 2 -1
      162 CALL                             R19 -1 0
      163 JUMP                             ; [+71]
      164 GETUPVAL                         R19 7
      165 MOVE                             R20 R16
      166 MOVE                             R21 R8
      167 CALL                             R19 2 1
      168 GETTABLEKS                       R21 R2 K29 ["indent"]
      170 GETUPVAL                         R22 8
      171 MOVE                             R23 R19
      172 NEWCLOSURE                       R24 P1
      173 CAPTURE                          VAL R21
      174 CALL                             R22 2 1
      175 MOVE                             R20 R22
      176 GETUPVAL                         R21 7
      177 MOVE                             R22 R17
      178 MOVE                             R23 R2
      179 CALL                             R21 2 1
      180 GETUPVAL                         R22 9
      181 MOVE                             R23 R21
      182 LOADN                            R24 2
      183 CALL                             R22 2 1
      184 GETTABLEKS                       R24 R2 K29 ["indent"]
      186 GETUPVAL                         R25 8
      187 MOVE                             R26 R22
      188 NEWCLOSURE                       R27 P1
      189 CAPTURE                          VAL R24
      190 CALL                             R25 2 1
      191 MOVE                             R23 R25
      192 LENGTH                           R24 R20
      193 LOADK                            R25 K30 ["%s = %s"]
      194 LENGTH                           R28 R20
      195 GETTABLE                         R27 R20 R28
      196 GETTABLEN                        R28 R21 1
      197 NAMECALL                         R25 R25 K14 ["format"]
      199 CALL                             R25 3 1
      200 SETTABLE                         R25 R20 R24
      201 GETUPVAL                         R24 5
      202 MOVE                             R25 R7
      203 MOVE                             R26 R20
      204 CALL                             R24 2 0
      205 GETUPVAL                         R24 5
      206 MOVE                             R25 R7
      207 MOVE                             R26 R23
      208 CALL                             R24 2 0
      209 JUMP                             ; [+25]
      210 JUMPIFNOT                        R18 ; [+10]
      211 LENGTH                           R19 R7
      212 LENGTH                           R22 R7
      213 GETTABLE                         R21 R7 R22
      214 GETUPVAL                         R22 10
      215 MOVE                             R23 R17
      216 MOVE                             R24 R2
      217 CALL                             R22 2 1
      218 CONCAT                           R20 R21 R22
      219 SETTABLE                         R20 R7 R19
      220 JUMP                             ; [+14]
      221 LENGTH                           R19 R7
      222 LENGTH                           R22 R7
      223 GETTABLE                         R21 R7 R22
      224 GETUPVAL                         R22 10
      225 MOVE                             R23 R16
      226 MOVE                             R24 R8
      227 CALL                             R22 2 1
      228 LOADK                            R23 K31 [" = "]
      229 GETUPVAL                         R24 10
      230 MOVE                             R25 R17
      231 MOVE                             R26 R2
      232 CALL                             R24 2 1
      233 CONCAT                           R20 R21 R24
      234 SETTABLE                         R20 R7 R19
      235 FORGLOOP                         R12 2 [inext] ; [-132]
      237 JUMPIFNOT                        R3 ; [+15]
      238 JUMPIFNOT                        R10 ; [+7]
      239 LENGTH                           R13 R7
      240 LENGTH                           R16 R7
      241 GETTABLE                         R15 R7 R16
      242 LOADK                            R16 K32 ["}"]
      243 CONCAT                           R14 R15 R16
      244 SETTABLE                         R14 R7 R13
      245 RETURN                           R7 1
      246 FASTCALL2K                       TABLE_INSERT R7 K32 ; [+4]
      248 MOVE                             R14 R7
      249 LOADK                            R15 K32 ["}"]
      250 GETUPVAL                         R13 11
      251 CALL                             R13 2 0
      252 RETURN                           R7 1
      253 LENGTH                           R13 R7
      254 LOADK                            R14 K33 ["%s}"]
      255 LENGTH                           R17 R7
      256 GETTABLE                         R16 R7 R17
      257 NAMECALL                         R14 R14 K14 ["format"]
      259 CALL                             R14 2 1
      260 SETTABLE                         R14 R7 R13
      261 RETURN                           R7 1
      262 FASTCALL1                        TYPE R0 ; [+3]
      263 MOVE                             R3 R0
      264 GETIMPORT                        R2 K1 [type]
      266 CALL                             R2 1 1
      267 JUMPIFNOTEQKS                    R2 K34 ["string"] ; [+15]
      269 JUMPIFNOT                        R1 ; [+13]
      270 GETTABLEKS                       R2 R1 K17 ["noQuotes"]
      272 JUMPIF                           R2 ; [+10]
      273 NEWTABLE                         R2 0 1
      275 LOADK                            R3 K35 ["\"%s\""]
      276 MOVE                             R5 R0
      277 NAMECALL                         R3 R3 K14 ["format"]
      279 CALL                             R3 2 -1
      280 SETLIST                          R2 R3 -1 [1]
      282 RETURN                           R2 1
      283 NEWTABLE                         R2 0 1
      285 FASTCALL1                        TOSTRING R0 ; [+3]
      286 MOVE                             R4 R0
      287 GETIMPORT                        R3 K37 [tostring]
      289 CALL                             R3 1 1
      290 SETLIST                          R2 R3 1 [1]
      292 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 1
        5 LOADK                            R4 K0 ["\n"]
        6 CALL                             R2 2 -1
        7 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETIMPORT                        R1 K4 [require]
        7 GETTABLEKS                       R2 R0 K5 ["Types"]
        9 CALL                             R1 1 1
       10 GETIMPORT                        R2 K4 [require]
       12 GETTABLEKS                       R3 R0 K6 ["append"]
       14 CALL                             R2 1 1
       15 GETIMPORT                        R3 K4 [require]
       17 GETTABLEKS                       R4 R0 K7 ["assign"]
       19 CALL                             R3 1 1
       20 GETIMPORT                        R4 K4 [require]
       22 GETTABLEKS                       R5 R0 K8 ["cycles"]
       24 CALL                             R4 1 1
       25 GETIMPORT                        R5 K4 [require]
       27 GETTABLEKS                       R6 R0 K9 ["includes"]
       29 CALL                             R5 1 1
       30 GETIMPORT                        R6 K4 [require]
       32 GETTABLEKS                       R7 R0 K10 ["join"]
       34 CALL                             R6 1 1
       35 GETIMPORT                        R7 K4 [require]
       37 GETTABLEKS                       R8 R0 K11 ["map"]
       39 CALL                             R7 1 1
       40 GETIMPORT                        R8 K4 [require]
       42 GETTABLEKS                       R9 R0 K12 ["keys"]
       44 CALL                             R8 1 1
       45 GETIMPORT                        R9 K4 [require]
       47 GETTABLEKS                       R10 R0 K13 ["slice"]
       49 CALL                             R9 1 1
       50 GETIMPORT                        R10 K16 [table.concat]
       52 GETIMPORT                        R11 K18 [table.insert]
       54 GETIMPORT                        R12 K20 [table.sort]
       56 DUPCLOSURE                       R13 K21 [PROTO_1]
       57 CAPTURE                          VAL R7
       58 DUPCLOSURE                       R14 K22 [PROTO_3]
       59 CAPTURE                          VAL R8
       60 CAPTURE                          VAL R12
       61 DUPCLOSURE                       R15 K23 [PROTO_4]
       62 CAPTURE                          VAL R3
       63 CAPTURE                          VAL R4
       64 DUPCLOSURE                       R16 K24 [PROTO_5]
       65 CAPTURE                          VAL R11
       66 LOADNIL                          R17
       67 NEWCLOSURE                       R18 P4
       68 CAPTURE                          VAL R15
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R8
       71 CAPTURE                          VAL R12
       72 CAPTURE                          VAL R5
       73 CAPTURE                          VAL R2
       74 CAPTURE                          VAL R13
       75 CAPTURE                          VAL R18
       76 CAPTURE                          VAL R7
       77 CAPTURE                          VAL R9
       78 CAPTURE                          REF R17
       79 CAPTURE                          VAL R11
       80 DUPCLOSURE                       R17 K25 [PROTO_7]
       81 CAPTURE                          VAL R10
       82 CAPTURE                          VAL R18
       83 CLOSEUPVALS                      R17
       84 RETURN                           R17 1
