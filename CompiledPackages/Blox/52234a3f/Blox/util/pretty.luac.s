PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLE                         R0 R1 R2
        3 RETURN                           R0 1

PROTO_1:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+11]
        7 GETIMPORT                        R2 K4 [string.format]
        9 LOADK                            R3 K5 ["%q"]
       10 FASTCALL1                        TOSTRING R0 ; [+3]
       11 MOVE                             R5 R0
       12 GETIMPORT                        R4 K7 [tostring]
       14 CALL                             R4 1 1
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1
       17 FASTCALL1                        TYPE R0 ; [+3]
       18 MOVE                             R3 R0
       19 GETIMPORT                        R2 K1 [type]
       21 CALL                             R2 1 1
       22 JUMPIFNOTEQKS                    R2 K8 ["function"] ; [+13]
       24 GETUPVAL                         R2 0
       25 MOVE                             R3 R0
       26 CALL                             R2 1 1
       27 LOADK                            R3 K9 ["<getter>(%*)"]
       28 GETUPVAL                         R5 1
       29 MOVE                             R6 R2
       30 MOVE                             R7 R1
       31 CALL                             R5 2 1
       32 NAMECALL                         R3 R3 K3 ["format"]
       34 CALL                             R3 2 1
       35 RETURN                           R3 1
       36 FASTCALL1                        TYPE R0 ; [+3]
       37 MOVE                             R3 R0
       38 GETIMPORT                        R2 K1 [type]
       40 CALL                             R2 1 1
       41 JUMPIFEQKS                       R2 K10 ["table"] ; [+180]
       43 FASTCALL1                        TYPEOF R0 ; [+3]
       44 MOVE                             R3 R0
       45 GETIMPORT                        R2 K12 [typeof]
       47 CALL                             R2 1 1
       48 JUMPIFNOTEQKS                    R2 K13 ["Instance"] ; [+167]
       50 LOADK                            R2 K14 [""]
       51 GETUPVAL                         R4 2
       52 GETTABLEKS                       R5 R0 K15 ["ClassName"]
       54 GETTABLE                         R3 R4 R5
       55 NAMECALL                         R4 R0 K16 ["GetAttributes"]
       57 CALL                             R4 1 3
       58 FORGPREP                         R4
       59 MOVE                             R9 R2
       60 LOADK                            R10 K17 [" %*=%*"]
       61 MOVE                             R12 R7
       62 FASTCALL1                        TOSTRING R8 ; [+3]
       63 MOVE                             R14 R8
       64 GETIMPORT                        R13 K7 [tostring]
       66 CALL                             R13 1 1
       67 NAMECALL                         R10 R10 K3 ["format"]
       69 CALL                             R10 3 1
       70 CONCAT                           R2 R9 R10
       71 FORGLOOP                         R4 2 ; [-13]
       73 NAMECALL                         R4 R0 K18 ["GetTags"]
       75 CALL                             R4 1 1
       76 LENGTH                           R5 R4
       77 LOADN                            R6 0
       78 JUMPIFNOTLT                      R6 R5 ; [+12]
       80 MOVE                             R5 R2
       81 LOADK                            R6 K19 [" Tags=\"%*\""]
       82 GETIMPORT                        R8 K21 [table.concat]
       84 MOVE                             R9 R4
       85 LOADK                            R10 K22 [" "]
       86 CALL                             R8 2 1
       87 NAMECALL                         R6 R6 K3 ["format"]
       89 CALL                             R6 2 1
       90 CONCAT                           R2 R5 R6
       91 JUMPIFNOT                        R3 ; [+44]
       92 NEWTABLE                         R5 0 0
       94 MOVE                             R6 R3
       95 LOADNIL                          R7
       96 LOADNIL                          R8
       97 FORGPREP                         R6
       98 NEWCLOSURE                       R12 P0
       99 CAPTURE                          VAL R0
      100 CAPTURE                          VAL R10
      101 FASTPCALL                        pcall 1 ; [+2]
      102 GETIMPORT                        R11 K24 [pcall]
      104 CALL                             R11 1 2
      105 JUMPIFNOT                        R11 ; [+16]
      106 LOADK                            R15 K25 ["%*=\"%*\""]
      107 MOVE                             R17 R10
      108 FASTCALL1                        TOSTRING R12 ; [+3]
      109 MOVE                             R19 R12
      110 GETIMPORT                        R18 K7 [tostring]
      112 CALL                             R18 1 1
      113 NAMECALL                         R15 R15 K3 ["format"]
      115 CALL                             R15 3 1
      116 FASTCALL2                        TABLE_INSERT R5 R15 ; [+4]
      118 MOVE                             R14 R5
      119 GETIMPORT                        R13 K27 [table.insert]
      121 CALL                             R13 2 0
      122 FORGLOOP                         R6 2 ; [-25]
      124 LENGTH                           R6 R5
      125 LOADN                            R7 0
      126 JUMPIFNOTLT                      R7 R6 ; [+9]
      128 MOVE                             R6 R2
      129 LOADK                            R7 K22 [" "]
      130 GETIMPORT                        R8 K21 [table.concat]
      132 MOVE                             R9 R5
      133 LOADK                            R10 K22 [" "]
      134 CALL                             R8 2 1
      135 CONCAT                           R2 R6 R8
      136 NAMECALL                         R5 R0 K28 ["GetChildren"]
      138 CALL                             R5 1 1
      139 LENGTH                           R6 R5
      140 JUMPIFNOTEQKN                    R6 K29 [0] ; [+11]
      142 LOADK                            R6 K30 ["<%* \"%*\"%*/>"]
      143 GETTABLEKS                       R8 R0 K15 ["ClassName"]
      145 GETTABLEKS                       R9 R0 K31 ["Name"]
      147 MOVE                             R10 R2
      148 NAMECALL                         R6 R6 K3 ["format"]
      150 CALL                             R6 4 1
      151 RETURN                           R6 1
      152 NEWTABLE                         R6 0 0
      154 LOADK                            R9 K32 ["<%* \"%*\"%*>"]
      155 GETTABLEKS                       R11 R0 K15 ["ClassName"]
      157 GETTABLEKS                       R12 R0 K31 ["Name"]
      159 MOVE                             R13 R2
      160 NAMECALL                         R9 R9 K3 ["format"]
      162 CALL                             R9 4 1
      163 FASTCALL2                        TABLE_INSERT R6 R9 ; [+4]
      165 MOVE                             R8 R6
      166 GETIMPORT                        R7 K27 [table.insert]
      168 CALL                             R7 2 0
      169 MOVE                             R7 R5
      170 LOADNIL                          R8
      171 LOADNIL                          R9
      172 FORGPREP                         R7
      173 GETIMPORT                        R15 K34 [string.rep]
      175 LOADK                            R16 K35 ["  "]
      176 ADDK                             R17 R1 K36 [1]
      177 CALL                             R15 2 1
      178 GETUPVAL                         R16 1
      179 MOVE                             R17 R11
      180 ADDK                             R18 R1 K36 [1]
      181 CALL                             R16 2 1
      182 LOADK                            R17 K37 [","]
      183 CONCAT                           R14 R15 R17
      184 FASTCALL2                        TABLE_INSERT R6 R14 ; [+4]
      186 MOVE                             R13 R6
      187 GETIMPORT                        R12 K27 [table.insert]
      189 CALL                             R12 2 0
      190 FORGLOOP                         R7 2 ; [-18]
      192 GETIMPORT                        R10 K34 [string.rep]
      194 LOADK                            R11 K35 ["  "]
      195 MOVE                             R12 R1
      196 CALL                             R10 2 1
      197 LOADK                            R11 K38 ["</%*>"]
      198 GETTABLEKS                       R13 R0 K15 ["ClassName"]
      200 NAMECALL                         R11 R11 K3 ["format"]
      202 CALL                             R11 2 1
      203 CONCAT                           R9 R10 R11
      204 FASTCALL2                        TABLE_INSERT R6 R9 ; [+4]
      206 MOVE                             R8 R6
      207 GETIMPORT                        R7 K27 [table.insert]
      209 CALL                             R7 2 0
      210 GETIMPORT                        R7 K21 [table.concat]
      212 MOVE                             R8 R6
      213 LOADK                            R9 K39 ["\n"]
      214 CALL                             R7 2 -1
      215 RETURN                           R7 -1
      216 FASTCALL1                        TOSTRING R0 ; [+3]
      217 MOVE                             R3 R0
      218 GETIMPORT                        R2 K7 [tostring]
      220 CALL                             R2 1 1
      221 RETURN                           R2 1
      222 GETIMPORT                        R2 K41 [next]
      224 MOVE                             R3 R0
      225 CALL                             R2 1 1
      226 JUMPIFNOTEQKNIL                  R2 ; [+3]
      228 LOADK                            R2 K42 ["{}"]
      229 RETURN                           R2 1
      230 FASTCALL2K                       RAWGET R0 K43 ; [+5]
      232 MOVE                             R3 R0
      233 LOADK                            R4 K43 ["$$store"]
      234 GETIMPORT                        R2 K45 [rawget]
      236 CALL                             R2 2 1
      237 JUMPIFEQKNIL                     R2 ; [+22]
      239 LOADK                            R2 K46 ["<cursor>(%*) (%* in %*)"]
      240 GETUPVAL                         R4 1
      241 GETUPVAL                         R5 0
      242 MOVE                             R6 R0
      243 CALL                             R5 1 1
      244 MOVE                             R6 R1
      245 CALL                             R4 2 1
      246 GETUPVAL                         R5 1
      247 GETTABLEKS                       R6 R0 K47 ["$$path"]
      249 MOVE                             R7 R1
      250 CALL                             R5 2 1
      251 GETUPVAL                         R6 1
      252 GETTABLEKS                       R7 R0 K43 ["$$store"]
      254 MOVE                             R8 R1
      255 CALL                             R6 2 1
      256 NAMECALL                         R2 R2 K3 ["format"]
      258 CALL                             R2 4 1
      259 RETURN                           R2 1
      260 NEWTABLE                         R2 0 0
      262 FASTCALL2K                       TABLE_INSERT R2 K48 ; [+5]
      264 MOVE                             R4 R2
      265 LOADK                            R5 K48 ["{"]
      266 GETIMPORT                        R3 K27 [table.insert]
      268 CALL                             R3 2 0
      269 LOADN                            R3 1
      270 MOVE                             R4 R0
      271 LOADNIL                          R5
      272 LOADNIL                          R6
      273 FORGPREP                         R4
      274 JUMPIFNOTEQ                      R7 R3 ; [+20]
      276 ADDK                             R3 R3 K36 [1]
      277 GETIMPORT                        R12 K34 [string.rep]
      279 LOADK                            R13 K35 ["  "]
      280 ADDK                             R14 R1 K36 [1]
      281 CALL                             R12 2 1
      282 GETUPVAL                         R13 1
      283 MOVE                             R14 R8
      284 ADDK                             R15 R1 K36 [1]
      285 CALL                             R13 2 1
      286 LOADK                            R14 K37 [","]
      287 CONCAT                           R11 R12 R14
      288 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
      290 MOVE                             R10 R2
      291 GETIMPORT                        R9 K27 [table.insert]
      293 CALL                             R9 2 0
      294 JUMP                             ; [+37]
      295 FASTCALL1                        TYPEOF R7 ; [+3]
      296 MOVE                             R11 R7
      297 GETIMPORT                        R10 K12 [typeof]
      299 CALL                             R10 1 1
      300 JUMPIFNOTEQKS                    R10 K49 ["number"] ; [+7]
      302 LOADK                            R9 K50 ["[%*]"]
      303 MOVE                             R11 R7
      304 NAMECALL                         R9 R9 K3 ["format"]
      306 CALL                             R9 2 1
      307 JUMP                             ; [+5]
      308 FASTCALL1                        TOSTRING R7 ; [+3]
      309 MOVE                             R10 R7
      310 GETIMPORT                        R9 K7 [tostring]
      312 CALL                             R9 1 1
      313 GETIMPORT                        R13 K34 [string.rep]
      315 LOADK                            R14 K35 ["  "]
      316 ADDK                             R15 R1 K36 [1]
      317 CALL                             R13 2 1
      318 MOVE                             R14 R9
      319 LOADK                            R15 K51 [" = "]
      320 GETUPVAL                         R16 1
      321 MOVE                             R17 R8
      322 ADDK                             R18 R1 K36 [1]
      323 CALL                             R16 2 1
      324 LOADK                            R17 K37 [","]
      325 CONCAT                           R12 R13 R17
      326 FASTCALL2                        TABLE_INSERT R2 R12 ; [+4]
      328 MOVE                             R11 R2
      329 GETIMPORT                        R10 K27 [table.insert]
      331 CALL                             R10 2 0
      332 FORGLOOP                         R4 2 ; [-59]
      334 GETIMPORT                        R7 K34 [string.rep]
      336 LOADK                            R8 K35 ["  "]
      337 MOVE                             R9 R1
      338 CALL                             R7 2 1
      339 LOADK                            R8 K52 ["}"]
      340 CONCAT                           R6 R7 R8
      341 FASTCALL2                        TABLE_INSERT R2 R6 ; [+4]
      343 MOVE                             R5 R2
      344 GETIMPORT                        R4 K27 [table.insert]
      346 CALL                             R4 2 0
      347 GETIMPORT                        R4 K21 [table.concat]
      349 MOVE                             R5 R2
      350 LOADK                            R6 K39 ["\n"]
      351 CALL                             R4 2 -1
      352 RETURN                           R4 -1

