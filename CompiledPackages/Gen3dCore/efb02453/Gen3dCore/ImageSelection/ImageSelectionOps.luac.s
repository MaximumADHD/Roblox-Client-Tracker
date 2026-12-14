PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["capabilities"]
        2 JUMPIFEQKNIL                     R2 ; [+14]
        4 GETTABLEKS                       R2 R0 K0 ["capabilities"]
        6 GETTABLEKS                       R2 R2 K1 ["debugLog"]
        8 JUMPIFNOT                        R2 ; [+8]
        9 GETIMPORT                        R2 K3 [print]
       11 LOADK                            R3 K4 ["[ImageSelectionOps] %*"]
       12 MOVE                             R5 R1
       13 NAMECALL                         R3 R3 K5 ["format"]
       15 CALL                             R3 2 1
       16 CALL                             R2 1 0
       17 RETURN                           R0 0

PROTO_1:
        0 LOADB                            R4 0
        1 GETTABLEKS                       R5 R0 K0 ["capabilities"]
        3 JUMPIFEQKNIL                     R5 ; [+23]
        5 LOADB                            R4 0
        6 GETTABLEKS                       R5 R0 K0 ["capabilities"]
        8 GETTABLEKS                       R5 R5 K1 ["batchedPreview"]
       10 JUMPIFNOTEQKB                    R5 TRUE ; [+16]
       12 LOADB                            R4 0
       13 GETTABLEKS                       R5 R0 K2 ["texturePreview"]
       15 JUMPIFEQKNIL                     R5 ; [+11]
       17 LOADB                            R4 1
       18 JUMPIFNOTEQKNIL                  R1 ; [+8]
       20 LOADB                            R4 1
       21 JUMPIFNOTEQKNIL                  R2 ; [+5]
       23 JUMPIFNOTEQKNIL                  R3 ; [+2]
       25 LOADB                            R4 0 +1
       26 LOADB                            R4 1
       27 RETURN                           R4 1

PROTO_2:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["capabilities"]
        3 JUMPIFEQKNIL                     R2 ; [+9]
        5 GETTABLEKS                       R2 R0 K0 ["capabilities"]
        7 GETTABLEKS                       R2 R2 K1 ["texturePreviewReferences"]
        9 JUMPIFEQKB                       R2 TRUE ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 RETURN                           R1 1

PROTO_3:
        0 LOADNIL                          R2
        1 JUMPIFEQKNIL                     R0 ; [+9]
        3 NEWTABLE                         R3 0 1
        5 DUPTABLE                         R4 K5 [{[1] = "image_1.png", ["content"], ["contentType"] = "image/png"}]
        6 SETTABLEKS                       R0 R4 K2 ["content"]
        8 SETLIST                          R3 R4 1 [1]
       10 MOVE                             R2 R3
       11 JUMPIFEQKNIL                     R1 ; [+28]
       13 LENGTH                           R3 R1
       14 LOADN                            R4 0
       15 JUMPIFNOTLT                      R4 R3 ; [+24]
       17 JUMPIFEQKNIL                     R2 ; [+6]
       19 GETIMPORT                        R3 K8 [table.clone]
       21 MOVE                             R4 R2
       22 CALL                             R3 1 1
       23 JUMP                             ; [+2]
       24 NEWTABLE                         R3 0 0
       26 MOVE                             R4 R1
       27 LOADNIL                          R5
       28 LOADNIL                          R6
       29 FORGPREP                         R4
       30 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       32 MOVE                             R10 R3
       33 MOVE                             R11 R8
       34 GETIMPORT                        R9 K10 [table.insert]
       36 CALL                             R9 2 0
       37 FORGLOOP                         R4 2 ; [-8]
       39 MOVE                             R2 R3
       40 RETURN                           R2 1

PROTO_4:
        0 FASTCALL2K                       MATH_MAX R2 K0 ; [+5]
        2 MOVE                             R6 R2
        3 LOADK                            R7 K0 [0.1]
        4 GETIMPORT                        R5 K3 [math.max]
        6 CALL                             R5 2 1
        7 GETIMPORT                        R7 K6 [os.clock]
        9 CALL                             R7 0 1
       10 FASTCALL2                        MATH_MAX R3 R5 ; [+5]
       12 MOVE                             R9 R3
       13 MOVE                             R10 R5
       14 GETIMPORT                        R8 K3 [math.max]
       16 CALL                             R8 2 1
       17 ADD                              R6 R7 R8
       18 MOVE                             R7 R4
       19 CALL                             R7 0 1
       20 JUMPIFNOT                        R7 ; [+2]
       21 DUPTABLE                         R7 K11 [{["ok"] = False, ["errorMessage"] = "Cancelled"}]
       22 RETURN                           R7 1
       23 GETTABLEKS                       R7 R0 K12 ["imageGeneration"]
       25 GETTABLEKS                       R7 R7 K13 ["getStatusAsync"]
       27 MOVE                             R8 R1
       28 CALL                             R7 1 1
       29 GETTABLEKS                       R8 R7 K14 ["status"]
       31 JUMPIFEQKNIL                     R8 ; [+57]
       33 GETUPVAL                         R9 0
       34 GETTABLEKS                       R10 R7 K14 ["status"]
       36 GETTABLE                         R8 R9 R10
       37 JUMPIFNOT                        R8 ; [+51]
       38 GETTABLEKS                       R8 R7 K14 ["status"]
       40 JUMPIFNOTEQKS                    R8 K15 ["Completed"] ; [+14]
       42 GETTABLEKS                       R9 R7 K16 ["presignedUrl"]
       44 FASTCALL1                        TYPEOF R9 ; [+2]
       45 GETIMPORT                        R8 K18 [typeof]
       47 CALL                             R8 1 1
       48 JUMPIFNOTEQKS                    R8 K19 ["string"] ; [+6]
       50 GETTABLEKS                       R8 R7 K16 ["presignedUrl"]
       52 JUMPIFEQKS                       R8 K20 [""] ; [+2]
       54 RETURN                           R7 1
       55 GETTABLEKS                       R8 R7 K9 ["errorMessage"]
       57 JUMPIF                           R8 ; [+10]
       58 LOADK                            R8 K21 ["Generation ended with status '%*'"]
       59 GETTABLEKS                       R11 R7 K14 ["status"]
       61 FASTCALL1                        TOSTRING R11 ; [+2]
       62 GETIMPORT                        R10 K23 [tostring]
       64 CALL                             R10 1 1
       65 NAMECALL                         R8 R8 K24 ["format"]
       67 CALL                             R8 2 1
       68 GETIMPORT                        R9 K26 [warn]
       70 LOADK                            R10 K27 ["[ImageGeneration] %*: %*"]
       71 MOVE                             R12 R1
       72 MOVE                             R13 R8
       73 NAMECALL                         R10 R10 K24 ["format"]
       75 CALL                             R10 3 1
       76 CALL                             R9 1 0
       77 DUPTABLE                         R9 K29 [{["ok"] = False, ["statusCode"], ["status"], ["errorMessage"]}]
       78 GETTABLEKS                       R10 R7 K28 ["statusCode"]
       80 SETTABLEKS                       R10 R9 K28 ["statusCode"]
       82 GETTABLEKS                       R10 R7 K14 ["status"]
       84 SETTABLEKS                       R10 R9 K14 ["status"]
       86 SETTABLEKS                       R8 R9 K9 ["errorMessage"]
       88 RETURN                           R9 1
       89 GETTABLEKS                       R8 R7 K7 ["ok"]
       91 JUMPIF                           R8 ; [+59]
       92 GETTABLEKS                       R9 R7 K28 ["statusCode"]
       94 FASTCALL1                        TYPEOF R9 ; [+2]
       95 GETIMPORT                        R8 K18 [typeof]
       97 CALL                             R8 1 1
       98 JUMPIFNOTEQKS                    R8 K30 ["number"] ; [+52]
      100 GETTABLEKS                       R8 R7 K28 ["statusCode"]
      102 LOADB                            R9 0
      103 GETTABLEKS                       R10 R0 K31 ["capabilities"]
      105 JUMPIFEQKNIL                     R10 ; [+9]
      107 GETTABLEKS                       R10 R0 K31 ["capabilities"]
      109 GETTABLEKS                       R10 R10 K32 ["abortPollOn4xx"]
      111 JUMPIFEQKB                       R10 TRUE ; [+2]
      113 LOADB                            R9 0 +1
      114 LOADB                            R9 1
      115 JUMPIFEQKN                       R8 K33 [404] ; [+8]
      117 JUMPIFNOT                        R9 ; [+33]
      118 LOADN                            R10 400
      119 JUMPIFNOTLE                      R10 R8 ; [+31]
      121 LOADN                            R10 500
      122 JUMPIFNOTLT                      R8 R10 ; [+28]
      124 JUMPIFNOTEQKN                    R8 K33 [404] ; [+3]
      126 LOADK                            R10 K34 ["Image generation not found"]
      127 JUMP                             ; [+5]
      128 LOADK                            R10 K35 ["Image generation failed (status=%*)"]
      129 MOVE                             R12 R8
      130 NAMECALL                         R10 R10 K24 ["format"]
      132 CALL                             R10 2 1
      133 GETTABLEKS                       R12 R7 K9 ["errorMessage"]
      135 OR                               R11 R12 R10
      136 GETIMPORT                        R12 K26 [warn]
      138 LOADK                            R13 K27 ["[ImageGeneration] %*: %*"]
      139 MOVE                             R15 R1
      140 MOVE                             R16 R11
      141 NAMECALL                         R13 R13 K24 ["format"]
      143 CALL                             R13 3 1
      144 CALL                             R12 1 0
      145 DUPTABLE                         R12 K36 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
      146 SETTABLEKS                       R8 R12 K28 ["statusCode"]
      148 SETTABLEKS                       R11 R12 K9 ["errorMessage"]
      150 RETURN                           R12 1
      151 GETIMPORT                        R8 K6 [os.clock]
      153 CALL                             R8 0 1
      154 JUMPIFNOTLE                      R6 R8 ; [+19]
      156 GETIMPORT                        R8 K26 [warn]
      158 LOADK                            R9 K37 ["[ImageGeneration] %* timed out after %*s"]
      159 MOVE                             R11 R1
      160 MOVE                             R12 R3
      161 NAMECALL                         R9 R9 K24 ["format"]
      163 CALL                             R9 3 1
      164 CALL                             R8 1 0
      165 DUPTABLE                         R8 K38 [{["ok"] = False, ["errorMessage"]}]
      166 LOADK                            R9 K39 ["Image generation timed out after %*s"]
      167 MOVE                             R11 R3
      168 NAMECALL                         R9 R9 K24 ["format"]
      170 CALL                             R9 2 1
      171 SETTABLEKS                       R9 R8 K9 ["errorMessage"]
      173 RETURN                           R8 1
      174 GETIMPORT                        R8 K42 [task.wait]
      176 MOVE                             R9 R5
      177 CALL                             R8 1 0
      178 JUMPBACK                         ; [-161]
      179 RETURN                           R0 0

