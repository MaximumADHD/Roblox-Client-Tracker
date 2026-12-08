PROTO_0:
        0 GETIMPORT                        R1 K2 [string.find]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["."]
        4 LOADN                            R4 1
        5 LOADB                            R5 1
        6 CALL                             R1 4 1
        7 JUMPIFNOTEQKNIL                  R1 ; [+4]
        9 LOADNIL                          R2
       10 LOADNIL                          R3
       11 RETURN                           R2 2
       12 LOADN                            R4 1
       13 SUBK                             R5 R1 K4 [1]
       14 FASTCALL3                        STRING_SUB R0 R4 R5
       16 MOVE                             R3 R0
       17 GETIMPORT                        R2 K6 [string.sub]
       19 CALL                             R2 3 1
       20 ADDK                             R5 R1 K4 [1]
       21 FASTCALL2                        STRING_SUB R0 R5 ; [+4]
       23 MOVE                             R4 R0
       24 GETIMPORT                        R3 K6 [string.sub]
       26 CALL                             R3 2 1
       27 RETURN                           R2 2

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+6]
        4 LOADK                            R3 K0 ["{"]
        5 MOVE                             R4 R0
        6 LOADK                            R5 K1 ["}"]
        7 CONCAT                           R2 R3 R5
        8 RETURN                           R2 1
        9 FASTCALL1                        TOSTRING R1 ; [+3]
       10 MOVE                             R3 R1
       11 GETIMPORT                        R2 K3 [tostring]
       13 CALL                             R2 1 1
       14 RETURN                           R2 1

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["fallback"]
        2 JUMPIF                           R2 ; [+8]
        3 LOADK                            R2 K1 ["%*.%*"]
        4 GETTABLEKS                       R4 R0 K2 ["namespace"]
        6 GETTABLEKS                       R5 R0 K3 ["key"]
        8 NAMECALL                         R2 R2 K4 ["format"]
       10 CALL                             R2 3 1
       11 MOVE                             R3 R1
       12 JUMPIF                           R3 ; [+2]
       13 GETTABLEKS                       R3 R0 K5 ["args"]
       15 JUMPIFNOTEQKNIL                  R3 ; [+2]
       17 RETURN                           R2 1
       18 LOADK                            R6 K6 ["{([%w_]+)}"]
       19 NEWCLOSURE                       R7 P0
       20 CAPTURE                          VAL R3
       21 NAMECALL                         R4 R2 K7 ["gsub"]
       23 CALL                             R4 3 1
       24 RETURN                           R4 1

PROTO_3:
        0 LOADB                            R2 0
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R4 R0
        3 GETIMPORT                        R3 K1 [type]
        5 CALL                             R3 1 1
        6 JUMPIFNOTEQKS                    R3 K2 ["string"] ; [+21]
        8 LOADB                            R2 0
        9 JUMPIFEQKS                       R0 K3 [""] ; [+18]
       11 LOADB                            R2 0
       12 GETTABLEKS                       R3 R1 K4 ["key"]
       14 JUMPIFEQ                         R0 R3 ; [+13]
       16 LOADK                            R3 K5 ["%*.%*"]
       17 GETTABLEKS                       R5 R1 K6 ["namespace"]
       19 GETTABLEKS                       R6 R1 K4 ["key"]
       21 NAMECALL                         R3 R3 K7 ["format"]
       23 CALL                             R3 3 1
       24 JUMPIFNOTEQ                      R0 R3 ; [+2]
       26 LOADB                            R2 0 +1
       27 LOADB                            R2 1
       28 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+8]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["genreLocalization"]
        5 JUMPIFNOT                        R1 ; [+4]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["genreLocalization"]
        9 JUMP                             ; [+1]
       10 GETUPVAL                         R0 1
       11 LOADK                            R3 K1 ["Genre"]
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K2 ["key"]
       15 GETUPVAL                         R5 3
       16 NAMECALL                         R1 R0 K3 ["getText"]
       18 CALL                             R1 4 -1
       19 RETURN                           R1 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETUPVAL                         R4 3
        4 NAMECALL                         R0 R0 K0 ["getText"]
        6 CALL                             R0 4 -1
        7 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETUPVAL                         R4 3
        4 GETUPVAL                         R5 4
        5 NAMECALL                         R0 R0 K0 ["getProjectText"]
        7 CALL                             R0 5 -1
        8 RETURN                           R0 -1