PROTO_2:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 0 0
        3 LOADN                            R3 1
        4 LOADK                            R5 K0 ["#"]
        5 FASTCALL1                        SELECT_VARARG R5 ; [+3]
        6 GETIMPORT                        R4 K2 [select]
        8 GETVARARGS                       R6 -1
        9 CALL                             R4 -1 1
       10 MOVE                             R1 R4
       11 LOADN                            R2 1
       12 FORNPREP                         R1
       13 GETUPVAL                         R4 0
       14 FASTCALL1                        SELECT_VARARG R3 ; [+4]
       15 GETIMPORT                        R5 K2 [select]
       17 MOVE                             R6 R3
       18 GETVARARGS                       R7 -1
       19 CALL                             R5 -1 1
       20 LOADN                            R6 0
       21 CALL                             R4 2 1
       22 SETTABLE                         R4 R0 R3
       23 FORNLOOP                         R1
       24 GETIMPORT                        R1 K5 [table.concat]
       26 MOVE                             R2 R0
       27 LOADK                            R3 K6 ["\t"]
       28 CALL                             R1 2 -1
       29 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["state"]
       11 GETTABLEKS                       R2 R2 K6 ["Signals"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K7 ["peek"]
       16 DUPTABLE                         R3 K13 [{"TextButton", "TextBox", "TextLabel", "StyleLink", "StyleRule"}]
       17 NEWTABLE                         R4 0 1
       19 LOADK                            R5 K14 ["Text"]
       20 SETLIST                          R4 R5 1 [1]
       22 SETTABLEKS                       R4 R3 K8 ["TextButton"]
       24 NEWTABLE                         R4 0 1
       26 LOADK                            R5 K14 ["Text"]
       27 SETLIST                          R4 R5 1 [1]
       29 SETTABLEKS                       R4 R3 K9 ["TextBox"]
       31 NEWTABLE                         R4 0 1
       33 LOADK                            R5 K14 ["Text"]
       34 SETLIST                          R4 R5 1 [1]
       36 SETTABLEKS                       R4 R3 K10 ["TextLabel"]
       38 NEWTABLE                         R4 0 1
       40 LOADK                            R5 K15 ["StyleSheet"]
       41 SETLIST                          R4 R5 1 [1]
       43 SETTABLEKS                       R4 R3 K11 ["StyleLink"]
       45 NEWTABLE                         R4 0 1
       47 LOADK                            R5 K16 ["Selector"]
       48 SETLIST                          R4 R5 1 [1]
       50 SETTABLEKS                       R4 R3 K12 ["StyleRule"]
       52 DUPCLOSURE                       R4 K17 [PROTO_1]
       53 CAPTURE                          VAL R2
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R3
       56 DUPCLOSURE                       R5 K18 [PROTO_2]
       57 CAPTURE                          VAL R4
       58 RETURN                           R5 1