PROTO_5:
        0 FASTCALL2K                       MATH_MAX R2 K0 ; [+5]
        2 MOVE                             R6 R2
        3 LOADK                            R7 K0 [0.1]
        4 GETIMPORT                        R5 K3 [math.max]
        6 CALL                             R5 2 1
        7 GETIMPORT                        R7 K6 [os.clock]
        9 CALL                             R7 0 1
       10 FASTCALL2                        MATH_MAX R3 R5 ; [+5]
       12 MOVE                             R9 R3
       13 MOVE                             R10 R5
       14 GETIMPORT                        R8 K3 [math.max]
       16 CALL                             R8 2 1
       17 ADD                              R6 R7 R8
       18 MOVE                             R7 R4
       19 CALL                             R7 0 1
       20 JUMPIFNOT                        R7 ; [+2]
       21 DUPTABLE                         R7 K11 [{["ok"] = False, ["errorMessage"] = "Cancelled"}]
       22 RETURN                           R7 1
       23 GETTABLEKS                       R7 R0 K12 ["texturePreview"]
       25 GETTABLEKS                       R8 R7 K13 ["getStatusAsync"]
       27 MOVE                             R9 R1
       28 CALL                             R8 1 1
       29 GETTABLEKS                       R9 R8 K14 ["status"]
       31 JUMPIFEQKNIL                     R9 ; [+130]
       33 GETUPVAL                         R10 0
       34 GETTABLEKS                       R11 R8 K14 ["status"]
       36 GETTABLE                         R9 R10 R11
       37 JUMPIFNOT                        R9 ; [+124]
       38 GETTABLEKS                       R10 R8 K15 ["result"]
       40 JUMPIFEQKNIL                     R10 ; [+6]
       42 GETTABLEKS                       R9 R8 K15 ["result"]
       44 GETTABLEKS                       R9 R9 K16 ["imageUrls"]
       46 JUMP                             ; [+1]
       47 LOADNIL                          R9
       48 GETTABLEKS                       R11 R8 K15 ["result"]
       50 JUMPIFEQKNIL                     R11 ; [+20]
       52 LOADB                            R11 0
       53 GETTABLEKS                       R12 R0 K17 ["capabilities"]
       55 JUMPIFEQKNIL                     R12 ; [+9]
       57 GETTABLEKS                       R12 R0 K17 ["capabilities"]
       59 GETTABLEKS                       R12 R12 K18 ["texturePreviewReferences"]
       61 JUMPIFEQKB                       R12 TRUE ; [+2]
       63 LOADB                            R11 0 +1
       64 LOADB                            R11 1
       65 JUMPIFNOT                        R11 ; [+5]
       66 GETTABLEKS                       R10 R8 K15 ["result"]
       68 GETTABLEKS                       R10 R10 K19 ["images"]
       70 JUMP                             ; [+1]
       71 LOADNIL                          R10
       72 FASTCALL1                        TYPEOF R9 ; [+3]
       73 MOVE                             R13 R9
       74 GETIMPORT                        R12 K21 [typeof]
       76 CALL                             R12 1 1
       77 JUMPIFNOTEQKS                    R12 K22 ["table"] ; [+3]
       79 MOVE                             R11 R9
       80 JUMP                             ; [+1]
       81 LOADNIL                          R11
       82 FASTCALL1                        TYPEOF R10 ; [+3]
       83 MOVE                             R14 R10
       84 GETIMPORT                        R13 K21 [typeof]
       86 CALL                             R13 1 1
       87 JUMPIFNOTEQKS                    R13 K22 ["table"] ; [+3]
       89 MOVE                             R12 R10
       90 JUMP                             ; [+1]
       91 LOADNIL                          R12
       92 JUMPIFEQKNIL                     R11 ; [+6]
       94 LOADB                            R13 1
       95 LENGTH                           R14 R11
       96 LOADN                            R15 0
       97 JUMPIFLT                         R15 R14 ; [+10]
       99 LOADB                            R13 0
      100 JUMPIFEQKNIL                     R12 ; [+7]
      102 LENGTH                           R14 R12
      103 LOADN                            R15 0
      104 JUMPIFLT                         R15 R14 ; [+2]
      106 LOADB                            R13 0 +1
      107 LOADB                            R13 1
      108 LOADB                            R14 0
      109 JUMPIFEQKNIL                     R12 ; [+7]
      111 LENGTH                           R15 R12
      112 LOADN                            R16 0
      113 JUMPIFLT                         R16 R15 ; [+2]
      115 LOADB                            R14 0 +1
      116 LOADB                            R14 1
      117 GETTABLEKS                       R15 R8 K14 ["status"]
      119 JUMPIFNOTEQKS                    R15 K23 ["Completed"] ; [+2]
      121 JUMPIF                           R13 ; [+5]
      122 GETTABLEKS                       R15 R8 K14 ["status"]
      124 JUMPIFNOTEQKS                    R15 K24 ["Failed"] ; [+3]
      126 JUMPIFNOT                        R14 ; [+1]
      127 RETURN                           R8 1
      128 GETTABLEKS                       R15 R8 K9 ["errorMessage"]
      130 JUMPIF                           R15 ; [+10]
      131 LOADK                            R15 K25 ["Texture preview ended with status '%*'"]
      132 GETTABLEKS                       R18 R8 K14 ["status"]
      134 FASTCALL1                        TOSTRING R18 ; [+2]
      135 GETIMPORT                        R17 K27 [tostring]
      137 CALL                             R17 1 1
      138 NAMECALL                         R15 R15 K28 ["format"]
      140 CALL                             R15 2 1
      141 GETIMPORT                        R16 K30 [warn]
      143 LOADK                            R17 K31 ["[TexturePreview] %*: %*"]
      144 MOVE                             R19 R1
      145 MOVE                             R20 R15
      146 NAMECALL                         R17 R17 K28 ["format"]
      148 CALL                             R17 3 1
      149 CALL                             R16 1 0
      150 DUPTABLE                         R16 K33 [{["ok"] = False, ["statusCode"], ["status"], ["errorMessage"]}]
      151 GETTABLEKS                       R17 R8 K32 ["statusCode"]
      153 SETTABLEKS                       R17 R16 K32 ["statusCode"]
      155 GETTABLEKS                       R17 R8 K14 ["status"]
      157 SETTABLEKS                       R17 R16 K14 ["status"]
      159 SETTABLEKS                       R15 R16 K9 ["errorMessage"]
      161 RETURN                           R16 1
      162 GETTABLEKS                       R9 R8 K7 ["ok"]
      164 JUMPIF                           R9 ; [+59]
      165 GETTABLEKS                       R10 R8 K32 ["statusCode"]
      167 FASTCALL1                        TYPEOF R10 ; [+2]
      168 GETIMPORT                        R9 K21 [typeof]
      170 CALL                             R9 1 1
      171 JUMPIFNOTEQKS                    R9 K34 ["number"] ; [+52]
      173 GETTABLEKS                       R9 R8 K32 ["statusCode"]
      175 LOADB                            R10 0
      176 GETTABLEKS                       R11 R0 K17 ["capabilities"]
      178 JUMPIFEQKNIL                     R11 ; [+9]
      180 GETTABLEKS                       R11 R0 K17 ["capabilities"]
      182 GETTABLEKS                       R11 R11 K35 ["abortPollOn4xx"]
      184 JUMPIFEQKB                       R11 TRUE ; [+2]
      186 LOADB                            R10 0 +1
      187 LOADB                            R10 1
      188 JUMPIFEQKN                       R9 K36 [404] ; [+8]
      190 JUMPIFNOT                        R10 ; [+33]
      191 LOADN                            R11 400
      192 JUMPIFNOTLE                      R11 R9 ; [+31]
      194 LOADN                            R11 500
      195 JUMPIFNOTLT                      R9 R11 ; [+28]
      197 JUMPIFNOTEQKN                    R9 K36 [404] ; [+3]
      199 LOADK                            R11 K37 ["Texture preview not found"]
      200 JUMP                             ; [+5]
      201 LOADK                            R11 K38 ["Texture preview failed (status=%*)"]
      202 MOVE                             R13 R9
      203 NAMECALL                         R11 R11 K28 ["format"]
      205 CALL                             R11 2 1
      206 GETTABLEKS                       R13 R8 K9 ["errorMessage"]
      208 OR                               R12 R13 R11
      209 GETIMPORT                        R13 K30 [warn]
      211 LOADK                            R14 K31 ["[TexturePreview] %*: %*"]
      212 MOVE                             R16 R1
      213 MOVE                             R17 R12
      214 NAMECALL                         R14 R14 K28 ["format"]
      216 CALL                             R14 3 1
      217 CALL                             R13 1 0
      218 DUPTABLE                         R13 K39 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
      219 SETTABLEKS                       R9 R13 K32 ["statusCode"]
      221 SETTABLEKS                       R12 R13 K9 ["errorMessage"]
      223 RETURN                           R13 1
      224 GETIMPORT                        R9 K6 [os.clock]
      226 CALL                             R9 0 1
      227 JUMPIFNOTLE                      R6 R9 ; [+19]
      229 GETIMPORT                        R9 K30 [warn]
      231 LOADK                            R10 K40 ["[TexturePreview] %* timed out after %*s"]
      232 MOVE                             R12 R1
      233 MOVE                             R13 R3
      234 NAMECALL                         R10 R10 K28 ["format"]
      236 CALL                             R10 3 1
      237 CALL                             R9 1 0
      238 DUPTABLE                         R9 K41 [{["ok"] = False, ["errorMessage"]}]
      239 LOADK                            R10 K42 ["Texture preview timed out after %*s"]
      240 MOVE                             R12 R3
      241 NAMECALL                         R10 R10 K28 ["format"]
      243 CALL                             R10 2 1
      244 SETTABLEKS                       R10 R9 K9 ["errorMessage"]
      246 RETURN                           R9 1
      247 GETIMPORT                        R9 K45 [task.wait]
      249 MOVE                             R10 R5
      250 CALL                             R9 1 0
      251 JUMPBACK                         ; [-234]
      252 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["http"]
        3 GETTABLEKS                       R0 R0 K1 ["requestAsync"]
        5 DUPTABLE                         R1 K5 [{["Url"], ["Method"] = "GET"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["Url"]
        9 CALL                             R0 1 -1
       10 RETURN                           R0 -1

PROTO_7:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R2 K1 [pcall]
        6 CALL                             R2 1 2
        7 JUMPIF                           R2 ; [+23]
        8 GETIMPORT                        R4 K3 [warn]
       10 LOADK                            R5 K4 ["[ImageSelectionOps] presigned GET threw: %*"]
       11 FASTCALL1                        TOSTRING R3 ; [+3]
       12 MOVE                             R8 R3
       13 GETIMPORT                        R7 K6 [tostring]
       15 CALL                             R7 1 1
       16 NAMECALL                         R5 R5 K7 ["format"]
       18 CALL                             R5 2 1
       19 CALL                             R4 1 0
       20 LOADNIL                          R4
       21 LOADK                            R5 K8 ["Failed to download image: %*"]
       22 FASTCALL1                        TOSTRING R3 ; [+3]
       23 MOVE                             R8 R3
       24 GETIMPORT                        R7 K6 [tostring]
       26 CALL                             R7 1 1
       27 NAMECALL                         R5 R5 K7 ["format"]
       29 CALL                             R5 2 1
       30 RETURN                           R4 2
       31 FASTCALL1                        TYPEOF R3 ; [+3]
       32 MOVE                             R5 R3
       33 GETIMPORT                        R4 K10 [typeof]
       35 CALL                             R4 1 1
       36 JUMPIFNOTEQKS                    R4 K11 ["table"] ; [+4]
       38 GETTABLEKS                       R4 R3 K12 ["Success"]
       40 JUMPIF                           R4 ; [+34]
       41 FASTCALL1                        TYPEOF R3 ; [+3]
       42 MOVE                             R6 R3
       43 GETIMPORT                        R5 K10 [typeof]
       45 CALL                             R5 1 1
       46 JUMPIFNOTEQKS                    R5 K11 ["table"] ; [+8]
       48 GETTABLEKS                       R5 R3 K13 ["StatusCode"]
       50 FASTCALL1                        TOSTRING R5 ; [+2]
       51 GETIMPORT                        R4 K6 [tostring]
       53 CALL                             R4 1 1
       54 JUMP                             ; [+5]
       55 FASTCALL1                        TOSTRING R3 ; [+3]
       56 MOVE                             R5 R3
       57 GETIMPORT                        R4 K6 [tostring]
       59 CALL                             R4 1 1
       60 GETIMPORT                        R5 K3 [warn]
       62 LOADK                            R6 K14 ["[ImageSelectionOps] presigned GET -> status=%*"]
       63 MOVE                             R8 R4
       64 NAMECALL                         R6 R6 K7 ["format"]
       66 CALL                             R6 2 1
       67 CALL                             R5 1 0
       68 LOADNIL                          R5
       69 LOADK                            R6 K15 ["Image download failed (status=%*)"]
       70 MOVE                             R8 R4
       71 NAMECALL                         R6 R6 K7 ["format"]
       73 CALL                             R6 2 1
       74 RETURN                           R5 2
       75 GETTABLEKS                       R5 R3 K16 ["Body"]
       77 FASTCALL1                        TYPEOF R5 ; [+2]
       78 GETIMPORT                        R4 K10 [typeof]
       80 CALL                             R4 1 1
       81 JUMPIFNOTEQKS                    R4 K17 ["string"] ; [+5]
       83 GETTABLEKS                       R4 R3 K16 ["Body"]
       85 JUMPIFNOTEQKS                    R4 K18 [""] ; [+8]
       87 GETIMPORT                        R4 K3 [warn]
       89 LOADK                            R5 K19 ["[ImageSelectionOps] presigned GET returned an empty body"]
       90 CALL                             R4 1 0
       91 LOADNIL                          R4
       92 LOADK                            R5 K20 ["Empty image body"]
       93 RETURN                           R4 2
       94 GETIMPORT                        R4 K23 [buffer.fromstring]
       96 GETTABLEKS                       R5 R3 K16 ["Body"]
       98 CALL                             R4 1 1
       99 LOADNIL                          R5
      100 RETURN                           R4 2

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["base64EncodeAsync"]
        3 GETIMPORT                        R1 K3 [buffer.tostring]
        5 GETUPVAL                         R2 1
        6 CALL                             R1 1 -1
        7 CALL                             R0 -1 -1
        8 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["convertImageDataToTempIdAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_10:
        0 SETTABLEKS                       R2 R1 K0 ["presignedUrl"]
        2 SETTABLEKS                       R3 R1 K1 ["widthPx"]
        4 SETTABLEKS                       R4 R1 K2 ["heightPx"]
        6 GETUPVAL                         R7 0
        7 MOVE                             R8 R0
        8 MOVE                             R9 R2
        9 CALL                             R7 2 2
       10 MOVE                             R9 R6
       11 CALL                             R9 0 1
       12 JUMPIFNOT                        R9 ; [+6]
       13 LOADK                            R9 K3 ["Cancelled"]
       14 SETTABLEKS                       R9 R1 K4 ["status"]
       16 MOVE                             R9 R5
       17 CALL                             R9 0 0
       18 RETURN                           R0 0
       19 JUMPIFNOTEQKNIL                  R7 ; [+10]
       21 LOADK                            R9 K5 ["Failed"]
       22 SETTABLEKS                       R9 R1 K4 ["status"]
       24 ORK                              R9 R8 K6 ["Failed to download the generated image"]
       25 SETTABLEKS                       R9 R1 K7 ["errorMessage"]
       27 MOVE                             R9 R5
       28 CALL                             R9 0 0
       29 RETURN                           R0 0
       30 NEWCLOSURE                       R10 P0
       31 CAPTURE                          VAL R0
       32 CAPTURE                          VAL R7
       33 FASTPCALL                        pcall 1 ; [+2]
       34 GETIMPORT                        R9 K9 [pcall]
       36 CALL                             R9 1 2
       37 JUMPIFNOT                        R9 ; [+9]
       38 FASTCALL1                        TYPEOF R10 ; [+3]
       39 MOVE                             R12 R10
       40 GETIMPORT                        R11 K11 [typeof]
       42 CALL                             R11 1 1
       43 JUMPIFNOTEQKS                    R11 K12 ["string"] ; [+3]
       45 JUMPIFNOTEQKS                    R10 K13 [""] ; [+32]
       47 GETIMPORT                        R11 K15 [warn]
       49 LOADK                            R12 K16 ["[ImageSelectionOps] slot %*: base64 encode failed: %*"]
       50 GETTABLEKS                       R14 R1 K17 ["index"]
       52 FASTCALL1                        TOSTRING R10 ; [+3]
       53 MOVE                             R16 R10
       54 GETIMPORT                        R15 K19 [tostring]
       56 CALL                             R15 1 1
       57 NAMECALL                         R12 R12 K20 ["format"]
       59 CALL                             R12 3 1
       60 CALL                             R11 1 0
       61 LOADK                            R11 K5 ["Failed"]
       62 SETTABLEKS                       R11 R1 K4 ["status"]
       64 LOADK                            R11 K21 ["Failed to encode the generated image: %*"]
       65 FASTCALL1                        TOSTRING R10 ; [+3]
       66 MOVE                             R14 R10
       67 GETIMPORT                        R13 K19 [tostring]
       69 CALL                             R13 1 1
       70 NAMECALL                         R11 R11 K20 ["format"]
       72 CALL                             R11 2 1
       73 SETTABLEKS                       R11 R1 K7 ["errorMessage"]
       75 MOVE                             R11 R5
       76 CALL                             R11 0 0
       77 RETURN                           R0 0
       78 NEWCLOSURE                       R12 P1
       79 CAPTURE                          VAL R0
       80 CAPTURE                          VAL R10
       81 FASTPCALL                        pcall 1 ; [+2]
       82 GETIMPORT                        R11 K9 [pcall]
       84 CALL                             R11 1 2
       85 JUMPIFNOT                        R11 ; [+10]
       86 FASTCALL1                        TYPEOF R12 ; [+3]
       87 MOVE                             R15 R12
       88 GETIMPORT                        R14 K11 [typeof]
       90 CALL                             R14 1 1
       91 JUMPIFNOTEQKS                    R14 K22 ["table"] ; [+4]
       93 GETTABLEKS                       R13 R12 K23 ["tempId"]
       95 JUMP                             ; [+1]
       96 LOADNIL                          R13
       97 FASTCALL1                        TYPEOF R13 ; [+3]
       98 MOVE                             R15 R13
       99 GETIMPORT                        R14 K11 [typeof]
      101 CALL                             R14 1 1
      102 JUMPIFNOTEQKS                    R14 K12 ["string"] ; [+3]
      104 JUMPIFNOTEQKS                    R13 K13 [""] ; [+32]
      106 GETIMPORT                        R14 K15 [warn]
      108 LOADK                            R15 K24 ["[ImageSelectionOps] slot %*: tempId conversion failed: %*"]
      109 GETTABLEKS                       R17 R1 K17 ["index"]
      111 FASTCALL1                        TOSTRING R12 ; [+3]
      112 MOVE                             R19 R12
      113 GETIMPORT                        R18 K19 [tostring]
      115 CALL                             R18 1 1
      116 NAMECALL                         R15 R15 K20 ["format"]
      118 CALL                             R15 3 1
      119 CALL                             R14 1 0
      120 LOADK                            R14 K5 ["Failed"]
      121 SETTABLEKS                       R14 R1 K4 ["status"]
      123 LOADK                            R14 K25 ["Failed to prepare the generated image for display: %*"]
      124 FASTCALL1                        TOSTRING R12 ; [+3]
      125 MOVE                             R17 R12
      126 GETIMPORT                        R16 K19 [tostring]
      128 CALL                             R16 1 1
      129 NAMECALL                         R14 R14 K20 ["format"]
      131 CALL                             R14 2 1
      132 SETTABLEKS                       R14 R1 K7 ["errorMessage"]
      134 MOVE                             R14 R5
      135 CALL                             R14 0 0
      136 RETURN                           R0 0
      137 MOVE                             R14 R6
      138 CALL                             R14 0 1
      139 JUMPIFNOT                        R14 ; [+6]
      140 LOADK                            R14 K3 ["Cancelled"]
      141 SETTABLEKS                       R14 R1 K4 ["status"]
      143 MOVE                             R14 R5
      144 CALL                             R14 0 0
      145 RETURN                           R0 0
      146 SETTABLEKS                       R10 R1 K26 ["thumbnailBase64"]
      148 SETTABLEKS                       R7 R1 K27 ["thumbnailBytes"]
      150 SETTABLEKS                       R13 R1 K28 ["thumbnailTempId"]
      152 LOADK                            R14 K29 ["Ready"]
      153 SETTABLEKS                       R14 R1 K4 ["status"]
      155 MOVE                             R14 R5
      156 CALL                             R14 0 0
      157 RETURN                           R0 0

PROTO_11:
        0 LOADK                            R5 K0 ["Generating"]
        1 SETTABLEKS                       R5 R2 K1 ["status"]
        3 MOVE                             R5 R3
        4 CALL                             R5 0 0
        5 GETUPVAL                         R5 0
        6 GETTABLEKS                       R5 R5 K2 ["buildImages"]
        8 GETTABLEKS                       R6 R1 K3 ["seedImage"]
       10 GETTABLEKS                       R7 R1 K4 ["extraImages"]
       12 CALL                             R5 2 1
       13 GETTABLEKS                       R7 R1 K5 ["imageGenerationId"]
       15 JUMPIFNOT                        R7 ; [+6]
       16 DUPTABLE                         R6 K8 [{["ok"] = True, ["imageGenerationId"]}]
       17 GETTABLEKS                       R7 R1 K5 ["imageGenerationId"]
       19 SETTABLEKS                       R7 R6 K5 ["imageGenerationId"]
       21 JUMP                             ; [+26]
       22 GETTABLEKS                       R6 R0 K9 ["imageGeneration"]
       24 GETTABLEKS                       R6 R6 K10 ["startAsync"]
       26 DUPTABLE                         R7 K16 [{["textPrompt"], ["model"], ["images"], ["removeBackground"] = True, ["seed"]}]
       27 GETTABLEKS                       R9 R1 K11 ["textPrompt"]
       29 JUMPIFEQKS                       R9 K17 [""] ; [+4]
       31 GETTABLEKS                       R8 R1 K11 ["textPrompt"]
       33 JUMP                             ; [+1]
       34 LOADNIL                          R8
       35 SETTABLEKS                       R8 R7 K11 ["textPrompt"]
       37 GETTABLEKS                       R8 R1 K12 ["model"]
       39 SETTABLEKS                       R8 R7 K12 ["model"]
       41 SETTABLEKS                       R5 R7 K13 ["images"]
       43 GETTABLEKS                       R8 R1 K15 ["seed"]
       45 SETTABLEKS                       R8 R7 K15 ["seed"]
       47 CALL                             R6 1 1
       48 MOVE                             R7 R4
       49 CALL                             R7 0 1
       50 JUMPIFNOT                        R7 ; [+6]
       51 LOADK                            R7 K18 ["Cancelled"]
       52 SETTABLEKS                       R7 R2 K1 ["status"]
       54 MOVE                             R7 R3
       55 CALL                             R7 0 0
       56 RETURN                           R0 0
       57 GETTABLEKS                       R7 R6 K6 ["ok"]
       59 JUMPIFNOT                        R7 ; [+4]
       60 GETTABLEKS                       R7 R6 K5 ["imageGenerationId"]
       62 JUMPIFNOTEQKNIL                  R7 ; [+22]
       64 GETTABLEKS                       R8 R6 K20 ["errorMessage"]
       66 ORK                              R7 R8 K19 ["Failed to start image generation"]
       67 GETIMPORT                        R8 K22 [warn]
       69 LOADK                            R9 K23 ["[ImageSelectionOps] slot %*: start failed: %*"]
       70 GETTABLEKS                       R11 R2 K24 ["index"]
       72 MOVE                             R12 R7
       73 NAMECALL                         R9 R9 K25 ["format"]
       75 CALL                             R9 3 1
       76 CALL                             R8 1 0
       77 LOADK                            R8 K26 ["Failed"]
       78 SETTABLEKS                       R8 R2 K1 ["status"]
       80 SETTABLEKS                       R7 R2 K20 ["errorMessage"]
       82 MOVE                             R8 R3
       83 CALL                             R8 0 0
       84 RETURN                           R0 0
       85 GETTABLEKS                       R7 R6 K5 ["imageGenerationId"]
       87 SETTABLEKS                       R7 R2 K5 ["imageGenerationId"]
       89 LOADK                            R8 K27 ["slot %* imageGenerationId=%* seed=%* imageCount=%*"]
       90 GETTABLEKS                       R10 R2 K24 ["index"]
       92 MOVE                             R11 R7
       93 GETTABLEKS                       R13 R1 K15 ["seed"]
       95 FASTCALL1                        TOSTRING R13 ; [+2]
       96 GETIMPORT                        R12 K29 [tostring]
       98 CALL                             R12 1 1
       99 JUMPIFNOT                        R5 ; [+2]
      100 LENGTH                           R13 R5
      101 JUMP                             ; [+1]
      102 LOADN                            R13 0
      103 NAMECALL                         R8 R8 K25 ["format"]
      105 CALL                             R8 5 1
      106 GETTABLEKS                       R9 R0 K30 ["capabilities"]
      108 JUMPIFEQKNIL                     R9 ; [+14]
      110 GETTABLEKS                       R9 R0 K30 ["capabilities"]
      112 GETTABLEKS                       R9 R9 K31 ["debugLog"]
      114 JUMPIFNOT                        R9 ; [+8]
      115 GETIMPORT                        R9 K33 [print]
      117 LOADK                            R10 K34 ["[ImageSelectionOps] %*"]
      118 MOVE                             R12 R8
      119 NAMECALL                         R10 R10 K25 ["format"]
      121 CALL                             R10 2 1
      122 CALL                             R9 1 0
      123 MOVE                             R8 R3
      124 CALL                             R8 0 0
      125 GETUPVAL                         R8 1
      126 MOVE                             R9 R0
      127 MOVE                             R10 R7
      128 LOADN                            R11 2
      129 GETTABLEKS                       R13 R1 K36 ["timeoutSeconds"]
      131 ORK                              R12 R13 K35 [60]
      132 MOVE                             R13 R4
      133 CALL                             R8 5 1
      134 MOVE                             R9 R4
      135 CALL                             R9 0 1
      136 JUMPIFNOT                        R9 ; [+6]
      137 LOADK                            R9 K18 ["Cancelled"]
      138 SETTABLEKS                       R9 R2 K1 ["status"]
      140 MOVE                             R9 R3
      141 CALL                             R9 0 0
      142 RETURN                           R0 0
      143 GETTABLEKS                       R9 R8 K6 ["ok"]
      145 JUMPIFNOT                        R9 ; [+4]
      146 GETTABLEKS                       R9 R8 K37 ["presignedUrl"]
      148 JUMPIFNOTEQKNIL                  R9 ; [+12]
      150 LOADK                            R9 K26 ["Failed"]
      151 SETTABLEKS                       R9 R2 K1 ["status"]
      153 GETTABLEKS                       R10 R8 K20 ["errorMessage"]
      155 ORK                              R9 R10 K38 ["Image generation did not complete"]
      156 SETTABLEKS                       R9 R2 K20 ["errorMessage"]
      158 MOVE                             R9 R3
      159 CALL                             R9 0 0
      160 RETURN                           R0 0
      161 GETUPVAL                         R9 2
      162 MOVE                             R10 R0
      163 MOVE                             R11 R2
      164 GETTABLEKS                       R12 R8 K37 ["presignedUrl"]
      166 GETTABLEKS                       R13 R8 K39 ["widthPx"]
      168 GETTABLEKS                       R14 R8 K40 ["heightPx"]
      170 MOVE                             R15 R3
      171 MOVE                             R16 R4
      172 CALL                             R9 7 0
      173 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R3 R0 K0 ["texturePreview"]
        2 LOADNIL                          R4
        3 LOADNIL                          R5
        4 GETTABLEKS                       R6 R1 K1 ["autoSelectView"]
        6 JUMPIF                           R6 ; [+12]
        7 GETTABLEKS                       R6 R1 K2 ["cameraExtrinsic"]
        9 JUMPIFEQKNIL                     R6 ; [+9]
       11 GETTABLEKS                       R6 R1 K3 ["cameraIntrinsic"]
       13 JUMPIFEQKNIL                     R6 ; [+5]
       15 GETTABLEKS                       R4 R1 K2 ["cameraExtrinsic"]
       17 GETTABLEKS                       R5 R1 K3 ["cameraIntrinsic"]
       19 GETTABLEKS                       R7 R1 K4 ["extraImages"]
       21 JUMPIFEQKNIL                     R7 ; [+5]
       23 GETTABLEKS                       R7 R1 K4 ["extraImages"]
       25 GETTABLEN                        R6 R7 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R6
       28 GETTABLEKS                       R7 R3 K5 ["startAsync"]
       30 DUPTABLE                         R8 K14 [{"glb", "assetId", "image", "imageContentType", "textPrompt", "n", "cameraExtrinsic", "cameraIntrinsic", "partialResults", "previewResolution"}]
       31 GETTABLEKS                       R9 R1 K6 ["glb"]
       33 SETTABLEKS                       R9 R8 K6 ["glb"]
       35 GETTABLEKS                       R9 R1 K7 ["assetId"]
       37 SETTABLEKS                       R9 R8 K7 ["assetId"]
       39 JUMPIFEQKNIL                     R6 ; [+4]
       41 GETTABLEKS                       R9 R6 K15 ["content"]
       43 JUMP                             ; [+1]
       44 LOADNIL                          R9
       45 SETTABLEKS                       R9 R8 K8 ["image"]
       47 JUMPIFEQKNIL                     R6 ; [+4]
       49 GETTABLEKS                       R9 R6 K16 ["contentType"]
       51 JUMP                             ; [+1]
       52 LOADNIL                          R9
       53 SETTABLEKS                       R9 R8 K9 ["imageContentType"]
       55 GETTABLEKS                       R10 R1 K10 ["textPrompt"]
       57 JUMPIFEQKS                       R10 K17 [""] ; [+4]
       59 GETTABLEKS                       R9 R1 K10 ["textPrompt"]
       61 JUMP                             ; [+1]
       62 LOADNIL                          R9
       63 SETTABLEKS                       R9 R8 K10 ["textPrompt"]
       65 GETTABLEKS                       R9 R1 K18 ["slotCount"]
       67 SETTABLEKS                       R9 R8 K11 ["n"]
       69 SETTABLEKS                       R4 R8 K2 ["cameraExtrinsic"]
       71 SETTABLEKS                       R5 R8 K3 ["cameraIntrinsic"]
       73 JUMPIFNOT                        R2 ; [+2]
       74 LOADB                            R9 1
       75 JUMP                             ; [+1]
       76 LOADNIL                          R9
       77 SETTABLEKS                       R9 R8 K12 ["partialResults"]
       79 JUMPIFNOT                        R2 ; [+2]
       80 LOADN                            R9 512
       81 JUMP                             ; [+1]
       82 LOADNIL                          R9
       83 SETTABLEKS                       R9 R8 K13 ["previewResolution"]
       85 CALL                             R7 1 1
       86 GETTABLEKS                       R8 R7 K19 ["ok"]
       88 JUMPIFNOT                        R8 ; [+4]
       89 GETTABLEKS                       R8 R7 K20 ["texturePreviewId"]
       91 JUMPIFNOTEQKNIL                  R8 ; [+8]
       93 DUPTABLE                         R8 K22 [{"errorMessage"}]
       94 GETTABLEKS                       R10 R7 K21 ["errorMessage"]
       96 ORK                              R9 R10 K23 ["Failed to start texture preview"]
       97 SETTABLEKS                       R9 R8 K21 ["errorMessage"]
       99 RETURN                           R8 1
      100 GETTABLEKS                       R8 R7 K20 ["texturePreviewId"]
      102 RETURN                           R8 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R4 R0 K1 ["index"]
        2 ORK                              R3 R4 K0 [Infinity]
        3 GETTABLEKS                       R5 R1 K1 ["index"]
        5 ORK                              R4 R5 K0 [Infinity]
        6 JUMPIFLT                         R3 R4 ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 RETURN                           R2 1

PROTO_15:
        0 LOADB                            R4 0
        1 GETTABLEKS                       R5 R0 K0 ["capabilities"]
        3 JUMPIFEQKNIL                     R5 ; [+9]
        5 GETTABLEKS                       R5 R0 K0 ["capabilities"]
        7 GETTABLEKS                       R5 R5 K1 ["texturePreviewReferences"]
        9 JUMPIFEQKB                       R5 TRUE ; [+2]
       11 LOADB                            R4 0 +1
       12 LOADB                            R4 1
       13 MOVE                             R5 R2
       14 JUMPIF                           R5 ; [+5]
       15 GETUPVAL                         R5 0
       16 MOVE                             R6 R0
       17 MOVE                             R7 R1
       18 MOVE                             R8 R4
       19 CALL                             R5 3 1
       20 MOVE                             R6 R3
       21 CALL                             R6 0 1
       22 JUMPIFNOT                        R6 ; [+2]
       23 DUPTABLE                         R6 K6 [{["ok"] = False, ["errorMessage"] = "Cancelled"}]
       24 RETURN                           R6 1
       25 FASTCALL1                        TYPEOF R5 ; [+3]
       26 MOVE                             R7 R5
       27 GETIMPORT                        R6 K8 [typeof]
       29 CALL                             R6 1 1
       30 JUMPIFEQKS                       R6 K9 ["string"] ; [+7]
       32 DUPTABLE                         R6 K10 [{["ok"] = False, ["errorMessage"]}]
       33 GETTABLEKS                       R7 R5 K4 ["errorMessage"]
       35 SETTABLEKS                       R7 R6 K4 ["errorMessage"]
       37 RETURN                           R6 1
       38 GETTABLEKS                       R6 R1 K11 ["onTexturePreviewStarted"]
       40 JUMPIFNOT                        R6 ; [+20]
       41 NEWCLOSURE                       R8 P0
       42 CAPTURE                          VAL R6
       43 CAPTURE                          VAL R5
       44 FASTPCALL                        pcall 1 ; [+2]
       45 GETIMPORT                        R7 K13 [pcall]
       47 CALL                             R7 1 2
       48 JUMPIF                           R7 ; [+12]
       49 GETIMPORT                        R9 K15 [warn]
       51 LOADK                            R10 K16 ["[ImageSelectionOps] onTexturePreviewStarted handler errored: %*"]
       52 FASTCALL1                        TOSTRING R8 ; [+3]
       53 MOVE                             R13 R8
       54 GETIMPORT                        R12 K18 [tostring]
       56 CALL                             R12 1 1
       57 NAMECALL                         R10 R10 K19 ["format"]
       59 CALL                             R10 2 1
       60 CALL                             R9 1 0
       61 LOADK                            R7 K20 ["texturePreviewId=%* slotCount=%*"]
       62 MOVE                             R9 R5
       63 GETTABLEKS                       R10 R1 K21 ["slotCount"]
       65 NAMECALL                         R7 R7 K19 ["format"]
       67 CALL                             R7 3 1
       68 GETTABLEKS                       R8 R0 K0 ["capabilities"]
       70 JUMPIFEQKNIL                     R8 ; [+14]
       72 GETTABLEKS                       R8 R0 K0 ["capabilities"]
       74 GETTABLEKS                       R8 R8 K22 ["debugLog"]
       76 JUMPIFNOT                        R8 ; [+8]
       77 GETIMPORT                        R8 K24 [print]
       79 LOADK                            R9 K25 ["[ImageSelectionOps] %*"]
       80 MOVE                             R11 R7
       81 NAMECALL                         R9 R9 K19 ["format"]
       83 CALL                             R9 2 1
       84 CALL                             R8 1 0
       85 GETUPVAL                         R7 1
       86 MOVE                             R8 R0
       87 MOVE                             R9 R5
       88 LOADN                            R10 2
       89 GETTABLEKS                       R12 R1 K27 ["timeoutSeconds"]
       91 ORK                              R11 R12 K26 [60]
       92 MOVE                             R12 R3
       93 CALL                             R7 5 1
       94 MOVE                             R8 R3
       95 CALL                             R8 0 1
       96 JUMPIFNOT                        R8 ; [+4]
       97 DUPTABLE                         R8 K29 [{["ok"] = False, ["texturePreviewId"], ["errorMessage"] = "Cancelled"}]
       98 SETTABLEKS                       R5 R8 K28 ["texturePreviewId"]
      100 RETURN                           R8 1
      101 GETTABLEKS                       R9 R7 K30 ["result"]
      103 JUMPIFEQKNIL                     R9 ; [+6]
      105 GETTABLEKS                       R8 R7 K30 ["result"]
      107 GETTABLEKS                       R8 R8 K31 ["imageUrls"]
      109 JUMP                             ; [+1]
      110 LOADNIL                          R8
      111 JUMPIFNOT                        R4 ; [+9]
      112 GETTABLEKS                       R10 R7 K30 ["result"]
      114 JUMPIFEQKNIL                     R10 ; [+6]
      116 GETTABLEKS                       R9 R7 K30 ["result"]
      118 GETTABLEKS                       R9 R9 K32 ["images"]
      120 JUMP                             ; [+1]
      121 LOADNIL                          R9
      122 FASTCALL1                        TYPEOF R8 ; [+3]
      123 MOVE                             R12 R8
      124 GETIMPORT                        R11 K8 [typeof]
      126 CALL                             R11 1 1
      127 JUMPIFNOTEQKS                    R11 K33 ["table"] ; [+3]
      129 MOVE                             R10 R8
      130 JUMP                             ; [+1]
      131 LOADNIL                          R10
      132 FASTCALL1                        TYPEOF R9 ; [+3]
      133 MOVE                             R13 R9
      134 GETIMPORT                        R12 K8 [typeof]
      136 CALL                             R12 1 1
      137 JUMPIFNOTEQKS                    R12 K33 ["table"] ; [+3]
      139 MOVE                             R11 R9
      140 JUMP                             ; [+1]
      141 LOADNIL                          R11
      142 GETTABLEKS                       R12 R7 K2 ["ok"]
      144 JUMPIFNOT                        R12 ; [+4]
      145 JUMPIFNOTEQKNIL                  R10 ; [+12]
      147 JUMPIFNOTEQKNIL                  R11 ; [+10]
      149 DUPTABLE                         R12 K34 [{["ok"] = False, ["texturePreviewId"], ["errorMessage"]}]
      150 SETTABLEKS                       R5 R12 K28 ["texturePreviewId"]
      152 GETTABLEKS                       R14 R7 K4 ["errorMessage"]
      154 ORK                              R13 R14 K35 ["Texture preview did not complete"]
      155 SETTABLEKS                       R13 R12 K4 ["errorMessage"]
      157 RETURN                           R12 1
      158 LOADNIL                          R12
      159 JUMPIFEQKNIL                     R11 ; [+15]
      161 LENGTH                           R13 R11
      162 LOADN                            R14 0
      163 JUMPIFNOTLT                      R14 R13 ; [+11]
      165 GETIMPORT                        R13 K37 [table.clone]
      167 MOVE                             R14 R11
      168 CALL                             R13 1 1
      169 GETIMPORT                        R14 K39 [table.sort]
      171 MOVE                             R15 R13
      172 DUPCLOSURE                       R16 K40 [PROTO_14]
      173 CALL                             R14 2 0
      174 MOVE                             R12 R13
      175 GETTABLEKS                       R14 R7 K30 ["result"]
      177 JUMPIFEQKNIL                     R14 ; [+6]
      179 GETTABLEKS                       R13 R7 K30 ["result"]
      181 GETTABLEKS                       R13 R13 K41 ["camera"]
      183 JUMP                             ; [+1]
      184 LOADNIL                          R13
      185 LOADK                            R14 K42 ["texturePreviewId=%* result cameraExtrinsic=%* cameraIntrinsic=%*"]
      186 MOVE                             R16 R5
      187 JUMPIFEQKNIL                     R13 ; [+6]
      189 GETTABLEKS                       R18 R13 K43 ["extrinsic"]
      191 JUMPIFNOT                        R18 ; [+2]
      192 LOADK                            R17 K44 ["set"]
      193 JUMP                             ; [+1]
      194 LOADK                            R17 K45 ["nil"]
      195 JUMPIFEQKNIL                     R13 ; [+6]
      197 GETTABLEKS                       R19 R13 K46 ["intrinsic"]
      199 JUMPIFNOT                        R19 ; [+2]
      200 LOADK                            R18 K44 ["set"]
      201 JUMP                             ; [+1]
      202 LOADK                            R18 K45 ["nil"]
      203 NAMECALL                         R14 R14 K19 ["format"]
      205 CALL                             R14 4 1
      206 GETTABLEKS                       R15 R0 K0 ["capabilities"]
      208 JUMPIFEQKNIL                     R15 ; [+14]
      210 GETTABLEKS                       R15 R0 K0 ["capabilities"]
      212 GETTABLEKS                       R15 R15 K22 ["debugLog"]
      214 JUMPIFNOT                        R15 ; [+8]
      215 GETIMPORT                        R15 K24 [print]
      217 LOADK                            R16 K25 ["[ImageSelectionOps] %*"]
      218 MOVE                             R18 R14
      219 NAMECALL                         R16 R16 K19 ["format"]
      221 CALL                             R16 2 1
      222 CALL                             R15 1 0
      223 DUPTABLE                         R14 K50 [{["ok"] = True, ["texturePreviewId"], ["imageUrls"], ["images"], ["cameraExtrinsic"], ["cameraIntrinsic"]}]
      224 SETTABLEKS                       R5 R14 K28 ["texturePreviewId"]
      226 SETTABLEKS                       R10 R14 K31 ["imageUrls"]
      228 SETTABLEKS                       R12 R14 K32 ["images"]
      230 JUMPIFEQKNIL                     R13 ; [+4]
      232 GETTABLEKS                       R15 R13 K43 ["extrinsic"]
      234 JUMP                             ; [+1]
      235 LOADNIL                          R15
      236 SETTABLEKS                       R15 R14 K48 ["cameraExtrinsic"]
      238 JUMPIFEQKNIL                     R13 ; [+4]
      240 GETTABLEKS                       R15 R13 K46 ["intrinsic"]
      242 JUMP                             ; [+1]
      243 LOADNIL                          R15
      244 SETTABLEKS                       R15 R14 K49 ["cameraIntrinsic"]
      246 RETURN                           R14 1

PROTO_16:
        0 JUMPIFEQKNIL                     R0 ; [+4]
        2 GETTABLEKS                       R1 R0 K0 ["moderationStatus"]
        4 JUMP                             ; [+1]
        5 LOADNIL                          R1
        6 FASTCALL1                        TYPEOF R1 ; [+3]
        7 MOVE                             R3 R1
        8 GETIMPORT                        R2 K2 [typeof]
       10 CALL                             R2 1 1
       11 JUMPIFNOTEQKS                    R2 K3 ["string"] ; [+9]
       13 JUMPIFEQKS                       R1 K4 [""] ; [+7]
       15 LOADK                            R2 K5 ["Texture preview image was not returned (moderation status: %*)"]
       16 MOVE                             R4 R1
       17 NAMECALL                         R2 R2 K6 ["format"]
       19 CALL                             R2 2 1
       20 RETURN                           R2 1
       21 LOADK                            R2 K7 ["Texture preview did not return an image for this slot"]
       22 RETURN                           R2 1

PROTO_17:
        0 LOADK                            R6 K0 ["Generating"]
        1 SETTABLEKS                       R6 R1 K1 ["status"]
        3 GETTABLEKS                       R6 R3 K2 ["texturePreviewId"]
        5 SETTABLEKS                       R6 R1 K3 ["imageGenerationId"]
        7 MOVE                             R6 R4
        8 CALL                             R6 0 0
        9 MOVE                             R6 R5
       10 CALL                             R6 0 1
       11 JUMPIFNOT                        R6 ; [+6]
       12 LOADK                            R6 K4 ["Cancelled"]
       13 SETTABLEKS                       R6 R1 K1 ["status"]
       15 MOVE                             R6 R4
       16 CALL                             R6 0 0
       17 RETURN                           R0 0
       18 GETTABLEKS                       R6 R3 K5 ["ok"]
       20 JUMPIF                           R6 ; [+11]
       21 LOADK                            R6 K6 ["Failed"]
       22 SETTABLEKS                       R6 R1 K1 ["status"]
       24 GETTABLEKS                       R7 R3 K8 ["errorMessage"]
       26 ORK                              R6 R7 K7 ["Texture preview failed"]
       27 SETTABLEKS                       R6 R1 K8 ["errorMessage"]
       29 MOVE                             R6 R4
       30 CALL                             R6 0 0
       31 RETURN                           R0 0
       32 LOADNIL                          R6
       33 GETTABLEKS                       R7 R3 K9 ["images"]
       35 JUMPIFEQKNIL                     R7 ; [+75]
       37 GETTABLE                         R8 R7 R2
       38 JUMPIFEQKNIL                     R8 ; [+4]
       40 GETTABLEKS                       R9 R8 K10 ["previewUrl"]
       42 JUMP                             ; [+1]
       43 LOADNIL                          R9
       44 FASTCALL1                        TYPEOF R9 ; [+3]
       45 MOVE                             R11 R9
       46 GETIMPORT                        R10 K12 [typeof]
       48 CALL                             R10 1 1
       49 JUMPIFNOTEQKS                    R10 K13 ["string"] ; [+3]
       51 JUMPIFNOTEQKS                    R9 K14 [""] ; [+32]
       53 LOADK                            R10 K6 ["Failed"]
       54 SETTABLEKS                       R10 R1 K1 ["status"]
       56 JUMPIFEQKNIL                     R8 ; [+4]
       58 GETTABLEKS                       R11 R8 K15 ["moderationStatus"]
       60 JUMP                             ; [+1]
       61 LOADNIL                          R11
       62 FASTCALL1                        TYPEOF R11 ; [+3]
       63 MOVE                             R13 R11
       64 GETIMPORT                        R12 K12 [typeof]
       66 CALL                             R12 1 1
       67 JUMPIFNOTEQKS                    R12 K13 ["string"] ; [+10]
       69 JUMPIFEQKS                       R11 K14 [""] ; [+8]
       71 LOADK                            R12 K16 ["Texture preview image was not returned (moderation status: %*)"]
       72 MOVE                             R14 R11
       73 NAMECALL                         R12 R12 K17 ["format"]
       75 CALL                             R12 2 1
       76 MOVE                             R10 R12
       77 JUMP                             ; [+1]
       78 LOADK                            R10 K18 ["Texture preview did not return an image for this slot"]
       79 SETTABLEKS                       R10 R1 K8 ["errorMessage"]
       81 MOVE                             R10 R4
       82 CALL                             R10 0 0
       83 RETURN                           R0 0
       84 MOVE                             R6 R9
       85 JUMPIFEQKNIL                     R8 ; [+32]
       87 GETTABLEKS                       R11 R8 K19 ["index"]
       89 FASTCALL1                        TYPEOF R11 ; [+2]
       90 GETIMPORT                        R10 K12 [typeof]
       92 CALL                             R10 1 1
       93 JUMPIFNOTEQKS                    R10 K20 ["number"] ; [+24]
       95 GETTABLEKS                       R10 R3 K2 ["texturePreviewId"]
       97 JUMPIFEQKNIL                     R10 ; [+20]
       99 DUPTABLE                         R10 K22 [{"texturePreviewId", "imageIndex"}]
      100 GETTABLEKS                       R11 R3 K2 ["texturePreviewId"]
      102 SETTABLEKS                       R11 R10 K2 ["texturePreviewId"]
      104 GETTABLEKS                       R11 R8 K19 ["index"]
      106 SETTABLEKS                       R11 R10 K21 ["imageIndex"]
      108 SETTABLEKS                       R10 R1 K23 ["texturePreviewReference"]
      110 JUMP                             ; [+7]
      111 GETTABLEKS                       R8 R3 K24 ["imageUrls"]
      113 JUMPIFEQKNIL                     R8 ; [+3]
      115 GETTABLE                         R6 R8 R2
      116 JUMP                             ; [+1]
      117 LOADNIL                          R6
      118 FASTCALL1                        TYPEOF R6 ; [+3]
      119 MOVE                             R9 R6
      120 GETIMPORT                        R8 K12 [typeof]
      122 CALL                             R8 1 1
      123 JUMPIFNOTEQKS                    R8 K13 ["string"] ; [+3]
      125 JUMPIFNOTEQKS                    R6 K14 [""] ; [+10]
      127 LOADK                            R8 K6 ["Failed"]
      128 SETTABLEKS                       R8 R1 K1 ["status"]
      130 LOADK                            R8 K18 ["Texture preview did not return an image for this slot"]
      131 SETTABLEKS                       R8 R1 K8 ["errorMessage"]
      133 MOVE                             R8 R4
      134 CALL                             R8 0 0
      135 RETURN                           R0 0
      136 GETTABLEKS                       R8 R3 K25 ["cameraExtrinsic"]
      138 SETTABLEKS                       R8 R1 K25 ["cameraExtrinsic"]
      140 GETTABLEKS                       R8 R3 K26 ["cameraIntrinsic"]
      142 SETTABLEKS                       R8 R1 K26 ["cameraIntrinsic"]
      144 GETUPVAL                         R8 0
      145 MOVE                             R9 R0
      146 MOVE                             R10 R1
      147 MOVE                             R11 R6
      148 LOADNIL                          R12
      149 LOADNIL                          R13
      150 MOVE                             R14 R4
      151 MOVE                             R15 R5
      152 CALL                             R8 7 0
      153 RETURN                           R0 0

PROTO_18:
        0 DUPTABLE                         R1 K3 [{[1], ["status"] = "Pending"}]
        1 SETTABLEKS                       R0 R1 K0 ["index"]
        3 RETURN                           R1 1

PROTO_19:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 RETURN                           R1 1

PROTO_20:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R5 R0
        2 GETIMPORT                        R4 K1 [typeof]
        4 CALL                             R4 1 1
        5 JUMPIFEQKS                       R4 K2 ["string"] ; [+2]
        7 LOADB                            R3 0 +1
        8 LOADB                            R3 1
        9 FASTCALL2K                       ASSERT R3 K3 ; [+4]
       11 LOADK                            R4 K3 ["textPrompt must be a string"]
       12 GETIMPORT                        R2 K5 [assert]
       14 CALL                             R2 2 0
       15 LOADB                            R3 1
       16 JUMPIFNOTEQKS                    R0 K6 [""] ; [+10]
       18 LOADB                            R3 0
       19 JUMPIFEQKNIL                     R1 ; [+7]
       21 LENGTH                           R4 R1
       22 LOADN                            R5 0
       23 JUMPIFLT                         R5 R4 ; [+2]
       25 LOADB                            R3 0 +1
       26 LOADB                            R3 1
       27 FASTCALL2K                       ASSERT R3 K7 ; [+4]
       29 LOADK                            R4 K7 ["textPrompt must be non-empty when there are no extra images"]
       30 GETIMPORT                        R2 K5 [assert]
       32 CALL                             R2 2 0
       33 RETURN                           R0 0

PROTO_21:
        0 RETURN                           R0 0

PROTO_22:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_23:
        0 GETTABLEKS                       R2 R1 K0 ["textPrompt"]
        2 GETTABLEKS                       R3 R1 K1 ["extraImages"]
        4 FASTCALL1                        TYPEOF R2 ; [+3]
        5 MOVE                             R7 R2
        6 GETIMPORT                        R6 K3 [typeof]
        8 CALL                             R6 1 1
        9 JUMPIFEQKS                       R6 K4 ["string"] ; [+2]
       11 LOADB                            R5 0 +1
       12 LOADB                            R5 1
       13 FASTCALL2K                       ASSERT R5 K5 ; [+4]
       15 LOADK                            R6 K5 ["textPrompt must be a string"]
       16 GETIMPORT                        R4 K7 [assert]
       18 CALL                             R4 2 0
       19 LOADB                            R5 1
       20 JUMPIFNOTEQKS                    R2 K8 [""] ; [+10]
       22 LOADB                            R5 0
       23 JUMPIFEQKNIL                     R3 ; [+7]
       25 LENGTH                           R6 R3
       26 LOADN                            R7 0
       27 JUMPIFLT                         R7 R6 ; [+2]
       29 LOADB                            R5 0 +1
       30 LOADB                            R5 1
       31 FASTCALL2K                       ASSERT R5 K9 ; [+4]
       33 LOADK                            R6 K9 ["textPrompt must be non-empty when there are no extra images"]
       34 GETIMPORT                        R4 K7 [assert]
       36 CALL                             R4 2 0
       37 DUPTABLE                         R2 K14 [{["index"] = 1, ["status"] = "Pending"}]
       38 DUPCLOSURE                       R3 K15 [PROTO_21]
       39 DUPCLOSURE                       R4 K16 [PROTO_22]
       40 GETTABLEKS                       R6 R1 K17 ["glb"]
       42 GETTABLEKS                       R7 R1 K18 ["assetId"]
       44 LOADB                            R5 0
       45 GETTABLEKS                       R8 R0 K19 ["capabilities"]
       47 JUMPIFEQKNIL                     R8 ; [+20]
       49 LOADB                            R5 0
       50 GETTABLEKS                       R8 R0 K19 ["capabilities"]
       52 GETTABLEKS                       R8 R8 K20 ["batchedPreview"]
       54 JUMPIFNOTEQKB                    R8 TRUE ; [+13]
       56 LOADB                            R5 0
       57 GETTABLEKS                       R8 R0 K21 ["texturePreview"]
       59 JUMPIFEQKNIL                     R8 ; [+8]
       61 LOADB                            R5 1
       62 JUMPIFNOTEQKNIL                  R6 ; [+5]
       64 LOADB                            R5 1
       65 JUMPIFNOTEQKNIL                  R7 ; [+2]
       67 LOADB                            R5 0
       68 JUMPIFNOT                        R5 ; [+47]
       69 GETUPVAL                         R5 0
       70 MOVE                             R6 R0
       71 DUPTABLE                         R7 K27 [{["slotCount"] = 1, [2], ["extraImages"], ["timeoutSeconds"], ["glb"], ["assetId"], ["autoSelectView"], ["cameraExtrinsic"], ["cameraIntrinsic"]}]
       72 GETTABLEKS                       R8 R1 K0 ["textPrompt"]
       74 SETTABLEKS                       R8 R7 K0 ["textPrompt"]
       76 GETTABLEKS                       R8 R1 K1 ["extraImages"]
       78 SETTABLEKS                       R8 R7 K1 ["extraImages"]
       80 GETTABLEKS                       R8 R1 K23 ["timeoutSeconds"]
       82 SETTABLEKS                       R8 R7 K23 ["timeoutSeconds"]
       84 GETTABLEKS                       R8 R1 K17 ["glb"]
       86 SETTABLEKS                       R8 R7 K17 ["glb"]
       88 GETTABLEKS                       R8 R1 K18 ["assetId"]
       90 SETTABLEKS                       R8 R7 K18 ["assetId"]
       92 GETTABLEKS                       R8 R1 K24 ["autoSelectView"]
       94 SETTABLEKS                       R8 R7 K24 ["autoSelectView"]
       96 GETTABLEKS                       R8 R1 K25 ["cameraExtrinsic"]
       98 SETTABLEKS                       R8 R7 K25 ["cameraExtrinsic"]
      100 GETTABLEKS                       R8 R1 K26 ["cameraIntrinsic"]
      102 SETTABLEKS                       R8 R7 K26 ["cameraIntrinsic"]
      104 LOADNIL                          R8
      105 MOVE                             R9 R4
      106 CALL                             R5 4 1
      107 GETUPVAL                         R6 1
      108 MOVE                             R7 R0
      109 MOVE                             R8 R2
      110 LOADN                            R9 1
      111 MOVE                             R10 R5
      112 MOVE                             R11 R3
      113 MOVE                             R12 R4
      114 CALL                             R6 6 0
      115 JUMP                             ; [+7]
      116 GETUPVAL                         R5 2
      117 MOVE                             R6 R0
      118 MOVE                             R7 R1
      119 MOVE                             R8 R2
      120 MOVE                             R9 R3
      121 MOVE                             R10 R4
      122 CALL                             R5 5 0
      123 GETTABLEKS                       R5 R2 K12 ["status"]
      125 JUMPIFNOTEQKS                    R5 K28 ["Ready"] ; [+5]
      127 GETTABLEKS                       R5 R2 K29 ["thumbnailBase64"]
      129 JUMPIFNOTEQKNIL                  R5 ; [+8]
      131 DUPTABLE                         R5 K31 [{"errorMessage"}]
      132 GETTABLEKS                       R7 R2 K30 ["errorMessage"]
      134 ORK                              R6 R7 K32 ["Image generation failed"]
      135 SETTABLEKS                       R6 R5 K30 ["errorMessage"]
      137 RETURN                           R5 1
      138 DUPTABLE                         R5 K35 [{"imageContent", "cameraExtrinsic", "cameraIntrinsic", "texturePreviewReference"}]
      139 DUPTABLE                         R6 K41 [{["type"] = "image", ["data"], ["mimeType"] = "image/png"}]
      140 GETTABLEKS                       R7 R2 K29 ["thumbnailBase64"]
      142 SETTABLEKS                       R7 R6 K38 ["data"]
      144 SETTABLEKS                       R6 R5 K33 ["imageContent"]
      146 GETTABLEKS                       R6 R2 K25 ["cameraExtrinsic"]
      148 SETTABLEKS                       R6 R5 K25 ["cameraExtrinsic"]
      150 GETTABLEKS                       R6 R2 K26 ["cameraIntrinsic"]
      152 SETTABLEKS                       R6 R5 K26 ["cameraIntrinsic"]
      154 GETTABLEKS                       R6 R2 K34 ["texturePreviewReference"]
      156 SETTABLEKS                       R6 R5 K34 ["texturePreviewReference"]
      158 RETURN                           R5 1

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onSlotChanged"]
        3 JUMPIFNOTEQKNIL                  R1 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R4 1
        7 GETTABLE                         R3 R4 R0
        8 GETIMPORT                        R4 K3 [table.clone]
       10 MOVE                             R5 R3
       11 CALL                             R4 1 1
       12 MOVE                             R2 R4
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          VAL R1
       15 CAPTURE                          VAL R0
       16 CAPTURE                          VAL R2
       17 FASTPCALL                        pcall 1 ; [+2]
       18 GETIMPORT                        R3 K5 [pcall]
       20 CALL                             R3 1 2
       21 JUMPIF                           R3 ; [+12]
       22 GETIMPORT                        R5 K7 [warn]
       24 LOADK                            R6 K8 ["[ImageSelectionOps] onSlotChanged handler errored: %*"]
       25 FASTCALL1                        TOSTRING R4 ; [+3]
       26 MOVE                             R9 R4
       27 GETIMPORT                        R8 K10 [tostring]
       29 CALL                             R8 1 1
       30 NAMECALL                         R6 R6 K11 ["format"]
       32 CALL                             R6 2 1
       33 CALL                             R5 1 0
       34 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K4 [{"studioFlowId", "batchId", "optionIds", "inputGenerationId"}]
        2 GETUPVAL                         R2 1
        3 SETTABLEKS                       R2 R1 K0 ["studioFlowId"]
        5 GETUPVAL                         R2 2
        6 SETTABLEKS                       R2 R1 K1 ["batchId"]
        8 GETUPVAL                         R2 3
        9 GETTABLEKS                       R2 R2 K5 ["ids"]
       11 SETTABLEKS                       R2 R1 K2 ["optionIds"]
       13 GETUPVAL                         R2 3
       14 GETTABLEKS                       R2 R2 K3 ["inputGenerationId"]
       16 SETTABLEKS                       R2 R1 K3 ["inputGenerationId"]
       18 CALL                             R0 1 0
       19 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["onBatchImpression"]
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R4 1
        7 GETTABLE                         R3 R4 R0
        8 JUMPIFNOTEQKNIL                  R3 ; [+2]
       10 RETURN                           R0 0
       11 GETTABLEKS                       R4 R3 K1 ["resolved"]
       13 ADDK                             R4 R4 K2 [1]
       14 SETTABLEKS                       R4 R3 K1 ["resolved"]
       16 JUMPIFEQKNIL                     R1 ; [+9]
       18 GETTABLEKS                       R5 R3 K3 ["ids"]
       20 FASTCALL2                        TABLE_INSERT R5 R1 ; [+4]
       22 MOVE                             R6 R1
       23 GETIMPORT                        R4 K6 [table.insert]
       25 CALL                             R4 2 0
       26 GETTABLEKS                       R4 R3 K1 ["resolved"]
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K7 ["slotCount"]
       31 JUMPIFNOTLT                      R4 R5 ; [+2]
       33 RETURN                           R0 0
       34 GETUPVAL                         R4 1
       35 LOADNIL                          R5
       36 SETTABLE                         R5 R4 R0
       37 GETUPVAL                         R4 2
       38 JUMPIF                           R4 ; [+3]
       39 GETUPVAL                         R4 3
       40 JUMPIFEQ                         R0 R4 ; [+2]
       42 RETURN                           R0 0
       43 NEWCLOSURE                       R5 P0
       44 CAPTURE                          VAL R2
       45 CAPTURE                          UPVAL U4
       46 CAPTURE                          VAL R0
       47 CAPTURE                          VAL R3
       48 FASTPCALL                        pcall 1 ; [+2]
       49 GETIMPORT                        R4 K9 [pcall]
       51 CALL                             R4 1 2
       52 JUMPIF                           R4 ; [+12]
       53 GETIMPORT                        R6 K11 [warn]
       55 LOADK                            R7 K12 ["[ImageSelectionOps] onBatchImpression handler errored: %*"]
       56 FASTCALL1                        TOSTRING R5 ; [+3]
       57 MOVE                             R10 R5
       58 GETIMPORT                        R9 K14 [tostring]
       60 CALL                             R9 1 1
       61 NAMECALL                         R7 R7 K15 ["format"]
       63 CALL                             R7 2 1
       64 CALL                             R6 1 0
       65 RETURN                           R0 0

PROTO_28:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFEQKNIL                     R0 ; [+14]
        5 GETIMPORT                        R0 K2 [coroutine.status]
        7 GETUPVAL                         R1 1
        8 CALL                             R0 1 1
        9 JUMPIFEQKS                       R0 K3 ["dead"] ; [+8]
       11 GETIMPORT                        R1 K6 [task.cancel]
       13 GETUPVAL                         R2 1
       14 FASTPCALL                        pcall 2 ; [+2]
       15 GETIMPORT                        R0 K8 [pcall]
       17 CALL                             R0 2 0
       18 LOADNIL                          R0
       19 SETUPVAL                         R0 1
       20 GETUPVAL                         R0 2
       21 LOADNIL                          R1
       22 LOADNIL                          R2
       23 FORGPREP                         R0
       24 JUMPIFEQKNIL                     R4 ; [+14]
       26 GETIMPORT                        R5 K2 [coroutine.status]
       28 MOVE                             R6 R4
       29 CALL                             R5 1 1
       30 JUMPIFEQKS                       R5 K3 ["dead"] ; [+8]
       32 GETIMPORT                        R6 K6 [task.cancel]
       34 MOVE                             R7 R4
       35 FASTPCALL                        pcall 2 ; [+2]
       36 GETIMPORT                        R5 K8 [pcall]
       38 CALL                             R5 2 0
       39 GETUPVAL                         R5 2
       40 LOADNIL                          R6
       41 SETTABLE                         R6 R5 R3
       42 FORGLOOP                         R0 2 ; [-19]
       44 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+6]
        2 GETUPVAL                         R1 1
        3 GETUPVAL                         R2 2
        4 JUMPIFNOTEQ                      R1 R2 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 RETURN                           R0 1

PROTO_30:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLE                         R2 R3 R0
        4 JUMPIF                           R2 ; [+20]
        5 GETTABLEKS                       R2 R1 K0 ["imageGenerationId"]
        7 JUMPIFNOTEQKNIL                  R2 ; [+9]
        9 GETTABLEKS                       R2 R1 K1 ["status"]
       11 JUMPIFEQKS                       R2 K2 ["Failed"] ; [+5]
       13 GETTABLEKS                       R2 R1 K1 ["status"]
       15 JUMPIFNOTEQKS                    R2 K3 ["Cancelled"] ; [+9]
       17 GETUPVAL                         R2 1
       18 LOADB                            R3 1
       19 SETTABLE                         R3 R2 R0
       20 GETUPVAL                         R2 2
       21 GETUPVAL                         R3 3
       22 GETTABLEKS                       R4 R1 K0 ["imageGenerationId"]
       24 CALL                             R2 2 0
       25 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETUPVAL                         R2 2
        5 GETTABLE                         R1 R2 R0
        6 GETUPVAL                         R3 3
        7 GETTABLE                         R2 R3 R0
        8 JUMPIF                           R2 ; [+20]
        9 GETTABLEKS                       R2 R1 K0 ["imageGenerationId"]
       11 JUMPIFNOTEQKNIL                  R2 ; [+9]
       13 GETTABLEKS                       R2 R1 K1 ["status"]
       15 JUMPIFEQKS                       R2 K2 ["Failed"] ; [+5]
       17 GETTABLEKS                       R2 R1 K1 ["status"]
       19 JUMPIFNOTEQKS                    R2 K3 ["Cancelled"] ; [+9]
       21 GETUPVAL                         R2 3
       22 LOADB                            R3 1
       23 SETTABLE                         R3 R2 R0
       24 GETUPVAL                         R2 4
       25 GETUPVAL                         R3 5
       26 GETTABLEKS                       R4 R1 K0 ["imageGenerationId"]
       28 CALL                             R2 2 0
       29 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLE                         R0 R1 R2
        3 GETUPVAL                         R1 2
        4 GETUPVAL                         R2 3
        5 MOVE                             R3 R0
        6 GETUPVAL                         R4 1
        7 GETUPVAL                         R5 4
        8 NEWCLOSURE                       R6 P0
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          UPVAL U6
       13 CAPTURE                          UPVAL U7
       14 CAPTURE                          UPVAL U8
       15 GETUPVAL                         R7 9
       16 CALL                             R1 6 0
       17 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETUPVAL                         R3 3
        4 GETUPVAL                         R4 4
        5 CALL                             R0 4 1
        6 LOADNIL                          R1
        7 SETUPVAL                         R1 5
        8 GETUPVAL                         R1 6
        9 JUMPIF                           R1 ; [+6]
       10 GETUPVAL                         R2 7
       11 GETUPVAL                         R3 8
       12 JUMPIFNOTEQ                      R2 R3 ; [+2]
       14 LOADB                            R1 0 +1
       15 LOADB                            R1 1
       16 JUMPIFNOT                        R1 ; [+1]
       17 RETURN                           R0 0
       18 LOADN                            R3 1
       19 GETUPVAL                         R1 2
       20 GETTABLEKS                       R1 R1 K0 ["slotCount"]
       22 LOADN                            R2 1
       23 FORNPREP                         R1
       24 GETUPVAL                         R4 9
       25 GETIMPORT                        R5 K3 [task.spawn]
       27 NEWCLOSURE                       R6 P0
       28 CAPTURE                          UPVAL U10
       29 CAPTURE                          VAL R3
       30 CAPTURE                          UPVAL U11
       31 CAPTURE                          UPVAL U1
       32 CAPTURE                          VAL R0
       33 CAPTURE                          UPVAL U12
       34 CAPTURE                          UPVAL U13
       35 CAPTURE                          UPVAL U14
       36 CAPTURE                          UPVAL U8
       37 CAPTURE                          UPVAL U4
       38 CALL                             R5 1 1
       39 SETTABLE                         R5 R4 R3
       40 FORNLOOP                         R1
       41 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETUPVAL                         R2 2
        5 GETTABLE                         R1 R2 R0
        6 GETUPVAL                         R3 3
        7 GETTABLE                         R2 R3 R0
        8 JUMPIF                           R2 ; [+20]
        9 GETTABLEKS                       R2 R1 K0 ["imageGenerationId"]
       11 JUMPIFNOTEQKNIL                  R2 ; [+9]
       13 GETTABLEKS                       R2 R1 K1 ["status"]
       15 JUMPIFEQKS                       R2 K2 ["Failed"] ; [+5]
       17 GETTABLEKS                       R2 R1 K1 ["status"]
       19 JUMPIFNOTEQKS                    R2 K3 ["Cancelled"] ; [+9]
       21 GETUPVAL                         R2 3
       22 LOADB                            R3 1
       23 SETTABLE                         R3 R2 R0
       24 GETUPVAL                         R2 4
       25 GETUPVAL                         R3 5
       26 GETTABLEKS                       R4 R1 K0 ["imageGenerationId"]
       28 CALL                             R2 2 0
       29 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLE                         R0 R1 R2
        3 GETUPVAL                         R1 2
        4 GETUPVAL                         R2 3
        5 DUPTABLE                         R3 K7 [{"textPrompt", "model", "seedImage", "extraImages", "seed", "timeoutSeconds", "imageGenerationId"}]
        6 GETUPVAL                         R4 4
        7 GETTABLEKS                       R4 R4 K0 ["textPrompt"]
        9 SETTABLEKS                       R4 R3 K0 ["textPrompt"]
       11 GETUPVAL                         R4 4
       12 GETTABLEKS                       R4 R4 K1 ["model"]
       14 SETTABLEKS                       R4 R3 K1 ["model"]
       16 GETUPVAL                         R4 4
       17 GETTABLEKS                       R4 R4 K2 ["seedImage"]
       19 SETTABLEKS                       R4 R3 K2 ["seedImage"]
       21 GETUPVAL                         R4 4
       22 GETTABLEKS                       R4 R4 K3 ["extraImages"]
       24 SETTABLEKS                       R4 R3 K3 ["extraImages"]
       26 GETUPVAL                         R5 5
       27 GETUPVAL                         R6 1
       28 GETTABLE                         R4 R5 R6
       29 SETTABLEKS                       R4 R3 K4 ["seed"]
       31 GETUPVAL                         R4 4
       32 GETTABLEKS                       R4 R4 K5 ["timeoutSeconds"]
       34 SETTABLEKS                       R4 R3 K5 ["timeoutSeconds"]
       36 GETUPVAL                         R5 6
       37 JUMPIFNOT                        R5 ; [+4]
       38 GETUPVAL                         R5 6
       39 GETUPVAL                         R6 1
       40 GETTABLE                         R4 R5 R6
       41 JUMP                             ; [+1]
       42 LOADNIL                          R4
       43 SETTABLEKS                       R4 R3 K6 ["imageGenerationId"]
       45 MOVE                             R4 R0
       46 NEWCLOSURE                       R5 P0
       47 CAPTURE                          UPVAL U7
       48 CAPTURE                          UPVAL U1
       49 CAPTURE                          UPVAL U0
       50 CAPTURE                          UPVAL U8
       51 CAPTURE                          UPVAL U9
       52 CAPTURE                          UPVAL U10
       53 GETUPVAL                         R6 11
       54 CALL                             R1 5 0
       55 RETURN                           R0 0

PROTO_36:
        0 LOADB                            R1 0
        1 SETUPVAL                         R1 0
        2 GETUPVAL                         R1 1
        3 ADDK                             R1 R1 K0 [1]
        4 SETUPVAL                         R1 1
        5 GETUPVAL                         R1 1
        6 GETIMPORT                        R2 K3 [table.clear]
        8 GETUPVAL                         R3 2
        9 CALL                             R2 1 0
       10 JUMPIFEQKNIL                     R0 ; [+28]
       12 GETUPVAL                         R2 3
       13 GETTABLEKS                       R3 R0 K4 ["textPrompt"]
       15 JUMPIF                           R3 ; [+3]
       16 GETUPVAL                         R3 3
       17 GETTABLEKS                       R3 R3 K4 ["textPrompt"]
       19 SETTABLEKS                       R3 R2 K4 ["textPrompt"]
       21 GETUPVAL                         R2 3
       22 GETTABLEKS                       R3 R0 K5 ["seedImage"]
       24 JUMPIF                           R3 ; [+3]
       25 GETUPVAL                         R3 3
       26 GETTABLEKS                       R3 R3 K5 ["seedImage"]
       28 SETTABLEKS                       R3 R2 K5 ["seedImage"]
       30 GETUPVAL                         R2 3
       31 GETTABLEKS                       R3 R0 K6 ["extraImages"]
       33 JUMPIF                           R3 ; [+3]
       34 GETUPVAL                         R3 3
       35 GETTABLEKS                       R3 R3 K6 ["extraImages"]
       37 SETTABLEKS                       R3 R2 K6 ["extraImages"]
       39 GETUPVAL                         R2 2
       40 DUPTABLE                         R3 K11 [{["resolved"] = 0, ["ids"], ["inputGenerationId"]}]
       41 NEWTABLE                         R4 0 0
       43 SETTABLEKS                       R4 R3 K9 ["ids"]
       45 JUMPIFEQKNIL                     R0 ; [+4]
       47 GETTABLEKS                       R4 R0 K12 ["seedGenerationId"]
       49 JUMP                             ; [+1]
       50 LOADNIL                          R4
       51 SETTABLEKS                       R4 R3 K10 ["inputGenerationId"]
       53 SETTABLE                         R3 R2 R1
       54 GETIMPORT                        R2 K14 [table.create]
       56 GETUPVAL                         R3 3
       57 GETTABLEKS                       R3 R3 K15 ["slotCount"]
       59 LOADB                            R4 0
       60 CALL                             R2 2 1
       61 NEWCLOSURE                       R3 P0
       62 CAPTURE                          UPVAL U0
       63 CAPTURE                          UPVAL U1
       64 CAPTURE                          VAL R1
       65 GETIMPORT                        R4 K14 [table.create]
       67 GETUPVAL                         R5 3
       68 GETTABLEKS                       R5 R5 K15 ["slotCount"]
       70 CALL                             R4 1 1
       71 LOADN                            R7 1
       72 GETUPVAL                         R5 3
       73 GETTABLEKS                       R5 R5 K15 ["slotCount"]
       75 LOADN                            R6 1
       76 FORNPREP                         R5
       77 GETUPVAL                         R8 4
       78 ADDK                             R8 R8 K0 [1]
       79 SETUPVAL                         R8 4
       80 GETUPVAL                         R8 4
       81 SETTABLE                         R8 R4 R7
       82 FORNLOOP                         R5
       83 LOADN                            R7 1
       84 GETUPVAL                         R5 3
       85 GETTABLEKS                       R5 R5 K15 ["slotCount"]
       87 LOADN                            R6 1
       88 FORNPREP                         R5
       89 GETUPVAL                         R8 5
       90 DUPTABLE                         R9 K19 [{["index"], ["status"] = "Pending"}]
       91 SETTABLEKS                       R7 R9 K16 ["index"]
       93 SETTABLE                         R9 R8 R7
       94 GETUPVAL                         R8 6
       95 MOVE                             R9 R7
       96 CALL                             R8 1 0
       97 FORNLOOP                         R5
       98 GETUPVAL                         R6 7
       99 GETUPVAL                         R7 3
      100 GETTABLEKS                       R7 R7 K20 ["glb"]
      102 GETUPVAL                         R8 3
      103 GETTABLEKS                       R8 R8 K21 ["assetId"]
      105 GETUPVAL                         R9 3
      106 GETTABLEKS                       R9 R9 K22 ["texturePreviewId"]
      108 LOADB                            R5 0
      109 GETTABLEKS                       R10 R6 K23 ["capabilities"]
      111 JUMPIFEQKNIL                     R10 ; [+23]
      113 LOADB                            R5 0
      114 GETTABLEKS                       R10 R6 K23 ["capabilities"]
      116 GETTABLEKS                       R10 R10 K24 ["batchedPreview"]
      118 JUMPIFNOTEQKB                    R10 TRUE ; [+16]
      120 LOADB                            R5 0
      121 GETTABLEKS                       R10 R6 K25 ["texturePreview"]
      123 JUMPIFEQKNIL                     R10 ; [+11]
      125 LOADB                            R5 1
      126 JUMPIFNOTEQKNIL                  R7 ; [+8]
      128 LOADB                            R5 1
      129 JUMPIFNOTEQKNIL                  R8 ; [+5]
      131 JUMPIFNOTEQKNIL                  R9 ; [+2]
      133 LOADB                            R5 0 +1
      134 LOADB                            R5 1
      135 GETUPVAL                         R6 3
      136 GETTABLEKS                       R6 R6 K22 ["texturePreviewId"]
      138 GETUPVAL                         R7 3
      139 LOADNIL                          R8
      140 SETTABLEKS                       R8 R7 K22 ["texturePreviewId"]
      142 GETUPVAL                         R7 3
      143 GETTABLEKS                       R7 R7 K26 ["imageGenerationIds"]
      145 GETUPVAL                         R8 3
      146 LOADNIL                          R9
      147 SETTABLEKS                       R9 R8 K26 ["imageGenerationIds"]
      149 NEWCLOSURE                       R8 P1
      150 CAPTURE                          UPVAL U5
      151 CAPTURE                          VAL R2
      152 CAPTURE                          UPVAL U8
      153 CAPTURE                          VAL R1
      154 JUMPIFNOT                        R6 ; [+40]
      155 JUMPIF                           R5 ; [+39]
      156 LOADN                            R11 1
      157 GETUPVAL                         R9 3
      158 GETTABLEKS                       R9 R9 K15 ["slotCount"]
      160 LOADN                            R10 1
      161 FORNPREP                         R9
      162 GETUPVAL                         R13 5
      163 GETTABLE                         R12 R13 R11
      164 LOADK                            R13 K27 ["Failed"]
      165 SETTABLEKS                       R13 R12 K17 ["status"]
      167 GETUPVAL                         R13 6
      168 MOVE                             R14 R11
      169 CALL                             R13 1 0
      170 GETUPVAL                         R14 5
      171 GETTABLE                         R13 R14 R11
      172 GETTABLE                         R14 R2 R11
      173 JUMPIF                           R14 ; [+19]
      174 GETTABLEKS                       R14 R13 K28 ["imageGenerationId"]
      176 JUMPIFNOTEQKNIL                  R14 ; [+9]
      178 GETTABLEKS                       R14 R13 K17 ["status"]
      180 JUMPIFEQKS                       R14 K27 ["Failed"] ; [+5]
      182 GETTABLEKS                       R14 R13 K17 ["status"]
      184 JUMPIFNOTEQKS                    R14 K29 ["Cancelled"] ; [+8]
      186 LOADB                            R14 1
      187 SETTABLE                         R14 R2 R11
      188 GETUPVAL                         R14 8
      189 MOVE                             R15 R1
      190 GETTABLEKS                       R16 R13 K28 ["imageGenerationId"]
      192 CALL                             R14 2 0
      193 FORNLOOP                         R9
      194 RETURN                           R0 0
      195 JUMPIFNOT                        R5 ; [+21]
      196 GETIMPORT                        R9 K32 [task.spawn]
      198 NEWCLOSURE                       R10 P2
      199 CAPTURE                          UPVAL U10
      200 CAPTURE                          UPVAL U7
      201 CAPTURE                          UPVAL U3
      202 CAPTURE                          VAL R6
      203 CAPTURE                          VAL R3
      204 CAPTURE                          UPVAL U9
      205 CAPTURE                          UPVAL U0
      206 CAPTURE                          UPVAL U1
      207 CAPTURE                          VAL R1
      208 CAPTURE                          UPVAL U11
      209 CAPTURE                          UPVAL U5
      210 CAPTURE                          UPVAL U12
      211 CAPTURE                          UPVAL U6
      212 CAPTURE                          VAL R2
      213 CAPTURE                          UPVAL U8
      214 CALL                             R9 1 1
      215 SETUPVAL                         R9 9
      216 RETURN                           R0 0
      217 LOADN                            R11 1
      218 GETUPVAL                         R9 3
      219 GETTABLEKS                       R9 R9 K15 ["slotCount"]
      221 LOADN                            R10 1
      222 FORNPREP                         R9
      223 JUMPIFNOT                        R7 ; [+35]
      224 GETTABLE                         R12 R7 R11
      225 JUMPIFNOTEQKNIL                  R12 ; [+33]
      227 GETUPVAL                         R13 5
      228 GETTABLE                         R12 R13 R11
      229 LOADK                            R13 K27 ["Failed"]
      230 SETTABLEKS                       R13 R12 K17 ["status"]
      232 GETUPVAL                         R13 6
      233 MOVE                             R14 R11
      234 CALL                             R13 1 0
      235 GETUPVAL                         R14 5
      236 GETTABLE                         R13 R14 R11
      237 GETTABLE                         R14 R2 R11
      238 JUMPIF                           R14 ; [+38]
      239 GETTABLEKS                       R14 R13 K28 ["imageGenerationId"]
      241 JUMPIFNOTEQKNIL                  R14 ; [+9]
      243 GETTABLEKS                       R14 R13 K17 ["status"]
      245 JUMPIFEQKS                       R14 K27 ["Failed"] ; [+5]
      247 GETTABLEKS                       R14 R13 K17 ["status"]
      249 JUMPIFNOTEQKS                    R14 K29 ["Cancelled"] ; [+27]
      251 LOADB                            R14 1
      252 SETTABLE                         R14 R2 R11
      253 GETUPVAL                         R14 8
      254 MOVE                             R15 R1
      255 GETTABLEKS                       R16 R13 K28 ["imageGenerationId"]
      257 CALL                             R14 2 0
      258 JUMP                             ; [+18]
      259 GETUPVAL                         R12 11
      260 GETIMPORT                        R13 K32 [task.spawn]
      262 NEWCLOSURE                       R14 P3
      263 CAPTURE                          UPVAL U5
      264 CAPTURE                          VAL R11
      265 CAPTURE                          UPVAL U13
      266 CAPTURE                          UPVAL U7
      267 CAPTURE                          UPVAL U3
      268 CAPTURE                          VAL R4
      269 CAPTURE                          VAL R7
      270 CAPTURE                          UPVAL U6
      271 CAPTURE                          VAL R2
      272 CAPTURE                          UPVAL U8
      273 CAPTURE                          VAL R1
      274 CAPTURE                          VAL R3
      275 CALL                             R13 1 1
      276 SETTABLE                         R13 R12 R11
      277 FORNLOOP                         R9
      278 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R2 0
        1 FASTCALL2K                       ASSERT R2 K0 ; [+4]
        3 LOADK                            R3 K0 ["restart requires start() to have been called first"]
        4 GETIMPORT                        R1 K2 [assert]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 1
        8 CALL                             R1 0 0
        9 GETUPVAL                         R1 2
       10 MOVE                             R2 R0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_38:
        0 DUPTABLE                         R3 K3 [{"textPrompt", "seedImage", "seedGenerationId"}]
        1 SETTABLEKS                       R0 R3 K0 ["textPrompt"]
        3 SETTABLEKS                       R1 R3 K1 ["seedImage"]
        5 SETTABLEKS                       R2 R3 K2 ["seedGenerationId"]
        7 GETUPVAL                         R5 0
        8 FASTCALL2K                       ASSERT R5 K4 ; [+4]
       10 LOADK                            R6 K4 ["restart requires start() to have been called first"]
       11 GETIMPORT                        R4 K6 [assert]
       13 CALL                             R4 2 0
       14 GETUPVAL                         R4 1
       15 CALL                             R4 0 0
       16 GETUPVAL                         R4 2
       17 MOVE                             R5 R3
       18 CALL                             R4 1 0
       19 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R2 0
        1 NOT                              R1 R2
        2 FASTCALL2K                       ASSERT R1 K0 ; [+4]
        4 LOADK                            R2 K0 ["orchestrator's first batch has already started; use restart()"]
        5 GETIMPORT                        R0 K2 [assert]
        7 CALL                             R0 2 0
        8 LOADB                            R0 1
        9 SETUPVAL                         R0 0
       10 GETUPVAL                         R0 1
       11 LOADNIL                          R1
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 GETIMPORT                        R3 K2 [table.clone]
        4 MOVE                             R4 R2
        5 CALL                             R3 1 1
        6 MOVE                             R1 R3
        7 RETURN                           R1 1

PROTO_41:
        0 GETIMPORT                        R0 K2 [table.create]
        2 GETUPVAL                         R2 0
        3 LENGTH                           R1 R2
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 0
        6 LOADNIL                          R2
        7 LOADNIL                          R3
        8 FORGPREP                         R1
        9 GETIMPORT                        R6 K4 [table.clone]
       11 MOVE                             R7 R5
       12 CALL                             R6 1 1
       13 SETTABLE                         R6 R0 R4
       14 FORGLOOP                         R1 2 ; [-6]
       16 RETURN                           R0 1

PROTO_42:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_43:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_44:
        0 GETTABLEKS                       R4 R1 K0 ["slotCount"]
        2 LOADN                            R5 0
        3 JUMPIFLT                         R5 R4 ; [+2]
        5 LOADB                            R3 0 +1
        6 LOADB                            R3 1
        7 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        9 LOADK                            R4 K1 ["slotCount must be positive"]
       10 GETIMPORT                        R2 K3 [assert]
       12 CALL                             R2 2 0
       13 GETTABLEKS                       R2 R1 K4 ["imageGenerationIds"]
       15 JUMPIFNOTEQKNIL                  R2 ; [+42]
       17 GETTABLEKS                       R2 R1 K5 ["texturePreviewId"]
       19 JUMPIFNOTEQKNIL                  R2 ; [+38]
       21 GETTABLEKS                       R2 R1 K6 ["textPrompt"]
       23 GETTABLEKS                       R3 R1 K7 ["extraImages"]
       25 FASTCALL1                        TYPEOF R2 ; [+3]
       26 MOVE                             R7 R2
       27 GETIMPORT                        R6 K9 [typeof]
       29 CALL                             R6 1 1
       30 JUMPIFEQKS                       R6 K10 ["string"] ; [+2]
       32 LOADB                            R5 0 +1
       33 LOADB                            R5 1
       34 FASTCALL2K                       ASSERT R5 K11 ; [+4]
       36 LOADK                            R6 K11 ["textPrompt must be a string"]
       37 GETIMPORT                        R4 K3 [assert]
       39 CALL                             R4 2 0
       40 LOADB                            R5 1
       41 JUMPIFNOTEQKS                    R2 K12 [""] ; [+10]
       43 LOADB                            R5 0
       44 JUMPIFEQKNIL                     R3 ; [+7]
       46 LENGTH                           R6 R3
       47 LOADN                            R7 0
       48 JUMPIFLT                         R7 R6 ; [+2]
       50 LOADB                            R5 0 +1
       51 LOADB                            R5 1
       52 FASTCALL2K                       ASSERT R5 K13 ; [+4]
       54 LOADK                            R6 K13 ["textPrompt must be non-empty when there are no extra images"]
       55 GETIMPORT                        R4 K3 [assert]
       57 CALL                             R4 2 0
       58 GETIMPORT                        R2 K16 [table.create]
       60 GETTABLEKS                       R3 R1 K0 ["slotCount"]
       62 CALL                             R2 1 1
       63 LOADN                            R5 1
       64 GETTABLEKS                       R3 R1 K0 ["slotCount"]
       66 LOADN                            R4 1
       67 FORNPREP                         R3
       68 DUPTABLE                         R6 K20 [{["index"], ["status"] = "Pending"}]
       69 SETTABLEKS                       R5 R6 K17 ["index"]
       71 SETTABLE                         R6 R2 R5
       72 FORNLOOP                         R3
       73 GETIMPORT                        R3 K16 [table.create]
       75 GETTABLEKS                       R4 R1 K0 ["slotCount"]
       77 CALL                             R3 1 1
       78 LOADNIL                          R4
       79 LOADB                            R5 0
       80 LOADB                            R6 0
       81 LOADN                            R7 0
       82 LOADN                            R8 0
       83 GETUPVAL                         R9 0
       84 LOADB                            R11 0
       85 NAMECALL                         R9 R9 K21 ["GenerateGUID"]
       87 CALL                             R9 2 1
       88 NEWTABLE                         R10 0 0
       90 NEWCLOSURE                       R11 P0
       91 CAPTURE                          VAL R1
       92 CAPTURE                          VAL R2
       93 NEWCLOSURE                       R12 P1
       94 CAPTURE                          VAL R1
       95 CAPTURE                          VAL R10
       96 CAPTURE                          REF R5
       97 CAPTURE                          REF R7
       98 CAPTURE                          VAL R9
       99 NEWCLOSURE                       R13 P2
      100 CAPTURE                          REF R5
      101 CAPTURE                          REF R4
      102 CAPTURE                          VAL R3
      103 NEWCLOSURE                       R14 P3
      104 CAPTURE                          REF R5
      105 CAPTURE                          REF R7
      106 CAPTURE                          VAL R10
      107 CAPTURE                          VAL R1
      108 CAPTURE                          REF R8
      109 CAPTURE                          VAL R2
      110 CAPTURE                          VAL R11
      111 CAPTURE                          VAL R0
      112 CAPTURE                          VAL R12
      113 CAPTURE                          REF R4
      114 CAPTURE                          UPVAL U1
      115 CAPTURE                          VAL R3
      116 CAPTURE                          UPVAL U2
      117 CAPTURE                          UPVAL U3
      118 NEWCLOSURE                       R15 P4
      119 CAPTURE                          REF R6
      120 CAPTURE                          VAL R13
      121 CAPTURE                          VAL R14
      122 NEWCLOSURE                       R16 P5
      123 CAPTURE                          REF R6
      124 CAPTURE                          VAL R13
      125 CAPTURE                          VAL R14
      126 DUPTABLE                         R17 K30 [{"start", "restart", "refine", "cancel", "getSlot", "getSlots", "getStudioFlowId", "getBatchId"}]
      127 NEWCLOSURE                       R18 P6
      128 CAPTURE                          REF R6
      129 CAPTURE                          VAL R14
      130 SETTABLEKS                       R18 R17 K22 ["start"]
      132 SETTABLEKS                       R15 R17 K23 ["restart"]
      134 SETTABLEKS                       R16 R17 K24 ["refine"]
      136 SETTABLEKS                       R13 R17 K25 ["cancel"]
      138 NEWCLOSURE                       R18 P7
      139 CAPTURE                          VAL R2
      140 SETTABLEKS                       R18 R17 K26 ["getSlot"]
      142 NEWCLOSURE                       R18 P8
      143 CAPTURE                          VAL R2
      144 SETTABLEKS                       R18 R17 K27 ["getSlots"]
      146 NEWCLOSURE                       R18 P9
      147 CAPTURE                          VAL R9
      148 SETTABLEKS                       R18 R17 K28 ["getStudioFlowId"]
      150 NEWCLOSURE                       R18 P10
      151 CAPTURE                          REF R7
      152 SETTABLEKS                       R18 R17 K29 ["getBatchId"]
      154 CLOSEUPVALS                      R4
      155 RETURN                           R17 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Gen3dTypes"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K9 [require]
       20 GETTABLEKS                       R4 R0 K11 ["HostSurface"]
       22 CALL                             R3 1 1
       23 DUPTABLE                         R4 K17 [{["Completed"] = True, ["Failed"] = True, ["Terminated"] = True, ["Canceled"] = True}]
       24 NEWTABLE                         R5 4 0
       26 DUPCLOSURE                       R6 K18 [PROTO_0]
       27 DUPCLOSURE                       R7 K19 [PROTO_1]
       28 DUPCLOSURE                       R8 K20 [PROTO_2]
       29 DUPCLOSURE                       R9 K21 [PROTO_3]
       30 SETTABLEKS                       R9 R5 K22 ["buildImages"]
       32 DUPCLOSURE                       R9 K23 [PROTO_4]
       33 CAPTURE                          VAL R4
       34 DUPCLOSURE                       R10 K24 [PROTO_5]
       35 CAPTURE                          VAL R4
       36 DUPCLOSURE                       R11 K25 [PROTO_7]
       37 DUPCLOSURE                       R12 K26 [PROTO_10]
       38 CAPTURE                          VAL R11
       39 DUPCLOSURE                       R13 K27 [PROTO_11]
       40 CAPTURE                          VAL R5
       41 CAPTURE                          VAL R9
       42 CAPTURE                          VAL R12
       43 DUPCLOSURE                       R14 K28 [PROTO_12]
       44 DUPCLOSURE                       R15 K29 [PROTO_15]
       45 CAPTURE                          VAL R14
       46 CAPTURE                          VAL R10
       47 DUPCLOSURE                       R16 K30 [PROTO_16]
       48 DUPCLOSURE                       R17 K31 [PROTO_17]
       49 CAPTURE                          VAL R12
       50 DUPCLOSURE                       R18 K32 [PROTO_18]
       51 DUPCLOSURE                       R19 K33 [PROTO_19]
       52 DUPCLOSURE                       R20 K34 [PROTO_20]
       53 DUPCLOSURE                       R21 K35 [PROTO_23]
       54 CAPTURE                          VAL R15
       55 CAPTURE                          VAL R17
       56 CAPTURE                          VAL R13
       57 SETTABLEKS                       R21 R5 K36 ["generateOneAsync"]
       59 DUPCLOSURE                       R21 K37 [PROTO_44]
       60 CAPTURE                          VAL R1
       61 CAPTURE                          VAL R15
       62 CAPTURE                          VAL R17
       63 CAPTURE                          VAL R13
       64 SETTABLEKS                       R21 R5 K38 ["createOrchestrator"]
       66 RETURN                           R5 1
