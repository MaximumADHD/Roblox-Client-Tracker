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
        4 FASTCALL1                        TYPE R0 ; [+3]
        5 MOVE                             R4 R0
        6 GETIMPORT                        R3 K1 [type]
        8 CALL                             R3 1 1
        9 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+251]
       11 GETUPVAL                         R3 0
       12 MOVE                             R4 R2
       13 MOVE                             R5 R0
       14 CALL                             R3 2 1
       15 GETTABLEKS                       R4 R3 K3 ["depth"]
       17 JUMPIFNOTEQKN                    R4 K4 [-1] ; [+7]
       19 NEWTABLE                         R4 0 1
       21 LOADK                            R5 K5 ["..."]
       22 SETLIST                          R4 R5 1 [1]
       24 RETURN                           R4 1
       25 GETTABLEKS                       R5 R3 K6 ["visited"]
       27 GETTABLE                         R4 R5 R0
       28 JUMPIFNOT                        R4 ; [+12]
       29 NEWTABLE                         R4 0 1
       31 LOADK                            R6 K7 ["&"]
       32 GETTABLEKS                       R8 R3 K8 ["cycles"]
       34 GETTABLEKS                       R8 R8 K9 ["refs"]
       36 GETTABLE                         R7 R8 R0
       37 CONCAT                           R5 R6 R7
       38 SETLIST                          R4 R5 1 [1]
       40 RETURN                           R4 1
       41 GETTABLEKS                       R4 R3 K6 ["visited"]
       43 LOADB                            R5 1
       44 SETTABLE                         R5 R4 R0
       45 GETTABLEKS                       R4 R3 K10 ["multiline"]
       47 JUMPIFNOT                        R4 ; [+2]
       48 LOADK                            R5 K11 [","]
       49 JUMP                             ; [+1]
       50 LOADK                            R5 K12 [", "]
       51 GETTABLEKS                       R7 R3 K8 ["cycles"]
       53 GETTABLEKS                       R7 R7 K9 ["refs"]
       55 GETTABLE                         R6 R7 R0
       56 JUMPIFNOT                        R6 ; [+6]
       57 LOADK                            R7 K13 ["<%s>"]
       58 MOVE                             R9 R6
       59 NAMECALL                         R7 R7 K14 ["format"]
       61 CALL                             R7 2 1
       62 JUMPIF                           R7 ; [+1]
       63 LOADK                            R7 K15 [""]
       64 NEWTABLE                         R8 0 1
       66 MOVE                             R10 R7
       67 LOADK                            R11 K16 ["{"]
       68 CONCAT                           R9 R10 R11
       69 SETLIST                          R8 R9 1 [1]
       71 GETUPVAL                         R9 1
       72 MOVE                             R10 R3
       73 DUPTABLE                         R11 K20 [{["noQuotes"] = True, ["multiline"] = False}]
       74 CALL                             R9 2 1
       75 LOADN                            R10 0
       76 LOADB                            R11 1
       77 GETUPVAL                         R12 2
       78 MOVE                             R13 R0
       79 CALL                             R12 1 1
       80 GETUPVAL                         R13 3
       81 MOVE                             R14 R12
       82 DUPCLOSURE                       R15 K21 [PROTO_2]
       83 CALL                             R13 2 0
       84 LENGTH                           R13 R0
       85 LOADN                            R14 0
       86 JUMPIFNOTLT                      R14 R13 ; [+11]
       88 GETTABLEKS                       R13 R3 K22 ["arrayLength"]
       90 JUMPIFNOT                        R13 ; [+7]
       91 LOADK                            R13 K23 ["#%d %s"]
       92 LENGTH                           R15 R0
       93 GETTABLEN                        R16 R8 1
       94 NAMECALL                         R13 R13 K14 ["format"]
       96 CALL                             R13 3 1
       97 SETTABLEN                        R13 R8 1
       98 GETIMPORT                        R13 K25 [ipairs]
      100 MOVE                             R14 R12
      101 CALL                             R13 1 3
      102 FORGPREP_INEXT                   R13
      103 FASTCALL1                        TYPE R17 ; [+3]
      104 MOVE                             R19 R17
      105 GETIMPORT                        R18 K1 [type]
      107 CALL                             R18 1 1
      108 JUMPIFNOTEQKS                    R18 K26 ["number"] ; [+5]
      110 ADDK                             R18 R10 K27 [1]
      111 JUMPIFNOTEQ                      R17 R18 ; [+2]
      113 MOVE                             R10 R17
      114 GETTABLEKS                       R18 R3 K28 ["omit"]
      116 JUMPIFNOT                        R18 ; [+6]
      117 GETUPVAL                         R18 4
      118 GETTABLEKS                       R19 R3 K28 ["omit"]
      120 MOVE                             R20 R17
      121 CALL                             R18 2 1
      122 JUMPIF                           R18 ; [+111]
      123 GETTABLE                         R18 R0 R17
      124 LOADB                            R19 0
      125 FASTCALL1                        TYPE R17 ; [+3]
      126 MOVE                             R21 R17
      127 GETIMPORT                        R20 K1 [type]
      129 CALL                             R20 1 1
      130 JUMPIFNOTEQKS                    R20 K26 ["number"] ; [+9]
      132 LOADB                            R19 0
      133 LOADN                            R20 1
      134 JUMPIFNOTLE                      R20 R17 ; [+5]
      136 JUMPIFLE                         R17 R10 ; [+2]
      138 LOADB                            R19 0 +1
      139 LOADB                            R19 1
      140 JUMPIFNOT                        R11 ; [+2]
      141 LOADB                            R11 0
      142 JUMP                             ; [+6]
      143 LENGTH                           R20 R8
      144 LENGTH                           R23 R8
      145 GETTABLE                         R22 R8 R23
      146 MOVE                             R23 R5
      147 CONCAT                           R21 R22 R23
      148 SETTABLE                         R21 R8 R20
      149 JUMPIFNOT                        R4 ; [+59]
      150 JUMPIFNOT                        R19 ; [+12]
      151 GETUPVAL                         R20 5
      152 MOVE                             R21 R8
      153 GETUPVAL                         R22 6
      154 GETUPVAL                         R23 7
      155 MOVE                             R24 R18
      156 MOVE                             R25 R3
      157 CALL                             R23 2 1
      158 GETTABLEKS                       R24 R3 K29 ["indent"]
      160 CALL                             R22 2 -1
      161 CALL                             R20 -1 0
      162 JUMP                             ; [+71]
      163 GETUPVAL                         R20 7
      164 MOVE                             R21 R17
      165 MOVE                             R22 R9
      166 CALL                             R20 2 1
      167 GETTABLEKS                       R22 R3 K29 ["indent"]
      169 GETUPVAL                         R23 8
      170 MOVE                             R24 R20
      171 NEWCLOSURE                       R25 P1
      172 CAPTURE                          VAL R22
      173 CALL                             R23 2 1
      174 MOVE                             R21 R23
      175 GETUPVAL                         R22 7
      176 MOVE                             R23 R18
      177 MOVE                             R24 R3
      178 CALL                             R22 2 1
      179 GETUPVAL                         R23 9
      180 MOVE                             R24 R22
      181 LOADN                            R25 2
      182 CALL                             R23 2 1
      183 GETTABLEKS                       R25 R3 K29 ["indent"]
      185 GETUPVAL                         R26 8
      186 MOVE                             R27 R23
      187 NEWCLOSURE                       R28 P1
      188 CAPTURE                          VAL R25
      189 CALL                             R26 2 1
      190 MOVE                             R24 R26
      191 LENGTH                           R25 R21
      192 LOADK                            R26 K30 ["%s = %s"]
      193 LENGTH                           R29 R21
      194 GETTABLE                         R28 R21 R29
      195 GETTABLEN                        R29 R22 1
      196 NAMECALL                         R26 R26 K14 ["format"]
      198 CALL                             R26 3 1
      199 SETTABLE                         R26 R21 R25
      200 GETUPVAL                         R25 5
      201 MOVE                             R26 R8
      202 MOVE                             R27 R21
      203 CALL                             R25 2 0
      204 GETUPVAL                         R25 5
      205 MOVE                             R26 R8
      206 MOVE                             R27 R24
      207 CALL                             R25 2 0
      208 JUMP                             ; [+25]
      209 JUMPIFNOT                        R19 ; [+10]
      210 LENGTH                           R20 R8
      211 LENGTH                           R23 R8
      212 GETTABLE                         R22 R8 R23
      213 GETUPVAL                         R23 10
      214 MOVE                             R24 R18
      215 MOVE                             R25 R3
      216 CALL                             R23 2 1
      217 CONCAT                           R21 R22 R23
      218 SETTABLE                         R21 R8 R20
      219 JUMP                             ; [+14]
      220 LENGTH                           R20 R8
      221 LENGTH                           R23 R8
      222 GETTABLE                         R22 R8 R23
      223 GETUPVAL                         R23 10
      224 MOVE                             R24 R17
      225 MOVE                             R25 R9
      226 CALL                             R23 2 1
      227 LOADK                            R24 K31 [" = "]
      228 GETUPVAL                         R25 10
      229 MOVE                             R26 R18
      230 MOVE                             R27 R3
      231 CALL                             R25 2 1
      232 CONCAT                           R21 R22 R25
      233 SETTABLE                         R21 R8 R20
      234 FORGLOOP                         R13 2 [inext] ; [-132]
      236 JUMPIFNOT                        R4 ; [+15]
      237 JUMPIFNOT                        R11 ; [+7]
      238 LENGTH                           R14 R8
      239 LENGTH                           R17 R8
      240 GETTABLE                         R16 R8 R17
      241 LOADK                            R17 K32 ["}"]
      242 CONCAT                           R15 R16 R17
      243 SETTABLE                         R15 R8 R14
      244 RETURN                           R8 1
      245 FASTCALL2K                       TABLE_INSERT R8 K32 ; [+4]
      247 MOVE                             R15 R8
      248 LOADK                            R16 K32 ["}"]
      249 GETUPVAL                         R14 11
      250 CALL                             R14 2 0
      251 RETURN                           R8 1
      252 LENGTH                           R14 R8
      253 LOADK                            R15 K33 ["%s}"]
      254 LENGTH                           R18 R8
      255 GETTABLE                         R17 R8 R18
      256 NAMECALL                         R15 R15 K14 ["format"]
      258 CALL                             R15 2 1
      259 SETTABLE                         R15 R8 R14
      260 RETURN                           R8 1
      261 FASTCALL1                        TYPE R0 ; [+3]
      262 MOVE                             R4 R0
      263 GETIMPORT                        R3 K1 [type]
      265 CALL                             R3 1 1
      266 JUMPIFNOTEQKS                    R3 K34 ["string"] ; [+15]
      268 JUMPIFNOT                        R2 ; [+13]
      269 GETTABLEKS                       R3 R2 K17 ["noQuotes"]
      271 JUMPIF                           R3 ; [+10]
      272 NEWTABLE                         R3 0 1
      274 LOADK                            R4 K35 ["\"%s\""]
      275 MOVE                             R6 R0
      276 NAMECALL                         R4 R4 K14 ["format"]
      278 CALL                             R4 2 -1
      279 SETLIST                          R3 R4 -1 [1]
      281 RETURN                           R3 1
      282 NEWTABLE                         R3 0 1
      284 FASTCALL1                        TOSTRING R0 ; [+3]
      285 MOVE                             R5 R0
      286 GETIMPORT                        R4 K37 [tostring]
      288 CALL                             R4 1 1
      289 SETLIST                          R3 R4 1 [1]
      291 RETURN                           R3 1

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