PROTO_7:
        0 GETTABLEKS                       R4 R0 K0 ["key"]
        2 GETIMPORT                        R5 K3 [string.find]
        4 MOVE                             R6 R4
        5 LOADK                            R7 K4 ["."]
        6 LOADN                            R8 1
        7 LOADB                            R9 1
        8 CALL                             R5 4 1
        9 JUMPIFNOTEQKNIL                  R5 ; [+4]
       11 LOADNIL                          R2
       12 LOADNIL                          R3
       13 JUMP                             ; [+17]
       14 LOADN                            R8 1
       15 SUBK                             R9 R5 K5 [1]
       16 FASTCALL3                        STRING_SUB R4 R8 R9
       18 MOVE                             R7 R4
       19 GETIMPORT                        R6 K7 [string.sub]
       21 CALL                             R6 3 1
       22 MOVE                             R2 R6
       23 ADDK                             R8 R5 K5 [1]
       24 FASTCALL2                        STRING_SUB R4 R8 ; [+4]
       26 MOVE                             R7 R4
       27 GETIMPORT                        R6 K7 [string.sub]
       29 CALL                             R6 2 1
       30 MOVE                             R3 R6
       31 MOVE                             R4 R1
       32 JUMPIF                           R4 ; [+2]
       33 GETTABLEKS                       R4 R0 K8 ["args"]
       35 JUMPIFEQKNIL                     R2 ; [+3]
       37 JUMPIFNOTEQKNIL                  R3 ; [+28]
       39 GETTABLEKS                       R6 R0 K9 ["fallback"]
       41 JUMPIF                           R6 ; [+8]
       42 LOADK                            R6 K10 ["%*.%*"]
       43 GETTABLEKS                       R8 R0 K11 ["namespace"]
       45 GETTABLEKS                       R9 R0 K0 ["key"]
       47 NAMECALL                         R6 R6 K12 ["format"]
       49 CALL                             R6 3 1
       50 MOVE                             R7 R4
       51 JUMPIF                           R7 ; [+2]
       52 GETTABLEKS                       R7 R0 K8 ["args"]
       54 JUMPIFNOTEQKNIL                  R7 ; [+3]
       56 MOVE                             R5 R6
       57 RETURN                           R5 1
       58 LOADK                            R10 K13 ["{([%w_]+)}"]
       59 NEWCLOSURE                       R11 P0
       60 CAPTURE                          VAL R7
       61 NAMECALL                         R8 R6 K14 ["gsub"]
       63 CALL                             R8 3 1
       64 MOVE                             R5 R8
       65 RETURN                           R5 1
       66 GETTABLEKS                       R5 R0 K11 ["namespace"]
       68 JUMPIFNOTEQKS                    R5 K15 ["Experience.Genre"] ; [+69]
       70 NEWCLOSURE                       R6 P1
       71 CAPTURE                          UPVAL U0
       72 CAPTURE                          UPVAL U1
       73 CAPTURE                          VAL R0
       74 CAPTURE                          VAL R4
       75 FASTPCALL                        pcall 1 ; [+2]
       76 GETIMPORT                        R5 K17 [pcall]
       78 CALL                             R5 1 2
       79 JUMPIFNOT                        R5 ; [+31]
       80 LOADB                            R8 0
       81 FASTCALL1                        TYPE R6 ; [+3]
       82 MOVE                             R10 R6
       83 GETIMPORT                        R9 K19 [type]
       85 CALL                             R9 1 1
       86 JUMPIFNOTEQKS                    R9 K1 ["string"] ; [+21]
       88 LOADB                            R8 0
       89 JUMPIFEQKS                       R6 K20 [""] ; [+18]
       91 LOADB                            R8 0
       92 GETTABLEKS                       R9 R0 K0 ["key"]
       94 JUMPIFEQ                         R6 R9 ; [+13]
       96 LOADK                            R9 K10 ["%*.%*"]
       97 GETTABLEKS                       R11 R0 K11 ["namespace"]
       99 GETTABLEKS                       R12 R0 K0 ["key"]
      101 NAMECALL                         R9 R9 K12 ["format"]
      103 CALL                             R9 3 1
      104 JUMPIFNOTEQ                      R6 R9 ; [+2]
      106 LOADB                            R8 0 +1
      107 LOADB                            R8 1
      108 JUMPIFNOT                        R8 ; [+2]
      109 MOVE                             R7 R6
      110 RETURN                           R7 1
      111 GETTABLEKS                       R8 R0 K9 ["fallback"]
      113 JUMPIF                           R8 ; [+8]
      114 LOADK                            R8 K10 ["%*.%*"]
      115 GETTABLEKS                       R10 R0 K11 ["namespace"]
      117 GETTABLEKS                       R11 R0 K0 ["key"]
      119 NAMECALL                         R8 R8 K12 ["format"]
      121 CALL                             R8 3 1
      122 MOVE                             R9 R4
      123 JUMPIF                           R9 ; [+2]
      124 GETTABLEKS                       R9 R0 K8 ["args"]
      126 JUMPIFNOTEQKNIL                  R9 ; [+3]
      128 MOVE                             R7 R8
      129 RETURN                           R7 1
      130 LOADK                            R12 K13 ["{([%w_]+)}"]
      131 NEWCLOSURE                       R13 P0
      132 CAPTURE                          VAL R9
      133 NAMECALL                         R10 R8 K14 ["gsub"]
      135 CALL                             R10 3 1
      136 MOVE                             R7 R10
      137 RETURN                           R7 1
      138 GETTABLEKS                       R5 R0 K11 ["namespace"]
      140 GETUPVAL                         R6 2
      141 JUMPIFNOTEQ                      R5 R6 ; [+69]
      143 NEWCLOSURE                       R6 P2
      144 CAPTURE                          UPVAL U1
      145 CAPTURE                          VAL R2
      146 CAPTURE                          VAL R3
      147 CAPTURE                          VAL R4
      148 FASTPCALL                        pcall 1 ; [+2]
      149 GETIMPORT                        R5 K17 [pcall]
      151 CALL                             R5 1 2
      152 JUMPIFNOT                        R5 ; [+31]
      153 LOADB                            R8 0
      154 FASTCALL1                        TYPE R6 ; [+3]
      155 MOVE                             R10 R6
      156 GETIMPORT                        R9 K19 [type]
      158 CALL                             R9 1 1
      159 JUMPIFNOTEQKS                    R9 K1 ["string"] ; [+21]
      161 LOADB                            R8 0
      162 JUMPIFEQKS                       R6 K20 [""] ; [+18]
      164 LOADB                            R8 0
      165 GETTABLEKS                       R9 R0 K0 ["key"]
      167 JUMPIFEQ                         R6 R9 ; [+13]
      169 LOADK                            R9 K10 ["%*.%*"]
      170 GETTABLEKS                       R11 R0 K11 ["namespace"]
      172 GETTABLEKS                       R12 R0 K0 ["key"]
      174 NAMECALL                         R9 R9 K12 ["format"]
      176 CALL                             R9 3 1
      177 JUMPIFNOTEQ                      R6 R9 ; [+2]
      179 LOADB                            R8 0 +1
      180 LOADB                            R8 1
      181 JUMPIFNOT                        R8 ; [+2]
      182 MOVE                             R7 R6
      183 RETURN                           R7 1
      184 GETTABLEKS                       R8 R0 K9 ["fallback"]
      186 JUMPIF                           R8 ; [+8]
      187 LOADK                            R8 K10 ["%*.%*"]
      188 GETTABLEKS                       R10 R0 K11 ["namespace"]
      190 GETTABLEKS                       R11 R0 K0 ["key"]
      192 NAMECALL                         R8 R8 K12 ["format"]
      194 CALL                             R8 3 1
      195 MOVE                             R9 R4
      196 JUMPIF                           R9 ; [+2]
      197 GETTABLEKS                       R9 R0 K8 ["args"]
      199 JUMPIFNOTEQKNIL                  R9 ; [+3]
      201 MOVE                             R7 R8
      202 RETURN                           R7 1
      203 LOADK                            R12 K13 ["{([%w_]+)}"]
      204 NEWCLOSURE                       R13 P0
      205 CAPTURE                          VAL R9
      206 NAMECALL                         R10 R8 K14 ["gsub"]
      208 CALL                             R10 3 1
      209 MOVE                             R7 R10
      210 RETURN                           R7 1
      211 GETTABLEKS                       R6 R0 K11 ["namespace"]
      213 LOADN                            R7 1
      214 GETUPVAL                         R9 3
      215 LENGTH                           R8 R9
      216 FASTCALL                         STRING_SUB ; [+2]
      217 GETIMPORT                        R5 K7 [string.sub]
      219 CALL                             R5 3 1
      220 GETUPVAL                         R6 3
      221 JUMPIFEQ                         R5 R6 ; [+28]
      223 GETTABLEKS                       R6 R0 K9 ["fallback"]
      225 JUMPIF                           R6 ; [+8]
      226 LOADK                            R6 K10 ["%*.%*"]
      227 GETTABLEKS                       R8 R0 K11 ["namespace"]
      229 GETTABLEKS                       R9 R0 K0 ["key"]
      231 NAMECALL                         R6 R6 K12 ["format"]
      233 CALL                             R6 3 1
      234 MOVE                             R7 R4
      235 JUMPIF                           R7 ; [+2]
      236 GETTABLEKS                       R7 R0 K8 ["args"]
      238 JUMPIFNOTEQKNIL                  R7 ; [+3]
      240 MOVE                             R5 R6
      241 RETURN                           R5 1
      242 LOADK                            R10 K13 ["{([%w_]+)}"]
      243 NEWCLOSURE                       R11 P0
      244 CAPTURE                          VAL R7
      245 NAMECALL                         R8 R6 K14 ["gsub"]
      247 CALL                             R8 3 1
      248 MOVE                             R5 R8
      249 RETURN                           R5 1
      250 GETTABLEKS                       R6 R0 K11 ["namespace"]
      252 GETUPVAL                         R9 3
      253 LENGTH                           R8 R9
      254 ADDK                             R7 R8 K5 [1]
      255 FASTCALL2                        STRING_SUB R6 R7 ; [+3]
      257 GETIMPORT                        R5 K7 [string.sub]
      259 CALL                             R5 2 1
      260 JUMPIFNOTEQKS                    R5 K20 [""] ; [+28]
      262 GETTABLEKS                       R7 R0 K9 ["fallback"]
      264 JUMPIF                           R7 ; [+8]
      265 LOADK                            R7 K10 ["%*.%*"]
      266 GETTABLEKS                       R9 R0 K11 ["namespace"]
      268 GETTABLEKS                       R10 R0 K0 ["key"]
      270 NAMECALL                         R7 R7 K12 ["format"]
      272 CALL                             R7 3 1
      273 MOVE                             R8 R4
      274 JUMPIF                           R8 ; [+2]
      275 GETTABLEKS                       R8 R0 K8 ["args"]
      277 JUMPIFNOTEQKNIL                  R8 ; [+3]
      279 MOVE                             R6 R7
      280 RETURN                           R6 1
      281 LOADK                            R11 K13 ["{([%w_]+)}"]
      282 NEWCLOSURE                       R12 P0
      283 CAPTURE                          VAL R8
      284 NAMECALL                         R9 R7 K14 ["gsub"]
      286 CALL                             R9 3 1
      287 MOVE                             R6 R9
      288 RETURN                           R6 1
      289 NEWCLOSURE                       R7 P3
      290 CAPTURE                          UPVAL U1
      291 CAPTURE                          VAL R5
      292 CAPTURE                          VAL R2
      293 CAPTURE                          VAL R3
      294 CAPTURE                          VAL R4
      295 FASTPCALL                        pcall 1 ; [+2]
      296 GETIMPORT                        R6 K17 [pcall]
      298 CALL                             R6 1 2
      299 JUMPIFNOT                        R6 ; [+31]
      300 LOADB                            R9 0
      301 FASTCALL1                        TYPE R7 ; [+3]
      302 MOVE                             R11 R7
      303 GETIMPORT                        R10 K19 [type]
      305 CALL                             R10 1 1
      306 JUMPIFNOTEQKS                    R10 K1 ["string"] ; [+21]
      308 LOADB                            R9 0
      309 JUMPIFEQKS                       R7 K20 [""] ; [+18]
      311 LOADB                            R9 0
      312 GETTABLEKS                       R10 R0 K0 ["key"]
      314 JUMPIFEQ                         R7 R10 ; [+13]
      316 LOADK                            R10 K10 ["%*.%*"]
      317 GETTABLEKS                       R12 R0 K11 ["namespace"]
      319 GETTABLEKS                       R13 R0 K0 ["key"]
      321 NAMECALL                         R10 R10 K12 ["format"]
      323 CALL                             R10 3 1
      324 JUMPIFNOTEQ                      R7 R10 ; [+2]
      326 LOADB                            R9 0 +1
      327 LOADB                            R9 1
      328 JUMPIFNOT                        R9 ; [+2]
      329 MOVE                             R8 R7
      330 RETURN                           R8 1
      331 GETTABLEKS                       R9 R0 K9 ["fallback"]
      333 JUMPIF                           R9 ; [+8]
      334 LOADK                            R9 K10 ["%*.%*"]
      335 GETTABLEKS                       R11 R0 K11 ["namespace"]
      337 GETTABLEKS                       R12 R0 K0 ["key"]
      339 NAMECALL                         R9 R9 K12 ["format"]
      341 CALL                             R9 3 1
      342 MOVE                             R10 R4
      343 JUMPIF                           R10 ; [+2]
      344 GETTABLEKS                       R10 R0 K8 ["args"]
      346 JUMPIFNOTEQKNIL                  R10 ; [+3]
      348 MOVE                             R8 R9
      349 RETURN                           R8 1
      350 LOADK                            R13 K13 ["{([%w_]+)}"]
      351 NEWCLOSURE                       R14 P0
      352 CAPTURE                          VAL R10
      353 NAMECALL                         R11 R9 K14 ["gsub"]
      355 CALL                             R11 3 1
      356 MOVE                             R8 R11
      357 RETURN                           R8 1

PROTO_8:
        0 JUMPIFNOT                        R1 ; [+6]
        1 GETTABLEKS                       R3 R1 K0 ["projectNamespace"]
        3 JUMPIFNOT                        R3 ; [+3]
        4 GETTABLEKS                       R2 R1 K0 ["projectNamespace"]
        6 JUMP                             ; [+1]
        7 LOADK                            R2 K1 ["CreatorDashboard"]
        8 JUMPIFNOT                        R1 ; [+3]
        9 GETTABLEKS                       R3 R1 K2 ["studioNamespace"]
       11 JUMP                             ; [+1]
       12 LOADNIL                          R3
       13 MOVE                             R5 R2
       14 LOADK                            R6 K3 ["."]
       15 CONCAT                           R4 R5 R6
       16 NEWCLOSURE                       R5 P0
       17 CAPTURE                          VAL R1
       18 CAPTURE                          VAL R0
       19 CAPTURE                          VAL R3
       20 CAPTURE                          VAL R4
       21 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 1 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 DUPCLOSURE                       R2 K1 [PROTO_2]
        5 DUPCLOSURE                       R3 K2 [PROTO_3]
        6 DUPCLOSURE                       R4 K3 [PROTO_8]
        7 SETTABLEKS                       R4 R0 K4 ["new"]
        9 RETURN                           R0 1
