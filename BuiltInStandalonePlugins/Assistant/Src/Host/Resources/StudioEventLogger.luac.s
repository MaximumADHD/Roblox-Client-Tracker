PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["JSONEncode"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          VAL R0
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R1 K1 [pcall]
       10 CALL                             R1 1 2
       11 JUMPIF                           R1 ; [+2]
       12 LOADNIL                          R3
       13 RETURN                           R3 1
       14 RETURN                           R2 1

PROTO_2:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 LENGTH                           R1 R0
        5 LOADN                            R2 500
        6 JUMPIFNOTLE                      R1 R2 ; [+2]
        8 RETURN                           R0 1
        9 GETUPVAL                         R1 0
       10 MOVE                             R2 R0
       11 LOADN                            R3 500
       12 CALL                             R1 2 1
       13 MOVE                             R3 R1
       14 LOADK                            R4 K0 ["..."]
       15 CONCAT                           R2 R3 R4
       16 RETURN                           R2 1

PROTO_3:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 DUPTABLE                         R1 K1 [{"size"}]
        5 LENGTH                           R2 R0
        6 SETTABLEKS                       R2 R1 K0 ["size"]
        8 RETURN                           R1 1

PROTO_4:
        0 DUPTABLE                         R1 K2 [{"type", "text"}]
        1 GETTABLEKS                       R2 R0 K0 ["type"]
        3 SETTABLEKS                       R2 R1 K0 ["type"]
        5 GETTABLEKS                       R2 R0 K1 ["text"]
        7 SETTABLEKS                       R2 R1 K1 ["text"]
        9 RETURN                           R1 1

PROTO_5:
        0 DUPTABLE                         R1 K3 [{"type", "mimeType", "data"}]
        1 GETTABLEKS                       R2 R0 K0 ["type"]
        3 SETTABLEKS                       R2 R1 K0 ["type"]
        5 GETTABLEKS                       R2 R0 K1 ["mimeType"]
        7 SETTABLEKS                       R2 R1 K1 ["mimeType"]
        9 GETTABLEKS                       R3 R0 K2 ["data"]
       11 JUMPIFNOTEQKNIL                  R3 ; [+3]
       13 LOADNIL                          R2
       14 JUMP                             ; [+4]
       15 DUPTABLE                         R2 K5 [{"size"}]
       16 LENGTH                           R4 R3
       17 SETTABLEKS                       R4 R2 K4 ["size"]
       19 SETTABLEKS                       R2 R1 K2 ["data"]
       21 RETURN                           R1 1

PROTO_6:
        0 DUPTABLE                         R1 K3 [{"type", "mimeType", "data"}]
        1 GETTABLEKS                       R2 R0 K0 ["type"]
        3 SETTABLEKS                       R2 R1 K0 ["type"]
        5 GETTABLEKS                       R2 R0 K1 ["mimeType"]
        7 SETTABLEKS                       R2 R1 K1 ["mimeType"]
        9 GETTABLEKS                       R3 R0 K2 ["data"]
       11 JUMPIFNOTEQKNIL                  R3 ; [+3]
       13 LOADNIL                          R2
       14 JUMP                             ; [+4]
       15 DUPTABLE                         R2 K5 [{"size"}]
       16 LENGTH                           R4 R3
       17 SETTABLEKS                       R4 R2 K4 ["size"]
       19 SETTABLEKS                       R2 R1 K2 ["data"]
       21 RETURN                           R1 1

PROTO_7:
        0 DUPTABLE                         R1 K2 [{"type", "resource"}]
        1 GETTABLEKS                       R2 R0 K0 ["type"]
        3 SETTABLEKS                       R2 R1 K0 ["type"]
        5 DUPTABLE                         R2 K7 [{"uri", "mimeType", "text", "blob"}]
        6 GETTABLEKS                       R3 R0 K1 ["resource"]
        8 GETTABLEKS                       R3 R3 K3 ["uri"]
       10 SETTABLEKS                       R3 R2 K3 ["uri"]
       12 GETTABLEKS                       R3 R0 K1 ["resource"]
       14 GETTABLEKS                       R3 R3 K4 ["mimeType"]
       16 SETTABLEKS                       R3 R2 K4 ["mimeType"]
       18 GETTABLEKS                       R3 R0 K1 ["resource"]
       20 GETTABLEKS                       R3 R3 K5 ["text"]
       22 SETTABLEKS                       R3 R2 K5 ["text"]
       24 GETTABLEKS                       R4 R0 K1 ["resource"]
       26 GETTABLEKS                       R4 R4 K6 ["blob"]
       28 JUMPIFNOTEQKNIL                  R4 ; [+3]
       30 LOADNIL                          R3
       31 JUMP                             ; [+4]
       32 DUPTABLE                         R3 K9 [{"size"}]
       33 LENGTH                           R5 R4
       34 SETTABLEKS                       R5 R3 K8 ["size"]
       36 SETTABLEKS                       R3 R2 K6 ["blob"]
       38 SETTABLEKS                       R2 R1 K1 ["resource"]
       40 RETURN                           R1 1

PROTO_8:
        0 DUPTABLE                         R1 K5 [{"type", "uri", "name", "description", "mimeType"}]
        1 GETTABLEKS                       R2 R0 K0 ["type"]
        3 SETTABLEKS                       R2 R1 K0 ["type"]
        5 GETTABLEKS                       R2 R0 K1 ["uri"]
        7 SETTABLEKS                       R2 R1 K1 ["uri"]
        9 GETTABLEKS                       R2 R0 K2 ["name"]
       11 SETTABLEKS                       R2 R1 K2 ["name"]
       13 GETTABLEKS                       R2 R0 K3 ["description"]
       15 SETTABLEKS                       R2 R1 K3 ["description"]
       17 GETTABLEKS                       R2 R0 K4 ["mimeType"]
       19 SETTABLEKS                       R2 R1 K4 ["mimeType"]
       21 RETURN                           R1 1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["type"]
        2 JUMPIFNOTEQKS                    R1 K1 ["text"] ; [+11]
        4 DUPTABLE                         R1 K2 [{"type", "text"}]
        5 GETTABLEKS                       R2 R0 K0 ["type"]
        7 SETTABLEKS                       R2 R1 K0 ["type"]
        9 GETTABLEKS                       R2 R0 K1 ["text"]
       11 SETTABLEKS                       R2 R1 K1 ["text"]
       13 RETURN                           R1 1
       14 GETTABLEKS                       R1 R0 K0 ["type"]
       16 JUMPIFNOTEQKS                    R1 K3 ["image"] ; [+23]
       18 DUPTABLE                         R1 K6 [{"type", "mimeType", "data"}]
       19 GETTABLEKS                       R2 R0 K0 ["type"]
       21 SETTABLEKS                       R2 R1 K0 ["type"]
       23 GETTABLEKS                       R2 R0 K4 ["mimeType"]
       25 SETTABLEKS                       R2 R1 K4 ["mimeType"]
       27 GETTABLEKS                       R3 R0 K5 ["data"]
       29 JUMPIFNOTEQKNIL                  R3 ; [+3]
       31 LOADNIL                          R2
       32 JUMP                             ; [+4]
       33 DUPTABLE                         R2 K8 [{"size"}]
       34 LENGTH                           R4 R3
       35 SETTABLEKS                       R4 R2 K7 ["size"]
       37 SETTABLEKS                       R2 R1 K5 ["data"]
       39 RETURN                           R1 1
       40 GETTABLEKS                       R1 R0 K0 ["type"]
       42 JUMPIFNOTEQKS                    R1 K9 ["audio"] ; [+23]
       44 DUPTABLE                         R1 K6 [{"type", "mimeType", "data"}]
       45 GETTABLEKS                       R2 R0 K0 ["type"]
       47 SETTABLEKS                       R2 R1 K0 ["type"]
       49 GETTABLEKS                       R2 R0 K4 ["mimeType"]
       51 SETTABLEKS                       R2 R1 K4 ["mimeType"]
       53 GETTABLEKS                       R3 R0 K5 ["data"]
       55 JUMPIFNOTEQKNIL                  R3 ; [+3]
       57 LOADNIL                          R2
       58 JUMP                             ; [+4]
       59 DUPTABLE                         R2 K8 [{"size"}]
       60 LENGTH                           R4 R3
       61 SETTABLEKS                       R4 R2 K7 ["size"]
       63 SETTABLEKS                       R2 R1 K5 ["data"]
       65 RETURN                           R1 1
       66 GETTABLEKS                       R1 R0 K0 ["type"]
       68 JUMPIFNOTEQKS                    R1 K10 ["resource"] ; [+5]
       70 GETUPVAL                         R1 0
       71 MOVE                             R2 R0
       72 CALL                             R1 1 1
       73 RETURN                           R1 1
       74 GETTABLEKS                       R1 R0 K0 ["type"]
       76 JUMPIFNOTEQKS                    R1 K11 ["resource_link"] ; [+23]
       78 DUPTABLE                         R1 K15 [{"type", "uri", "name", "description", "mimeType"}]
       79 GETTABLEKS                       R2 R0 K0 ["type"]
       81 SETTABLEKS                       R2 R1 K0 ["type"]
       83 GETTABLEKS                       R2 R0 K12 ["uri"]
       85 SETTABLEKS                       R2 R1 K12 ["uri"]
       87 GETTABLEKS                       R2 R0 K13 ["name"]
       89 SETTABLEKS                       R2 R1 K13 ["name"]
       91 GETTABLEKS                       R2 R0 K14 ["description"]
       93 SETTABLEKS                       R2 R1 K14 ["description"]
       95 GETTABLEKS                       R2 R0 K4 ["mimeType"]
       97 SETTABLEKS                       R2 R1 K4 ["mimeType"]
       99 RETURN                           R1 1
      100 DUPTABLE                         R1 K18 [{[1], ["error"] = "Unknown tool result content type"}]
      101 GETTABLEKS                       R3 R0 K0 ["type"]
      103 FASTCALL1                        TOSTRING R3 ; [+2]
      104 GETIMPORT                        R2 K20 [tostring]
      106 CALL                             R2 1 1
      107 SETTABLEKS                       R2 R1 K0 ["type"]
      109 RETURN                           R1 1

PROTO_10:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 GETUPVAL                         R8 1
        7 MOVE                             R9 R5
        8 CALL                             R8 1 1
        9 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       11 MOVE                             R7 R0
       12 GETIMPORT                        R6 K2 [table.insert]
       14 CALL                             R6 2 0
       15 FORGLOOP                         R1 2 ; [-10]
       17 GETUPVAL                         R1 2
       18 MOVE                             R3 R0
       19 NAMECALL                         R1 R1 K3 ["JSONEncode"]
       21 CALL                             R1 2 -1
       22 RETURN                           R1 -1

PROTO_11:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U1
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R1 K1 [pcall]
       11 CALL                             R1 1 2
       12 JUMPIF                           R1 ; [+13]
       13 GETUPVAL                         R3 1
       14 DUPTABLE                         R5 K5 [{["error"] = "Failed to encode tool result content", ["detail"]}]
       15 FASTCALL1                        TOSTRING R2 ; [+3]
       16 MOVE                             R7 R2
       17 GETIMPORT                        R6 K7 [tostring]
       19 CALL                             R6 1 1
       20 SETTABLEKS                       R6 R5 K4 ["detail"]
       22 NAMECALL                         R3 R3 K8 ["JSONEncode"]
       24 CALL                             R3 2 -1
       25 RETURN                           R3 -1
       26 LENGTH                           R3 R2
       27 LOADN                            R4 500
       28 JUMPIFNOTLT                      R4 R3 ; [+11]
       30 LOADN                            R5 1
       31 LOADN                            R6 500
       32 FASTCALL3                        STRING_SUB R2 R5 R6
       34 MOVE                             R4 R2
       35 GETIMPORT                        R3 K11 [string.sub]
       37 CALL                             R3 3 1
       38 LOADB                            R4 1
       39 RETURN                           R3 2
       40 RETURN                           R2 1

PROTO_12:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 GETIMPORT                        R1 K2 [string.gsub]
        6 MOVE                             R2 R0
        7 LOADK                            R3 K3 ["%s+"]
        8 LOADK                            R4 K4 [""]
        9 CALL                             R1 3 1
       10 GETIMPORT                        R2 K6 [string.match]
       12 MOVE                             R3 R1
       13 LOADK                            R4 K7 ["^[^,]+,(.+)$"]
       14 CALL                             R2 2 1
       15 JUMPIFNOT                        R2 ; [+1]
       16 MOVE                             R1 R2
       17 RETURN                           R1 1

PROTO_13:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 JUMP                             ; [+14]
        4 GETIMPORT                        R2 K2 [string.gsub]
        6 MOVE                             R3 R0
        7 LOADK                            R4 K3 ["%s+"]
        8 LOADK                            R5 K4 [""]
        9 CALL                             R2 3 1
       10 GETIMPORT                        R3 K6 [string.match]
       12 MOVE                             R4 R2
       13 LOADK                            R5 K7 ["^[^,]+,(.+)$"]
       14 CALL                             R3 2 1
       15 JUMPIFNOT                        R3 ; [+1]
       16 MOVE                             R2 R3
       17 MOVE                             R1 R2
       18 JUMPIFNOTEQKNIL                  R1 ; [+3]
       20 LOADN                            R2 0
       21 RETURN                           R2 1
       22 LOADN                            R2 0
       23 FASTCALL2K                       STRING_SUB R1 K8 ; [+5]
       25 MOVE                             R4 R1
       26 LOADK                            R5 K8 [-2]
       27 GETIMPORT                        R3 K10 [string.sub]
       29 CALL                             R3 2 1
       30 JUMPIFNOTEQKS                    R3 K11 ["=="] ; [+3]
       32 LOADN                            R2 2
       33 JUMP                             ; [+10]
       34 FASTCALL2K                       STRING_SUB R1 K12 ; [+5]
       36 MOVE                             R4 R1
       37 LOADK                            R5 K12 [-1]
       38 GETIMPORT                        R3 K10 [string.sub]
       40 CALL                             R3 2 1
       41 JUMPIFNOTEQKS                    R3 K13 ["="] ; [+2]
       43 LOADN                            R2 1
       44 LOADN                            R4 0
       45 LENGTH                           R9 R1
       46 MULK                             R8 R9 K15 [3]
       47 DIVK                             R7 R8 K14 [4]
       48 FASTCALL1                        MATH_FLOOR R7 ; [+2]
       49 GETIMPORT                        R6 K18 [math.floor]
       51 CALL                             R6 1 1
       52 SUB                              R5 R6 R2
       53 FASTCALL2                        MATH_MAX R4 R5 ; [+3]
       55 GETIMPORT                        R3 K20 [math.max]
       57 CALL                             R3 2 1
       58 RETURN                           R3 1

PROTO_14:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 DUPTABLE                         R1 K4 [{[1] = , ["toolResultImages"] = , ["toolResultContentItemCount"] = }]
        3 RETURN                           R1 1
        4 LOADN                            R1 0
        5 NEWTABLE                         R2 0 0
        7 MOVE                             R3 R0
        8 LOADNIL                          R4
        9 LOADNIL                          R5
       10 FORGPREP                         R3
       11 GETTABLEKS                       R8 R7 K5 ["type"]
       13 JUMPIFNOTEQKS                    R8 K6 ["text"] ; [+3]
       15 ADDK                             R1 R1 K7 [1]
       16 JUMP                             ; [+128]
       17 GETTABLEKS                       R8 R7 K5 ["type"]
       19 JUMPIFNOTEQKS                    R8 K8 ["image"] ; [+125]
       21 GETTABLEKS                       R9 R7 K9 ["data"]
       23 JUMPIFNOTEQKNIL                  R9 ; [+3]
       25 LOADNIL                          R8
       26 JUMP                             ; [+14]
       27 GETIMPORT                        R10 K12 [string.gsub]
       29 MOVE                             R11 R9
       30 LOADK                            R12 K13 ["%s+"]
       31 LOADK                            R13 K14 [""]
       32 CALL                             R10 3 1
       33 GETIMPORT                        R11 K16 [string.match]
       35 MOVE                             R12 R10
       36 LOADK                            R13 K17 ["^[^,]+,(.+)$"]
       37 CALL                             R11 2 1
       38 JUMPIFNOT                        R11 ; [+1]
       39 MOVE                             R10 R11
       40 MOVE                             R8 R10
       41 JUMPIFNOT                        R8 ; [+6]
       42 GETUPVAL                         R9 0
       43 GETTABLEKS                       R9 R9 K18 ["getPngOrJpegDimensionsFromBase64"]
       45 MOVE                             R10 R8
       46 CALL                             R9 1 1
       47 JUMP                             ; [+1]
       48 LOADNIL                          R9
       49 DUPTABLE                         R12 K24 [{"width", "height", "mimeType", "base64Characters", "byteSize"}]
       50 JUMPIFNOT                        R9 ; [+3]
       51 GETTABLEKS                       R13 R9 K19 ["width"]
       53 JUMP                             ; [+1]
       54 LOADNIL                          R13
       55 SETTABLEKS                       R13 R12 K19 ["width"]
       57 JUMPIFNOT                        R9 ; [+3]
       58 GETTABLEKS                       R13 R9 K20 ["height"]
       60 JUMP                             ; [+1]
       61 LOADNIL                          R13
       62 SETTABLEKS                       R13 R12 K20 ["height"]
       64 JUMPIFNOT                        R9 ; [+3]
       65 GETTABLEKS                       R13 R9 K21 ["mimeType"]
       67 JUMP                             ; [+2]
       68 GETTABLEKS                       R13 R7 K21 ["mimeType"]
       70 SETTABLEKS                       R13 R12 K21 ["mimeType"]
       72 JUMPIFNOT                        R8 ; [+2]
       73 LENGTH                           R13 R8
       74 JUMP                             ; [+1]
       75 LOADNIL                          R13
       76 SETTABLEKS                       R13 R12 K22 ["base64Characters"]
       78 JUMPIFNOTEQKNIL                  R8 ; [+3]
       80 LOADNIL                          R14
       81 JUMP                             ; [+14]
       82 GETIMPORT                        R15 K12 [string.gsub]
       84 MOVE                             R16 R8
       85 LOADK                            R17 K13 ["%s+"]
       86 LOADK                            R18 K14 [""]
       87 CALL                             R15 3 1
       88 GETIMPORT                        R16 K16 [string.match]
       90 MOVE                             R17 R15
       91 LOADK                            R18 K17 ["^[^,]+,(.+)$"]
       92 CALL                             R16 2 1
       93 JUMPIFNOT                        R16 ; [+1]
       94 MOVE                             R15 R16
       95 MOVE                             R14 R15
       96 JUMPIFNOTEQKNIL                  R14 ; [+3]
       98 LOADN                            R13 0
       99 JUMP                             ; [+37]
      100 LOADN                            R15 0
      101 FASTCALL2K                       STRING_SUB R14 K25 ; [+5]
      103 MOVE                             R17 R14
      104 LOADK                            R18 K25 [-2]
      105 GETIMPORT                        R16 K27 [string.sub]
      107 CALL                             R16 2 1
      108 JUMPIFNOTEQKS                    R16 K28 ["=="] ; [+3]
      110 LOADN                            R15 2
      111 JUMP                             ; [+10]
      112 FASTCALL2K                       STRING_SUB R14 K29 ; [+5]
      114 MOVE                             R17 R14
      115 LOADK                            R18 K29 [-1]
      116 GETIMPORT                        R16 K27 [string.sub]
      118 CALL                             R16 2 1
      119 JUMPIFNOTEQKS                    R16 K30 ["="] ; [+2]
      121 LOADN                            R15 1
      122 LOADN                            R17 0
      123 LENGTH                           R22 R14
      124 MULK                             R21 R22 K32 [3]
      125 DIVK                             R20 R21 K31 [4]
      126 FASTCALL1                        MATH_FLOOR R20 ; [+2]
      127 GETIMPORT                        R19 K35 [math.floor]
      129 CALL                             R19 1 1
      130 SUB                              R18 R19 R15
      131 FASTCALL2                        MATH_MAX R17 R18 ; [+3]
      133 GETIMPORT                        R16 K37 [math.max]
      135 CALL                             R16 2 1
      136 MOVE                             R13 R16
      137 SETTABLEKS                       R13 R12 K23 ["byteSize"]
      139 FASTCALL2                        TABLE_INSERT R2 R12 ; [+4]
      141 MOVE                             R11 R2
      142 GETIMPORT                        R10 K40 [table.insert]
      144 CALL                             R10 2 0
      145 FORGLOOP                         R3 2 ; [-135]
      147 DUPTABLE                         R3 K41 [{"toolResultTextContentCount", "toolResultImages", "toolResultContentItemCount"}]
      148 SETTABLEKS                       R1 R3 K0 ["toolResultTextContentCount"]
      150 JUMPIFNOTEQKNIL                  R2 ; [+3]
      152 LOADNIL                          R4
      153 JUMP                             ; [+11]
      154 NEWCLOSURE                       R6 P0
      155 CAPTURE                          UPVAL U1
      156 CAPTURE                          VAL R2
      157 FASTPCALL                        pcall 1 ; [+2]
      158 GETIMPORT                        R5 K43 [pcall]
      160 CALL                             R5 1 2
      161 JUMPIF                           R5 ; [+2]
      162 LOADNIL                          R4
      163 JUMP                             ; [+1]
      164 MOVE                             R4 R6
      165 SETTABLEKS                       R4 R3 K2 ["toolResultImages"]
      167 LENGTH                           R4 R0
      168 SETTABLEKS                       R4 R3 K3 ["toolResultContentItemCount"]
      170 RETURN                           R3 1

PROTO_15:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["StandardizedFields"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 FASTCALL2                        TABLE_INSERT R0 R5 ; [+5]
       10 MOVE                             R7 R0
       11 MOVE                             R8 R5
       12 GETIMPORT                        R6 K3 [table.insert]
       14 CALL                             R6 2 0
       15 FORGLOOP                         R1 2 ; [-8]
       17 RETURN                           R0 1

PROTO_16:
        0 LOADK                            R1 K0 ["StudioAssistant%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_17:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["Backends"]
        5 GETTABLEKS                       R3 R3 K1 ["EventIngest"]
        7 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
        9 MOVE                             R2 R0
       10 GETIMPORT                        R1 K4 [table.insert]
       12 CALL                             R1 2 0
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K0 ["Backends"]
       16 GETTABLEKS                       R3 R3 K5 ["Points"]
       18 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
       20 MOVE                             R2 R0
       21 GETIMPORT                        R1 K4 [table.insert]
       23 CALL                             R1 2 0
       24 RETURN                           R0 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["assign"]
        3 MOVE                             R2 R0
        4 DUPTABLE                         R3 K2 [{"timestampMilliseconds"}]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K3 ["getTimestampMilliseconds"]
        8 CALL                             R4 0 1
        9 SETTABLEKS                       R4 R3 K1 ["timestampMilliseconds"]
       11 CALL                             R1 2 -1
       12 RETURN                           R1 -1

PROTO_19:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["get"]
        3 CALL                             R0 1 1
        4 JUMPIFNOTEQKNIL                  R0 ; [+3]
        6 LOADNIL                          R1
        7 RETURN                           R1 1
        8 GETUPVAL                         R2 1
        9 GETTABLE                         R1 R0 R2
       10 JUMPIFNOTEQKNIL                  R1 ; [+3]
       12 GETTABLEKS                       R1 R0 K1 ["generatedExperimentVariantDistributionVariable"]
       14 JUMPIFNOTEQKNIL                  R1 ; [+3]
       16 LOADNIL                          R2
       17 RETURN                           R2 1
       18 FASTCALL1                        TOSTRING R1 ; [+3]
       19 MOVE                             R3 R1
       20 GETIMPORT                        R2 K3 [tostring]
       22 CALL                             R2 1 1
       23 RETURN                           R2 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+2]
        3 LOADK                            R0 K0 ["Remote"]
        4 RETURN                           R0 1
        5 LOADK                            R0 K1 ["Local"]
        6 RETURN                           R0 1

PROTO_21:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["join"]
        3 MOVE                             R2 R0
        4 DUPTABLE                         R3 K4 [{"experimentationGroup", "featureTag", "buildParityUX"}]
        5 GETUPVAL                         R5 1
        6 NAMECALL                         R5 R5 K5 ["get"]
        8 CALL                             R5 1 1
        9 JUMPIFNOTEQKNIL                  R5 ; [+3]
       11 LOADNIL                          R4
       12 JUMP                             ; [+16]
       13 GETUPVAL                         R7 2
       14 GETTABLE                         R6 R5 R7
       15 JUMPIFNOTEQKNIL                  R6 ; [+3]
       17 GETTABLEKS                       R6 R5 K6 ["generatedExperimentVariantDistributionVariable"]
       19 JUMPIFNOTEQKNIL                  R6 ; [+3]
       21 LOADNIL                          R4
       22 JUMP                             ; [+6]
       23 FASTCALL1                        TOSTRING R6 ; [+3]
       24 MOVE                             R8 R6
       25 GETIMPORT                        R7 K8 [tostring]
       27 CALL                             R7 1 1
       28 MOVE                             R4 R7
       29 SETTABLEKS                       R4 R3 K1 ["experimentationGroup"]
       31 GETUPVAL                         R5 3
       32 CALL                             R5 0 1
       33 JUMPIFNOT                        R5 ; [+2]
       34 LOADK                            R4 K9 ["Remote"]
       35 JUMP                             ; [+1]
       36 LOADK                            R4 K10 ["Local"]
       37 SETTABLEKS                       R4 R3 K2 ["featureTag"]
       39 GETUPVAL                         R5 4
       40 CALL                             R5 0 -1
       41 FASTCALL                         TOSTRING ; [+2]
       42 GETIMPORT                        R4 K8 [tostring]
       44 CALL                             R4 -1 1
       45 SETTABLEKS                       R4 R3 K3 ["buildParityUX"]
       47 CALL                             R1 2 -1
       48 RETURN                           R1 -1

PROTO_22:
        0 NEWTABLE                         R1 2 0
        2 DUPTABLE                         R2 K9 [{[1], ["conversationId"], ["threadId"], ["acpSessionId"], ["message"], ["attachments"], ["assistantMode"], ["role"] = "MCPUser"}]
        3 GETTABLEKS                       R3 R0 K10 ["messageGuid"]
        5 SETTABLEKS                       R3 R2 K0 ["requestId"]
        7 GETTABLEKS                       R3 R0 K11 ["sessionId"]
        9 SETTABLEKS                       R3 R2 K1 ["conversationId"]
       11 GETTABLEKS                       R3 R0 K2 ["threadId"]
       13 SETTABLEKS                       R3 R2 K2 ["threadId"]
       15 GETTABLEKS                       R3 R0 K3 ["acpSessionId"]
       17 SETTABLEKS                       R3 R2 K3 ["acpSessionId"]
       19 GETTABLEKS                       R3 R0 K4 ["message"]
       21 SETTABLEKS                       R3 R2 K4 ["message"]
       23 GETTABLEKS                       R3 R0 K5 ["attachments"]
       25 SETTABLEKS                       R3 R2 K5 ["attachments"]
       27 GETTABLEKS                       R3 R0 K6 ["assistantMode"]
       29 SETTABLEKS                       R3 R2 K6 ["assistantMode"]
       31 GETTABLEKS                       R3 R0 K12 ["model"]
       33 SETTABLEKS                       R3 R2 K12 ["model"]
       35 GETUPVAL                         R4 0
       36 NAMECALL                         R4 R4 K13 ["get"]
       38 CALL                             R4 1 1
       39 JUMPIFNOTEQKNIL                  R4 ; [+3]
       41 LOADNIL                          R3
       42 JUMP                             ; [+16]
       43 GETUPVAL                         R6 1
       44 GETTABLE                         R5 R4 R6
       45 JUMPIFNOTEQKNIL                  R5 ; [+3]
       47 GETTABLEKS                       R5 R4 K14 ["generatedExperimentVariantDistributionVariable"]
       49 JUMPIFNOTEQKNIL                  R5 ; [+3]
       51 LOADNIL                          R3
       52 JUMP                             ; [+6]
       53 FASTCALL1                        TOSTRING R5 ; [+3]
       54 MOVE                             R7 R5
       55 GETIMPORT                        R6 K16 [tostring]
       57 CALL                             R6 1 1
       58 MOVE                             R3 R6
       59 SETTABLEKS                       R3 R2 K17 ["experimentGroup"]
       61 GETUPVAL                         R3 2
       62 CALL                             R3 0 1
       63 JUMPIFNOT                        R3 ; [+20]
       64 GETUPVAL                         R3 3
       65 GETTABLEKS                       R3 R3 K18 ["FFlagAssistantCreditMeteringTelemetry"]
       67 JUMPIFNOT                        R3 ; [+16]
       68 GETTABLEKS                       R3 R0 K19 ["additionalUsageEnabled"]
       70 SETTABLEKS                       R3 R1 K19 ["additionalUsageEnabled"]
       72 GETTABLEKS                       R3 R0 K20 ["dailyLimitSet"]
       74 SETTABLEKS                       R3 R1 K20 ["dailyLimitSet"]
       76 GETTABLEKS                       R3 R0 K19 ["additionalUsageEnabled"]
       78 SETTABLEKS                       R3 R2 K19 ["additionalUsageEnabled"]
       80 GETTABLEKS                       R3 R0 K20 ["dailyLimitSet"]
       82 SETTABLEKS                       R3 R2 K20 ["dailyLimitSet"]
       84 GETUPVAL                         R3 4
       85 GETTABLEKS                       R3 R3 K21 ["logCounter"]
       87 GETUPVAL                         R4 5
       88 LOADN                            R5 1
       89 DUPTABLE                         R6 K23 [{"customFields"}]
       90 GETUPVAL                         R7 6
       91 MOVE                             R8 R1
       92 CALL                             R7 1 1
       93 SETTABLEKS                       R7 R6 K22 ["customFields"]
       95 CALL                             R3 3 0
       96 GETUPVAL                         R3 7
       97 GETTABLEKS                       R3 R3 K24 ["assign"]
       99 MOVE                             R4 R2
      100 DUPTABLE                         R5 K26 [{"timestampMilliseconds"}]
      101 GETUPVAL                         R6 8
      102 GETTABLEKS                       R6 R6 K27 ["getTimestampMilliseconds"]
      104 CALL                             R6 0 1
      105 SETTABLEKS                       R6 R5 K25 ["timestampMilliseconds"]
      107 CALL                             R3 2 1
      108 GETUPVAL                         R4 4
      109 GETTABLEKS                       R4 R4 K28 ["logEvent"]
      111 GETUPVAL                         R5 9
      112 DUPTABLE                         R6 K30 [{"customFields", "standardizedFields"}]
      113 SETTABLEKS                       R3 R6 K22 ["customFields"]
      115 NEWTABLE                         R7 0 0
      117 GETUPVAL                         R8 10
      118 GETTABLEKS                       R8 R8 K31 ["StandardizedFields"]
      120 LOADNIL                          R9
      121 LOADNIL                          R10
      122 FORGPREP                         R8
      123 FASTCALL2                        TABLE_INSERT R7 R12 ; [+5]
      125 MOVE                             R14 R7
      126 MOVE                             R15 R12
      127 GETIMPORT                        R13 K34 [table.insert]
      129 CALL                             R13 2 0
      130 FORGLOOP                         R8 2 ; [-8]
      132 SETTABLEKS                       R7 R6 K29 ["standardizedFields"]
      134 CALL                             R4 2 0
      135 GETUPVAL                         R4 11
      136 JUMPIFNOT                        R4 ; [+10]
      137 GETUPVAL                         R4 11
      138 LOADK                            R6 K35 ["user_message_sent"]
      139 DUPTABLE                         R7 K36 [{"requestId"}]
      140 GETTABLEKS                       R8 R0 K10 ["messageGuid"]
      142 SETTABLEKS                       R8 R7 K0 ["requestId"]
      144 NAMECALL                         R4 R4 K37 ["LogEventAsync"]
      146 CALL                             R4 3 0
      147 RETURN                           R0 0

PROTO_23:
        0 DUPTABLE                         R2 K8 [{[1], ["conversationId"], ["threadId"], ["acpSessionId"], ["message"], ["role"] = "MCPAssistant", ["experimentGroup"]}]
        1 GETTABLEKS                       R3 R0 K9 ["messageGuid"]
        3 SETTABLEKS                       R3 R2 K0 ["requestId"]
        5 GETTABLEKS                       R3 R0 K10 ["sessionId"]
        7 SETTABLEKS                       R3 R2 K1 ["conversationId"]
        9 GETTABLEKS                       R3 R0 K2 ["threadId"]
       11 SETTABLEKS                       R3 R2 K2 ["threadId"]
       13 GETTABLEKS                       R3 R0 K3 ["acpSessionId"]
       15 SETTABLEKS                       R3 R2 K3 ["acpSessionId"]
       17 GETTABLEKS                       R3 R0 K4 ["message"]
       19 SETTABLEKS                       R3 R2 K4 ["message"]
       21 GETUPVAL                         R4 0
       22 NAMECALL                         R4 R4 K11 ["get"]
       24 CALL                             R4 1 1
       25 JUMPIFNOTEQKNIL                  R4 ; [+3]
       27 LOADNIL                          R3
       28 JUMP                             ; [+16]
       29 GETUPVAL                         R6 1
       30 GETTABLE                         R5 R4 R6
       31 JUMPIFNOTEQKNIL                  R5 ; [+3]
       33 GETTABLEKS                       R5 R4 K12 ["generatedExperimentVariantDistributionVariable"]
       35 JUMPIFNOTEQKNIL                  R5 ; [+3]
       37 LOADNIL                          R3
       38 JUMP                             ; [+6]
       39 FASTCALL1                        TOSTRING R5 ; [+3]
       40 MOVE                             R7 R5
       41 GETIMPORT                        R6 K14 [tostring]
       43 CALL                             R6 1 1
       44 MOVE                             R3 R6
       45 SETTABLEKS                       R3 R2 K7 ["experimentGroup"]
       47 GETUPVAL                         R3 2
       48 GETTABLEKS                       R3 R3 K15 ["assign"]
       50 MOVE                             R4 R2
       51 DUPTABLE                         R5 K17 [{"timestampMilliseconds"}]
       52 GETUPVAL                         R6 3
       53 GETTABLEKS                       R6 R6 K18 ["getTimestampMilliseconds"]
       55 CALL                             R6 0 1
       56 SETTABLEKS                       R6 R5 K16 ["timestampMilliseconds"]
       58 CALL                             R3 2 1
       59 MOVE                             R1 R3
       60 GETUPVAL                         R2 4
       61 GETTABLEKS                       R2 R2 K19 ["logEvent"]
       63 GETUPVAL                         R3 5
       64 DUPTABLE                         R4 K22 [{"customFields", "standardizedFields"}]
       65 SETTABLEKS                       R1 R4 K20 ["customFields"]
       67 NEWTABLE                         R5 0 0
       69 GETUPVAL                         R6 6
       70 GETTABLEKS                       R6 R6 K23 ["StandardizedFields"]
       72 LOADNIL                          R7
       73 LOADNIL                          R8
       74 FORGPREP                         R6
       75 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       77 MOVE                             R12 R5
       78 MOVE                             R13 R10
       79 GETIMPORT                        R11 K26 [table.insert]
       81 CALL                             R11 2 0
       82 FORGLOOP                         R6 2 ; [-8]
       84 SETTABLEKS                       R5 R4 K21 ["standardizedFields"]
       86 CALL                             R2 2 0
       87 RETURN                           R0 0

PROTO_24:
        0 DUPTABLE                         R2 K1 [{"provider"}]
        1 SETTABLEKS                       R0 R2 K0 ["provider"]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K2 ["assign"]
        6 MOVE                             R4 R2
        7 DUPTABLE                         R5 K4 [{"timestampMilliseconds"}]
        8 GETUPVAL                         R6 1
        9 GETTABLEKS                       R6 R6 K5 ["getTimestampMilliseconds"]
       11 CALL                             R6 0 1
       12 SETTABLEKS                       R6 R5 K3 ["timestampMilliseconds"]
       14 CALL                             R3 2 1
       15 MOVE                             R1 R3
       16 GETUPVAL                         R2 2
       17 GETTABLEKS                       R2 R2 K6 ["logEvent"]
       19 GETUPVAL                         R3 3
       20 DUPTABLE                         R4 K9 [{"customFields", "standardizedFields"}]
       21 SETTABLEKS                       R1 R4 K7 ["customFields"]
       23 NEWTABLE                         R5 0 0
       25 GETUPVAL                         R6 4
       26 GETTABLEKS                       R6 R6 K10 ["StandardizedFields"]
       28 LOADNIL                          R7
       29 LOADNIL                          R8
       30 FORGPREP                         R6
       31 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       33 MOVE                             R12 R5
       34 MOVE                             R13 R10
       35 GETIMPORT                        R11 K13 [table.insert]
       37 CALL                             R11 2 0
       38 FORGLOOP                         R6 2 ; [-8]
       40 SETTABLEKS                       R5 R4 K8 ["standardizedFields"]
       42 CALL                             R2 2 0
       43 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["logCounter"]
        3 GETUPVAL                         R3 1
        4 LOADN                            R4 1
        5 DUPTABLE                         R5 K2 [{"customFields"}]
        6 GETUPVAL                         R6 2
        7 DUPTABLE                         R7 K4 [{"errorType"}]
        8 SETTABLEKS                       R0 R7 K3 ["errorType"]
       10 CALL                             R6 1 1
       11 SETTABLEKS                       R6 R5 K1 ["customFields"]
       13 CALL                             R2 3 0
       14 DUPTABLE                         R3 K9 [{"requestId", "conversationId", "threadId", "acpSessionId", "errorType"}]
       15 MOVE                             R4 R1
       16 JUMPIFNOT                        R4 ; [+2]
       17 GETTABLEKS                       R4 R1 K5 ["requestId"]
       19 SETTABLEKS                       R4 R3 K5 ["requestId"]
       21 MOVE                             R4 R1
       22 JUMPIFNOT                        R4 ; [+2]
       23 GETTABLEKS                       R4 R1 K6 ["conversationId"]
       25 SETTABLEKS                       R4 R3 K6 ["conversationId"]
       27 MOVE                             R4 R1
       28 JUMPIFNOT                        R4 ; [+2]
       29 GETTABLEKS                       R4 R1 K7 ["threadId"]
       31 SETTABLEKS                       R4 R3 K7 ["threadId"]
       33 MOVE                             R4 R1
       34 JUMPIFNOT                        R4 ; [+2]
       35 GETTABLEKS                       R4 R1 K8 ["acpSessionId"]
       37 SETTABLEKS                       R4 R3 K8 ["acpSessionId"]
       39 SETTABLEKS                       R0 R3 K3 ["errorType"]
       41 GETUPVAL                         R4 3
       42 GETTABLEKS                       R4 R4 K10 ["assign"]
       44 MOVE                             R5 R3
       45 DUPTABLE                         R6 K12 [{"timestampMilliseconds"}]
       46 GETUPVAL                         R7 4
       47 GETTABLEKS                       R7 R7 K13 ["getTimestampMilliseconds"]
       49 CALL                             R7 0 1
       50 SETTABLEKS                       R7 R6 K11 ["timestampMilliseconds"]
       52 CALL                             R4 2 1
       53 MOVE                             R2 R4
       54 GETUPVAL                         R3 0
       55 GETTABLEKS                       R3 R3 K14 ["logEvent"]
       57 GETUPVAL                         R4 5
       58 DUPTABLE                         R5 K16 [{"customFields", "standardizedFields"}]
       59 SETTABLEKS                       R2 R5 K1 ["customFields"]
       61 NEWTABLE                         R6 0 0
       63 GETUPVAL                         R7 6
       64 GETTABLEKS                       R7 R7 K17 ["StandardizedFields"]
       66 LOADNIL                          R8
       67 LOADNIL                          R9
       68 FORGPREP                         R7
       69 FASTCALL2                        TABLE_INSERT R6 R11 ; [+5]
       71 MOVE                             R13 R6
       72 MOVE                             R14 R11
       73 GETIMPORT                        R12 K20 [table.insert]
       75 CALL                             R12 2 0
       76 FORGLOOP                         R7 2 ; [-8]
       78 SETTABLEKS                       R6 R5 K15 ["standardizedFields"]
       80 CALL                             R3 2 0
       81 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 NEWTABLE                         R6 0 0
        9 CALL                             R5 1 1
       10 SETTABLEKS                       R5 R4 K1 ["customFields"]
       12 CALL                             R1 3 0
       13 DUPTABLE                         R2 K7 [{"requestId", "conversationId", "feedbackCategory", "feedbackMessage"}]
       14 GETTABLEKS                       R3 R0 K8 ["messageGuid"]
       16 SETTABLEKS                       R3 R2 K3 ["requestId"]
       18 GETTABLEKS                       R3 R0 K9 ["sessionId"]
       20 SETTABLEKS                       R3 R2 K4 ["conversationId"]
       22 GETTABLEKS                       R3 R0 K5 ["feedbackCategory"]
       24 SETTABLEKS                       R3 R2 K5 ["feedbackCategory"]
       26 GETTABLEKS                       R3 R0 K6 ["feedbackMessage"]
       28 SETTABLEKS                       R3 R2 K6 ["feedbackMessage"]
       30 GETUPVAL                         R3 3
       31 GETTABLEKS                       R3 R3 K10 ["assign"]
       33 MOVE                             R4 R2
       34 DUPTABLE                         R5 K12 [{"timestampMilliseconds"}]
       35 GETUPVAL                         R6 4
       36 GETTABLEKS                       R6 R6 K13 ["getTimestampMilliseconds"]
       38 CALL                             R6 0 1
       39 SETTABLEKS                       R6 R5 K11 ["timestampMilliseconds"]
       41 CALL                             R3 2 1
       42 MOVE                             R1 R3
       43 GETUPVAL                         R2 0
       44 GETTABLEKS                       R2 R2 K14 ["logEvent"]
       46 GETUPVAL                         R3 5
       47 DUPTABLE                         R4 K16 [{"customFields", "standardizedFields"}]
       48 SETTABLEKS                       R1 R4 K1 ["customFields"]
       50 NEWTABLE                         R5 0 0
       52 GETUPVAL                         R6 6
       53 GETTABLEKS                       R6 R6 K17 ["StandardizedFields"]
       55 LOADNIL                          R7
       56 LOADNIL                          R8
       57 FORGPREP                         R6
       58 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       60 MOVE                             R12 R5
       61 MOVE                             R13 R10
       62 GETIMPORT                        R11 K20 [table.insert]
       64 CALL                             R11 2 0
       65 FORGLOOP                         R6 2 ; [-8]
       67 SETTABLEKS                       R5 R4 K15 ["standardizedFields"]
       69 CALL                             R2 2 0
       70 GETUPVAL                         R2 7
       71 JUMPIFNOT                        R2 ; [+10]
       72 GETUPVAL                         R2 7
       73 LOADK                            R4 K21 ["thumbs_up"]
       74 DUPTABLE                         R5 K22 [{"requestId"}]
       75 GETTABLEKS                       R6 R0 K8 ["messageGuid"]
       77 SETTABLEKS                       R6 R5 K3 ["requestId"]
       79 NAMECALL                         R2 R2 K23 ["LogEventAsync"]
       81 CALL                             R2 3 0
       82 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 NEWTABLE                         R6 0 0
        9 CALL                             R5 1 1
       10 SETTABLEKS                       R5 R4 K1 ["customFields"]
       12 CALL                             R1 3 0
       13 DUPTABLE                         R2 K7 [{"requestId", "conversationId", "feedbackCategory", "feedbackMessage"}]
       14 GETTABLEKS                       R3 R0 K8 ["messageGuid"]
       16 SETTABLEKS                       R3 R2 K3 ["requestId"]
       18 GETTABLEKS                       R3 R0 K9 ["sessionId"]
       20 SETTABLEKS                       R3 R2 K4 ["conversationId"]
       22 GETTABLEKS                       R3 R0 K5 ["feedbackCategory"]
       24 SETTABLEKS                       R3 R2 K5 ["feedbackCategory"]
       26 GETTABLEKS                       R3 R0 K6 ["feedbackMessage"]
       28 SETTABLEKS                       R3 R2 K6 ["feedbackMessage"]
       30 GETUPVAL                         R3 3
       31 GETTABLEKS                       R3 R3 K10 ["assign"]
       33 MOVE                             R4 R2
       34 DUPTABLE                         R5 K12 [{"timestampMilliseconds"}]
       35 GETUPVAL                         R6 4
       36 GETTABLEKS                       R6 R6 K13 ["getTimestampMilliseconds"]
       38 CALL                             R6 0 1
       39 SETTABLEKS                       R6 R5 K11 ["timestampMilliseconds"]
       41 CALL                             R3 2 1
       42 MOVE                             R1 R3
       43 GETUPVAL                         R2 0
       44 GETTABLEKS                       R2 R2 K14 ["logEvent"]
       46 GETUPVAL                         R3 5
       47 DUPTABLE                         R4 K16 [{"customFields", "standardizedFields"}]
       48 SETTABLEKS                       R1 R4 K1 ["customFields"]
       50 NEWTABLE                         R5 0 0
       52 GETUPVAL                         R6 6
       53 GETTABLEKS                       R6 R6 K17 ["StandardizedFields"]
       55 LOADNIL                          R7
       56 LOADNIL                          R8
       57 FORGPREP                         R6
       58 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       60 MOVE                             R12 R5
       61 MOVE                             R13 R10
       62 GETIMPORT                        R11 K20 [table.insert]
       64 CALL                             R11 2 0
       65 FORGLOOP                         R6 2 ; [-8]
       67 SETTABLEKS                       R5 R4 K15 ["standardizedFields"]
       69 CALL                             R2 2 0
       70 GETUPVAL                         R2 7
       71 JUMPIFNOT                        R2 ; [+10]
       72 GETUPVAL                         R2 7
       73 LOADK                            R4 K21 ["thumbs_down"]
       74 DUPTABLE                         R5 K22 [{"requestId"}]
       75 GETTABLEKS                       R6 R0 K8 ["messageGuid"]
       77 SETTABLEKS                       R6 R5 K3 ["requestId"]
       79 NAMECALL                         R2 R2 K23 ["LogEventAsync"]
       81 CALL                             R2 3 0
       82 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logStat"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 NEWTABLE                         R6 0 0
        9 CALL                             R5 1 1
       10 SETTABLEKS                       R5 R4 K1 ["customFields"]
       12 CALL                             R1 3 0
       13 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["logCounter"]
        3 GETUPVAL                         R1 1
        4 LOADN                            R2 1
        5 DUPTABLE                         R3 K2 [{"customFields"}]
        6 GETUPVAL                         R4 2
        7 NEWTABLE                         R5 0 0
        9 CALL                             R4 1 1
       10 SETTABLEKS                       R4 R3 K1 ["customFields"]
       12 CALL                             R0 3 0
       13 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"customFields"}]
        5 DUPTABLE                         R4 K4 [{"markdown"}]
        6 SETTABLEKS                       R0 R4 K3 ["markdown"]
        8 SETTABLEKS                       R4 R3 K1 ["customFields"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_31:
        0 DUPTABLE                         R2 K2 [{"requestId", "conversationId"}]
        1 GETTABLEKS                       R3 R0 K3 ["messageGuid"]
        3 SETTABLEKS                       R3 R2 K0 ["requestId"]
        5 GETTABLEKS                       R3 R0 K4 ["sessionId"]
        7 SETTABLEKS                       R3 R2 K1 ["conversationId"]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K5 ["assign"]
       12 MOVE                             R4 R2
       13 DUPTABLE                         R5 K7 [{"timestampMilliseconds"}]
       14 GETUPVAL                         R6 1
       15 GETTABLEKS                       R6 R6 K8 ["getTimestampMilliseconds"]
       17 CALL                             R6 0 1
       18 SETTABLEKS                       R6 R5 K6 ["timestampMilliseconds"]
       20 CALL                             R3 2 1
       21 MOVE                             R1 R3
       22 GETUPVAL                         R2 2
       23 GETTABLEKS                       R2 R2 K9 ["logEvent"]
       25 GETUPVAL                         R3 3
       26 DUPTABLE                         R4 K12 [{"customFields", "standardizedFields"}]
       27 SETTABLEKS                       R1 R4 K10 ["customFields"]
       29 NEWTABLE                         R5 0 0
       31 GETUPVAL                         R6 4
       32 GETTABLEKS                       R6 R6 K13 ["StandardizedFields"]
       34 LOADNIL                          R7
       35 LOADNIL                          R8
       36 FORGPREP                         R6
       37 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       39 MOVE                             R12 R5
       40 MOVE                             R13 R10
       41 GETIMPORT                        R11 K16 [table.insert]
       43 CALL                             R11 2 0
       44 FORGLOOP                         R6 2 ; [-8]
       46 SETTABLEKS                       R5 R4 K11 ["standardizedFields"]
       48 CALL                             R2 2 0
       49 GETUPVAL                         R2 5
       50 JUMPIFNOT                        R2 ; [+10]
       51 GETUPVAL                         R2 5
       52 LOADK                            R4 K17 ["retry"]
       53 DUPTABLE                         R5 K18 [{"requestId"}]
       54 GETTABLEKS                       R6 R0 K3 ["messageGuid"]
       56 SETTABLEKS                       R6 R5 K0 ["requestId"]
       58 NAMECALL                         R2 R2 K19 ["LogEventAsync"]
       60 CALL                             R2 3 0
       61 RETURN                           R0 0

PROTO_32:
        0 DUPTABLE                         R2 K2 [{"requestId", "conversationId"}]
        1 GETTABLEKS                       R3 R0 K3 ["messageGuid"]
        3 SETTABLEKS                       R3 R2 K0 ["requestId"]
        5 GETTABLEKS                       R3 R0 K4 ["sessionId"]
        7 SETTABLEKS                       R3 R2 K1 ["conversationId"]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K5 ["assign"]
       12 MOVE                             R4 R2
       13 DUPTABLE                         R5 K7 [{"timestampMilliseconds"}]
       14 GETUPVAL                         R6 1
       15 GETTABLEKS                       R6 R6 K8 ["getTimestampMilliseconds"]
       17 CALL                             R6 0 1
       18 SETTABLEKS                       R6 R5 K6 ["timestampMilliseconds"]
       20 CALL                             R3 2 1
       21 MOVE                             R1 R3
       22 GETUPVAL                         R2 2
       23 GETTABLEKS                       R2 R2 K9 ["logEvent"]
       25 GETUPVAL                         R3 3
       26 DUPTABLE                         R4 K12 [{"customFields", "standardizedFields"}]
       27 SETTABLEKS                       R1 R4 K10 ["customFields"]
       29 NEWTABLE                         R5 0 0
       31 GETUPVAL                         R6 4
       32 GETTABLEKS                       R6 R6 K13 ["StandardizedFields"]
       34 LOADNIL                          R7
       35 LOADNIL                          R8
       36 FORGPREP                         R6
       37 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       39 MOVE                             R12 R5
       40 MOVE                             R13 R10
       41 GETIMPORT                        R11 K16 [table.insert]
       43 CALL                             R11 2 0
       44 FORGLOOP                         R6 2 ; [-8]
       46 SETTABLEKS                       R5 R4 K11 ["standardizedFields"]
       48 CALL                             R2 2 0
       49 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K11 [{"toolName", "isStudioTool", "serverName", "clientName", "isThirdPartyRequest", "isSlashCommand", "assistantMode", "currentSubagent"}]
        8 GETTABLEKS                       R7 R0 K3 ["toolName"]
       10 SETTABLEKS                       R7 R6 K3 ["toolName"]
       12 GETTABLEKS                       R7 R0 K4 ["isStudioTool"]
       14 SETTABLEKS                       R7 R6 K4 ["isStudioTool"]
       16 GETTABLEKS                       R7 R0 K5 ["serverName"]
       18 SETTABLEKS                       R7 R6 K5 ["serverName"]
       20 GETTABLEKS                       R7 R0 K6 ["clientName"]
       22 SETTABLEKS                       R7 R6 K6 ["clientName"]
       24 GETTABLEKS                       R7 R0 K7 ["isThirdPartyRequest"]
       26 SETTABLEKS                       R7 R6 K7 ["isThirdPartyRequest"]
       28 GETTABLEKS                       R7 R0 K8 ["isSlashCommand"]
       30 SETTABLEKS                       R7 R6 K8 ["isSlashCommand"]
       32 GETTABLEKS                       R7 R0 K9 ["assistantMode"]
       34 SETTABLEKS                       R7 R6 K9 ["assistantMode"]
       36 GETTABLEKS                       R7 R0 K10 ["currentSubagent"]
       38 SETTABLEKS                       R7 R6 K10 ["currentSubagent"]
       40 CALL                             R5 1 1
       41 SETTABLEKS                       R5 R4 K1 ["customFields"]
       43 CALL                             R1 3 0
       44 DUPTABLE                         R2 K20 [{"requestId", "conversationId", "toolId", "toolName", "toolType", "isStudioTool", "serverName", "clientName", "isThirdPartyRequest", "isSlashCommand", "assistantMode", "currentSubagent", "parentMessageGuid", "parentToolId", "experimentGroup", "unifiedActivitySessionId"}]
       45 GETTABLEKS                       R3 R0 K21 ["messageGuid"]
       47 SETTABLEKS                       R3 R2 K12 ["requestId"]
       49 GETTABLEKS                       R3 R0 K22 ["sessionId"]
       51 SETTABLEKS                       R3 R2 K13 ["conversationId"]
       53 GETTABLEKS                       R3 R0 K14 ["toolId"]
       55 SETTABLEKS                       R3 R2 K14 ["toolId"]
       57 GETTABLEKS                       R3 R0 K3 ["toolName"]
       59 SETTABLEKS                       R3 R2 K3 ["toolName"]
       61 GETTABLEKS                       R3 R0 K3 ["toolName"]
       63 SETTABLEKS                       R3 R2 K15 ["toolType"]
       65 GETTABLEKS                       R3 R0 K4 ["isStudioTool"]
       67 SETTABLEKS                       R3 R2 K4 ["isStudioTool"]
       69 GETTABLEKS                       R3 R0 K5 ["serverName"]
       71 SETTABLEKS                       R3 R2 K5 ["serverName"]
       73 GETTABLEKS                       R3 R0 K6 ["clientName"]
       75 SETTABLEKS                       R3 R2 K6 ["clientName"]
       77 GETTABLEKS                       R3 R0 K7 ["isThirdPartyRequest"]
       79 SETTABLEKS                       R3 R2 K7 ["isThirdPartyRequest"]
       81 GETTABLEKS                       R3 R0 K8 ["isSlashCommand"]
       83 SETTABLEKS                       R3 R2 K8 ["isSlashCommand"]
       85 GETTABLEKS                       R3 R0 K9 ["assistantMode"]
       87 SETTABLEKS                       R3 R2 K9 ["assistantMode"]
       89 GETTABLEKS                       R3 R0 K10 ["currentSubagent"]
       91 SETTABLEKS                       R3 R2 K10 ["currentSubagent"]
       93 GETTABLEKS                       R3 R0 K16 ["parentMessageGuid"]
       95 SETTABLEKS                       R3 R2 K16 ["parentMessageGuid"]
       97 GETTABLEKS                       R3 R0 K17 ["parentToolId"]
       99 SETTABLEKS                       R3 R2 K17 ["parentToolId"]
      101 GETUPVAL                         R4 3
      102 NAMECALL                         R4 R4 K23 ["get"]
      104 CALL                             R4 1 1
      105 JUMPIFNOTEQKNIL                  R4 ; [+3]
      107 LOADNIL                          R3
      108 JUMP                             ; [+16]
      109 GETUPVAL                         R6 4
      110 GETTABLE                         R5 R4 R6
      111 JUMPIFNOTEQKNIL                  R5 ; [+3]
      113 GETTABLEKS                       R5 R4 K24 ["generatedExperimentVariantDistributionVariable"]
      115 JUMPIFNOTEQKNIL                  R5 ; [+3]
      117 LOADNIL                          R3
      118 JUMP                             ; [+6]
      119 FASTCALL1                        TOSTRING R5 ; [+3]
      120 MOVE                             R7 R5
      121 GETIMPORT                        R6 K26 [tostring]
      123 CALL                             R6 1 1
      124 MOVE                             R3 R6
      125 SETTABLEKS                       R3 R2 K18 ["experimentGroup"]
      127 GETTABLEKS                       R3 R0 K19 ["unifiedActivitySessionId"]
      129 SETTABLEKS                       R3 R2 K19 ["unifiedActivitySessionId"]
      131 GETUPVAL                         R3 5
      132 GETTABLEKS                       R3 R3 K27 ["assign"]
      134 MOVE                             R4 R2
      135 DUPTABLE                         R5 K29 [{"timestampMilliseconds"}]
      136 GETUPVAL                         R6 6
      137 GETTABLEKS                       R6 R6 K30 ["getTimestampMilliseconds"]
      139 CALL                             R6 0 1
      140 SETTABLEKS                       R6 R5 K28 ["timestampMilliseconds"]
      142 CALL                             R3 2 1
      143 MOVE                             R1 R3
      144 GETTABLEKS                       R3 R0 K31 ["input"]
      146 JUMPIFNOTEQKNIL                  R3 ; [+3]
      148 LOADNIL                          R2
      149 JUMP                             ; [+11]
      150 NEWCLOSURE                       R5 P0
      151 CAPTURE                          UPVAL U7
      152 CAPTURE                          VAL R3
      153 FASTPCALL                        pcall 1 ; [+2]
      154 GETIMPORT                        R4 K33 [pcall]
      156 CALL                             R4 1 2
      157 JUMPIF                           R4 ; [+2]
      158 LOADNIL                          R2
      159 JUMP                             ; [+1]
      160 MOVE                             R2 R5
      161 JUMPIFNOTEQKNIL                  R2 ; [+3]
      163 LOADNIL                          R3
      164 JUMP                             ; [+13]
      165 LENGTH                           R4 R2
      166 LOADN                            R5 500
      167 JUMPIFNOTLE                      R4 R5 ; [+3]
      169 MOVE                             R3 R2
      170 JUMP                             ; [+7]
      171 GETUPVAL                         R4 8
      172 MOVE                             R5 R2
      173 LOADN                            R6 500
      174 CALL                             R4 2 1
      175 MOVE                             R5 R4
      176 LOADK                            R6 K34 ["..."]
      177 CONCAT                           R3 R5 R6
      178 SETTABLEKS                       R3 R1 K35 ["toolUseInput"]
      180 JUMPIFNOT                        R2 ; [+2]
      181 LENGTH                           R3 R2
      182 JUMP                             ; [+1]
      183 LOADNIL                          R3
      184 SETTABLEKS                       R3 R1 K36 ["toolUseInputCharacters"]
      186 GETUPVAL                         R3 0
      187 GETTABLEKS                       R3 R3 K37 ["logEvent"]
      189 GETUPVAL                         R4 9
      190 DUPTABLE                         R5 K39 [{"customFields", "standardizedFields"}]
      191 SETTABLEKS                       R1 R5 K1 ["customFields"]
      193 NEWTABLE                         R6 0 0
      195 GETUPVAL                         R7 10
      196 GETTABLEKS                       R7 R7 K40 ["StandardizedFields"]
      198 LOADNIL                          R8
      199 LOADNIL                          R9
      200 FORGPREP                         R7
      201 FASTCALL2                        TABLE_INSERT R6 R11 ; [+5]
      203 MOVE                             R13 R6
      204 MOVE                             R14 R11
      205 GETIMPORT                        R12 K43 [table.insert]
      207 CALL                             R12 2 0
      208 FORGLOOP                         R7 2 ; [-8]
      210 SETTABLEKS                       R6 R5 K38 ["standardizedFields"]
      212 CALL                             R3 2 0
      213 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K12 [{"toolName", "isStudioTool", "serverName", "clientName", "isThirdPartyRequest", "isSlashCommand", "isError", "assistantMode", "currentSubagent"}]
        8 GETTABLEKS                       R7 R0 K3 ["toolName"]
       10 SETTABLEKS                       R7 R6 K3 ["toolName"]
       12 GETTABLEKS                       R7 R0 K4 ["isStudioTool"]
       14 SETTABLEKS                       R7 R6 K4 ["isStudioTool"]
       16 GETTABLEKS                       R7 R0 K5 ["serverName"]
       18 SETTABLEKS                       R7 R6 K5 ["serverName"]
       20 GETTABLEKS                       R7 R0 K6 ["clientName"]
       22 SETTABLEKS                       R7 R6 K6 ["clientName"]
       24 GETTABLEKS                       R7 R0 K7 ["isThirdPartyRequest"]
       26 SETTABLEKS                       R7 R6 K7 ["isThirdPartyRequest"]
       28 GETTABLEKS                       R7 R0 K8 ["isSlashCommand"]
       30 SETTABLEKS                       R7 R6 K8 ["isSlashCommand"]
       32 GETTABLEKS                       R7 R0 K9 ["isError"]
       34 SETTABLEKS                       R7 R6 K9 ["isError"]
       36 GETTABLEKS                       R7 R0 K10 ["assistantMode"]
       38 SETTABLEKS                       R7 R6 K10 ["assistantMode"]
       40 GETTABLEKS                       R7 R0 K11 ["currentSubagent"]
       42 SETTABLEKS                       R7 R6 K11 ["currentSubagent"]
       44 CALL                             R5 1 1
       45 SETTABLEKS                       R5 R4 K1 ["customFields"]
       47 CALL                             R1 3 0
       48 DUPTABLE                         R2 K23 [{"requestId", "conversationId", "toolId", "toolName", "toolType", "isStudioTool", "isError", "startTime", "startTimeAfterConfirmation", "endTime", "serverName", "clientName", "isThirdPartyRequest", "isSlashCommand", "assistantMode", "currentSubagent", "parentMessageGuid", "parentToolId", "unifiedActivitySessionId"}]
       49 GETTABLEKS                       R3 R0 K24 ["messageGuid"]
       51 SETTABLEKS                       R3 R2 K13 ["requestId"]
       53 GETTABLEKS                       R3 R0 K25 ["sessionId"]
       55 SETTABLEKS                       R3 R2 K14 ["conversationId"]
       57 GETTABLEKS                       R3 R0 K15 ["toolId"]
       59 SETTABLEKS                       R3 R2 K15 ["toolId"]
       61 GETTABLEKS                       R3 R0 K3 ["toolName"]
       63 SETTABLEKS                       R3 R2 K3 ["toolName"]
       65 GETTABLEKS                       R3 R0 K3 ["toolName"]
       67 SETTABLEKS                       R3 R2 K16 ["toolType"]
       69 GETTABLEKS                       R3 R0 K4 ["isStudioTool"]
       71 SETTABLEKS                       R3 R2 K4 ["isStudioTool"]
       73 GETTABLEKS                       R3 R0 K9 ["isError"]
       75 SETTABLEKS                       R3 R2 K9 ["isError"]
       77 GETTABLEKS                       R3 R0 K17 ["startTime"]
       79 SETTABLEKS                       R3 R2 K17 ["startTime"]
       81 GETTABLEKS                       R3 R0 K18 ["startTimeAfterConfirmation"]
       83 SETTABLEKS                       R3 R2 K18 ["startTimeAfterConfirmation"]
       85 GETTABLEKS                       R3 R0 K19 ["endTime"]
       87 SETTABLEKS                       R3 R2 K19 ["endTime"]
       89 GETTABLEKS                       R3 R0 K5 ["serverName"]
       91 SETTABLEKS                       R3 R2 K5 ["serverName"]
       93 GETTABLEKS                       R3 R0 K6 ["clientName"]
       95 SETTABLEKS                       R3 R2 K6 ["clientName"]
       97 GETTABLEKS                       R3 R0 K7 ["isThirdPartyRequest"]
       99 SETTABLEKS                       R3 R2 K7 ["isThirdPartyRequest"]
      101 GETTABLEKS                       R3 R0 K8 ["isSlashCommand"]
      103 SETTABLEKS                       R3 R2 K8 ["isSlashCommand"]
      105 GETTABLEKS                       R3 R0 K10 ["assistantMode"]
      107 SETTABLEKS                       R3 R2 K10 ["assistantMode"]
      109 GETTABLEKS                       R3 R0 K11 ["currentSubagent"]
      111 SETTABLEKS                       R3 R2 K11 ["currentSubagent"]
      113 GETTABLEKS                       R3 R0 K20 ["parentMessageGuid"]
      115 SETTABLEKS                       R3 R2 K20 ["parentMessageGuid"]
      117 GETTABLEKS                       R3 R0 K21 ["parentToolId"]
      119 SETTABLEKS                       R3 R2 K21 ["parentToolId"]
      121 GETTABLEKS                       R3 R0 K22 ["unifiedActivitySessionId"]
      123 SETTABLEKS                       R3 R2 K22 ["unifiedActivitySessionId"]
      125 GETUPVAL                         R3 3
      126 GETTABLEKS                       R3 R3 K26 ["assign"]
      128 MOVE                             R4 R2
      129 DUPTABLE                         R5 K28 [{"timestampMilliseconds"}]
      130 GETUPVAL                         R6 4
      131 GETTABLEKS                       R6 R6 K29 ["getTimestampMilliseconds"]
      133 CALL                             R6 0 1
      134 SETTABLEKS                       R6 R5 K27 ["timestampMilliseconds"]
      136 CALL                             R3 2 1
      137 MOVE                             R1 R3
      138 GETUPVAL                         R2 5
      139 GETTABLEKS                       R3 R0 K30 ["toolResultContent"]
      141 CALL                             R2 1 1
      142 GETUPVAL                         R3 6
      143 GETTABLEKS                       R4 R0 K30 ["toolResultContent"]
      145 CALL                             R3 1 1
      146 SETTABLEKS                       R2 R1 K30 ["toolResultContent"]
      148 JUMPIFNOT                        R2 ; [+2]
      149 LENGTH                           R4 R2
      150 JUMP                             ; [+1]
      151 LOADNIL                          R4
      152 SETTABLEKS                       R4 R1 K31 ["toolResultSerializedCharacters"]
      154 GETTABLEKS                       R4 R3 K32 ["toolResultTextContentCount"]
      156 SETTABLEKS                       R4 R1 K32 ["toolResultTextContentCount"]
      158 GETTABLEKS                       R4 R3 K33 ["toolResultImages"]
      160 SETTABLEKS                       R4 R1 K33 ["toolResultImages"]
      162 GETTABLEKS                       R4 R3 K34 ["toolResultContentItemCount"]
      164 SETTABLEKS                       R4 R1 K34 ["toolResultContentItemCount"]
      166 GETUPVAL                         R4 0
      167 GETTABLEKS                       R4 R4 K35 ["logEvent"]
      169 GETUPVAL                         R5 7
      170 DUPTABLE                         R6 K37 [{"customFields", "standardizedFields"}]
      171 SETTABLEKS                       R1 R6 K1 ["customFields"]
      173 NEWTABLE                         R7 0 0
      175 GETUPVAL                         R8 8
      176 GETTABLEKS                       R8 R8 K38 ["StandardizedFields"]
      178 LOADNIL                          R9
      179 LOADNIL                          R10
      180 FORGPREP                         R8
      181 FASTCALL2                        TABLE_INSERT R7 R12 ; [+5]
      183 MOVE                             R14 R7
      184 MOVE                             R15 R12
      185 GETIMPORT                        R13 K41 [table.insert]
      187 CALL                             R13 2 0
      188 FORGLOOP                         R8 2 ; [-8]
      190 SETTABLEKS                       R7 R6 K36 ["standardizedFields"]
      192 CALL                             R4 2 0
      193 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K7 [{"toolName", "isStudioTool", "failureReason", "assistantMode"}]
        8 GETTABLEKS                       R7 R0 K3 ["toolName"]
       10 SETTABLEKS                       R7 R6 K3 ["toolName"]
       12 GETTABLEKS                       R7 R0 K4 ["isStudioTool"]
       14 SETTABLEKS                       R7 R6 K4 ["isStudioTool"]
       16 GETTABLEKS                       R7 R0 K5 ["failureReason"]
       18 SETTABLEKS                       R7 R6 K5 ["failureReason"]
       20 GETTABLEKS                       R7 R0 K6 ["assistantMode"]
       22 SETTABLEKS                       R7 R6 K6 ["assistantMode"]
       24 CALL                             R5 1 1
       25 SETTABLEKS                       R5 R4 K1 ["customFields"]
       27 CALL                             R1 3 0
       28 GETUPVAL                         R1 0
       29 GETTABLEKS                       R1 R1 K8 ["logEvent"]
       31 GETUPVAL                         R2 3
       32 DUPTABLE                         R3 K10 [{"customFields", "standardizedFields"}]
       33 DUPTABLE                         R5 K19 [{"requestId", "conversationId", "toolId", "toolName", "rawToolName", "isStudioTool", "startTime", "endTime", "failureReason", "assistantMode", "experimentGroup", "featureTag"}]
       34 GETTABLEKS                       R6 R0 K20 ["messageGuid"]
       36 SETTABLEKS                       R6 R5 K11 ["requestId"]
       38 GETTABLEKS                       R6 R0 K21 ["sessionId"]
       40 SETTABLEKS                       R6 R5 K12 ["conversationId"]
       42 GETTABLEKS                       R6 R0 K13 ["toolId"]
       44 SETTABLEKS                       R6 R5 K13 ["toolId"]
       46 GETTABLEKS                       R6 R0 K3 ["toolName"]
       48 SETTABLEKS                       R6 R5 K3 ["toolName"]
       50 GETTABLEKS                       R6 R0 K14 ["rawToolName"]
       52 SETTABLEKS                       R6 R5 K14 ["rawToolName"]
       54 GETTABLEKS                       R6 R0 K4 ["isStudioTool"]
       56 SETTABLEKS                       R6 R5 K4 ["isStudioTool"]
       58 GETTABLEKS                       R6 R0 K15 ["startTime"]
       60 SETTABLEKS                       R6 R5 K15 ["startTime"]
       62 GETTABLEKS                       R6 R0 K16 ["endTime"]
       64 SETTABLEKS                       R6 R5 K16 ["endTime"]
       66 GETTABLEKS                       R6 R0 K5 ["failureReason"]
       68 SETTABLEKS                       R6 R5 K5 ["failureReason"]
       70 GETTABLEKS                       R6 R0 K6 ["assistantMode"]
       72 SETTABLEKS                       R6 R5 K6 ["assistantMode"]
       74 GETUPVAL                         R7 4
       75 NAMECALL                         R7 R7 K22 ["get"]
       77 CALL                             R7 1 1
       78 JUMPIFNOTEQKNIL                  R7 ; [+3]
       80 LOADNIL                          R6
       81 JUMP                             ; [+16]
       82 GETUPVAL                         R9 5
       83 GETTABLE                         R8 R7 R9
       84 JUMPIFNOTEQKNIL                  R8 ; [+3]
       86 GETTABLEKS                       R8 R7 K23 ["generatedExperimentVariantDistributionVariable"]
       88 JUMPIFNOTEQKNIL                  R8 ; [+3]
       90 LOADNIL                          R6
       91 JUMP                             ; [+6]
       92 FASTCALL1                        TOSTRING R8 ; [+3]
       93 MOVE                             R10 R8
       94 GETIMPORT                        R9 K25 [tostring]
       96 CALL                             R9 1 1
       97 MOVE                             R6 R9
       98 SETTABLEKS                       R6 R5 K17 ["experimentGroup"]
      100 GETUPVAL                         R7 6
      101 CALL                             R7 0 1
      102 JUMPIFNOT                        R7 ; [+2]
      103 LOADK                            R6 K26 ["Remote"]
      104 JUMP                             ; [+1]
      105 LOADK                            R6 K27 ["Local"]
      106 SETTABLEKS                       R6 R5 K18 ["featureTag"]
      108 GETUPVAL                         R6 7
      109 GETTABLEKS                       R6 R6 K28 ["assign"]
      111 MOVE                             R7 R5
      112 DUPTABLE                         R8 K30 [{"timestampMilliseconds"}]
      113 GETUPVAL                         R9 8
      114 GETTABLEKS                       R9 R9 K31 ["getTimestampMilliseconds"]
      116 CALL                             R9 0 1
      117 SETTABLEKS                       R9 R8 K29 ["timestampMilliseconds"]
      119 CALL                             R6 2 1
      120 MOVE                             R4 R6
      121 SETTABLEKS                       R4 R3 K1 ["customFields"]
      123 NEWTABLE                         R4 0 0
      125 GETUPVAL                         R5 9
      126 GETTABLEKS                       R5 R5 K32 ["StandardizedFields"]
      128 LOADNIL                          R6
      129 LOADNIL                          R7
      130 FORGPREP                         R5
      131 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
      133 MOVE                             R11 R4
      134 MOVE                             R12 R9
      135 GETIMPORT                        R10 K35 [table.insert]
      137 CALL                             R10 2 0
      138 FORGLOOP                         R5 2 ; [-8]
      140 SETTABLEKS                       R4 R3 K9 ["standardizedFields"]
      142 CALL                             R1 2 0
      143 RETURN                           R0 0

PROTO_36:
        0 DUPTABLE                         R2 K4 [{"requestId", "toolName", "warningMessage", "serverName"}]
        1 GETTABLEKS                       R3 R0 K5 ["messageGuid"]
        3 SETTABLEKS                       R3 R2 K0 ["requestId"]
        5 GETTABLEKS                       R3 R0 K1 ["toolName"]
        7 SETTABLEKS                       R3 R2 K1 ["toolName"]
        9 GETTABLEKS                       R3 R0 K2 ["warningMessage"]
       11 SETTABLEKS                       R3 R2 K2 ["warningMessage"]
       13 GETTABLEKS                       R3 R0 K3 ["serverName"]
       15 SETTABLEKS                       R3 R2 K3 ["serverName"]
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R3 R3 K6 ["assign"]
       20 MOVE                             R4 R2
       21 DUPTABLE                         R5 K8 [{"timestampMilliseconds"}]
       22 GETUPVAL                         R6 1
       23 GETTABLEKS                       R6 R6 K9 ["getTimestampMilliseconds"]
       25 CALL                             R6 0 1
       26 SETTABLEKS                       R6 R5 K7 ["timestampMilliseconds"]
       28 CALL                             R3 2 1
       29 MOVE                             R1 R3
       30 GETUPVAL                         R2 2
       31 GETTABLEKS                       R2 R2 K10 ["logEvent"]
       33 GETUPVAL                         R3 3
       34 DUPTABLE                         R4 K13 [{"customFields", "standardizedFields"}]
       35 SETTABLEKS                       R1 R4 K11 ["customFields"]
       37 NEWTABLE                         R5 0 0
       39 GETUPVAL                         R6 4
       40 GETTABLEKS                       R6 R6 K14 ["StandardizedFields"]
       42 LOADNIL                          R7
       43 LOADNIL                          R8
       44 FORGPREP                         R6
       45 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       47 MOVE                             R12 R5
       48 MOVE                             R13 R10
       49 GETIMPORT                        R11 K17 [table.insert]
       51 CALL                             R11 2 0
       52 FORGLOOP                         R6 2 ; [-8]
       54 SETTABLEKS                       R5 R4 K12 ["standardizedFields"]
       56 CALL                             R2 2 0
       57 RETURN                           R0 0

PROTO_37:
        0 DUPTABLE                         R2 K2 [{"requestId", "result"}]
        1 GETTABLEKS                       R3 R0 K3 ["messageGuid"]
        3 SETTABLEKS                       R3 R2 K0 ["requestId"]
        5 GETTABLEKS                       R3 R0 K1 ["result"]
        7 SETTABLEKS                       R3 R2 K1 ["result"]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K4 ["assign"]
       12 MOVE                             R4 R2
       13 DUPTABLE                         R5 K6 [{"timestampMilliseconds"}]
       14 GETUPVAL                         R6 1
       15 GETTABLEKS                       R6 R6 K7 ["getTimestampMilliseconds"]
       17 CALL                             R6 0 1
       18 SETTABLEKS                       R6 R5 K5 ["timestampMilliseconds"]
       20 CALL                             R3 2 1
       21 MOVE                             R1 R3
       22 GETUPVAL                         R2 2
       23 GETTABLEKS                       R2 R2 K8 ["logEvent"]
       25 GETUPVAL                         R3 3
       26 DUPTABLE                         R4 K11 [{"customFields", "standardizedFields"}]
       27 SETTABLEKS                       R1 R4 K9 ["customFields"]
       29 NEWTABLE                         R5 0 0
       31 GETUPVAL                         R6 4
       32 GETTABLEKS                       R6 R6 K12 ["StandardizedFields"]
       34 LOADNIL                          R7
       35 LOADNIL                          R8
       36 FORGPREP                         R6
       37 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       39 MOVE                             R12 R5
       40 MOVE                             R13 R10
       41 GETIMPORT                        R11 K15 [table.insert]
       43 CALL                             R11 2 0
       44 FORGLOOP                         R6 2 ; [-8]
       46 SETTABLEKS                       R5 R4 K10 ["standardizedFields"]
       48 CALL                             R2 2 0
       49 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logStat"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R3 R0 K1 ["requestJourneyDuration"]
        6 DUPTABLE                         R4 K3 [{"customFields"}]
        7 GETUPVAL                         R5 2
        8 DUPTABLE                         R6 K5 [{"requestEndReason"}]
        9 GETTABLEKS                       R7 R0 K4 ["requestEndReason"]
       11 SETTABLEKS                       R7 R6 K4 ["requestEndReason"]
       13 CALL                             R5 1 1
       14 SETTABLEKS                       R5 R4 K2 ["customFields"]
       16 CALL                             R1 3 0
       17 DUPTABLE                         R2 K12 [{"requestId", "conversationId", "threadId", "acpSessionId", "requestEndReason", "requestJourneyDuration", "message", "experimentationGroup"}]
       18 GETTABLEKS                       R3 R0 K13 ["messageGuid"]
       20 SETTABLEKS                       R3 R2 K6 ["requestId"]
       22 GETTABLEKS                       R3 R0 K14 ["sessionId"]
       24 SETTABLEKS                       R3 R2 K7 ["conversationId"]
       26 GETTABLEKS                       R3 R0 K8 ["threadId"]
       28 SETTABLEKS                       R3 R2 K8 ["threadId"]
       30 GETTABLEKS                       R3 R0 K9 ["acpSessionId"]
       32 SETTABLEKS                       R3 R2 K9 ["acpSessionId"]
       34 GETTABLEKS                       R3 R0 K4 ["requestEndReason"]
       36 SETTABLEKS                       R3 R2 K4 ["requestEndReason"]
       38 GETTABLEKS                       R3 R0 K1 ["requestJourneyDuration"]
       40 SETTABLEKS                       R3 R2 K1 ["requestJourneyDuration"]
       42 GETTABLEKS                       R3 R0 K10 ["message"]
       44 SETTABLEKS                       R3 R2 K10 ["message"]
       46 GETUPVAL                         R4 3
       47 NAMECALL                         R4 R4 K15 ["get"]
       49 CALL                             R4 1 1
       50 JUMPIFNOTEQKNIL                  R4 ; [+3]
       52 LOADNIL                          R3
       53 JUMP                             ; [+16]
       54 GETUPVAL                         R6 4
       55 GETTABLE                         R5 R4 R6
       56 JUMPIFNOTEQKNIL                  R5 ; [+3]
       58 GETTABLEKS                       R5 R4 K16 ["generatedExperimentVariantDistributionVariable"]
       60 JUMPIFNOTEQKNIL                  R5 ; [+3]
       62 LOADNIL                          R3
       63 JUMP                             ; [+6]
       64 FASTCALL1                        TOSTRING R5 ; [+3]
       65 MOVE                             R7 R5
       66 GETIMPORT                        R6 K18 [tostring]
       68 CALL                             R6 1 1
       69 MOVE                             R3 R6
       70 SETTABLEKS                       R3 R2 K11 ["experimentationGroup"]
       72 GETUPVAL                         R3 5
       73 GETTABLEKS                       R3 R3 K19 ["assign"]
       75 MOVE                             R4 R2
       76 DUPTABLE                         R5 K21 [{"timestampMilliseconds"}]
       77 GETUPVAL                         R6 6
       78 GETTABLEKS                       R6 R6 K22 ["getTimestampMilliseconds"]
       80 CALL                             R6 0 1
       81 SETTABLEKS                       R6 R5 K20 ["timestampMilliseconds"]
       83 CALL                             R3 2 1
       84 MOVE                             R1 R3
       85 GETUPVAL                         R2 7
       86 CALL                             R2 0 1
       87 JUMPIFNOT                        R2 ; [+8]
       88 GETUPVAL                         R2 8
       89 GETTABLEKS                       R2 R2 K23 ["FFlagAssistantCreditMeteringTelemetry"]
       91 JUMPIFNOT                        R2 ; [+4]
       92 GETTABLEKS                       R2 R0 K24 ["nextTurnBlockReason"]
       94 SETTABLEKS                       R2 R1 K24 ["nextTurnBlockReason"]
       96 GETUPVAL                         R2 0
       97 GETTABLEKS                       R2 R2 K25 ["logEvent"]
       99 GETUPVAL                         R3 9
      100 DUPTABLE                         R4 K27 [{"customFields", "standardizedFields"}]
      101 SETTABLEKS                       R1 R4 K2 ["customFields"]
      103 NEWTABLE                         R5 0 0
      105 GETUPVAL                         R6 10
      106 GETTABLEKS                       R6 R6 K28 ["StandardizedFields"]
      108 LOADNIL                          R7
      109 LOADNIL                          R8
      110 FORGPREP                         R6
      111 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
      113 MOVE                             R12 R5
      114 MOVE                             R13 R10
      115 GETIMPORT                        R11 K31 [table.insert]
      117 CALL                             R11 2 0
      118 FORGLOOP                         R6 2 ; [-8]
      120 SETTABLEKS                       R5 R4 K26 ["standardizedFields"]
      122 CALL                             R2 2 0
      123 RETURN                           R0 0

PROTO_39:
        0 DUPTABLE                         R2 K3 [{"requestId", "model", "statusCode"}]
        1 GETTABLEKS                       R3 R0 K4 ["messageGuid"]
        3 SETTABLEKS                       R3 R2 K0 ["requestId"]
        5 GETTABLEKS                       R3 R0 K1 ["model"]
        7 SETTABLEKS                       R3 R2 K1 ["model"]
        9 GETTABLEKS                       R3 R0 K2 ["statusCode"]
       11 SETTABLEKS                       R3 R2 K2 ["statusCode"]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K5 ["assign"]
       16 MOVE                             R4 R2
       17 DUPTABLE                         R5 K7 [{"timestampMilliseconds"}]
       18 GETUPVAL                         R6 1
       19 GETTABLEKS                       R6 R6 K8 ["getTimestampMilliseconds"]
       21 CALL                             R6 0 1
       22 SETTABLEKS                       R6 R5 K6 ["timestampMilliseconds"]
       24 CALL                             R3 2 1
       25 MOVE                             R1 R3
       26 GETUPVAL                         R2 2
       27 GETTABLEKS                       R2 R2 K9 ["logEvent"]
       29 GETUPVAL                         R3 3
       30 DUPTABLE                         R4 K12 [{"customFields", "standardizedFields"}]
       31 SETTABLEKS                       R1 R4 K10 ["customFields"]
       33 NEWTABLE                         R5 0 0
       35 GETUPVAL                         R6 4
       36 GETTABLEKS                       R6 R6 K13 ["StandardizedFields"]
       38 LOADNIL                          R7
       39 LOADNIL                          R8
       40 FORGPREP                         R6
       41 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       43 MOVE                             R12 R5
       44 MOVE                             R13 R10
       45 GETIMPORT                        R11 K16 [table.insert]
       47 CALL                             R11 2 0
       48 FORGLOOP                         R6 2 ; [-8]
       50 SETTABLEKS                       R5 R4 K11 ["standardizedFields"]
       52 CALL                             R2 2 0
       53 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["logCounter"]
        3 GETUPVAL                         R1 1
        4 LOADN                            R2 1
        5 DUPTABLE                         R3 K2 [{"customFields"}]
        6 GETUPVAL                         R4 2
        7 NEWTABLE                         R5 0 0
        9 CALL                             R4 1 1
       10 SETTABLEKS                       R4 R3 K1 ["customFields"]
       12 CALL                             R0 3 0
       13 RETURN                           R0 0

PROTO_41:
        0 GETTABLEKS                       R1 R0 K0 ["success"]
        2 JUMPIFNOT                        R1 ; [+14]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["logCounter"]
        6 GETUPVAL                         R2 1
        7 LOADN                            R3 1
        8 DUPTABLE                         R4 K3 [{"customFields"}]
        9 GETUPVAL                         R5 2
       10 NEWTABLE                         R6 0 0
       12 CALL                             R5 1 1
       13 SETTABLEKS                       R5 R4 K2 ["customFields"]
       15 CALL                             R1 3 0
       16 JUMP                             ; [+13]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K1 ["logCounter"]
       20 GETUPVAL                         R2 3
       21 LOADN                            R3 1
       22 DUPTABLE                         R4 K3 [{"customFields"}]
       23 GETUPVAL                         R5 2
       24 NEWTABLE                         R6 0 0
       26 CALL                             R5 1 1
       27 SETTABLEKS                       R5 R4 K2 ["customFields"]
       29 CALL                             R1 3 0
       30 DUPTABLE                         R2 K13 [{"requestId", "generationId", "success", "errorMessage", "prompt", "modelFlow", "inputFormat", "segmentationEnabled", "suggestedParts", "finalParts"}]
       31 GETTABLEKS                       R3 R0 K4 ["requestId"]
       33 SETTABLEKS                       R3 R2 K4 ["requestId"]
       35 GETTABLEKS                       R3 R0 K5 ["generationId"]
       37 SETTABLEKS                       R3 R2 K5 ["generationId"]
       39 GETTABLEKS                       R3 R0 K0 ["success"]
       41 SETTABLEKS                       R3 R2 K0 ["success"]
       43 GETTABLEKS                       R3 R0 K6 ["errorMessage"]
       45 SETTABLEKS                       R3 R2 K6 ["errorMessage"]
       47 GETTABLEKS                       R3 R0 K7 ["prompt"]
       49 SETTABLEKS                       R3 R2 K7 ["prompt"]
       51 GETTABLEKS                       R3 R0 K8 ["modelFlow"]
       53 SETTABLEKS                       R3 R2 K8 ["modelFlow"]
       55 GETTABLEKS                       R3 R0 K9 ["inputFormat"]
       57 SETTABLEKS                       R3 R2 K9 ["inputFormat"]
       59 GETTABLEKS                       R3 R0 K10 ["segmentationEnabled"]
       61 SETTABLEKS                       R3 R2 K10 ["segmentationEnabled"]
       63 GETTABLEKS                       R4 R0 K11 ["suggestedParts"]
       65 JUMPIFNOTEQKNIL                  R4 ; [+3]
       67 LOADNIL                          R3
       68 JUMP                             ; [+11]
       69 NEWCLOSURE                       R6 P0
       70 CAPTURE                          UPVAL U4
       71 CAPTURE                          VAL R4
       72 FASTPCALL                        pcall 1 ; [+2]
       73 GETIMPORT                        R5 K15 [pcall]
       75 CALL                             R5 1 2
       76 JUMPIF                           R5 ; [+2]
       77 LOADNIL                          R3
       78 JUMP                             ; [+1]
       79 MOVE                             R3 R6
       80 SETTABLEKS                       R3 R2 K11 ["suggestedParts"]
       82 GETTABLEKS                       R4 R0 K12 ["finalParts"]
       84 JUMPIFNOTEQKNIL                  R4 ; [+3]
       86 LOADNIL                          R3
       87 JUMP                             ; [+11]
       88 NEWCLOSURE                       R6 P0
       89 CAPTURE                          UPVAL U4
       90 CAPTURE                          VAL R4
       91 FASTPCALL                        pcall 1 ; [+2]
       92 GETIMPORT                        R5 K15 [pcall]
       94 CALL                             R5 1 2
       95 JUMPIF                           R5 ; [+2]
       96 LOADNIL                          R3
       97 JUMP                             ; [+1]
       98 MOVE                             R3 R6
       99 SETTABLEKS                       R3 R2 K12 ["finalParts"]
      101 GETUPVAL                         R3 5
      102 GETTABLEKS                       R3 R3 K16 ["assign"]
      104 MOVE                             R4 R2
      105 DUPTABLE                         R5 K18 [{"timestampMilliseconds"}]
      106 GETUPVAL                         R6 6
      107 GETTABLEKS                       R6 R6 K19 ["getTimestampMilliseconds"]
      109 CALL                             R6 0 1
      110 SETTABLEKS                       R6 R5 K17 ["timestampMilliseconds"]
      112 CALL                             R3 2 1
      113 MOVE                             R1 R3
      114 GETUPVAL                         R2 0
      115 GETTABLEKS                       R2 R2 K20 ["logEvent"]
      117 GETUPVAL                         R3 7
      118 DUPTABLE                         R4 K22 [{"customFields", "standardizedFields"}]
      119 SETTABLEKS                       R1 R4 K2 ["customFields"]
      121 NEWTABLE                         R5 0 0
      123 GETUPVAL                         R6 8
      124 GETTABLEKS                       R6 R6 K23 ["StandardizedFields"]
      126 LOADNIL                          R7
      127 LOADNIL                          R8
      128 FORGPREP                         R6
      129 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
      131 MOVE                             R12 R5
      132 MOVE                             R13 R10
      133 GETIMPORT                        R11 K26 [table.insert]
      135 CALL                             R11 2 0
      136 FORGLOOP                         R6 2 ; [-8]
      138 SETTABLEKS                       R5 R4 K21 ["standardizedFields"]
      140 CALL                             R2 2 0
      141 RETURN                           R0 0

PROTO_42:
        0 GETTABLEKS                       R1 R0 K0 ["success"]
        2 JUMPIFNOT                        R1 ; [+14]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["logCounter"]
        6 GETUPVAL                         R2 1
        7 LOADN                            R3 1
        8 DUPTABLE                         R4 K3 [{"customFields"}]
        9 GETUPVAL                         R5 2
       10 NEWTABLE                         R6 0 0
       12 CALL                             R5 1 1
       13 SETTABLEKS                       R5 R4 K2 ["customFields"]
       15 CALL                             R1 3 0
       16 JUMP                             ; [+13]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K1 ["logCounter"]
       20 GETUPVAL                         R2 3
       21 LOADN                            R3 1
       22 DUPTABLE                         R4 K3 [{"customFields"}]
       23 GETUPVAL                         R5 2
       24 NEWTABLE                         R6 0 0
       26 CALL                             R5 1 1
       27 SETTABLEKS                       R5 R4 K2 ["customFields"]
       29 CALL                             R1 3 0
       30 DUPTABLE                         R2 K9 [{"requestId", "generationId", "success", "errorMessage", "meshId", "imageId"}]
       31 GETTABLEKS                       R3 R0 K4 ["requestId"]
       33 SETTABLEKS                       R3 R2 K4 ["requestId"]
       35 GETTABLEKS                       R3 R0 K5 ["generationId"]
       37 SETTABLEKS                       R3 R2 K5 ["generationId"]
       39 GETTABLEKS                       R3 R0 K0 ["success"]
       41 SETTABLEKS                       R3 R2 K0 ["success"]
       43 GETTABLEKS                       R3 R0 K6 ["errorMessage"]
       45 SETTABLEKS                       R3 R2 K6 ["errorMessage"]
       47 GETTABLEKS                       R3 R0 K7 ["meshId"]
       49 SETTABLEKS                       R3 R2 K7 ["meshId"]
       51 GETTABLEKS                       R3 R0 K8 ["imageId"]
       53 SETTABLEKS                       R3 R2 K8 ["imageId"]
       55 GETUPVAL                         R3 4
       56 GETTABLEKS                       R3 R3 K10 ["assign"]
       58 MOVE                             R4 R2
       59 DUPTABLE                         R5 K12 [{"timestampMilliseconds"}]
       60 GETUPVAL                         R6 5
       61 GETTABLEKS                       R6 R6 K13 ["getTimestampMilliseconds"]
       63 CALL                             R6 0 1
       64 SETTABLEKS                       R6 R5 K11 ["timestampMilliseconds"]
       66 CALL                             R3 2 1
       67 MOVE                             R1 R3
       68 GETUPVAL                         R2 0
       69 GETTABLEKS                       R2 R2 K14 ["logEvent"]
       71 GETUPVAL                         R3 6
       72 DUPTABLE                         R4 K16 [{"customFields", "standardizedFields"}]
       73 SETTABLEKS                       R1 R4 K2 ["customFields"]
       75 NEWTABLE                         R5 0 0
       77 GETUPVAL                         R6 7
       78 GETTABLEKS                       R6 R6 K17 ["StandardizedFields"]
       80 LOADNIL                          R7
       81 LOADNIL                          R8
       82 FORGPREP                         R6
       83 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       85 MOVE                             R12 R5
       86 MOVE                             R13 R10
       87 GETIMPORT                        R11 K20 [table.insert]
       89 CALL                             R11 2 0
       90 FORGLOOP                         R6 2 ; [-8]
       92 SETTABLEKS                       R5 R4 K15 ["standardizedFields"]
       94 CALL                             R2 2 0
       95 RETURN                           R0 0

PROTO_43:
        0 GETTABLEKS                       R1 R0 K0 ["success"]
        2 JUMPIFNOT                        R1 ; [+14]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["logCounter"]
        6 GETUPVAL                         R2 1
        7 LOADN                            R3 1
        8 DUPTABLE                         R4 K3 [{"customFields"}]
        9 GETUPVAL                         R5 2
       10 NEWTABLE                         R6 0 0
       12 CALL                             R5 1 1
       13 SETTABLEKS                       R5 R4 K2 ["customFields"]
       15 CALL                             R1 3 0
       16 JUMP                             ; [+13]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K1 ["logCounter"]
       20 GETUPVAL                         R2 3
       21 LOADN                            R3 1
       22 DUPTABLE                         R4 K3 [{"customFields"}]
       23 GETUPVAL                         R5 2
       24 NEWTABLE                         R6 0 0
       26 CALL                             R5 1 1
       27 SETTABLEKS                       R5 R4 K2 ["customFields"]
       29 CALL                             R1 3 0
       30 DUPTABLE                         R2 K9 [{"requestId", "generationId", "success", "errorMessage", "modelFlow", "inputFormat"}]
       31 GETTABLEKS                       R3 R0 K4 ["requestId"]
       33 SETTABLEKS                       R3 R2 K4 ["requestId"]
       35 GETTABLEKS                       R3 R0 K5 ["generationId"]
       37 SETTABLEKS                       R3 R2 K5 ["generationId"]
       39 GETTABLEKS                       R3 R0 K0 ["success"]
       41 SETTABLEKS                       R3 R2 K0 ["success"]
       43 GETTABLEKS                       R3 R0 K6 ["errorMessage"]
       45 SETTABLEKS                       R3 R2 K6 ["errorMessage"]
       47 GETTABLEKS                       R3 R0 K7 ["modelFlow"]
       49 SETTABLEKS                       R3 R2 K7 ["modelFlow"]
       51 GETTABLEKS                       R3 R0 K8 ["inputFormat"]
       53 SETTABLEKS                       R3 R2 K8 ["inputFormat"]
       55 GETUPVAL                         R3 4
       56 GETTABLEKS                       R3 R3 K10 ["assign"]
       58 MOVE                             R4 R2
       59 DUPTABLE                         R5 K12 [{"timestampMilliseconds"}]
       60 GETUPVAL                         R6 5
       61 GETTABLEKS                       R6 R6 K13 ["getTimestampMilliseconds"]
       63 CALL                             R6 0 1
       64 SETTABLEKS                       R6 R5 K11 ["timestampMilliseconds"]
       66 CALL                             R3 2 1
       67 MOVE                             R1 R3
       68 GETUPVAL                         R2 0
       69 GETTABLEKS                       R2 R2 K14 ["logEvent"]
       71 GETUPVAL                         R3 6
       72 DUPTABLE                         R4 K16 [{"customFields", "standardizedFields"}]
       73 SETTABLEKS                       R1 R4 K2 ["customFields"]
       75 NEWTABLE                         R5 0 0
       77 GETUPVAL                         R6 7
       78 GETTABLEKS                       R6 R6 K17 ["StandardizedFields"]
       80 LOADNIL                          R7
       81 LOADNIL                          R8
       82 FORGPREP                         R6
       83 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       85 MOVE                             R12 R5
       86 MOVE                             R13 R10
       87 GETIMPORT                        R11 K20 [table.insert]
       89 CALL                             R11 2 0
       90 FORGLOOP                         R6 2 ; [-8]
       92 SETTABLEKS                       R5 R4 K15 ["standardizedFields"]
       94 CALL                             R2 2 0
       95 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K5 [{"success", "errorCode"}]
        8 GETTABLEKS                       R7 R0 K3 ["success"]
       10 SETTABLEKS                       R7 R6 K3 ["success"]
       12 GETTABLEKS                       R7 R0 K4 ["errorCode"]
       14 SETTABLEKS                       R7 R6 K4 ["errorCode"]
       16 CALL                             R5 1 1
       17 SETTABLEKS                       R5 R4 K1 ["customFields"]
       19 CALL                             R1 3 0
       20 DUPTABLE                         R2 K19 [{"requestId", "generationId", "toolId", "success", "errorMessage", "errorCode", "prompt", "hasImage", "timeToFirstRender", "dependencyVersion", "modelFlow", "inputFormat", "segmentationEnabled", "suggestedParts", "finalParts"}]
       21 GETTABLEKS                       R3 R0 K6 ["requestId"]
       23 SETTABLEKS                       R3 R2 K6 ["requestId"]
       25 GETTABLEKS                       R3 R0 K7 ["generationId"]
       27 SETTABLEKS                       R3 R2 K7 ["generationId"]
       29 GETTABLEKS                       R3 R0 K8 ["toolId"]
       31 SETTABLEKS                       R3 R2 K8 ["toolId"]
       33 GETTABLEKS                       R3 R0 K3 ["success"]
       35 SETTABLEKS                       R3 R2 K3 ["success"]
       37 GETTABLEKS                       R3 R0 K9 ["errorMessage"]
       39 SETTABLEKS                       R3 R2 K9 ["errorMessage"]
       41 GETTABLEKS                       R3 R0 K4 ["errorCode"]
       43 SETTABLEKS                       R3 R2 K4 ["errorCode"]
       45 GETTABLEKS                       R3 R0 K10 ["prompt"]
       47 SETTABLEKS                       R3 R2 K10 ["prompt"]
       49 GETTABLEKS                       R3 R0 K11 ["hasImage"]
       51 SETTABLEKS                       R3 R2 K11 ["hasImage"]
       53 GETTABLEKS                       R3 R0 K12 ["timeToFirstRender"]
       55 SETTABLEKS                       R3 R2 K12 ["timeToFirstRender"]
       57 GETTABLEKS                       R3 R0 K13 ["dependencyVersion"]
       59 SETTABLEKS                       R3 R2 K13 ["dependencyVersion"]
       61 GETTABLEKS                       R3 R0 K14 ["modelFlow"]
       63 SETTABLEKS                       R3 R2 K14 ["modelFlow"]
       65 GETTABLEKS                       R3 R0 K15 ["inputFormat"]
       67 SETTABLEKS                       R3 R2 K15 ["inputFormat"]
       69 GETTABLEKS                       R3 R0 K16 ["segmentationEnabled"]
       71 SETTABLEKS                       R3 R2 K16 ["segmentationEnabled"]
       73 GETTABLEKS                       R4 R0 K17 ["suggestedParts"]
       75 JUMPIFNOTEQKNIL                  R4 ; [+3]
       77 LOADNIL                          R3
       78 JUMP                             ; [+11]
       79 NEWCLOSURE                       R6 P0
       80 CAPTURE                          UPVAL U3
       81 CAPTURE                          VAL R4
       82 FASTPCALL                        pcall 1 ; [+2]
       83 GETIMPORT                        R5 K21 [pcall]
       85 CALL                             R5 1 2
       86 JUMPIF                           R5 ; [+2]
       87 LOADNIL                          R3
       88 JUMP                             ; [+1]
       89 MOVE                             R3 R6
       90 SETTABLEKS                       R3 R2 K17 ["suggestedParts"]
       92 GETTABLEKS                       R4 R0 K18 ["finalParts"]
       94 JUMPIFNOTEQKNIL                  R4 ; [+3]
       96 LOADNIL                          R3
       97 JUMP                             ; [+11]
       98 NEWCLOSURE                       R6 P0
       99 CAPTURE                          UPVAL U3
      100 CAPTURE                          VAL R4
      101 FASTPCALL                        pcall 1 ; [+2]
      102 GETIMPORT                        R5 K21 [pcall]
      104 CALL                             R5 1 2
      105 JUMPIF                           R5 ; [+2]
      106 LOADNIL                          R3
      107 JUMP                             ; [+1]
      108 MOVE                             R3 R6
      109 SETTABLEKS                       R3 R2 K18 ["finalParts"]
      111 GETUPVAL                         R3 4
      112 GETTABLEKS                       R3 R3 K22 ["assign"]
      114 MOVE                             R4 R2
      115 DUPTABLE                         R5 K24 [{"timestampMilliseconds"}]
      116 GETUPVAL                         R6 5
      117 GETTABLEKS                       R6 R6 K25 ["getTimestampMilliseconds"]
      119 CALL                             R6 0 1
      120 SETTABLEKS                       R6 R5 K23 ["timestampMilliseconds"]
      122 CALL                             R3 2 1
      123 MOVE                             R1 R3
      124 GETUPVAL                         R2 0
      125 GETTABLEKS                       R2 R2 K26 ["logEvent"]
      127 GETUPVAL                         R3 6
      128 DUPTABLE                         R4 K28 [{"customFields", "standardizedFields"}]
      129 SETTABLEKS                       R1 R4 K1 ["customFields"]
      131 NEWTABLE                         R5 0 0
      133 GETUPVAL                         R6 7
      134 GETTABLEKS                       R6 R6 K29 ["StandardizedFields"]
      136 LOADNIL                          R7
      137 LOADNIL                          R8
      138 FORGPREP                         R6
      139 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
      141 MOVE                             R12 R5
      142 MOVE                             R13 R10
      143 GETIMPORT                        R11 K32 [table.insert]
      145 CALL                             R11 2 0
      146 FORGLOOP                         R6 2 ; [-8]
      148 SETTABLEKS                       R5 R4 K27 ["standardizedFields"]
      150 CALL                             R2 2 0
      151 RETURN                           R0 0

PROTO_45:
        0 DUPTABLE                         R3 K2 [{"clientJobId", "assetHash"}]
        1 SETTABLEKS                       R0 R3 K0 ["clientJobId"]
        3 SETTABLEKS                       R1 R3 K1 ["assetHash"]
        5 JUMPIFEQKNIL                     R2 ; [+21]
        7 GETTABLEKS                       R4 R2 K3 ["Body"]
        9 SETTABLEKS                       R4 R3 K4 ["bodyCount"]
       11 GETTABLEKS                       R4 R2 K5 ["Layered"]
       13 SETTABLEKS                       R4 R3 K6 ["layeredCount"]
       15 GETTABLEKS                       R4 R2 K7 ["EyeLayered"]
       17 SETTABLEKS                       R4 R3 K8 ["eyeLayeredCount"]
       19 GETTABLEKS                       R4 R2 K9 ["Rigid"]
       21 SETTABLEKS                       R4 R3 K10 ["rigidCount"]
       23 GETTABLEKS                       R4 R2 K11 ["Avatar"]
       25 SETTABLEKS                       R4 R3 K12 ["avatarCount"]
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K13 ["logEvent"]
       30 GETUPVAL                         R5 1
       31 DUPTABLE                         R6 K16 [{"customFields", "standardizedFields"}]
       32 GETUPVAL                         R7 2
       33 GETTABLEKS                       R7 R7 K17 ["assign"]
       35 MOVE                             R8 R3
       36 DUPTABLE                         R9 K19 [{"timestampMilliseconds"}]
       37 GETUPVAL                         R10 3
       38 GETTABLEKS                       R10 R10 K20 ["getTimestampMilliseconds"]
       40 CALL                             R10 0 1
       41 SETTABLEKS                       R10 R9 K18 ["timestampMilliseconds"]
       43 CALL                             R7 2 1
       44 SETTABLEKS                       R7 R6 K14 ["customFields"]
       46 NEWTABLE                         R7 0 0
       48 GETUPVAL                         R8 4
       49 GETTABLEKS                       R8 R8 K21 ["StandardizedFields"]
       51 LOADNIL                          R9
       52 LOADNIL                          R10
       53 FORGPREP                         R8
       54 FASTCALL2                        TABLE_INSERT R7 R12 ; [+5]
       56 MOVE                             R14 R7
       57 MOVE                             R15 R12
       58 GETIMPORT                        R13 K24 [table.insert]
       60 CALL                             R13 2 0
       61 FORGLOOP                         R8 2 ; [-8]
       63 SETTABLEKS                       R7 R6 K15 ["standardizedFields"]
       65 CALL                             R4 2 0
       66 RETURN                           R0 0

PROTO_46:
        0 DUPTABLE                         R2 K2 [{"clientJobId", "setupType"}]
        1 SETTABLEKS                       R1 R2 K0 ["clientJobId"]
        3 GETTABLEKS                       R3 R0 K3 ["SetupType"]
        5 SETTABLEKS                       R3 R2 K1 ["setupType"]
        7 GETTABLEKS                       R3 R0 K3 ["SetupType"]
        9 JUMPIFEQKS                       R3 K4 ["Unspecified"] ; [+17]
       11 GETTABLEKS                       R3 R0 K5 ["R15Plus"]
       13 SETTABLEKS                       R3 R2 K6 ["r15Plus"]
       15 GETTABLEKS                       R3 R0 K7 ["AlignFrontAngle"]
       17 SETTABLEKS                       R3 R2 K8 ["alignFrontAngle"]
       19 GETTABLEKS                       R3 R0 K9 ["EnableAdditionalHeadProcessing"]
       21 SETTABLEKS                       R3 R2 K10 ["enableAdditionalHeadProcessing"]
       23 GETTABLEKS                       R3 R0 K11 ["DecalToDynamicHead"]
       25 SETTABLEKS                       R3 R2 K12 ["decalToDynamicHead"]
       27 GETTABLEKS                       R3 R0 K3 ["SetupType"]
       29 JUMPIFNOTEQKS                    R3 K13 ["Development"] ; [+5]
       31 GETTABLEKS                       R3 R0 K14 ["DecimationOptions"]
       33 SETTABLEKS                       R3 R2 K15 ["decimationOptions"]
       35 GETUPVAL                         R3 0
       36 GETTABLEKS                       R3 R3 K16 ["logEvent"]
       38 GETUPVAL                         R4 1
       39 DUPTABLE                         R5 K19 [{"customFields", "standardizedFields"}]
       40 GETUPVAL                         R6 2
       41 GETTABLEKS                       R6 R6 K20 ["assign"]
       43 MOVE                             R7 R2
       44 DUPTABLE                         R8 K22 [{"timestampMilliseconds"}]
       45 GETUPVAL                         R9 3
       46 GETTABLEKS                       R9 R9 K23 ["getTimestampMilliseconds"]
       48 CALL                             R9 0 1
       49 SETTABLEKS                       R9 R8 K21 ["timestampMilliseconds"]
       51 CALL                             R6 2 1
       52 SETTABLEKS                       R6 R5 K17 ["customFields"]
       54 NEWTABLE                         R6 0 0
       56 GETUPVAL                         R7 4
       57 GETTABLEKS                       R7 R7 K24 ["StandardizedFields"]
       59 LOADNIL                          R8
       60 LOADNIL                          R9
       61 FORGPREP                         R7
       62 FASTCALL2                        TABLE_INSERT R6 R11 ; [+5]
       64 MOVE                             R13 R6
       65 MOVE                             R14 R11
       66 GETIMPORT                        R12 K27 [table.insert]
       68 CALL                             R12 2 0
       69 FORGLOOP                         R7 2 ; [-8]
       71 SETTABLEKS                       R6 R5 K18 ["standardizedFields"]
       73 CALL                             R3 2 0
       74 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["logEvent"]
        3 GETUPVAL                         R3 1
        4 DUPTABLE                         R4 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R6 K6 [{"clientJobId", "jobId"}]
        6 SETTABLEKS                       R0 R6 K4 ["clientJobId"]
        8 SETTABLEKS                       R1 R6 K5 ["jobId"]
       10 GETUPVAL                         R7 2
       11 GETTABLEKS                       R7 R7 K7 ["assign"]
       13 MOVE                             R8 R6
       14 DUPTABLE                         R9 K9 [{"timestampMilliseconds"}]
       15 GETUPVAL                         R10 3
       16 GETTABLEKS                       R10 R10 K10 ["getTimestampMilliseconds"]
       18 CALL                             R10 0 1
       19 SETTABLEKS                       R10 R9 K8 ["timestampMilliseconds"]
       21 CALL                             R7 2 1
       22 MOVE                             R5 R7
       23 SETTABLEKS                       R5 R4 K1 ["customFields"]
       25 NEWTABLE                         R5 0 0
       27 GETUPVAL                         R6 4
       28 GETTABLEKS                       R6 R6 K11 ["StandardizedFields"]
       30 LOADNIL                          R7
       31 LOADNIL                          R8
       32 FORGPREP                         R6
       33 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       35 MOVE                             R12 R5
       36 MOVE                             R13 R10
       37 GETIMPORT                        R11 K14 [table.insert]
       39 CALL                             R11 2 0
       40 FORGLOOP                         R6 2 ; [-8]
       42 SETTABLEKS                       R5 R4 K2 ["standardizedFields"]
       44 CALL                             R2 2 0
       45 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["logEvent"]
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R7 K7 [{"assetUrl", "assetHash", "timeToComplete"}]
        6 SETTABLEKS                       R1 R7 K4 ["assetUrl"]
        8 SETTABLEKS                       R2 R7 K5 ["assetHash"]
       10 SETTABLEKS                       R0 R7 K6 ["timeToComplete"]
       12 GETUPVAL                         R8 2
       13 GETTABLEKS                       R8 R8 K8 ["assign"]
       15 MOVE                             R9 R7
       16 DUPTABLE                         R10 K10 [{"timestampMilliseconds"}]
       17 GETUPVAL                         R11 3
       18 GETTABLEKS                       R11 R11 K11 ["getTimestampMilliseconds"]
       20 CALL                             R11 0 1
       21 SETTABLEKS                       R11 R10 K9 ["timestampMilliseconds"]
       23 CALL                             R8 2 1
       24 MOVE                             R6 R8
       25 SETTABLEKS                       R6 R5 K1 ["customFields"]
       27 NEWTABLE                         R6 0 0
       29 GETUPVAL                         R7 4
       30 GETTABLEKS                       R7 R7 K12 ["StandardizedFields"]
       32 LOADNIL                          R8
       33 LOADNIL                          R9
       34 FORGPREP                         R7
       35 FASTCALL2                        TABLE_INSERT R6 R11 ; [+5]
       37 MOVE                             R13 R6
       38 MOVE                             R14 R11
       39 GETIMPORT                        R12 K15 [table.insert]
       41 CALL                             R12 2 0
       42 FORGLOOP                         R7 2 ; [-8]
       44 SETTABLEKS                       R6 R5 K2 ["standardizedFields"]
       46 CALL                             R3 2 0
       47 GETUPVAL                         R3 0
       48 GETTABLEKS                       R3 R3 K16 ["logCounter"]
       50 GETUPVAL                         R4 5
       51 LOADN                            R5 1
       52 DUPTABLE                         R6 K17 [{"customFields"}]
       53 GETUPVAL                         R7 6
       54 NEWTABLE                         R8 0 0
       56 CALL                             R7 1 1
       57 SETTABLEKS                       R7 R6 K1 ["customFields"]
       59 CALL                             R3 3 0
       60 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["logEvent"]
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R7 K7 [{"assetUrl", "assetHash", "timeToComplete"}]
        6 SETTABLEKS                       R1 R7 K4 ["assetUrl"]
        8 SETTABLEKS                       R2 R7 K5 ["assetHash"]
       10 SETTABLEKS                       R0 R7 K6 ["timeToComplete"]
       12 GETUPVAL                         R8 2
       13 GETTABLEKS                       R8 R8 K8 ["assign"]
       15 MOVE                             R9 R7
       16 DUPTABLE                         R10 K10 [{"timestampMilliseconds"}]
       17 GETUPVAL                         R11 3
       18 GETTABLEKS                       R11 R11 K11 ["getTimestampMilliseconds"]
       20 CALL                             R11 0 1
       21 SETTABLEKS                       R11 R10 K9 ["timestampMilliseconds"]
       23 CALL                             R8 2 1
       24 MOVE                             R6 R8
       25 SETTABLEKS                       R6 R5 K1 ["customFields"]
       27 NEWTABLE                         R6 0 0
       29 GETUPVAL                         R7 4
       30 GETTABLEKS                       R7 R7 K12 ["StandardizedFields"]
       32 LOADNIL                          R8
       33 LOADNIL                          R9
       34 FORGPREP                         R7
       35 FASTCALL2                        TABLE_INSERT R6 R11 ; [+5]
       37 MOVE                             R13 R6
       38 MOVE                             R14 R11
       39 GETIMPORT                        R12 K15 [table.insert]
       41 CALL                             R12 2 0
       42 FORGLOOP                         R7 2 ; [-8]
       44 SETTABLEKS                       R6 R5 K2 ["standardizedFields"]
       46 CALL                             R3 2 0
       47 GETUPVAL                         R3 0
       48 GETTABLEKS                       R3 R3 K16 ["logCounter"]
       50 GETUPVAL                         R4 5
       51 LOADN                            R5 1
       52 DUPTABLE                         R6 K17 [{"customFields"}]
       53 GETUPVAL                         R7 6
       54 NEWTABLE                         R8 0 0
       56 CALL                             R7 1 1
       57 SETTABLEKS                       R7 R6 K1 ["customFields"]
       59 CALL                             R3 3 0
       60 RETURN                           R0 0

PROTO_50:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantGen3DTelemetryV2"]
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["logCounter"]
        8 GETUPVAL                         R2 2
        9 LOADN                            R3 1
       10 DUPTABLE                         R4 K3 [{"customFields"}]
       11 GETUPVAL                         R5 3
       12 DUPTABLE                         R6 K6 [{"modelFlow", "inputFormat"}]
       13 GETTABLEKS                       R7 R0 K4 ["modelFlow"]
       15 SETTABLEKS                       R7 R6 K4 ["modelFlow"]
       17 GETTABLEKS                       R7 R0 K5 ["inputFormat"]
       19 SETTABLEKS                       R7 R6 K5 ["inputFormat"]
       21 CALL                             R5 1 1
       22 SETTABLEKS                       R5 R4 K2 ["customFields"]
       24 CALL                             R1 3 0
       25 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantGen3DTelemetryV2"]
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["logEvent"]
        8 GETUPVAL                         R2 2
        9 DUPTABLE                         R3 K4 [{"customFields", "standardizedFields"}]
       10 DUPTABLE                         R5 K9 [{"requestId", "generationId", "modelFlow", "secondsSinceInsertion"}]
       11 GETTABLEKS                       R6 R0 K5 ["requestId"]
       13 SETTABLEKS                       R6 R5 K5 ["requestId"]
       15 GETTABLEKS                       R6 R0 K6 ["generationId"]
       17 SETTABLEKS                       R6 R5 K6 ["generationId"]
       19 GETTABLEKS                       R6 R0 K7 ["modelFlow"]
       21 SETTABLEKS                       R6 R5 K7 ["modelFlow"]
       23 GETTABLEKS                       R6 R0 K8 ["secondsSinceInsertion"]
       25 SETTABLEKS                       R6 R5 K8 ["secondsSinceInsertion"]
       27 GETUPVAL                         R6 3
       28 GETTABLEKS                       R6 R6 K10 ["assign"]
       30 MOVE                             R7 R5
       31 DUPTABLE                         R8 K12 [{"timestampMilliseconds"}]
       32 GETUPVAL                         R9 4
       33 GETTABLEKS                       R9 R9 K13 ["getTimestampMilliseconds"]
       35 CALL                             R9 0 1
       36 SETTABLEKS                       R9 R8 K11 ["timestampMilliseconds"]
       38 CALL                             R6 2 1
       39 MOVE                             R4 R6
       40 SETTABLEKS                       R4 R3 K2 ["customFields"]
       42 NEWTABLE                         R4 0 0
       44 GETUPVAL                         R5 5
       45 GETTABLEKS                       R5 R5 K14 ["StandardizedFields"]
       47 LOADNIL                          R6
       48 LOADNIL                          R7
       49 FORGPREP                         R5
       50 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       52 MOVE                             R11 R4
       53 MOVE                             R12 R9
       54 GETIMPORT                        R10 K17 [table.insert]
       56 CALL                             R10 2 0
       57 FORGLOOP                         R5 2 ; [-8]
       59 SETTABLEKS                       R4 R3 K3 ["standardizedFields"]
       61 CALL                             R1 2 0
       62 RETURN                           R0 0

PROTO_52:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantGen3DImagePreviewTelemetry"]
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["logEvent"]
        8 GETUPVAL                         R2 2
        9 DUPTABLE                         R3 K4 [{"customFields", "standardizedFields"}]
       10 DUPTABLE                         R5 K10 [{"studioFlowId", "batchId", "optionIds", "inputGenerationId", "modelFlow"}]
       11 GETTABLEKS                       R6 R0 K5 ["studioFlowId"]
       13 SETTABLEKS                       R6 R5 K5 ["studioFlowId"]
       15 GETTABLEKS                       R6 R0 K6 ["batchId"]
       17 SETTABLEKS                       R6 R5 K6 ["batchId"]
       19 GETTABLEKS                       R7 R0 K7 ["optionIds"]
       21 JUMPIFNOTEQKNIL                  R7 ; [+3]
       23 LOADNIL                          R6
       24 JUMP                             ; [+11]
       25 NEWCLOSURE                       R9 P0
       26 CAPTURE                          UPVAL U3
       27 CAPTURE                          VAL R7
       28 FASTPCALL                        pcall 1 ; [+2]
       29 GETIMPORT                        R8 K12 [pcall]
       31 CALL                             R8 1 2
       32 JUMPIF                           R8 ; [+2]
       33 LOADNIL                          R6
       34 JUMP                             ; [+1]
       35 MOVE                             R6 R9
       36 SETTABLEKS                       R6 R5 K7 ["optionIds"]
       38 GETTABLEKS                       R6 R0 K8 ["inputGenerationId"]
       40 SETTABLEKS                       R6 R5 K8 ["inputGenerationId"]
       42 GETTABLEKS                       R6 R0 K9 ["modelFlow"]
       44 SETTABLEKS                       R6 R5 K9 ["modelFlow"]
       46 GETUPVAL                         R6 4
       47 GETTABLEKS                       R6 R6 K13 ["assign"]
       49 MOVE                             R7 R5
       50 DUPTABLE                         R8 K15 [{"timestampMilliseconds"}]
       51 GETUPVAL                         R9 5
       52 GETTABLEKS                       R9 R9 K16 ["getTimestampMilliseconds"]
       54 CALL                             R9 0 1
       55 SETTABLEKS                       R9 R8 K14 ["timestampMilliseconds"]
       57 CALL                             R6 2 1
       58 MOVE                             R4 R6
       59 SETTABLEKS                       R4 R3 K2 ["customFields"]
       61 NEWTABLE                         R4 0 0
       63 GETUPVAL                         R5 6
       64 GETTABLEKS                       R5 R5 K17 ["StandardizedFields"]
       66 LOADNIL                          R6
       67 LOADNIL                          R7
       68 FORGPREP                         R5
       69 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       71 MOVE                             R11 R4
       72 MOVE                             R12 R9
       73 GETIMPORT                        R10 K20 [table.insert]
       75 CALL                             R10 2 0
       76 FORGLOOP                         R5 2 ; [-8]
       78 SETTABLEKS                       R4 R3 K3 ["standardizedFields"]
       80 CALL                             R1 2 0
       81 RETURN                           R0 0

PROTO_53:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantGen3DImagePreviewTelemetry"]
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["logCounter"]
        8 GETUPVAL                         R2 2
        9 LOADN                            R3 1
       10 DUPTABLE                         R4 K3 [{"customFields"}]
       11 GETUPVAL                         R5 3
       12 DUPTABLE                         R6 K6 [{"action", "modelFlow"}]
       13 GETTABLEKS                       R7 R0 K4 ["action"]
       15 SETTABLEKS                       R7 R6 K4 ["action"]
       17 GETTABLEKS                       R7 R0 K5 ["modelFlow"]
       19 SETTABLEKS                       R7 R6 K5 ["modelFlow"]
       21 CALL                             R5 1 1
       22 SETTABLEKS                       R5 R4 K2 ["customFields"]
       24 CALL                             R1 3 0
       25 GETUPVAL                         R1 1
       26 GETTABLEKS                       R1 R1 K7 ["logEvent"]
       28 GETUPVAL                         R2 4
       29 DUPTABLE                         R3 K9 [{"customFields", "standardizedFields"}]
       30 DUPTABLE                         R5 K13 [{"studioFlowId", "batchId", "action", "actionOnOptionId", "modelFlow"}]
       31 GETTABLEKS                       R6 R0 K10 ["studioFlowId"]
       33 SETTABLEKS                       R6 R5 K10 ["studioFlowId"]
       35 GETTABLEKS                       R6 R0 K11 ["batchId"]
       37 SETTABLEKS                       R6 R5 K11 ["batchId"]
       39 GETTABLEKS                       R6 R0 K4 ["action"]
       41 SETTABLEKS                       R6 R5 K4 ["action"]
       43 GETTABLEKS                       R6 R0 K12 ["actionOnOptionId"]
       45 SETTABLEKS                       R6 R5 K12 ["actionOnOptionId"]
       47 GETTABLEKS                       R6 R0 K5 ["modelFlow"]
       49 SETTABLEKS                       R6 R5 K5 ["modelFlow"]
       51 GETUPVAL                         R6 5
       52 GETTABLEKS                       R6 R6 K14 ["assign"]
       54 MOVE                             R7 R5
       55 DUPTABLE                         R8 K16 [{"timestampMilliseconds"}]
       56 GETUPVAL                         R9 6
       57 GETTABLEKS                       R9 R9 K17 ["getTimestampMilliseconds"]
       59 CALL                             R9 0 1
       60 SETTABLEKS                       R9 R8 K15 ["timestampMilliseconds"]
       62 CALL                             R6 2 1
       63 MOVE                             R4 R6
       64 SETTABLEKS                       R4 R3 K2 ["customFields"]
       66 NEWTABLE                         R4 0 0
       68 GETUPVAL                         R5 7
       69 GETTABLEKS                       R5 R5 K18 ["StandardizedFields"]
       71 LOADNIL                          R6
       72 LOADNIL                          R7
       73 FORGPREP                         R5
       74 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       76 MOVE                             R11 R4
       77 MOVE                             R12 R9
       78 GETIMPORT                        R10 K21 [table.insert]
       80 CALL                             R10 2 0
       81 FORGLOOP                         R5 2 ; [-8]
       83 SETTABLEKS                       R4 R3 K8 ["standardizedFields"]
       85 CALL                             R1 2 0
       86 RETURN                           R0 0

PROTO_54:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantGen3DAssetPublishTracking"]
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["logCounter"]
        8 GETUPVAL                         R2 2
        9 LOADN                            R3 1
       10 DUPTABLE                         R4 K3 [{"customFields"}]
       11 GETUPVAL                         R5 3
       12 DUPTABLE                         R6 K5 [{"modelFlow"}]
       13 GETTABLEKS                       R7 R0 K4 ["modelFlow"]
       15 SETTABLEKS                       R7 R6 K4 ["modelFlow"]
       17 CALL                             R5 1 1
       18 SETTABLEKS                       R5 R4 K2 ["customFields"]
       20 CALL                             R1 3 0
       21 GETUPVAL                         R1 1
       22 GETTABLEKS                       R1 R1 K6 ["logEvent"]
       24 GETUPVAL                         R2 4
       25 DUPTABLE                         R3 K8 [{"customFields", "standardizedFields"}]
       26 DUPTABLE                         R5 K10 [{"generationId", "modelFlow"}]
       27 GETTABLEKS                       R6 R0 K9 ["generationId"]
       29 SETTABLEKS                       R6 R5 K9 ["generationId"]
       31 GETTABLEKS                       R6 R0 K4 ["modelFlow"]
       33 SETTABLEKS                       R6 R5 K4 ["modelFlow"]
       35 GETUPVAL                         R6 5
       36 GETTABLEKS                       R6 R6 K11 ["assign"]
       38 MOVE                             R7 R5
       39 DUPTABLE                         R8 K13 [{"timestampMilliseconds"}]
       40 GETUPVAL                         R9 6
       41 GETTABLEKS                       R9 R9 K14 ["getTimestampMilliseconds"]
       43 CALL                             R9 0 1
       44 SETTABLEKS                       R9 R8 K12 ["timestampMilliseconds"]
       46 CALL                             R6 2 1
       47 MOVE                             R4 R6
       48 SETTABLEKS                       R4 R3 K2 ["customFields"]
       50 NEWTABLE                         R4 0 0
       52 GETUPVAL                         R5 7
       53 GETTABLEKS                       R5 R5 K15 ["StandardizedFields"]
       55 LOADNIL                          R6
       56 LOADNIL                          R7
       57 FORGPREP                         R5
       58 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       60 MOVE                             R11 R4
       61 MOVE                             R12 R9
       62 GETIMPORT                        R10 K18 [table.insert]
       64 CALL                             R10 2 0
       65 FORGLOOP                         R5 2 ; [-8]
       67 SETTABLEKS                       R4 R3 K7 ["standardizedFields"]
       69 CALL                             R1 2 0
       70 RETURN                           R0 0

PROTO_55:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K7 [{"success", "failureReason", "model", "cameraSource"}]
        8 GETTABLEKS                       R7 R0 K3 ["success"]
       10 SETTABLEKS                       R7 R6 K3 ["success"]
       12 GETTABLEKS                       R7 R0 K4 ["failureReason"]
       14 SETTABLEKS                       R7 R6 K4 ["failureReason"]
       16 GETTABLEKS                       R7 R0 K5 ["model"]
       18 SETTABLEKS                       R7 R6 K5 ["model"]
       20 GETTABLEKS                       R7 R0 K6 ["cameraSource"]
       22 SETTABLEKS                       R7 R6 K6 ["cameraSource"]
       24 CALL                             R5 1 1
       25 SETTABLEKS                       R5 R4 K1 ["customFields"]
       27 CALL                             R1 3 0
       28 GETUPVAL                         R1 0
       29 GETTABLEKS                       R1 R1 K8 ["logEvent"]
       31 GETUPVAL                         R2 3
       32 DUPTABLE                         R3 K10 [{"customFields", "standardizedFields"}]
       33 DUPTABLE                         R5 K21 [{"requestId", "generationId", "success", "errorMessage", "failureReason", "surface", "isManualRun", "conversationId", "model", "cameraSource", "hasPrompt", "hasHintImage", "isMultiMesh", "durationMilliseconds"}]
       34 GETTABLEKS                       R6 R0 K11 ["requestId"]
       36 SETTABLEKS                       R6 R5 K11 ["requestId"]
       38 GETTABLEKS                       R6 R0 K12 ["generationId"]
       40 SETTABLEKS                       R6 R5 K12 ["generationId"]
       42 GETTABLEKS                       R6 R0 K3 ["success"]
       44 SETTABLEKS                       R6 R5 K3 ["success"]
       46 GETTABLEKS                       R6 R0 K13 ["errorMessage"]
       48 SETTABLEKS                       R6 R5 K13 ["errorMessage"]
       50 GETTABLEKS                       R6 R0 K4 ["failureReason"]
       52 SETTABLEKS                       R6 R5 K4 ["failureReason"]
       54 GETTABLEKS                       R6 R0 K14 ["surface"]
       56 SETTABLEKS                       R6 R5 K14 ["surface"]
       58 GETTABLEKS                       R6 R0 K15 ["isManualRun"]
       60 SETTABLEKS                       R6 R5 K15 ["isManualRun"]
       62 GETTABLEKS                       R6 R0 K16 ["conversationId"]
       64 SETTABLEKS                       R6 R5 K16 ["conversationId"]
       66 GETTABLEKS                       R6 R0 K5 ["model"]
       68 SETTABLEKS                       R6 R5 K5 ["model"]
       70 GETTABLEKS                       R6 R0 K6 ["cameraSource"]
       72 SETTABLEKS                       R6 R5 K6 ["cameraSource"]
       74 GETTABLEKS                       R6 R0 K17 ["hasPrompt"]
       76 SETTABLEKS                       R6 R5 K17 ["hasPrompt"]
       78 GETTABLEKS                       R6 R0 K18 ["hasHintImage"]
       80 SETTABLEKS                       R6 R5 K18 ["hasHintImage"]
       82 GETTABLEKS                       R6 R0 K19 ["isMultiMesh"]
       84 SETTABLEKS                       R6 R5 K19 ["isMultiMesh"]
       86 GETTABLEKS                       R6 R0 K20 ["durationMilliseconds"]
       88 SETTABLEKS                       R6 R5 K20 ["durationMilliseconds"]
       90 GETUPVAL                         R6 4
       91 GETTABLEKS                       R6 R6 K22 ["assign"]
       93 MOVE                             R7 R5
       94 DUPTABLE                         R8 K24 [{"timestampMilliseconds"}]
       95 GETUPVAL                         R9 5
       96 GETTABLEKS                       R9 R9 K25 ["getTimestampMilliseconds"]
       98 CALL                             R9 0 1
       99 SETTABLEKS                       R9 R8 K23 ["timestampMilliseconds"]
      101 CALL                             R6 2 1
      102 MOVE                             R4 R6
      103 SETTABLEKS                       R4 R3 K1 ["customFields"]
      105 NEWTABLE                         R4 0 0
      107 GETUPVAL                         R5 6
      108 GETTABLEKS                       R5 R5 K26 ["StandardizedFields"]
      110 LOADNIL                          R6
      111 LOADNIL                          R7
      112 FORGPREP                         R5
      113 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
      115 MOVE                             R11 R4
      116 MOVE                             R12 R9
      117 GETIMPORT                        R10 K29 [table.insert]
      119 CALL                             R10 2 0
      120 FORGLOOP                         R5 2 ; [-8]
      122 SETTABLEKS                       R4 R3 K9 ["standardizedFields"]
      124 CALL                             R1 2 0
      125 RETURN                           R0 0

PROTO_56:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K6 [{"success", "failureReason", "requestSource"}]
        8 GETTABLEKS                       R7 R0 K3 ["success"]
       10 SETTABLEKS                       R7 R6 K3 ["success"]
       12 GETTABLEKS                       R7 R0 K4 ["failureReason"]
       14 SETTABLEKS                       R7 R6 K4 ["failureReason"]
       16 GETTABLEKS                       R7 R0 K5 ["requestSource"]
       18 SETTABLEKS                       R7 R6 K5 ["requestSource"]
       20 CALL                             R5 1 1
       21 SETTABLEKS                       R5 R4 K1 ["customFields"]
       23 CALL                             R1 3 0
       24 GETUPVAL                         R1 0
       25 GETTABLEKS                       R1 R1 K7 ["logEvent"]
       27 GETUPVAL                         R2 3
       28 DUPTABLE                         R3 K9 [{"customFields", "standardizedFields"}]
       29 DUPTABLE                         R5 K14 [{"requestId", "jobId", "requestSource", "success", "errorMessage", "failureReason", "durationMilliseconds"}]
       30 GETTABLEKS                       R6 R0 K10 ["requestId"]
       32 SETTABLEKS                       R6 R5 K10 ["requestId"]
       34 GETTABLEKS                       R6 R0 K11 ["jobId"]
       36 SETTABLEKS                       R6 R5 K11 ["jobId"]
       38 GETTABLEKS                       R6 R0 K5 ["requestSource"]
       40 SETTABLEKS                       R6 R5 K5 ["requestSource"]
       42 GETTABLEKS                       R6 R0 K3 ["success"]
       44 SETTABLEKS                       R6 R5 K3 ["success"]
       46 GETTABLEKS                       R7 R0 K12 ["errorMessage"]
       48 JUMPIFNOTEQKNIL                  R7 ; [+3]
       50 LOADNIL                          R6
       51 JUMP                             ; [+13]
       52 LENGTH                           R8 R7
       53 LOADN                            R9 500
       54 JUMPIFNOTLE                      R8 R9 ; [+3]
       56 MOVE                             R6 R7
       57 JUMP                             ; [+7]
       58 GETUPVAL                         R8 4
       59 MOVE                             R9 R7
       60 LOADN                            R10 500
       61 CALL                             R8 2 1
       62 MOVE                             R9 R8
       63 LOADK                            R10 K15 ["..."]
       64 CONCAT                           R6 R9 R10
       65 SETTABLEKS                       R6 R5 K12 ["errorMessage"]
       67 GETTABLEKS                       R6 R0 K4 ["failureReason"]
       69 SETTABLEKS                       R6 R5 K4 ["failureReason"]
       71 GETTABLEKS                       R6 R0 K13 ["durationMilliseconds"]
       73 SETTABLEKS                       R6 R5 K13 ["durationMilliseconds"]
       75 GETUPVAL                         R6 5
       76 GETTABLEKS                       R6 R6 K16 ["assign"]
       78 MOVE                             R7 R5
       79 DUPTABLE                         R8 K18 [{"timestampMilliseconds"}]
       80 GETUPVAL                         R9 6
       81 GETTABLEKS                       R9 R9 K19 ["getTimestampMilliseconds"]
       83 CALL                             R9 0 1
       84 SETTABLEKS                       R9 R8 K17 ["timestampMilliseconds"]
       86 CALL                             R6 2 1
       87 MOVE                             R4 R6
       88 SETTABLEKS                       R4 R3 K1 ["customFields"]
       90 NEWTABLE                         R4 0 0
       92 GETUPVAL                         R5 7
       93 GETTABLEKS                       R5 R5 K20 ["StandardizedFields"]
       95 LOADNIL                          R6
       96 LOADNIL                          R7
       97 FORGPREP                         R5
       98 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
      100 MOVE                             R11 R4
      101 MOVE                             R12 R9
      102 GETIMPORT                        R10 K23 [table.insert]
      104 CALL                             R10 2 0
      105 FORGLOOP                         R5 2 ; [-8]
      107 SETTABLEKS                       R4 R3 K8 ["standardizedFields"]
      109 CALL                             R1 2 0
      110 RETURN                           R0 0

PROTO_57:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K7 [{"generationMode", "entryPoint", "success", "failureReason"}]
        8 GETTABLEKS                       R7 R0 K3 ["generationMode"]
       10 SETTABLEKS                       R7 R6 K3 ["generationMode"]
       12 GETTABLEKS                       R7 R0 K4 ["entryPoint"]
       14 SETTABLEKS                       R7 R6 K4 ["entryPoint"]
       16 GETTABLEKS                       R7 R0 K5 ["success"]
       18 SETTABLEKS                       R7 R6 K5 ["success"]
       20 GETTABLEKS                       R7 R0 K6 ["failureReason"]
       22 SETTABLEKS                       R7 R6 K6 ["failureReason"]
       24 CALL                             R5 1 1
       25 SETTABLEKS                       R5 R4 K1 ["customFields"]
       27 CALL                             R1 3 0
       28 GETUPVAL                         R1 0
       29 GETTABLEKS                       R1 R1 K8 ["logEvent"]
       31 GETUPVAL                         R2 3
       32 DUPTABLE                         R3 K10 [{"customFields", "standardizedFields"}]
       33 DUPTABLE                         R5 K31 [{"requestId", "generationId", "jobId", "conversationId", "generationMode", "entryPoint", "success", "failureReason", "errorMessage", "durationMilliseconds", "prompt", "inputAssetId", "requestedDuration", "clipDuration", "editSessionId", "parentGenerationId", "rigType", "rigInserted", "rigInsertFailed", "editedPoseCount", "usedBackend", "publishedAssetId", "publishError", "clipGuid"}]
       34 GETTABLEKS                       R6 R0 K11 ["requestId"]
       36 SETTABLEKS                       R6 R5 K11 ["requestId"]
       38 GETTABLEKS                       R6 R0 K12 ["generationId"]
       40 SETTABLEKS                       R6 R5 K12 ["generationId"]
       42 GETTABLEKS                       R6 R0 K13 ["jobId"]
       44 SETTABLEKS                       R6 R5 K13 ["jobId"]
       46 GETTABLEKS                       R6 R0 K14 ["conversationId"]
       48 SETTABLEKS                       R6 R5 K14 ["conversationId"]
       50 GETTABLEKS                       R6 R0 K3 ["generationMode"]
       52 SETTABLEKS                       R6 R5 K3 ["generationMode"]
       54 GETTABLEKS                       R6 R0 K4 ["entryPoint"]
       56 SETTABLEKS                       R6 R5 K4 ["entryPoint"]
       58 GETTABLEKS                       R6 R0 K5 ["success"]
       60 SETTABLEKS                       R6 R5 K5 ["success"]
       62 GETTABLEKS                       R6 R0 K6 ["failureReason"]
       64 SETTABLEKS                       R6 R5 K6 ["failureReason"]
       66 GETTABLEKS                       R7 R0 K15 ["errorMessage"]
       68 JUMPIFNOTEQKNIL                  R7 ; [+3]
       70 LOADNIL                          R6
       71 JUMP                             ; [+13]
       72 LENGTH                           R8 R7
       73 LOADN                            R9 500
       74 JUMPIFNOTLE                      R8 R9 ; [+3]
       76 MOVE                             R6 R7
       77 JUMP                             ; [+7]
       78 GETUPVAL                         R8 4
       79 MOVE                             R9 R7
       80 LOADN                            R10 500
       81 CALL                             R8 2 1
       82 MOVE                             R9 R8
       83 LOADK                            R10 K32 ["..."]
       84 CONCAT                           R6 R9 R10
       85 SETTABLEKS                       R6 R5 K15 ["errorMessage"]
       87 GETTABLEKS                       R6 R0 K16 ["durationMilliseconds"]
       89 SETTABLEKS                       R6 R5 K16 ["durationMilliseconds"]
       91 GETTABLEKS                       R7 R0 K17 ["prompt"]
       93 JUMPIFNOTEQKNIL                  R7 ; [+3]
       95 LOADNIL                          R6
       96 JUMP                             ; [+13]
       97 LENGTH                           R8 R7
       98 LOADN                            R9 500
       99 JUMPIFNOTLE                      R8 R9 ; [+3]
      101 MOVE                             R6 R7
      102 JUMP                             ; [+7]
      103 GETUPVAL                         R8 4
      104 MOVE                             R9 R7
      105 LOADN                            R10 500
      106 CALL                             R8 2 1
      107 MOVE                             R9 R8
      108 LOADK                            R10 K32 ["..."]
      109 CONCAT                           R6 R9 R10
      110 SETTABLEKS                       R6 R5 K17 ["prompt"]
      112 GETTABLEKS                       R6 R0 K18 ["inputAssetId"]
      114 SETTABLEKS                       R6 R5 K18 ["inputAssetId"]
      116 GETTABLEKS                       R6 R0 K19 ["requestedDuration"]
      118 SETTABLEKS                       R6 R5 K19 ["requestedDuration"]
      120 GETTABLEKS                       R6 R0 K20 ["clipDuration"]
      122 SETTABLEKS                       R6 R5 K20 ["clipDuration"]
      124 GETTABLEKS                       R6 R0 K21 ["editSessionId"]
      126 SETTABLEKS                       R6 R5 K21 ["editSessionId"]
      128 GETTABLEKS                       R6 R0 K22 ["parentGenerationId"]
      130 SETTABLEKS                       R6 R5 K22 ["parentGenerationId"]
      132 GETTABLEKS                       R6 R0 K23 ["rigType"]
      134 SETTABLEKS                       R6 R5 K23 ["rigType"]
      136 GETTABLEKS                       R6 R0 K24 ["rigInserted"]
      138 SETTABLEKS                       R6 R5 K24 ["rigInserted"]
      140 GETTABLEKS                       R6 R0 K25 ["rigInsertFailed"]
      142 SETTABLEKS                       R6 R5 K25 ["rigInsertFailed"]
      144 GETTABLEKS                       R6 R0 K26 ["editedPoseCount"]
      146 SETTABLEKS                       R6 R5 K26 ["editedPoseCount"]
      148 GETTABLEKS                       R6 R0 K27 ["usedBackend"]
      150 SETTABLEKS                       R6 R5 K27 ["usedBackend"]
      152 GETTABLEKS                       R6 R0 K28 ["publishedAssetId"]
      154 SETTABLEKS                       R6 R5 K28 ["publishedAssetId"]
      156 GETTABLEKS                       R7 R0 K29 ["publishError"]
      158 JUMPIFNOTEQKNIL                  R7 ; [+3]
      160 LOADNIL                          R6
      161 JUMP                             ; [+13]
      162 LENGTH                           R8 R7
      163 LOADN                            R9 500
      164 JUMPIFNOTLE                      R8 R9 ; [+3]
      166 MOVE                             R6 R7
      167 JUMP                             ; [+7]
      168 GETUPVAL                         R8 4
      169 MOVE                             R9 R7
      170 LOADN                            R10 500
      171 CALL                             R8 2 1
      172 MOVE                             R9 R8
      173 LOADK                            R10 K32 ["..."]
      174 CONCAT                           R6 R9 R10
      175 SETTABLEKS                       R6 R5 K29 ["publishError"]
      177 GETTABLEKS                       R6 R0 K30 ["clipGuid"]
      179 SETTABLEKS                       R6 R5 K30 ["clipGuid"]
      181 GETUPVAL                         R6 5
      182 GETTABLEKS                       R6 R6 K33 ["assign"]
      184 MOVE                             R7 R5
      185 DUPTABLE                         R8 K35 [{"timestampMilliseconds"}]
      186 GETUPVAL                         R9 6
      187 GETTABLEKS                       R9 R9 K36 ["getTimestampMilliseconds"]
      189 CALL                             R9 0 1
      190 SETTABLEKS                       R9 R8 K34 ["timestampMilliseconds"]
      192 CALL                             R6 2 1
      193 MOVE                             R4 R6
      194 SETTABLEKS                       R4 R3 K1 ["customFields"]
      196 NEWTABLE                         R4 0 0
      198 GETUPVAL                         R5 7
      199 GETTABLEKS                       R5 R5 K37 ["StandardizedFields"]
      201 LOADNIL                          R6
      202 LOADNIL                          R7
      203 FORGPREP                         R5
      204 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
      206 MOVE                             R11 R4
      207 MOVE                             R12 R9
      208 GETIMPORT                        R10 K40 [table.insert]
      210 CALL                             R10 2 0
      211 FORGLOOP                         R5 2 ; [-8]
      213 SETTABLEKS                       R4 R3 K9 ["standardizedFields"]
      215 CALL                             R1 2 0
      216 RETURN                           R0 0

PROTO_58:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K4 ["assign"]
        8 MOVE                             R5 R0
        9 DUPTABLE                         R6 K6 [{"timestampMilliseconds"}]
       10 GETUPVAL                         R7 3
       11 GETTABLEKS                       R7 R7 K7 ["getTimestampMilliseconds"]
       13 CALL                             R7 0 1
       14 SETTABLEKS                       R7 R6 K5 ["timestampMilliseconds"]
       16 CALL                             R4 2 1
       17 SETTABLEKS                       R4 R3 K1 ["customFields"]
       19 NEWTABLE                         R4 0 0
       21 GETUPVAL                         R5 4
       22 GETTABLEKS                       R5 R5 K8 ["StandardizedFields"]
       24 LOADNIL                          R6
       25 LOADNIL                          R7
       26 FORGPREP                         R5
       27 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       29 MOVE                             R11 R4
       30 MOVE                             R12 R9
       31 GETIMPORT                        R10 K11 [table.insert]
       33 CALL                             R10 2 0
       34 FORGLOOP                         R5 2 ; [-8]
       36 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       38 CALL                             R1 2 0
       39 RETURN                           R0 0

PROTO_59:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K4 [{"action"}]
        8 GETTABLEKS                       R7 R0 K3 ["action"]
       10 SETTABLEKS                       R7 R6 K3 ["action"]
       12 CALL                             R5 1 1
       13 SETTABLEKS                       R5 R4 K1 ["customFields"]
       15 CALL                             R1 3 0
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K5 ["logEvent"]
       19 GETUPVAL                         R2 3
       20 DUPTABLE                         R3 K7 [{"customFields", "standardizedFields"}]
       21 GETUPVAL                         R4 4
       22 GETTABLEKS                       R4 R4 K8 ["assign"]
       24 MOVE                             R5 R0
       25 DUPTABLE                         R6 K10 [{"timestampMilliseconds"}]
       26 GETUPVAL                         R7 5
       27 GETTABLEKS                       R7 R7 K11 ["getTimestampMilliseconds"]
       29 CALL                             R7 0 1
       30 SETTABLEKS                       R7 R6 K9 ["timestampMilliseconds"]
       32 CALL                             R4 2 1
       33 SETTABLEKS                       R4 R3 K1 ["customFields"]
       35 NEWTABLE                         R4 0 0
       37 GETUPVAL                         R5 6
       38 GETTABLEKS                       R5 R5 K12 ["StandardizedFields"]
       40 LOADNIL                          R6
       41 LOADNIL                          R7
       42 FORGPREP                         R5
       43 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       45 MOVE                             R11 R4
       46 MOVE                             R12 R9
       47 GETIMPORT                        R10 K15 [table.insert]
       49 CALL                             R10 2 0
       50 FORGLOOP                         R5 2 ; [-8]
       52 SETTABLEKS                       R4 R3 K6 ["standardizedFields"]
       54 CALL                             R1 2 0
       55 RETURN                           R0 0

PROTO_60:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K4 ["assign"]
        8 MOVE                             R5 R0
        9 DUPTABLE                         R6 K6 [{"timestampMilliseconds"}]
       10 GETUPVAL                         R7 3
       11 GETTABLEKS                       R7 R7 K7 ["getTimestampMilliseconds"]
       13 CALL                             R7 0 1
       14 SETTABLEKS                       R7 R6 K5 ["timestampMilliseconds"]
       16 CALL                             R4 2 1
       17 SETTABLEKS                       R4 R3 K1 ["customFields"]
       19 NEWTABLE                         R4 0 0
       21 GETUPVAL                         R5 4
       22 GETTABLEKS                       R5 R5 K8 ["StandardizedFields"]
       24 LOADNIL                          R6
       25 LOADNIL                          R7
       26 FORGPREP                         R5
       27 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       29 MOVE                             R11 R4
       30 MOVE                             R12 R9
       31 GETIMPORT                        R10 K11 [table.insert]
       33 CALL                             R10 2 0
       34 FORGLOOP                         R5 2 ; [-8]
       36 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       38 CALL                             R1 2 0
       39 RETURN                           R0 0

PROTO_61:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K4 ["assign"]
        8 MOVE                             R5 R0
        9 DUPTABLE                         R6 K6 [{"timestampMilliseconds"}]
       10 GETUPVAL                         R7 3
       11 GETTABLEKS                       R7 R7 K7 ["getTimestampMilliseconds"]
       13 CALL                             R7 0 1
       14 SETTABLEKS                       R7 R6 K5 ["timestampMilliseconds"]
       16 CALL                             R4 2 1
       17 SETTABLEKS                       R4 R3 K1 ["customFields"]
       19 NEWTABLE                         R4 0 0
       21 GETUPVAL                         R5 4
       22 GETTABLEKS                       R5 R5 K8 ["StandardizedFields"]
       24 LOADNIL                          R6
       25 LOADNIL                          R7
       26 FORGPREP                         R5
       27 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       29 MOVE                             R11 R4
       30 MOVE                             R12 R9
       31 GETIMPORT                        R10 K11 [table.insert]
       33 CALL                             R10 2 0
       34 FORGLOOP                         R5 2 ; [-8]
       36 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       38 CALL                             R1 2 0
       39 GETUPVAL                         R1 0
       40 GETTABLEKS                       R1 R1 K12 ["logCounter"]
       42 GETUPVAL                         R2 5
       43 LOADN                            R3 1
       44 DUPTABLE                         R4 K13 [{"customFields"}]
       45 GETUPVAL                         R5 6
       46 NEWTABLE                         R6 0 0
       48 CALL                             R5 1 1
       49 SETTABLEKS                       R5 R4 K1 ["customFields"]
       51 CALL                             R1 3 0
       52 RETURN                           R0 0

PROTO_62:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R5 K6 [{"outcome", "errorMessage"}]
        6 GETTABLEKS                       R6 R0 K4 ["outcome"]
        8 SETTABLEKS                       R6 R5 K4 ["outcome"]
       10 GETTABLEKS                       R7 R0 K5 ["errorMessage"]
       12 JUMPIFNOTEQKNIL                  R7 ; [+3]
       14 LOADNIL                          R6
       15 JUMP                             ; [+13]
       16 LENGTH                           R8 R7
       17 LOADN                            R9 500
       18 JUMPIFNOTLE                      R8 R9 ; [+3]
       20 MOVE                             R6 R7
       21 JUMP                             ; [+7]
       22 GETUPVAL                         R8 2
       23 MOVE                             R9 R7
       24 LOADN                            R10 500
       25 CALL                             R8 2 1
       26 MOVE                             R9 R8
       27 LOADK                            R10 K7 ["..."]
       28 CONCAT                           R6 R9 R10
       29 SETTABLEKS                       R6 R5 K5 ["errorMessage"]
       31 GETUPVAL                         R6 3
       32 GETTABLEKS                       R6 R6 K8 ["assign"]
       34 MOVE                             R7 R5
       35 DUPTABLE                         R8 K10 [{"timestampMilliseconds"}]
       36 GETUPVAL                         R9 4
       37 GETTABLEKS                       R9 R9 K11 ["getTimestampMilliseconds"]
       39 CALL                             R9 0 1
       40 SETTABLEKS                       R9 R8 K9 ["timestampMilliseconds"]
       42 CALL                             R6 2 1
       43 MOVE                             R4 R6
       44 SETTABLEKS                       R4 R3 K1 ["customFields"]
       46 NEWTABLE                         R4 0 0
       48 GETUPVAL                         R5 5
       49 GETTABLEKS                       R5 R5 K12 ["StandardizedFields"]
       51 LOADNIL                          R6
       52 LOADNIL                          R7
       53 FORGPREP                         R5
       54 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       56 MOVE                             R11 R4
       57 MOVE                             R12 R9
       58 GETIMPORT                        R10 K15 [table.insert]
       60 CALL                             R10 2 0
       61 FORGLOOP                         R5 2 ; [-8]
       63 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       65 CALL                             R1 2 0
       66 GETUPVAL                         R1 0
       67 GETTABLEKS                       R1 R1 K16 ["logCounter"]
       69 GETUPVAL                         R2 6
       70 LOADN                            R3 1
       71 DUPTABLE                         R4 K17 [{"customFields"}]
       72 GETUPVAL                         R5 7
       73 DUPTABLE                         R6 K18 [{"outcome"}]
       74 GETTABLEKS                       R7 R0 K4 ["outcome"]
       76 SETTABLEKS                       R7 R6 K4 ["outcome"]
       78 CALL                             R5 1 1
       79 SETTABLEKS                       R5 R4 K1 ["customFields"]
       81 CALL                             R1 3 0
       82 RETURN                           R0 0

PROTO_63:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R5 K6 [{"sendTokenEnabled", "tokenOutcome"}]
        6 GETTABLEKS                       R6 R0 K4 ["sendTokenEnabled"]
        8 SETTABLEKS                       R6 R5 K4 ["sendTokenEnabled"]
       10 GETTABLEKS                       R6 R0 K5 ["tokenOutcome"]
       12 SETTABLEKS                       R6 R5 K5 ["tokenOutcome"]
       14 GETUPVAL                         R6 2
       15 GETTABLEKS                       R6 R6 K7 ["assign"]
       17 MOVE                             R7 R5
       18 DUPTABLE                         R8 K9 [{"timestampMilliseconds"}]
       19 GETUPVAL                         R9 3
       20 GETTABLEKS                       R9 R9 K10 ["getTimestampMilliseconds"]
       22 CALL                             R9 0 1
       23 SETTABLEKS                       R9 R8 K8 ["timestampMilliseconds"]
       25 CALL                             R6 2 1
       26 MOVE                             R4 R6
       27 SETTABLEKS                       R4 R3 K1 ["customFields"]
       29 NEWTABLE                         R4 0 0
       31 GETUPVAL                         R5 4
       32 GETTABLEKS                       R5 R5 K11 ["StandardizedFields"]
       34 LOADNIL                          R6
       35 LOADNIL                          R7
       36 FORGPREP                         R5
       37 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       39 MOVE                             R11 R4
       40 MOVE                             R12 R9
       41 GETIMPORT                        R10 K14 [table.insert]
       43 CALL                             R10 2 0
       44 FORGLOOP                         R5 2 ; [-8]
       46 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       48 CALL                             R1 2 0
       49 GETUPVAL                         R1 0
       50 GETTABLEKS                       R1 R1 K15 ["logCounter"]
       52 GETUPVAL                         R2 5
       53 LOADN                            R3 1
       54 DUPTABLE                         R4 K16 [{"customFields"}]
       55 GETUPVAL                         R5 6
       56 DUPTABLE                         R6 K17 [{"sendTokenEnabled"}]
       57 GETTABLEKS                       R8 R0 K4 ["sendTokenEnabled"]
       59 FASTCALL1                        TOSTRING R8 ; [+2]
       60 GETIMPORT                        R7 K19 [tostring]
       62 CALL                             R7 1 1
       63 SETTABLEKS                       R7 R6 K4 ["sendTokenEnabled"]
       65 CALL                             R5 1 1
       66 SETTABLEKS                       R5 R4 K1 ["customFields"]
       68 CALL                             R1 3 0
       69 RETURN                           R0 0

PROTO_64:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K4 [{"dismissed"}]
        8 GETTABLEKS                       R7 R0 K3 ["dismissed"]
       10 SETTABLEKS                       R7 R6 K3 ["dismissed"]
       12 CALL                             R5 1 1
       13 SETTABLEKS                       R5 R4 K1 ["customFields"]
       15 CALL                             R1 3 0
       16 DUPTABLE                         R2 K14 [{"requestId", "conversationId", "threadId", "assistantMode", "dismissed", "questionCount", "questionsJson", "answersJson", "customAnswerCount", "predefinedAnswerCount"}]
       17 GETTABLEKS                       R3 R0 K15 ["messageGuid"]
       19 SETTABLEKS                       R3 R2 K5 ["requestId"]
       21 GETTABLEKS                       R3 R0 K16 ["sessionId"]
       23 SETTABLEKS                       R3 R2 K6 ["conversationId"]
       25 GETTABLEKS                       R3 R0 K7 ["threadId"]
       27 SETTABLEKS                       R3 R2 K7 ["threadId"]
       29 GETTABLEKS                       R3 R0 K8 ["assistantMode"]
       31 SETTABLEKS                       R3 R2 K8 ["assistantMode"]
       33 GETTABLEKS                       R3 R0 K3 ["dismissed"]
       35 SETTABLEKS                       R3 R2 K3 ["dismissed"]
       37 GETTABLEKS                       R3 R0 K9 ["questionCount"]
       39 SETTABLEKS                       R3 R2 K9 ["questionCount"]
       41 GETTABLEKS                       R3 R0 K10 ["questionsJson"]
       43 SETTABLEKS                       R3 R2 K10 ["questionsJson"]
       45 GETTABLEKS                       R3 R0 K11 ["answersJson"]
       47 SETTABLEKS                       R3 R2 K11 ["answersJson"]
       49 GETTABLEKS                       R3 R0 K12 ["customAnswerCount"]
       51 SETTABLEKS                       R3 R2 K12 ["customAnswerCount"]
       53 GETTABLEKS                       R3 R0 K13 ["predefinedAnswerCount"]
       55 SETTABLEKS                       R3 R2 K13 ["predefinedAnswerCount"]
       57 GETUPVAL                         R3 3
       58 GETTABLEKS                       R3 R3 K17 ["assign"]
       60 MOVE                             R4 R2
       61 DUPTABLE                         R5 K19 [{"timestampMilliseconds"}]
       62 GETUPVAL                         R6 4
       63 GETTABLEKS                       R6 R6 K20 ["getTimestampMilliseconds"]
       65 CALL                             R6 0 1
       66 SETTABLEKS                       R6 R5 K18 ["timestampMilliseconds"]
       68 CALL                             R3 2 1
       69 MOVE                             R1 R3
       70 GETUPVAL                         R2 0
       71 GETTABLEKS                       R2 R2 K21 ["logEvent"]
       73 GETUPVAL                         R3 5
       74 DUPTABLE                         R4 K23 [{"customFields", "standardizedFields"}]
       75 SETTABLEKS                       R1 R4 K1 ["customFields"]
       77 NEWTABLE                         R5 0 0
       79 GETUPVAL                         R6 6
       80 GETTABLEKS                       R6 R6 K24 ["StandardizedFields"]
       82 LOADNIL                          R7
       83 LOADNIL                          R8
       84 FORGPREP                         R6
       85 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       87 MOVE                             R12 R5
       88 MOVE                             R13 R10
       89 GETIMPORT                        R11 K27 [table.insert]
       91 CALL                             R11 2 0
       92 FORGLOOP                         R6 2 ; [-8]
       94 SETTABLEKS                       R5 R4 K22 ["standardizedFields"]
       96 CALL                             R2 2 0
       97 RETURN                           R0 0

PROTO_65:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K4 [{"decision"}]
        8 GETTABLEKS                       R7 R0 K3 ["decision"]
       10 SETTABLEKS                       R7 R6 K3 ["decision"]
       12 CALL                             R5 1 1
       13 SETTABLEKS                       R5 R4 K1 ["customFields"]
       15 CALL                             R1 3 0
       16 DUPTABLE                         R2 K13 [{"requestId", "conversationId", "threadId", "assistantMode", "decision", "planTitle", "planSummary", "todoCount", "todosJson"}]
       17 GETTABLEKS                       R3 R0 K14 ["messageGuid"]
       19 SETTABLEKS                       R3 R2 K5 ["requestId"]
       21 GETTABLEKS                       R3 R0 K15 ["sessionId"]
       23 SETTABLEKS                       R3 R2 K6 ["conversationId"]
       25 GETTABLEKS                       R3 R0 K7 ["threadId"]
       27 SETTABLEKS                       R3 R2 K7 ["threadId"]
       29 GETTABLEKS                       R3 R0 K8 ["assistantMode"]
       31 SETTABLEKS                       R3 R2 K8 ["assistantMode"]
       33 GETTABLEKS                       R3 R0 K3 ["decision"]
       35 SETTABLEKS                       R3 R2 K3 ["decision"]
       37 GETTABLEKS                       R3 R0 K9 ["planTitle"]
       39 SETTABLEKS                       R3 R2 K9 ["planTitle"]
       41 GETTABLEKS                       R3 R0 K10 ["planSummary"]
       43 SETTABLEKS                       R3 R2 K10 ["planSummary"]
       45 GETTABLEKS                       R3 R0 K11 ["todoCount"]
       47 SETTABLEKS                       R3 R2 K11 ["todoCount"]
       49 GETTABLEKS                       R3 R0 K12 ["todosJson"]
       51 SETTABLEKS                       R3 R2 K12 ["todosJson"]
       53 GETUPVAL                         R3 3
       54 GETTABLEKS                       R3 R3 K16 ["assign"]
       56 MOVE                             R4 R2
       57 DUPTABLE                         R5 K18 [{"timestampMilliseconds"}]
       58 GETUPVAL                         R6 4
       59 GETTABLEKS                       R6 R6 K19 ["getTimestampMilliseconds"]
       61 CALL                             R6 0 1
       62 SETTABLEKS                       R6 R5 K17 ["timestampMilliseconds"]
       64 CALL                             R3 2 1
       65 MOVE                             R1 R3
       66 GETUPVAL                         R2 0
       67 GETTABLEKS                       R2 R2 K20 ["logEvent"]
       69 GETUPVAL                         R3 5
       70 DUPTABLE                         R4 K22 [{"customFields", "standardizedFields"}]
       71 SETTABLEKS                       R1 R4 K1 ["customFields"]
       73 NEWTABLE                         R5 0 0
       75 GETUPVAL                         R6 6
       76 GETTABLEKS                       R6 R6 K23 ["StandardizedFields"]
       78 LOADNIL                          R7
       79 LOADNIL                          R8
       80 FORGPREP                         R6
       81 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       83 MOVE                             R12 R5
       84 MOVE                             R13 R10
       85 GETIMPORT                        R11 K26 [table.insert]
       87 CALL                             R11 2 0
       88 FORGLOOP                         R6 2 ; [-8]
       90 SETTABLEKS                       R5 R4 K21 ["standardizedFields"]
       92 CALL                             R2 2 0
       93 RETURN                           R0 0

PROTO_66:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["logCounter"]
        3 GETUPVAL                         R1 1
        4 LOADN                            R2 1
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_67:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R5 K11 [{"conversationId", "threadId", "creationReason", "sourceThreadId", "rootThreadId", "titleAtCreate", "namingSource"}]
        6 GETTABLEKS                       R6 R0 K4 ["conversationId"]
        8 SETTABLEKS                       R6 R5 K4 ["conversationId"]
       10 GETTABLEKS                       R6 R0 K5 ["threadId"]
       12 SETTABLEKS                       R6 R5 K5 ["threadId"]
       14 GETTABLEKS                       R6 R0 K6 ["creationReason"]
       16 SETTABLEKS                       R6 R5 K6 ["creationReason"]
       18 GETTABLEKS                       R6 R0 K7 ["sourceThreadId"]
       20 SETTABLEKS                       R6 R5 K7 ["sourceThreadId"]
       22 GETTABLEKS                       R6 R0 K8 ["rootThreadId"]
       24 SETTABLEKS                       R6 R5 K8 ["rootThreadId"]
       26 GETTABLEKS                       R6 R0 K9 ["titleAtCreate"]
       28 SETTABLEKS                       R6 R5 K9 ["titleAtCreate"]
       30 GETTABLEKS                       R6 R0 K10 ["namingSource"]
       32 SETTABLEKS                       R6 R5 K10 ["namingSource"]
       34 GETUPVAL                         R6 2
       35 GETTABLEKS                       R6 R6 K12 ["assign"]
       37 MOVE                             R7 R5
       38 DUPTABLE                         R8 K14 [{"timestampMilliseconds"}]
       39 GETUPVAL                         R9 3
       40 GETTABLEKS                       R9 R9 K15 ["getTimestampMilliseconds"]
       42 CALL                             R9 0 1
       43 SETTABLEKS                       R9 R8 K13 ["timestampMilliseconds"]
       45 CALL                             R6 2 1
       46 MOVE                             R4 R6
       47 SETTABLEKS                       R4 R3 K1 ["customFields"]
       49 NEWTABLE                         R4 0 0
       51 GETUPVAL                         R5 4
       52 GETTABLEKS                       R5 R5 K16 ["StandardizedFields"]
       54 LOADNIL                          R6
       55 LOADNIL                          R7
       56 FORGPREP                         R5
       57 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       59 MOVE                             R11 R4
       60 MOVE                             R12 R9
       61 GETIMPORT                        R10 K19 [table.insert]
       63 CALL                             R10 2 0
       64 FORGLOOP                         R5 2 ; [-8]
       66 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       68 CALL                             R1 2 0
       69 RETURN                           R0 0

PROTO_68:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R5 K9 [{"conversationId", "threadId", "oldTitle", "newTitle", "namingSource"}]
        6 GETTABLEKS                       R6 R0 K4 ["conversationId"]
        8 SETTABLEKS                       R6 R5 K4 ["conversationId"]
       10 GETTABLEKS                       R6 R0 K5 ["threadId"]
       12 SETTABLEKS                       R6 R5 K5 ["threadId"]
       14 GETTABLEKS                       R6 R0 K6 ["oldTitle"]
       16 SETTABLEKS                       R6 R5 K6 ["oldTitle"]
       18 GETTABLEKS                       R6 R0 K7 ["newTitle"]
       20 SETTABLEKS                       R6 R5 K7 ["newTitle"]
       22 GETTABLEKS                       R6 R0 K8 ["namingSource"]
       24 SETTABLEKS                       R6 R5 K8 ["namingSource"]
       26 GETUPVAL                         R6 2
       27 GETTABLEKS                       R6 R6 K10 ["assign"]
       29 MOVE                             R7 R5
       30 DUPTABLE                         R8 K12 [{"timestampMilliseconds"}]
       31 GETUPVAL                         R9 3
       32 GETTABLEKS                       R9 R9 K13 ["getTimestampMilliseconds"]
       34 CALL                             R9 0 1
       35 SETTABLEKS                       R9 R8 K11 ["timestampMilliseconds"]
       37 CALL                             R6 2 1
       38 MOVE                             R4 R6
       39 SETTABLEKS                       R4 R3 K1 ["customFields"]
       41 NEWTABLE                         R4 0 0
       43 GETUPVAL                         R5 4
       44 GETTABLEKS                       R5 R5 K14 ["StandardizedFields"]
       46 LOADNIL                          R6
       47 LOADNIL                          R7
       48 FORGPREP                         R5
       49 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       51 MOVE                             R11 R4
       52 MOVE                             R12 R9
       53 GETIMPORT                        R10 K17 [table.insert]
       55 CALL                             R10 2 0
       56 FORGLOOP                         R5 2 ; [-8]
       58 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       60 CALL                             R1 2 0
       61 RETURN                           R0 0

PROTO_69:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R5 K7 [{"conversationId", "threadId", "isPinned"}]
        6 GETTABLEKS                       R6 R0 K4 ["conversationId"]
        8 SETTABLEKS                       R6 R5 K4 ["conversationId"]
       10 GETTABLEKS                       R6 R0 K5 ["threadId"]
       12 SETTABLEKS                       R6 R5 K5 ["threadId"]
       14 GETTABLEKS                       R6 R0 K6 ["isPinned"]
       16 SETTABLEKS                       R6 R5 K6 ["isPinned"]
       18 GETUPVAL                         R6 2
       19 GETTABLEKS                       R6 R6 K8 ["assign"]
       21 MOVE                             R7 R5
       22 DUPTABLE                         R8 K10 [{"timestampMilliseconds"}]
       23 GETUPVAL                         R9 3
       24 GETTABLEKS                       R9 R9 K11 ["getTimestampMilliseconds"]
       26 CALL                             R9 0 1
       27 SETTABLEKS                       R9 R8 K9 ["timestampMilliseconds"]
       29 CALL                             R6 2 1
       30 MOVE                             R4 R6
       31 SETTABLEKS                       R4 R3 K1 ["customFields"]
       33 NEWTABLE                         R4 0 0
       35 GETUPVAL                         R5 4
       36 GETTABLEKS                       R5 R5 K12 ["StandardizedFields"]
       38 LOADNIL                          R6
       39 LOADNIL                          R7
       40 FORGPREP                         R5
       41 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       43 MOVE                             R11 R4
       44 MOVE                             R12 R9
       45 GETIMPORT                        R10 K15 [table.insert]
       47 CALL                             R10 2 0
       48 FORGLOOP                         R5 2 ; [-8]
       50 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       52 CALL                             R1 2 0
       53 RETURN                           R0 0

PROTO_70:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R5 K7 [{"conversationId", "threadId", "deleteReason"}]
        6 GETTABLEKS                       R6 R0 K4 ["conversationId"]
        8 SETTABLEKS                       R6 R5 K4 ["conversationId"]
       10 GETTABLEKS                       R6 R0 K5 ["threadId"]
       12 SETTABLEKS                       R6 R5 K5 ["threadId"]
       14 GETTABLEKS                       R6 R0 K6 ["deleteReason"]
       16 SETTABLEKS                       R6 R5 K6 ["deleteReason"]
       18 GETUPVAL                         R6 2
       19 GETTABLEKS                       R6 R6 K8 ["assign"]
       21 MOVE                             R7 R5
       22 DUPTABLE                         R8 K10 [{"timestampMilliseconds"}]
       23 GETUPVAL                         R9 3
       24 GETTABLEKS                       R9 R9 K11 ["getTimestampMilliseconds"]
       26 CALL                             R9 0 1
       27 SETTABLEKS                       R9 R8 K9 ["timestampMilliseconds"]
       29 CALL                             R6 2 1
       30 MOVE                             R4 R6
       31 SETTABLEKS                       R4 R3 K1 ["customFields"]
       33 NEWTABLE                         R4 0 0
       35 GETUPVAL                         R5 4
       36 GETTABLEKS                       R5 R5 K12 ["StandardizedFields"]
       38 LOADNIL                          R6
       39 LOADNIL                          R7
       40 FORGPREP                         R5
       41 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       43 MOVE                             R11 R4
       44 MOVE                             R12 R9
       45 GETIMPORT                        R10 K15 [table.insert]
       47 CALL                             R10 2 0
       48 FORGLOOP                         R5 2 ; [-8]
       50 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       52 CALL                             R1 2 0
       53 RETURN                           R0 0

PROTO_71:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R5 K9 [{"conversationId", "newThreadId", "sourceThreadId", "titleAtDuplicate", "upToMessageId"}]
        6 GETTABLEKS                       R6 R0 K4 ["conversationId"]
        8 SETTABLEKS                       R6 R5 K4 ["conversationId"]
       10 GETTABLEKS                       R6 R0 K5 ["newThreadId"]
       12 SETTABLEKS                       R6 R5 K5 ["newThreadId"]
       14 GETTABLEKS                       R6 R0 K6 ["sourceThreadId"]
       16 SETTABLEKS                       R6 R5 K6 ["sourceThreadId"]
       18 GETTABLEKS                       R6 R0 K7 ["titleAtDuplicate"]
       20 SETTABLEKS                       R6 R5 K7 ["titleAtDuplicate"]
       22 GETTABLEKS                       R6 R0 K8 ["upToMessageId"]
       24 SETTABLEKS                       R6 R5 K8 ["upToMessageId"]
       26 GETUPVAL                         R6 2
       27 GETTABLEKS                       R6 R6 K10 ["assign"]
       29 MOVE                             R7 R5
       30 DUPTABLE                         R8 K12 [{"timestampMilliseconds"}]
       31 GETUPVAL                         R9 3
       32 GETTABLEKS                       R9 R9 K13 ["getTimestampMilliseconds"]
       34 CALL                             R9 0 1
       35 SETTABLEKS                       R9 R8 K11 ["timestampMilliseconds"]
       37 CALL                             R6 2 1
       38 MOVE                             R4 R6
       39 SETTABLEKS                       R4 R3 K1 ["customFields"]
       41 NEWTABLE                         R4 0 0
       43 GETUPVAL                         R5 4
       44 GETTABLEKS                       R5 R5 K14 ["StandardizedFields"]
       46 LOADNIL                          R6
       47 LOADNIL                          R7
       48 FORGPREP                         R5
       49 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       51 MOVE                             R11 R4
       52 MOVE                             R12 R9
       53 GETIMPORT                        R10 K17 [table.insert]
       55 CALL                             R10 2 0
       56 FORGLOOP                         R5 2 ; [-8]
       58 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       60 CALL                             R1 2 0
       61 RETURN                           R0 0

PROTO_72:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R5 K6 [{"integrationId", "action"}]
        6 GETTABLEKS                       R6 R0 K4 ["integrationId"]
        8 SETTABLEKS                       R6 R5 K4 ["integrationId"]
       10 GETTABLEKS                       R6 R0 K5 ["action"]
       12 SETTABLEKS                       R6 R5 K5 ["action"]
       14 GETUPVAL                         R6 2
       15 GETTABLEKS                       R6 R6 K7 ["assign"]
       17 MOVE                             R7 R5
       18 DUPTABLE                         R8 K9 [{"timestampMilliseconds"}]
       19 GETUPVAL                         R9 3
       20 GETTABLEKS                       R9 R9 K10 ["getTimestampMilliseconds"]
       22 CALL                             R9 0 1
       23 SETTABLEKS                       R9 R8 K8 ["timestampMilliseconds"]
       25 CALL                             R6 2 1
       26 MOVE                             R4 R6
       27 SETTABLEKS                       R4 R3 K1 ["customFields"]
       29 NEWTABLE                         R4 0 0
       31 GETUPVAL                         R5 4
       32 GETTABLEKS                       R5 R5 K11 ["StandardizedFields"]
       34 LOADNIL                          R6
       35 LOADNIL                          R7
       36 FORGPREP                         R5
       37 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       39 MOVE                             R11 R4
       40 MOVE                             R12 R9
       41 GETIMPORT                        R10 K14 [table.insert]
       43 CALL                             R10 2 0
       44 FORGLOOP                         R5 2 ; [-8]
       46 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       48 CALL                             R1 2 0
       49 RETURN                           R0 0

PROTO_73:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"customFields"}]
        5 DUPTABLE                         R5 K6 [{"harness", "outcome", "reason"}]
        6 GETTABLEKS                       R6 R0 K3 ["harness"]
        8 SETTABLEKS                       R6 R5 K3 ["harness"]
       10 GETTABLEKS                       R6 R0 K4 ["outcome"]
       12 SETTABLEKS                       R6 R5 K4 ["outcome"]
       14 GETTABLEKS                       R6 R0 K5 ["reason"]
       16 SETTABLEKS                       R6 R5 K5 ["reason"]
       18 GETUPVAL                         R6 2
       19 GETTABLEKS                       R6 R6 K7 ["assign"]
       21 MOVE                             R7 R5
       22 DUPTABLE                         R8 K9 [{"timestampMilliseconds"}]
       23 GETUPVAL                         R9 3
       24 GETTABLEKS                       R9 R9 K10 ["getTimestampMilliseconds"]
       26 CALL                             R9 0 1
       27 SETTABLEKS                       R9 R8 K8 ["timestampMilliseconds"]
       29 CALL                             R6 2 1
       30 MOVE                             R4 R6
       31 SETTABLEKS                       R4 R3 K1 ["customFields"]
       33 CALL                             R1 2 0
       34 GETUPVAL                         R1 0
       35 GETTABLEKS                       R1 R1 K11 ["logCounter"]
       37 GETUPVAL                         R2 4
       38 LOADN                            R3 1
       39 DUPTABLE                         R4 K2 [{"customFields"}]
       40 GETUPVAL                         R5 5
       41 DUPTABLE                         R6 K6 [{"harness", "outcome", "reason"}]
       42 GETTABLEKS                       R7 R0 K3 ["harness"]
       44 SETTABLEKS                       R7 R6 K3 ["harness"]
       46 GETTABLEKS                       R7 R0 K4 ["outcome"]
       48 SETTABLEKS                       R7 R6 K4 ["outcome"]
       50 GETTABLEKS                       R8 R0 K5 ["reason"]
       52 ORK                              R7 R8 K12 ["none"]
       53 SETTABLEKS                       R7 R6 K5 ["reason"]
       55 CALL                             R5 1 1
       56 SETTABLEKS                       R5 R4 K1 ["customFields"]
       58 CALL                             R1 3 0
       59 RETURN                           R0 0

PROTO_74:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K6 [{"harness", "outcome", "reason"}]
        8 GETTABLEKS                       R7 R0 K3 ["harness"]
       10 SETTABLEKS                       R7 R6 K3 ["harness"]
       12 GETTABLEKS                       R7 R0 K4 ["outcome"]
       14 SETTABLEKS                       R7 R6 K4 ["outcome"]
       16 GETTABLEKS                       R8 R0 K5 ["reason"]
       18 ORK                              R7 R8 K7 ["none"]
       19 SETTABLEKS                       R7 R6 K5 ["reason"]
       21 CALL                             R5 1 1
       22 SETTABLEKS                       R5 R4 K1 ["customFields"]
       24 CALL                             R1 3 0
       25 RETURN                           R0 0

PROTO_75:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R5 K8 [{"conversationId", "previousThreadId", "nextThreadId", "source"}]
        6 GETTABLEKS                       R6 R0 K4 ["conversationId"]
        8 SETTABLEKS                       R6 R5 K4 ["conversationId"]
       10 GETTABLEKS                       R6 R0 K5 ["previousThreadId"]
       12 SETTABLEKS                       R6 R5 K5 ["previousThreadId"]
       14 GETTABLEKS                       R6 R0 K6 ["nextThreadId"]
       16 SETTABLEKS                       R6 R5 K6 ["nextThreadId"]
       18 GETTABLEKS                       R6 R0 K7 ["source"]
       20 SETTABLEKS                       R6 R5 K7 ["source"]
       22 GETUPVAL                         R6 2
       23 GETTABLEKS                       R6 R6 K9 ["assign"]
       25 MOVE                             R7 R5
       26 DUPTABLE                         R8 K11 [{"timestampMilliseconds"}]
       27 GETUPVAL                         R9 3
       28 GETTABLEKS                       R9 R9 K12 ["getTimestampMilliseconds"]
       30 CALL                             R9 0 1
       31 SETTABLEKS                       R9 R8 K10 ["timestampMilliseconds"]
       33 CALL                             R6 2 1
       34 MOVE                             R4 R6
       35 SETTABLEKS                       R4 R3 K1 ["customFields"]
       37 NEWTABLE                         R4 0 0
       39 GETUPVAL                         R5 4
       40 GETTABLEKS                       R5 R5 K13 ["StandardizedFields"]
       42 LOADNIL                          R6
       43 LOADNIL                          R7
       44 FORGPREP                         R5
       45 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       47 MOVE                             R11 R4
       48 MOVE                             R12 R9
       49 GETIMPORT                        R10 K16 [table.insert]
       51 CALL                             R10 2 0
       52 FORGLOOP                         R5 2 ; [-8]
       54 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       56 CALL                             R1 2 0
       57 RETURN                           R0 0

PROTO_76:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 NEWTABLE                         R6 0 0
        9 CALL                             R5 1 1
       10 SETTABLEKS                       R5 R4 K1 ["customFields"]
       12 CALL                             R1 3 0
       13 GETUPVAL                         R1 0
       14 GETTABLEKS                       R1 R1 K3 ["logEvent"]
       16 GETUPVAL                         R2 3
       17 DUPTABLE                         R3 K5 [{"customFields", "standardizedFields"}]
       18 DUPTABLE                         R5 K8 [{"threadId", "messageCount"}]
       19 GETTABLEKS                       R6 R0 K6 ["threadId"]
       21 SETTABLEKS                       R6 R5 K6 ["threadId"]
       23 GETTABLEKS                       R6 R0 K7 ["messageCount"]
       25 SETTABLEKS                       R6 R5 K7 ["messageCount"]
       27 GETUPVAL                         R6 4
       28 GETTABLEKS                       R6 R6 K9 ["assign"]
       30 MOVE                             R7 R5
       31 DUPTABLE                         R8 K11 [{"timestampMilliseconds"}]
       32 GETUPVAL                         R9 5
       33 GETTABLEKS                       R9 R9 K12 ["getTimestampMilliseconds"]
       35 CALL                             R9 0 1
       36 SETTABLEKS                       R9 R8 K10 ["timestampMilliseconds"]
       38 CALL                             R6 2 1
       39 MOVE                             R4 R6
       40 SETTABLEKS                       R4 R3 K1 ["customFields"]
       42 NEWTABLE                         R4 0 0
       44 GETUPVAL                         R5 6
       45 GETTABLEKS                       R5 R5 K13 ["StandardizedFields"]
       47 LOADNIL                          R6
       48 LOADNIL                          R7
       49 FORGPREP                         R5
       50 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       52 MOVE                             R11 R4
       53 MOVE                             R12 R9
       54 GETIMPORT                        R10 K16 [table.insert]
       56 CALL                             R10 2 0
       57 FORGLOOP                         R5 2 ; [-8]
       59 SETTABLEKS                       R4 R3 K4 ["standardizedFields"]
       61 CALL                             R1 2 0
       62 RETURN                           R0 0

PROTO_77:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 NEWTABLE                         R6 0 0
        9 CALL                             R5 1 1
       10 SETTABLEKS                       R5 R4 K1 ["customFields"]
       12 CALL                             R1 3 0
       13 GETUPVAL                         R1 0
       14 GETTABLEKS                       R1 R1 K3 ["logEvent"]
       16 GETUPVAL                         R2 3
       17 DUPTABLE                         R3 K5 [{"customFields", "standardizedFields"}]
       18 DUPTABLE                         R5 K17 [{"threadId", "requestId", "model", "errorMessage", "messageCount", "originalMessageCount", "originalContextTokens", "originalTranscriptSize", "originalTranscript", "fallbackMessageSize", "fallbackMessage"}]
       19 GETTABLEKS                       R6 R0 K6 ["threadId"]
       21 SETTABLEKS                       R6 R5 K6 ["threadId"]
       23 GETTABLEKS                       R6 R0 K18 ["messageGuid"]
       25 SETTABLEKS                       R6 R5 K7 ["requestId"]
       27 GETTABLEKS                       R6 R0 K8 ["model"]
       29 SETTABLEKS                       R6 R5 K8 ["model"]
       31 GETTABLEKS                       R6 R0 K9 ["errorMessage"]
       33 SETTABLEKS                       R6 R5 K9 ["errorMessage"]
       35 GETTABLEKS                       R6 R0 K10 ["messageCount"]
       37 SETTABLEKS                       R6 R5 K10 ["messageCount"]
       39 GETTABLEKS                       R6 R0 K11 ["originalMessageCount"]
       41 SETTABLEKS                       R6 R5 K11 ["originalMessageCount"]
       43 GETTABLEKS                       R6 R0 K12 ["originalContextTokens"]
       45 SETTABLEKS                       R6 R5 K12 ["originalContextTokens"]
       47 GETTABLEKS                       R6 R0 K13 ["originalTranscriptSize"]
       49 SETTABLEKS                       R6 R5 K13 ["originalTranscriptSize"]
       51 GETTABLEKS                       R6 R0 K14 ["originalTranscript"]
       53 SETTABLEKS                       R6 R5 K14 ["originalTranscript"]
       55 GETTABLEKS                       R6 R0 K15 ["fallbackMessageSize"]
       57 SETTABLEKS                       R6 R5 K15 ["fallbackMessageSize"]
       59 GETTABLEKS                       R6 R0 K16 ["fallbackMessage"]
       61 SETTABLEKS                       R6 R5 K16 ["fallbackMessage"]
       63 GETUPVAL                         R6 4
       64 GETTABLEKS                       R6 R6 K19 ["assign"]
       66 MOVE                             R7 R5
       67 DUPTABLE                         R8 K21 [{"timestampMilliseconds"}]
       68 GETUPVAL                         R9 5
       69 GETTABLEKS                       R9 R9 K22 ["getTimestampMilliseconds"]
       71 CALL                             R9 0 1
       72 SETTABLEKS                       R9 R8 K20 ["timestampMilliseconds"]
       74 CALL                             R6 2 1
       75 MOVE                             R4 R6
       76 SETTABLEKS                       R4 R3 K1 ["customFields"]
       78 NEWTABLE                         R4 0 0
       80 GETUPVAL                         R5 6
       81 GETTABLEKS                       R5 R5 K23 ["StandardizedFields"]
       83 LOADNIL                          R6
       84 LOADNIL                          R7
       85 FORGPREP                         R5
       86 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       88 MOVE                             R11 R4
       89 MOVE                             R12 R9
       90 GETIMPORT                        R10 K26 [table.insert]
       92 CALL                             R10 2 0
       93 FORGLOOP                         R5 2 ; [-8]
       95 SETTABLEKS                       R4 R3 K4 ["standardizedFields"]
       97 CALL                             R1 2 0
       98 RETURN                           R0 0

PROTO_78:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R5 K10 [{"action", "skillName", "skillDescription", "skillBody", "skillBodyLength", "isThirdPartyRequest"}]
        6 GETTABLEKS                       R6 R0 K4 ["action"]
        8 SETTABLEKS                       R6 R5 K4 ["action"]
       10 GETTABLEKS                       R6 R0 K5 ["skillName"]
       12 SETTABLEKS                       R6 R5 K5 ["skillName"]
       14 GETTABLEKS                       R6 R0 K6 ["skillDescription"]
       16 SETTABLEKS                       R6 R5 K6 ["skillDescription"]
       18 GETTABLEKS                       R6 R0 K7 ["skillBody"]
       20 SETTABLEKS                       R6 R5 K7 ["skillBody"]
       22 GETTABLEKS                       R7 R0 K7 ["skillBody"]
       24 LENGTH                           R6 R7
       25 SETTABLEKS                       R6 R5 K8 ["skillBodyLength"]
       27 GETTABLEKS                       R6 R0 K9 ["isThirdPartyRequest"]
       29 SETTABLEKS                       R6 R5 K9 ["isThirdPartyRequest"]
       31 GETUPVAL                         R6 2
       32 GETTABLEKS                       R6 R6 K11 ["assign"]
       34 MOVE                             R7 R5
       35 DUPTABLE                         R8 K13 [{"timestampMilliseconds"}]
       36 GETUPVAL                         R9 3
       37 GETTABLEKS                       R9 R9 K14 ["getTimestampMilliseconds"]
       39 CALL                             R9 0 1
       40 SETTABLEKS                       R9 R8 K12 ["timestampMilliseconds"]
       42 CALL                             R6 2 1
       43 MOVE                             R4 R6
       44 SETTABLEKS                       R4 R3 K1 ["customFields"]
       46 NEWTABLE                         R4 0 0
       48 GETUPVAL                         R5 4
       49 GETTABLEKS                       R5 R5 K15 ["StandardizedFields"]
       51 LOADNIL                          R6
       52 LOADNIL                          R7
       53 FORGPREP                         R5
       54 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       56 MOVE                             R11 R4
       57 MOVE                             R12 R9
       58 GETIMPORT                        R10 K18 [table.insert]
       60 CALL                             R10 2 0
       61 FORGLOOP                         R5 2 ; [-8]
       63 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       65 CALL                             R1 2 0
       66 RETURN                           R0 0

PROTO_79:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["redact"]
        3 GETTABLEKS                       R2 R0 K1 ["feedback"]
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["logEvent"]
        9 GETUPVAL                         R3 2
       10 DUPTABLE                         R4 K5 [{"customFields", "standardizedFields"}]
       11 DUPTABLE                         R6 K9 [{"feedback", "feedbackCharacters", "clientName", "studioSessionId"}]
       12 SETTABLEKS                       R1 R6 K1 ["feedback"]
       14 LENGTH                           R7 R1
       15 SETTABLEKS                       R7 R6 K6 ["feedbackCharacters"]
       17 GETTABLEKS                       R7 R0 K7 ["clientName"]
       19 SETTABLEKS                       R7 R6 K7 ["clientName"]
       21 GETTABLEKS                       R7 R0 K8 ["studioSessionId"]
       23 SETTABLEKS                       R7 R6 K8 ["studioSessionId"]
       25 GETUPVAL                         R7 3
       26 GETTABLEKS                       R7 R7 K10 ["assign"]
       28 MOVE                             R8 R6
       29 DUPTABLE                         R9 K12 [{"timestampMilliseconds"}]
       30 GETUPVAL                         R10 4
       31 GETTABLEKS                       R10 R10 K13 ["getTimestampMilliseconds"]
       33 CALL                             R10 0 1
       34 SETTABLEKS                       R10 R9 K11 ["timestampMilliseconds"]
       36 CALL                             R7 2 1
       37 MOVE                             R5 R7
       38 SETTABLEKS                       R5 R4 K3 ["customFields"]
       40 NEWTABLE                         R5 0 0
       42 GETUPVAL                         R6 5
       43 GETTABLEKS                       R6 R6 K14 ["StandardizedFields"]
       45 LOADNIL                          R7
       46 LOADNIL                          R8
       47 FORGPREP                         R6
       48 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       50 MOVE                             R12 R5
       51 MOVE                             R13 R10
       52 GETIMPORT                        R11 K17 [table.insert]
       54 CALL                             R11 2 0
       55 FORGLOOP                         R6 2 ; [-8]
       57 SETTABLEKS                       R5 R4 K4 ["standardizedFields"]
       59 CALL                             R2 2 0
       60 RETURN                           R0 0

PROTO_80:
        0 GETTABLEKS                       R1 R0 K0 ["thinkingText"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["logEvent"]
        5 GETUPVAL                         R3 1
        6 DUPTABLE                         R4 K4 [{"customFields", "standardizedFields"}]
        7 DUPTABLE                         R6 K12 [{"requestId", "conversationId", "thinkingText", "thinkingTextCharacters", "isSubagent", "currentSubagent", "parentMessageGuid", "parentToolId"}]
        8 GETTABLEKS                       R7 R0 K13 ["messageGuid"]
       10 SETTABLEKS                       R7 R6 K5 ["requestId"]
       12 GETTABLEKS                       R7 R0 K14 ["sessionId"]
       14 SETTABLEKS                       R7 R6 K6 ["conversationId"]
       16 SETTABLEKS                       R1 R6 K0 ["thinkingText"]
       18 JUMPIFNOT                        R1 ; [+2]
       19 LENGTH                           R7 R1
       20 JUMP                             ; [+1]
       21 LOADNIL                          R7
       22 SETTABLEKS                       R7 R6 K7 ["thinkingTextCharacters"]
       24 GETTABLEKS                       R7 R0 K8 ["isSubagent"]
       26 SETTABLEKS                       R7 R6 K8 ["isSubagent"]
       28 GETTABLEKS                       R7 R0 K9 ["currentSubagent"]
       30 SETTABLEKS                       R7 R6 K9 ["currentSubagent"]
       32 GETTABLEKS                       R7 R0 K10 ["parentMessageGuid"]
       34 SETTABLEKS                       R7 R6 K10 ["parentMessageGuid"]
       36 GETTABLEKS                       R7 R0 K11 ["parentToolId"]
       38 SETTABLEKS                       R7 R6 K11 ["parentToolId"]
       40 GETUPVAL                         R7 2
       41 GETTABLEKS                       R7 R7 K15 ["assign"]
       43 MOVE                             R8 R6
       44 DUPTABLE                         R9 K17 [{"timestampMilliseconds"}]
       45 GETUPVAL                         R10 3
       46 GETTABLEKS                       R10 R10 K18 ["getTimestampMilliseconds"]
       48 CALL                             R10 0 1
       49 SETTABLEKS                       R10 R9 K16 ["timestampMilliseconds"]
       51 CALL                             R7 2 1
       52 MOVE                             R5 R7
       53 SETTABLEKS                       R5 R4 K2 ["customFields"]
       55 NEWTABLE                         R5 0 0
       57 GETUPVAL                         R6 4
       58 GETTABLEKS                       R6 R6 K19 ["StandardizedFields"]
       60 LOADNIL                          R7
       61 LOADNIL                          R8
       62 FORGPREP                         R6
       63 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       65 MOVE                             R12 R5
       66 MOVE                             R13 R10
       67 GETIMPORT                        R11 K22 [table.insert]
       69 CALL                             R11 2 0
       70 FORGLOOP                         R6 2 ; [-8]
       72 SETTABLEKS                       R5 R4 K3 ["standardizedFields"]
       74 CALL                             R2 2 0
       75 RETURN                           R0 0

PROTO_81:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logStat"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R3 R0 K1 ["latencyMs"]
        6 DUPTABLE                         R4 K3 [{"customFields"}]
        7 GETUPVAL                         R5 2
        8 DUPTABLE                         R6 K7 [{"operation", "scope", "success"}]
        9 GETTABLEKS                       R7 R0 K4 ["operation"]
       11 SETTABLEKS                       R7 R6 K4 ["operation"]
       13 GETTABLEKS                       R7 R0 K5 ["scope"]
       15 SETTABLEKS                       R7 R6 K5 ["scope"]
       17 GETTABLEKS                       R7 R0 K6 ["success"]
       19 SETTABLEKS                       R7 R6 K6 ["success"]
       21 CALL                             R5 1 1
       22 SETTABLEKS                       R5 R4 K2 ["customFields"]
       24 CALL                             R1 3 0
       25 GETTABLEKS                       R2 R0 K6 ["success"]
       27 JUMPIFNOT                        R2 ; [+2]
       28 GETUPVAL                         R1 3
       29 JUMP                             ; [+1]
       30 GETUPVAL                         R1 4
       31 GETUPVAL                         R2 0
       32 GETTABLEKS                       R2 R2 K8 ["logCounter"]
       34 MOVE                             R3 R1
       35 LOADN                            R4 1
       36 DUPTABLE                         R5 K3 [{"customFields"}]
       37 GETUPVAL                         R6 2
       38 DUPTABLE                         R7 K9 [{"operation", "scope"}]
       39 GETTABLEKS                       R8 R0 K4 ["operation"]
       41 SETTABLEKS                       R8 R7 K4 ["operation"]
       43 GETTABLEKS                       R8 R0 K5 ["scope"]
       45 SETTABLEKS                       R8 R7 K5 ["scope"]
       47 CALL                             R6 1 1
       48 SETTABLEKS                       R6 R5 K2 ["customFields"]
       50 CALL                             R2 3 0
       51 RETURN                           R0 0

PROTO_82:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 CAPTURE                          UPVAL U7
        9 CAPTURE                          UPVAL U8
       10 CAPTURE                          UPVAL U9
       11 CAPTURE                          UPVAL U10
       12 CAPTURE                          VAL R0
       13 DUPCLOSURE                       R2 K0 [PROTO_23]
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          UPVAL U7
       17 CAPTURE                          UPVAL U8
       18 CAPTURE                          UPVAL U4
       19 CAPTURE                          UPVAL U9
       20 CAPTURE                          UPVAL U10
       21 DUPCLOSURE                       R3 K1 [PROTO_24]
       22 CAPTURE                          UPVAL U7
       23 CAPTURE                          UPVAL U8
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          UPVAL U11
       26 CAPTURE                          UPVAL U10
       27 DUPCLOSURE                       R4 K2 [PROTO_25]
       28 CAPTURE                          UPVAL U4
       29 CAPTURE                          UPVAL U12
       30 CAPTURE                          UPVAL U6
       31 CAPTURE                          UPVAL U7
       32 CAPTURE                          UPVAL U8
       33 CAPTURE                          UPVAL U13
       34 CAPTURE                          UPVAL U10
       35 NEWCLOSURE                       R5 P4
       36 CAPTURE                          UPVAL U4
       37 CAPTURE                          UPVAL U14
       38 CAPTURE                          UPVAL U6
       39 CAPTURE                          UPVAL U7
       40 CAPTURE                          UPVAL U8
       41 CAPTURE                          UPVAL U15
       42 CAPTURE                          UPVAL U10
       43 CAPTURE                          VAL R0
       44 NEWCLOSURE                       R6 P5
       45 CAPTURE                          UPVAL U4
       46 CAPTURE                          UPVAL U16
       47 CAPTURE                          UPVAL U6
       48 CAPTURE                          UPVAL U7
       49 CAPTURE                          UPVAL U8
       50 CAPTURE                          UPVAL U17
       51 CAPTURE                          UPVAL U10
       52 CAPTURE                          VAL R0
       53 DUPCLOSURE                       R7 K3 [PROTO_28]
       54 CAPTURE                          UPVAL U4
       55 CAPTURE                          UPVAL U18
       56 CAPTURE                          UPVAL U6
       57 DUPCLOSURE                       R8 K4 [PROTO_29]
       58 CAPTURE                          UPVAL U4
       59 CAPTURE                          UPVAL U19
       60 CAPTURE                          UPVAL U6
       61 DUPCLOSURE                       R9 K5 [PROTO_30]
       62 CAPTURE                          UPVAL U4
       63 CAPTURE                          UPVAL U20
       64 NEWCLOSURE                       R10 P9
       65 CAPTURE                          UPVAL U7
       66 CAPTURE                          UPVAL U8
       67 CAPTURE                          UPVAL U4
       68 CAPTURE                          UPVAL U21
       69 CAPTURE                          UPVAL U10
       70 CAPTURE                          VAL R0
       71 DUPCLOSURE                       R11 K6 [PROTO_32]
       72 CAPTURE                          UPVAL U7
       73 CAPTURE                          UPVAL U8
       74 CAPTURE                          UPVAL U4
       75 CAPTURE                          UPVAL U22
       76 CAPTURE                          UPVAL U10
       77 DUPCLOSURE                       R12 K7 [PROTO_33]
       78 CAPTURE                          UPVAL U4
       79 CAPTURE                          UPVAL U23
       80 CAPTURE                          UPVAL U6
       81 CAPTURE                          UPVAL U0
       82 CAPTURE                          UPVAL U1
       83 CAPTURE                          UPVAL U7
       84 CAPTURE                          UPVAL U8
       85 CAPTURE                          UPVAL U24
       86 CAPTURE                          UPVAL U25
       87 CAPTURE                          UPVAL U26
       88 CAPTURE                          UPVAL U10
       89 DUPCLOSURE                       R13 K8 [PROTO_34]
       90 CAPTURE                          UPVAL U4
       91 CAPTURE                          UPVAL U27
       92 CAPTURE                          UPVAL U6
       93 CAPTURE                          UPVAL U7
       94 CAPTURE                          UPVAL U8
       95 CAPTURE                          UPVAL U28
       96 CAPTURE                          UPVAL U29
       97 CAPTURE                          UPVAL U30
       98 CAPTURE                          UPVAL U10
       99 DUPCLOSURE                       R14 K9 [PROTO_35]
      100 CAPTURE                          UPVAL U4
      101 CAPTURE                          UPVAL U31
      102 CAPTURE                          UPVAL U6
      103 CAPTURE                          UPVAL U32
      104 CAPTURE                          UPVAL U0
      105 CAPTURE                          UPVAL U1
      106 CAPTURE                          UPVAL U33
      107 CAPTURE                          UPVAL U7
      108 CAPTURE                          UPVAL U8
      109 CAPTURE                          UPVAL U10
      110 DUPCLOSURE                       R15 K10 [PROTO_36]
      111 CAPTURE                          UPVAL U7
      112 CAPTURE                          UPVAL U8
      113 CAPTURE                          UPVAL U4
      114 CAPTURE                          UPVAL U34
      115 CAPTURE                          UPVAL U10
      116 DUPCLOSURE                       R16 K11 [PROTO_37]
      117 CAPTURE                          UPVAL U7
      118 CAPTURE                          UPVAL U8
      119 CAPTURE                          UPVAL U4
      120 CAPTURE                          UPVAL U35
      121 CAPTURE                          UPVAL U10
      122 DUPCLOSURE                       R17 K12 [PROTO_38]
      123 CAPTURE                          UPVAL U4
      124 CAPTURE                          UPVAL U36
      125 CAPTURE                          UPVAL U6
      126 CAPTURE                          UPVAL U0
      127 CAPTURE                          UPVAL U1
      128 CAPTURE                          UPVAL U7
      129 CAPTURE                          UPVAL U8
      130 CAPTURE                          UPVAL U2
      131 CAPTURE                          UPVAL U3
      132 CAPTURE                          UPVAL U37
      133 CAPTURE                          UPVAL U10
      134 DUPCLOSURE                       R18 K13 [PROTO_39]
      135 CAPTURE                          UPVAL U7
      136 CAPTURE                          UPVAL U8
      137 CAPTURE                          UPVAL U4
      138 CAPTURE                          UPVAL U38
      139 CAPTURE                          UPVAL U10
      140 DUPCLOSURE                       R19 K14 [PROTO_40]
      141 CAPTURE                          UPVAL U4
      142 CAPTURE                          UPVAL U39
      143 CAPTURE                          UPVAL U6
      144 DUPCLOSURE                       R20 K15 [PROTO_41]
      145 CAPTURE                          UPVAL U4
      146 CAPTURE                          UPVAL U40
      147 CAPTURE                          UPVAL U6
      148 CAPTURE                          UPVAL U41
      149 CAPTURE                          UPVAL U24
      150 CAPTURE                          UPVAL U7
      151 CAPTURE                          UPVAL U8
      152 CAPTURE                          UPVAL U42
      153 CAPTURE                          UPVAL U10
      154 DUPCLOSURE                       R21 K16 [PROTO_42]
      155 CAPTURE                          UPVAL U4
      156 CAPTURE                          UPVAL U43
      157 CAPTURE                          UPVAL U6
      158 CAPTURE                          UPVAL U44
      159 CAPTURE                          UPVAL U7
      160 CAPTURE                          UPVAL U8
      161 CAPTURE                          UPVAL U45
      162 CAPTURE                          UPVAL U10
      163 DUPCLOSURE                       R22 K17 [PROTO_43]
      164 CAPTURE                          UPVAL U4
      165 CAPTURE                          UPVAL U46
      166 CAPTURE                          UPVAL U6
      167 CAPTURE                          UPVAL U47
      168 CAPTURE                          UPVAL U7
      169 CAPTURE                          UPVAL U8
      170 CAPTURE                          UPVAL U48
      171 CAPTURE                          UPVAL U10
      172 DUPCLOSURE                       R23 K18 [PROTO_44]
      173 CAPTURE                          UPVAL U4
      174 CAPTURE                          UPVAL U49
      175 CAPTURE                          UPVAL U6
      176 CAPTURE                          UPVAL U24
      177 CAPTURE                          UPVAL U7
      178 CAPTURE                          UPVAL U8
      179 CAPTURE                          UPVAL U50
      180 CAPTURE                          UPVAL U10
      181 DUPCLOSURE                       R24 K19 [PROTO_45]
      182 CAPTURE                          UPVAL U4
      183 CAPTURE                          UPVAL U51
      184 CAPTURE                          UPVAL U7
      185 CAPTURE                          UPVAL U8
      186 CAPTURE                          UPVAL U10
      187 DUPCLOSURE                       R25 K20 [PROTO_46]
      188 CAPTURE                          UPVAL U4
      189 CAPTURE                          UPVAL U52
      190 CAPTURE                          UPVAL U7
      191 CAPTURE                          UPVAL U8
      192 CAPTURE                          UPVAL U10
      193 DUPCLOSURE                       R26 K21 [PROTO_47]
      194 CAPTURE                          UPVAL U4
      195 CAPTURE                          UPVAL U53
      196 CAPTURE                          UPVAL U7
      197 CAPTURE                          UPVAL U8
      198 CAPTURE                          UPVAL U10
      199 DUPCLOSURE                       R27 K22 [PROTO_48]
      200 CAPTURE                          UPVAL U4
      201 CAPTURE                          UPVAL U54
      202 CAPTURE                          UPVAL U7
      203 CAPTURE                          UPVAL U8
      204 CAPTURE                          UPVAL U10
      205 CAPTURE                          UPVAL U55
      206 CAPTURE                          UPVAL U6
      207 DUPCLOSURE                       R28 K23 [PROTO_49]
      208 CAPTURE                          UPVAL U4
      209 CAPTURE                          UPVAL U56
      210 CAPTURE                          UPVAL U7
      211 CAPTURE                          UPVAL U8
      212 CAPTURE                          UPVAL U10
      213 CAPTURE                          UPVAL U57
      214 CAPTURE                          UPVAL U6
      215 DUPCLOSURE                       R29 K24 [PROTO_50]
      216 CAPTURE                          UPVAL U3
      217 CAPTURE                          UPVAL U4
      218 CAPTURE                          UPVAL U58
      219 CAPTURE                          UPVAL U6
      220 DUPCLOSURE                       R30 K25 [PROTO_51]
      221 CAPTURE                          UPVAL U3
      222 CAPTURE                          UPVAL U4
      223 CAPTURE                          UPVAL U59
      224 CAPTURE                          UPVAL U7
      225 CAPTURE                          UPVAL U8
      226 CAPTURE                          UPVAL U10
      227 DUPCLOSURE                       R31 K26 [PROTO_52]
      228 CAPTURE                          UPVAL U3
      229 CAPTURE                          UPVAL U4
      230 CAPTURE                          UPVAL U60
      231 CAPTURE                          UPVAL U24
      232 CAPTURE                          UPVAL U7
      233 CAPTURE                          UPVAL U8
      234 CAPTURE                          UPVAL U10
      235 DUPCLOSURE                       R32 K27 [PROTO_53]
      236 CAPTURE                          UPVAL U3
      237 CAPTURE                          UPVAL U4
      238 CAPTURE                          UPVAL U61
      239 CAPTURE                          UPVAL U6
      240 CAPTURE                          UPVAL U62
      241 CAPTURE                          UPVAL U7
      242 CAPTURE                          UPVAL U8
      243 CAPTURE                          UPVAL U10
      244 DUPCLOSURE                       R33 K28 [PROTO_54]
      245 CAPTURE                          UPVAL U3
      246 CAPTURE                          UPVAL U4
      247 CAPTURE                          UPVAL U63
      248 CAPTURE                          UPVAL U6
      249 CAPTURE                          UPVAL U64
      250 CAPTURE                          UPVAL U7
      251 CAPTURE                          UPVAL U8
      252 CAPTURE                          UPVAL U10
      253 DUPCLOSURE                       R34 K29 [PROTO_55]
      254 CAPTURE                          UPVAL U4
      255 CAPTURE                          UPVAL U65
      256 CAPTURE                          UPVAL U6
      257 CAPTURE                          UPVAL U66
      258 CAPTURE                          UPVAL U7
      259 CAPTURE                          UPVAL U8
      260 CAPTURE                          UPVAL U10
      261 DUPCLOSURE                       R35 K30 [PROTO_56]
      262 CAPTURE                          UPVAL U4
      263 CAPTURE                          UPVAL U67
      264 CAPTURE                          UPVAL U6
      265 CAPTURE                          UPVAL U68
      266 CAPTURE                          UPVAL U25
      267 CAPTURE                          UPVAL U7
      268 CAPTURE                          UPVAL U8
      269 CAPTURE                          UPVAL U10
      270 DUPCLOSURE                       R36 K31 [PROTO_57]
      271 CAPTURE                          UPVAL U4
      272 CAPTURE                          UPVAL U69
      273 CAPTURE                          UPVAL U6
      274 CAPTURE                          UPVAL U70
      275 CAPTURE                          UPVAL U25
      276 CAPTURE                          UPVAL U7
      277 CAPTURE                          UPVAL U8
      278 CAPTURE                          UPVAL U10
      279 DUPCLOSURE                       R37 K32 [PROTO_58]
      280 CAPTURE                          UPVAL U4
      281 CAPTURE                          UPVAL U71
      282 CAPTURE                          UPVAL U7
      283 CAPTURE                          UPVAL U8
      284 CAPTURE                          UPVAL U10
      285 DUPCLOSURE                       R38 K33 [PROTO_59]
      286 CAPTURE                          UPVAL U4
      287 CAPTURE                          UPVAL U72
      288 CAPTURE                          UPVAL U6
      289 CAPTURE                          UPVAL U73
      290 CAPTURE                          UPVAL U7
      291 CAPTURE                          UPVAL U8
      292 CAPTURE                          UPVAL U10
      293 DUPCLOSURE                       R39 K34 [PROTO_60]
      294 CAPTURE                          UPVAL U4
      295 CAPTURE                          UPVAL U74
      296 CAPTURE                          UPVAL U7
      297 CAPTURE                          UPVAL U8
      298 CAPTURE                          UPVAL U10
      299 DUPCLOSURE                       R40 K35 [PROTO_61]
      300 CAPTURE                          UPVAL U4
      301 CAPTURE                          UPVAL U75
      302 CAPTURE                          UPVAL U7
      303 CAPTURE                          UPVAL U8
      304 CAPTURE                          UPVAL U10
      305 CAPTURE                          UPVAL U76
      306 CAPTURE                          UPVAL U6
      307 DUPCLOSURE                       R41 K36 [PROTO_62]
      308 CAPTURE                          UPVAL U4
      309 CAPTURE                          UPVAL U77
      310 CAPTURE                          UPVAL U25
      311 CAPTURE                          UPVAL U7
      312 CAPTURE                          UPVAL U8
      313 CAPTURE                          UPVAL U10
      314 CAPTURE                          UPVAL U78
      315 CAPTURE                          UPVAL U6
      316 DUPCLOSURE                       R42 K37 [PROTO_63]
      317 CAPTURE                          UPVAL U4
      318 CAPTURE                          UPVAL U79
      319 CAPTURE                          UPVAL U7
      320 CAPTURE                          UPVAL U8
      321 CAPTURE                          UPVAL U10
      322 CAPTURE                          UPVAL U80
      323 CAPTURE                          UPVAL U6
      324 DUPCLOSURE                       R43 K38 [PROTO_64]
      325 CAPTURE                          UPVAL U4
      326 CAPTURE                          UPVAL U81
      327 CAPTURE                          UPVAL U6
      328 CAPTURE                          UPVAL U7
      329 CAPTURE                          UPVAL U8
      330 CAPTURE                          UPVAL U82
      331 CAPTURE                          UPVAL U10
      332 DUPCLOSURE                       R44 K39 [PROTO_65]
      333 CAPTURE                          UPVAL U4
      334 CAPTURE                          UPVAL U83
      335 CAPTURE                          UPVAL U6
      336 CAPTURE                          UPVAL U7
      337 CAPTURE                          UPVAL U8
      338 CAPTURE                          UPVAL U84
      339 CAPTURE                          UPVAL U10
      340 DUPCLOSURE                       R45 K40 [PROTO_66]
      341 CAPTURE                          UPVAL U4
      342 CAPTURE                          UPVAL U85
      343 DUPCLOSURE                       R46 K41 [PROTO_67]
      344 CAPTURE                          UPVAL U4
      345 CAPTURE                          UPVAL U86
      346 CAPTURE                          UPVAL U7
      347 CAPTURE                          UPVAL U8
      348 CAPTURE                          UPVAL U10
      349 DUPCLOSURE                       R47 K42 [PROTO_68]
      350 CAPTURE                          UPVAL U4
      351 CAPTURE                          UPVAL U87
      352 CAPTURE                          UPVAL U7
      353 CAPTURE                          UPVAL U8
      354 CAPTURE                          UPVAL U10
      355 DUPCLOSURE                       R48 K43 [PROTO_69]
      356 CAPTURE                          UPVAL U4
      357 CAPTURE                          UPVAL U88
      358 CAPTURE                          UPVAL U7
      359 CAPTURE                          UPVAL U8
      360 CAPTURE                          UPVAL U10
      361 DUPCLOSURE                       R49 K44 [PROTO_70]
      362 CAPTURE                          UPVAL U4
      363 CAPTURE                          UPVAL U89
      364 CAPTURE                          UPVAL U7
      365 CAPTURE                          UPVAL U8
      366 CAPTURE                          UPVAL U10
      367 DUPCLOSURE                       R50 K45 [PROTO_71]
      368 CAPTURE                          UPVAL U4
      369 CAPTURE                          UPVAL U90
      370 CAPTURE                          UPVAL U7
      371 CAPTURE                          UPVAL U8
      372 CAPTURE                          UPVAL U10
      373 DUPCLOSURE                       R51 K46 [PROTO_72]
      374 CAPTURE                          UPVAL U4
      375 CAPTURE                          UPVAL U91
      376 CAPTURE                          UPVAL U7
      377 CAPTURE                          UPVAL U8
      378 CAPTURE                          UPVAL U10
      379 DUPCLOSURE                       R52 K47 [PROTO_73]
      380 CAPTURE                          UPVAL U4
      381 CAPTURE                          UPVAL U92
      382 CAPTURE                          UPVAL U7
      383 CAPTURE                          UPVAL U8
      384 CAPTURE                          UPVAL U93
      385 CAPTURE                          UPVAL U6
      386 DUPCLOSURE                       R53 K48 [PROTO_74]
      387 CAPTURE                          UPVAL U4
      388 CAPTURE                          UPVAL U94
      389 CAPTURE                          UPVAL U6
      390 DUPCLOSURE                       R54 K49 [PROTO_75]
      391 CAPTURE                          UPVAL U4
      392 CAPTURE                          UPVAL U95
      393 CAPTURE                          UPVAL U7
      394 CAPTURE                          UPVAL U8
      395 CAPTURE                          UPVAL U10
      396 DUPCLOSURE                       R55 K50 [PROTO_76]
      397 CAPTURE                          UPVAL U4
      398 CAPTURE                          UPVAL U96
      399 CAPTURE                          UPVAL U6
      400 CAPTURE                          UPVAL U97
      401 CAPTURE                          UPVAL U7
      402 CAPTURE                          UPVAL U8
      403 CAPTURE                          UPVAL U10
      404 DUPCLOSURE                       R56 K51 [PROTO_77]
      405 CAPTURE                          UPVAL U4
      406 CAPTURE                          UPVAL U98
      407 CAPTURE                          UPVAL U6
      408 CAPTURE                          UPVAL U99
      409 CAPTURE                          UPVAL U7
      410 CAPTURE                          UPVAL U8
      411 CAPTURE                          UPVAL U10
      412 DUPCLOSURE                       R57 K52 [PROTO_78]
      413 CAPTURE                          UPVAL U4
      414 CAPTURE                          UPVAL U100
      415 CAPTURE                          UPVAL U7
      416 CAPTURE                          UPVAL U8
      417 CAPTURE                          UPVAL U10
      418 DUPCLOSURE                       R58 K53 [PROTO_79]
      419 CAPTURE                          UPVAL U101
      420 CAPTURE                          UPVAL U4
      421 CAPTURE                          UPVAL U102
      422 CAPTURE                          UPVAL U7
      423 CAPTURE                          UPVAL U8
      424 CAPTURE                          UPVAL U10
      425 DUPCLOSURE                       R59 K54 [PROTO_80]
      426 CAPTURE                          UPVAL U4
      427 CAPTURE                          UPVAL U103
      428 CAPTURE                          UPVAL U7
      429 CAPTURE                          UPVAL U8
      430 CAPTURE                          UPVAL U10
      431 DUPCLOSURE                       R60 K55 [PROTO_81]
      432 CAPTURE                          UPVAL U4
      433 CAPTURE                          UPVAL U104
      434 CAPTURE                          UPVAL U6
      435 CAPTURE                          UPVAL U105
      436 CAPTURE                          UPVAL U106
      437 NEWTABLE                         R61 64 0
      439 SETTABLEKS                       R1 R61 K56 ["logUserMessageSent"]
      441 SETTABLEKS                       R2 R61 K57 ["logAssistantMessageSent"]
      443 SETTABLEKS                       R3 R61 K58 ["logApiKeyAdded"]
      445 SETTABLEKS                       R4 R61 K59 ["logErrorEvent"]
      447 SETTABLEKS                       R18 R61 K60 ["logExternalAPIError"]
      449 SETTABLEKS                       R5 R61 K61 ["logThumbsUp"]
      451 SETTABLEKS                       R6 R61 K62 ["logThumbsDown"]
      453 SETTABLEKS                       R7 R61 K63 ["logInitialResponseLatency"]
      455 SETTABLEKS                       R8 R61 K64 ["logNotificationGapSkipped"]
      457 SETTABLEKS                       R9 R61 K65 ["logMarkdownError"]
      459 SETTABLEKS                       R10 R61 K66 ["logRetry"]
      461 SETTABLEKS                       R11 R61 K67 ["logStopGeneration"]
      463 SETTABLEKS                       R12 R61 K68 ["logToolStarted"]
      465 SETTABLEKS                       R13 R61 K69 ["logToolEnded"]
      467 SETTABLEKS                       R14 R61 K70 ["logFailedToolInvocation"]
      469 SETTABLEKS                       R15 R61 K71 ["logToolConfirmationShown"]
      471 SETTABLEKS                       R16 R61 K72 ["logToolConfirmationResult"]
      473 SETTABLEKS                       R17 R61 K73 ["logRequestJourney"]
      475 SETTABLEKS                       R19 R61 K74 ["logMeshGenActivated"]
      477 SETTABLEKS                       R20 R61 K75 ["logMeshGenCompleted"]
      479 SETTABLEKS                       R21 R61 K76 ["logMeshGenPublishedAssets"]
      481 SETTABLEKS                       R22 R61 K77 ["logMeshGenMeshInserted"]
      483 SETTABLEKS                       R23 R61 K78 ["logPrimitiveGen"]
      485 SETTABLEKS                       R24 R61 K79 ["logAvatarAutoSetupRequested"]
      487 SETTABLEKS                       R25 R61 K80 ["logAvatarAutoSetupOptions"]
      489 SETTABLEKS                       R26 R61 K81 ["logAvatarAutoSetupJobInitialized"]
      491 SETTABLEKS                       R27 R61 K82 ["logAvatarAutoSetupFinish"]
      493 SETTABLEKS                       R28 R61 K83 ["logAvatarAutoSetupFailure"]
      495 SETTABLEKS                       R29 R61 K84 ["logGen3DSegmentationRefresh"]
      497 SETTABLEKS                       R30 R61 K85 ["logGen3DInstanceDeleted"]
      499 SETTABLEKS                       R31 R61 K86 ["logGen3DImageImpression"]
      501 SETTABLEKS                       R32 R61 K87 ["logGen3DImageAction"]
      503 SETTABLEKS                       R33 R61 K88 ["logGen3DAssetPublished"]
      505 SETTABLEKS                       R34 R61 K89 ["logTextureGenCompleted"]
      507 SETTABLEKS                       R35 R61 K90 ["logSceneGenCompleted"]
      509 SETTABLEKS                       R36 R61 K91 ["logAnimationGenCompleted"]
      511 SETTABLEKS                       R37 R61 K92 ["logAnimationGenEditSession"]
      513 SETTABLEKS                       R38 R61 K93 ["logAnimationGenClipAction"]
      515 SETTABLEKS                       R39 R61 K94 ["logIntegrationEvent"]
      517 SETTABLEKS                       R40 R61 K95 ["logExternalServerConnected"]
      519 SETTABLEKS                       R41 R61 K96 ["logMCPProxyTokenRead"]
      521 SETTABLEKS                       R42 R61 K97 ["logMCPProxyAuthRejected"]
      523 SETTABLEKS                       R43 R61 K98 ["logQuestionAnswerCompleted"]
      525 SETTABLEKS                       R44 R61 K99 ["logPlanDecision"]
      527 SETTABLEKS                       R51 R61 K100 ["logQuickSetupToggled"]
      529 SETTABLEKS                       R52 R61 K101 ["logMcpCaptureHooksInstall"]
      531 SETTABLEKS                       R53 R61 K102 ["logMcpCaptureUpload"]
      533 SETTABLEKS                       R45 R61 K103 ["logMaterialGeneratorSavedMaterial"]
      535 SETTABLEKS                       R55 R61 K104 ["logCompactionSuccess"]
      537 SETTABLEKS                       R56 R61 K105 ["logCompactionFallback"]
      539 SETTABLEKS                       R57 R61 K106 ["logUserSkillEvent"]
      541 SETTABLEKS                       R58 R61 K107 ["logMcpFeedback"]
      543 SETTABLEKS                       R59 R61 K108 ["logThinkingBlock"]
      545 SETTABLEKS                       R46 R61 K109 ["logThreadCreated"]
      547 SETTABLEKS                       R47 R61 K110 ["logThreadRenamed"]
      549 SETTABLEKS                       R48 R61 K111 ["logThreadPinnedChanged"]
      551 SETTABLEKS                       R49 R61 K112 ["logThreadDeleted"]
      553 SETTABLEKS                       R50 R61 K113 ["logThreadDuplicated"]
      555 SETTABLEKS                       R54 R61 K114 ["logThreadSwitched"]
      557 SETTABLEKS                       R60 R61 K115 ["logPersistenceOperation"]
      559 RETURN                           R61 1

PROTO_83:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 NEWTABLE                         R2 64 0
        5 GETTABLEKS                       R3 R1 K0 ["logUserMessageSent"]
        7 SETTABLEKS                       R3 R2 K0 ["logUserMessageSent"]
        9 GETTABLEKS                       R3 R1 K1 ["logAssistantMessageSent"]
       11 SETTABLEKS                       R3 R2 K1 ["logAssistantMessageSent"]
       13 GETTABLEKS                       R3 R1 K2 ["logApiKeyAdded"]
       15 SETTABLEKS                       R3 R2 K2 ["logApiKeyAdded"]
       17 GETTABLEKS                       R3 R1 K3 ["logErrorEvent"]
       19 SETTABLEKS                       R3 R2 K3 ["logErrorEvent"]
       21 GETTABLEKS                       R3 R1 K4 ["logExternalAPIError"]
       23 SETTABLEKS                       R3 R2 K4 ["logExternalAPIError"]
       25 GETTABLEKS                       R3 R1 K5 ["logThumbsUp"]
       27 SETTABLEKS                       R3 R2 K5 ["logThumbsUp"]
       29 GETTABLEKS                       R3 R1 K6 ["logThumbsDown"]
       31 SETTABLEKS                       R3 R2 K6 ["logThumbsDown"]
       33 GETTABLEKS                       R3 R1 K7 ["logInitialResponseLatency"]
       35 SETTABLEKS                       R3 R2 K7 ["logInitialResponseLatency"]
       37 GETTABLEKS                       R3 R1 K8 ["logMarkdownError"]
       39 SETTABLEKS                       R3 R2 K8 ["logMarkdownError"]
       41 GETTABLEKS                       R3 R1 K9 ["logRetry"]
       43 SETTABLEKS                       R3 R2 K9 ["logRetry"]
       45 GETTABLEKS                       R3 R1 K10 ["logStopGeneration"]
       47 SETTABLEKS                       R3 R2 K10 ["logStopGeneration"]
       49 GETTABLEKS                       R3 R1 K11 ["logToolStarted"]
       51 SETTABLEKS                       R3 R2 K11 ["logToolStarted"]
       53 GETTABLEKS                       R3 R1 K12 ["logToolEnded"]
       55 SETTABLEKS                       R3 R2 K12 ["logToolEnded"]
       57 GETTABLEKS                       R3 R1 K13 ["logFailedToolInvocation"]
       59 SETTABLEKS                       R3 R2 K13 ["logFailedToolInvocation"]
       61 GETTABLEKS                       R3 R1 K14 ["logToolConfirmationShown"]
       63 SETTABLEKS                       R3 R2 K14 ["logToolConfirmationShown"]
       65 GETTABLEKS                       R3 R1 K15 ["logToolConfirmationResult"]
       67 SETTABLEKS                       R3 R2 K15 ["logToolConfirmationResult"]
       69 GETTABLEKS                       R3 R1 K16 ["logRequestJourney"]
       71 SETTABLEKS                       R3 R2 K16 ["logRequestJourney"]
       73 GETTABLEKS                       R3 R1 K17 ["logMeshGenActivated"]
       75 SETTABLEKS                       R3 R2 K17 ["logMeshGenActivated"]
       77 GETTABLEKS                       R3 R1 K18 ["logMeshGenCompleted"]
       79 SETTABLEKS                       R3 R2 K18 ["logMeshGenCompleted"]
       81 GETTABLEKS                       R3 R1 K19 ["logMeshGenPublishedAssets"]
       83 SETTABLEKS                       R3 R2 K19 ["logMeshGenPublishedAssets"]
       85 GETTABLEKS                       R3 R1 K20 ["logMeshGenMeshInserted"]
       87 SETTABLEKS                       R3 R2 K20 ["logMeshGenMeshInserted"]
       89 GETTABLEKS                       R3 R1 K21 ["logPrimitiveGen"]
       91 SETTABLEKS                       R3 R2 K21 ["logPrimitiveGen"]
       93 GETTABLEKS                       R3 R1 K22 ["logGen3DSegmentationRefresh"]
       95 SETTABLEKS                       R3 R2 K22 ["logGen3DSegmentationRefresh"]
       97 GETTABLEKS                       R3 R1 K23 ["logGen3DInstanceDeleted"]
       99 SETTABLEKS                       R3 R2 K23 ["logGen3DInstanceDeleted"]
      101 GETTABLEKS                       R3 R1 K24 ["logGen3DImageImpression"]
      103 SETTABLEKS                       R3 R2 K24 ["logGen3DImageImpression"]
      105 GETTABLEKS                       R3 R1 K25 ["logGen3DImageAction"]
      107 SETTABLEKS                       R3 R2 K25 ["logGen3DImageAction"]
      109 GETTABLEKS                       R3 R1 K26 ["logGen3DAssetPublished"]
      111 SETTABLEKS                       R3 R2 K26 ["logGen3DAssetPublished"]
      113 GETTABLEKS                       R3 R1 K27 ["logTextureGenCompleted"]
      115 SETTABLEKS                       R3 R2 K27 ["logTextureGenCompleted"]
      117 GETTABLEKS                       R3 R1 K28 ["logSceneGenCompleted"]
      119 SETTABLEKS                       R3 R2 K28 ["logSceneGenCompleted"]
      121 GETTABLEKS                       R3 R1 K29 ["logAnimationGenCompleted"]
      123 SETTABLEKS                       R3 R2 K29 ["logAnimationGenCompleted"]
      125 GETTABLEKS                       R3 R1 K30 ["logAnimationGenEditSession"]
      127 SETTABLEKS                       R3 R2 K30 ["logAnimationGenEditSession"]
      129 GETTABLEKS                       R3 R1 K31 ["logAnimationGenClipAction"]
      131 SETTABLEKS                       R3 R2 K31 ["logAnimationGenClipAction"]
      133 GETTABLEKS                       R3 R1 K32 ["logIntegrationEvent"]
      135 SETTABLEKS                       R3 R2 K32 ["logIntegrationEvent"]
      137 GETTABLEKS                       R3 R1 K33 ["logExternalServerConnected"]
      139 SETTABLEKS                       R3 R2 K33 ["logExternalServerConnected"]
      141 GETTABLEKS                       R3 R1 K34 ["logMCPProxyTokenRead"]
      143 SETTABLEKS                       R3 R2 K34 ["logMCPProxyTokenRead"]
      145 GETTABLEKS                       R3 R1 K35 ["logMCPProxyAuthRejected"]
      147 SETTABLEKS                       R3 R2 K35 ["logMCPProxyAuthRejected"]
      149 GETTABLEKS                       R3 R1 K36 ["logQuestionAnswerCompleted"]
      151 SETTABLEKS                       R3 R2 K36 ["logQuestionAnswerCompleted"]
      153 GETTABLEKS                       R3 R1 K37 ["logPlanDecision"]
      155 SETTABLEKS                       R3 R2 K37 ["logPlanDecision"]
      157 GETTABLEKS                       R3 R1 K38 ["logQuickSetupToggled"]
      159 SETTABLEKS                       R3 R2 K38 ["logQuickSetupToggled"]
      161 GETTABLEKS                       R3 R1 K39 ["logMcpCaptureHooksInstall"]
      163 SETTABLEKS                       R3 R2 K39 ["logMcpCaptureHooksInstall"]
      165 GETTABLEKS                       R3 R1 K40 ["logMcpCaptureUpload"]
      167 SETTABLEKS                       R3 R2 K40 ["logMcpCaptureUpload"]
      169 GETTABLEKS                       R3 R1 K41 ["logMaterialGeneratorSavedMaterial"]
      171 SETTABLEKS                       R3 R2 K41 ["logMaterialGeneratorSavedMaterial"]
      173 GETTABLEKS                       R3 R1 K42 ["logCompactionSuccess"]
      175 SETTABLEKS                       R3 R2 K42 ["logCompactionSuccess"]
      177 GETTABLEKS                       R3 R1 K43 ["logCompactionFallback"]
      179 SETTABLEKS                       R3 R2 K43 ["logCompactionFallback"]
      181 GETTABLEKS                       R3 R1 K44 ["logUserSkillEvent"]
      183 SETTABLEKS                       R3 R2 K44 ["logUserSkillEvent"]
      185 GETTABLEKS                       R3 R1 K45 ["logMcpFeedback"]
      187 SETTABLEKS                       R3 R2 K45 ["logMcpFeedback"]
      189 GETTABLEKS                       R3 R1 K46 ["logThinkingBlock"]
      191 SETTABLEKS                       R3 R2 K46 ["logThinkingBlock"]
      193 GETTABLEKS                       R3 R1 K47 ["logThreadCreated"]
      195 SETTABLEKS                       R3 R2 K47 ["logThreadCreated"]
      197 GETTABLEKS                       R3 R1 K48 ["logThreadRenamed"]
      199 SETTABLEKS                       R3 R2 K48 ["logThreadRenamed"]
      201 GETTABLEKS                       R3 R1 K49 ["logThreadPinnedChanged"]
      203 SETTABLEKS                       R3 R2 K49 ["logThreadPinnedChanged"]
      205 GETTABLEKS                       R3 R1 K50 ["logThreadDeleted"]
      207 SETTABLEKS                       R3 R2 K50 ["logThreadDeleted"]
      209 GETTABLEKS                       R3 R1 K51 ["logThreadDuplicated"]
      211 SETTABLEKS                       R3 R2 K51 ["logThreadDuplicated"]
      213 GETTABLEKS                       R3 R1 K52 ["logThreadSwitched"]
      215 SETTABLEKS                       R3 R2 K52 ["logThreadSwitched"]
      217 GETTABLEKS                       R3 R1 K53 ["logPersistenceOperation"]
      219 SETTABLEKS                       R3 R2 K53 ["logPersistenceOperation"]
      221 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["IXPService"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R0 K11 ["Packages"]
       23 GETTABLEKS                       R4 R4 K12 ["AssistantUI"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K10 [require]
       28 GETTABLEKS                       R5 R0 K13 ["Src"]
       30 GETTABLEKS                       R5 R5 K14 ["Util"]
       32 GETTABLEKS                       R5 R5 K15 ["AvatarAutoSetup"]
       34 GETTABLEKS                       R5 R5 K16 ["Types"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K10 [require]
       39 GETTABLEKS                       R6 R0 K11 ["Packages"]
       41 GETTABLEKS                       R6 R6 K17 ["Dash"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K10 [require]
       46 GETTABLEKS                       R7 R0 K13 ["Src"]
       48 GETTABLEKS                       R7 R7 K14 ["Util"]
       50 GETTABLEKS                       R7 R7 K18 ["ExperimentCache"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K10 [require]
       55 GETTABLEKS                       R8 R0 K13 ["Src"]
       57 GETTABLEKS                       R8 R8 K19 ["Flags"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K10 [require]
       62 GETTABLEKS                       R9 R0 K13 ["Src"]
       64 GETTABLEKS                       R9 R9 K20 ["Host"]
       66 GETTABLEKS                       R9 R9 K21 ["McpCapture"]
       68 GETTABLEKS                       R9 R9 K22 ["McpCaptureRedactor"]
       70 CALL                             R8 1 1
       71 GETIMPORT                        R9 K10 [require]
       73 GETTABLEKS                       R10 R0 K13 ["Src"]
       75 GETTABLEKS                       R10 R10 K14 ["Util"]
       77 GETTABLEKS                       R10 R10 K23 ["Telemetry"]
       79 CALL                             R9 1 1
       80 GETIMPORT                        R10 K10 [require]
       82 GETTABLEKS                       R11 R0 K11 ["Packages"]
       84 GETTABLEKS                       R11 R11 K24 ["TelemetryProtocol"]
       86 CALL                             R10 1 1
       87 GETTABLEKS                       R11 R3 K25 ["Utils"]
       89 GETTABLEKS                       R11 R11 K26 ["Time"]
       91 GETTABLEKS                       R12 R3 K25 ["Utils"]
       93 GETTABLEKS                       R12 R12 K27 ["ImageAttachmentUtils"]
       95 GETTABLEKS                       R13 R3 K25 ["Utils"]
       97 GETTABLEKS                       R13 R13 K28 ["truncateUtf8Safe"]
       99 GETTABLEKS                       R14 R3 K29 ["FlagUtils"]
      101 GETTABLEKS                       R14 R14 K30 ["getIsCreditMeteringEnabled"]
      103 GETTABLEKS                       R15 R3 K29 ["FlagUtils"]
      105 GETTABLEKS                       R15 R15 K31 ["getIsAssistantBuildParityUX"]
      107 GETTABLEKS                       R15 R15 K32 ["get"]
      109 GETTABLEKS                       R16 R3 K29 ["FlagUtils"]
      111 GETTABLEKS                       R16 R16 K33 ["getIsAssistantUseRemoteService"]
      113 GETTABLEKS                       R16 R16 K32 ["get"]
      115 DUPCLOSURE                       R17 K34 [PROTO_1]
      116 CAPTURE                          VAL R1
      117 DUPCLOSURE                       R18 K35 [PROTO_2]
      118 CAPTURE                          VAL R13
      119 DUPCLOSURE                       R19 K36 [PROTO_3]
      120 DUPCLOSURE                       R20 K37 [PROTO_4]
      121 DUPCLOSURE                       R21 K38 [PROTO_5]
      122 DUPCLOSURE                       R22 K39 [PROTO_6]
      123 DUPCLOSURE                       R23 K40 [PROTO_7]
      124 DUPCLOSURE                       R24 K41 [PROTO_8]
      125 DUPCLOSURE                       R25 K42 [PROTO_9]
      126 CAPTURE                          VAL R23
      127 DUPCLOSURE                       R26 K43 [PROTO_11]
      128 CAPTURE                          VAL R25
      129 CAPTURE                          VAL R1
      130 DUPCLOSURE                       R27 K44 [PROTO_12]
      131 DUPCLOSURE                       R28 K45 [PROTO_13]
      132 DUPCLOSURE                       R29 K46 [PROTO_14]
      133 CAPTURE                          VAL R12
      134 CAPTURE                          VAL R1
      135 DUPCLOSURE                       R30 K47 [PROTO_15]
      136 CAPTURE                          VAL R10
      137 DUPCLOSURE                       R31 K48 [PROTO_16]
      138 DUPCLOSURE                       R32 K49 [PROTO_17]
      139 CAPTURE                          VAL R9
      140 GETIMPORT                        R33 K52 [table.freeze]
      142 NEWTABLE                         R34 0 0
      144 GETTABLEKS                       R37 R9 K53 ["Backends"]
      146 GETTABLEKS                       R37 R37 K54 ["EventIngest"]
      148 FASTCALL2                        TABLE_INSERT R34 R37 ; [+4]
      150 MOVE                             R36 R34
      151 GETIMPORT                        R35 K56 [table.insert]
      153 CALL                             R35 2 0
      154 GETTABLEKS                       R37 R9 K53 ["Backends"]
      156 GETTABLEKS                       R37 R37 K57 ["Points"]
      158 FASTCALL2                        TABLE_INSERT R34 R37 ; [+4]
      160 MOVE                             R36 R34
      161 GETIMPORT                        R35 K56 [table.insert]
      163 CALL                             R35 2 0
      164 CALL                             R33 1 1
      165 GETIMPORT                        R34 K52 [table.freeze]
      167 DUPTABLE                         R35 K63 [{["eventName"], ["backends"], ["description"] = "Incrementing count of user messages sent.", ["lastUpdated"]}]
      168 LOADK                            R36 K64 ["StudioAssistantUserMessageSent"]
      169 SETTABLEKS                       R36 R35 K58 ["eventName"]
      171 NEWTABLE                         R36 0 1
      173 GETTABLEKS                       R37 R9 K53 ["Backends"]
      175 GETTABLEKS                       R37 R37 K65 ["RobloxTelemetryCounter"]
      177 SETLIST                          R36 R37 1 [1]
      179 SETTABLEKS                       R36 R35 K59 ["backends"]
      181 NEWTABLE                         R36 0 3
      183 LOADN                            R37 26
      184 LOADN                            R38 8
      185 LOADN                            R39 19
      186 SETLIST                          R36 R37 3 [1]
      188 SETTABLEKS                       R36 R35 K62 ["lastUpdated"]
      190 CALL                             R34 1 1
      191 GETIMPORT                        R35 K52 [table.freeze]
      193 DUPTABLE                         R36 K69 [{["eventName"] = "CAPMessageSent", ["backends"], ["description"] = "User message sent event with request ID.", ["throttlingPercentage"], ["lastUpdated"]}]
      194 SETTABLEKS                       R33 R36 K59 ["backends"]
      196 GETTABLEKS                       R37 R7 K70 ["FIntUserMessageSentEventThrottlingHundredthPercent"]
      198 SETTABLEKS                       R37 R36 K68 ["throttlingPercentage"]
      200 NEWTABLE                         R37 0 3
      202 LOADN                            R38 26
      203 LOADN                            R39 8
      204 LOADN                            R40 19
      205 SETLIST                          R37 R38 3 [1]
      207 SETTABLEKS                       R37 R36 K62 ["lastUpdated"]
      209 CALL                             R35 1 1
      210 GETIMPORT                        R36 K52 [table.freeze]
      212 DUPTABLE                         R37 K73 [{["eventName"] = "CAPAPIKeyAdded", ["backends"], ["description"] = "User added an API key for an LLM provider.", ["lastUpdated"]}]
      213 SETTABLEKS                       R33 R37 K59 ["backends"]
      215 NEWTABLE                         R38 0 3
      217 LOADN                            R39 25
      218 LOADN                            R40 11
      219 LOADN                            R41 4
      220 SETLIST                          R38 R39 3 [1]
      222 SETTABLEKS                       R38 R37 K62 ["lastUpdated"]
      224 CALL                             R36 1 1
      225 GETIMPORT                        R37 K52 [table.freeze]
      227 DUPTABLE                         R38 K76 [{["eventName"] = "CAPUserFeedbackThumbsUp", ["backends"], ["description"] = "User feedback thumbs up event with message context.", ["lastUpdated"]}]
      228 SETTABLEKS                       R33 R38 K59 ["backends"]
      230 NEWTABLE                         R39 0 3
      232 LOADN                            R40 25
      233 LOADN                            R41 7
      234 LOADN                            R42 25
      235 SETLIST                          R39 R40 3 [1]
      237 SETTABLEKS                       R39 R38 K62 ["lastUpdated"]
      239 CALL                             R37 1 1
      240 GETIMPORT                        R38 K52 [table.freeze]
      242 DUPTABLE                         R39 K79 [{["eventName"] = "CAPUserFeedbackThumbsDown", ["backends"], ["description"] = "User feedback thumbs down event with message context.", ["lastUpdated"]}]
      243 SETTABLEKS                       R33 R39 K59 ["backends"]
      245 NEWTABLE                         R40 0 3
      247 LOADN                            R41 25
      248 LOADN                            R42 7
      249 LOADN                            R43 25
      250 SETLIST                          R40 R41 3 [1]
      252 SETTABLEKS                       R40 R39 K62 ["lastUpdated"]
      254 CALL                             R38 1 1
      255 GETIMPORT                        R39 K52 [table.freeze]
      257 DUPTABLE                         R40 K81 [{["eventName"], ["backends"], ["description"] = "Incrementing count of thumbs up events.", ["lastUpdated"]}]
      258 LOADK                            R41 K82 ["StudioAssistantThumbsUp"]
      259 SETTABLEKS                       R41 R40 K58 ["eventName"]
      261 NEWTABLE                         R41 0 1
      263 GETTABLEKS                       R42 R9 K53 ["Backends"]
      265 GETTABLEKS                       R42 R42 K65 ["RobloxTelemetryCounter"]
      267 SETLIST                          R41 R42 1 [1]
      269 SETTABLEKS                       R41 R40 K59 ["backends"]
      271 NEWTABLE                         R41 0 3
      273 LOADN                            R42 25
      274 LOADN                            R43 7
      275 LOADN                            R44 21
      276 SETLIST                          R41 R42 3 [1]
      278 SETTABLEKS                       R41 R40 K62 ["lastUpdated"]
      280 CALL                             R39 1 1
      281 GETIMPORT                        R40 K52 [table.freeze]
      283 DUPTABLE                         R41 K84 [{["eventName"], ["backends"], ["description"] = "Incrementing count of thumbs down events.", ["lastUpdated"]}]
      284 LOADK                            R42 K85 ["StudioAssistantThumbsDown"]
      285 SETTABLEKS                       R42 R41 K58 ["eventName"]
      287 NEWTABLE                         R42 0 1
      289 GETTABLEKS                       R43 R9 K53 ["Backends"]
      291 GETTABLEKS                       R43 R43 K65 ["RobloxTelemetryCounter"]
      293 SETLIST                          R42 R43 1 [1]
      295 SETTABLEKS                       R42 R41 K59 ["backends"]
      297 NEWTABLE                         R42 0 3
      299 LOADN                            R43 25
      300 LOADN                            R44 7
      301 LOADN                            R45 21
      302 SETLIST                          R42 R43 3 [1]
      304 SETTABLEKS                       R42 R41 K62 ["lastUpdated"]
      306 CALL                             R40 1 1
      307 GETIMPORT                        R41 K52 [table.freeze]
      309 DUPTABLE                         R42 K87 [{["eventName"], ["backends"], ["description"] = "Initial response latency, in seconds. Time between making initial HTTP request and receiving first SignalR message.", ["lastUpdated"]}]
      310 LOADK                            R43 K88 ["StudioAssistantInitialResponseLatency"]
      311 SETTABLEKS                       R43 R42 K58 ["eventName"]
      313 NEWTABLE                         R43 0 1
      315 GETTABLEKS                       R44 R9 K53 ["Backends"]
      317 GETTABLEKS                       R44 R44 K89 ["RobloxTelemetryStat"]
      319 SETLIST                          R43 R44 1 [1]
      321 SETTABLEKS                       R43 R42 K59 ["backends"]
      323 NEWTABLE                         R43 0 3
      325 LOADN                            R44 25
      326 LOADN                            R45 7
      327 LOADN                            R46 21
      328 SETLIST                          R43 R44 3 [1]
      330 SETTABLEKS                       R43 R42 K62 ["lastUpdated"]
      332 CALL                             R41 1 1
      333 GETIMPORT                        R42 K52 [table.freeze]
      335 DUPTABLE                         R43 K91 [{["eventName"], ["backends"], ["description"] = "Count of LLM stream notification gaps that were skipped.", ["lastUpdated"]}]
      336 LOADK                            R44 K92 ["StudioAssistantNotificationGapSkippedCount"]
      337 SETTABLEKS                       R44 R43 K58 ["eventName"]
      339 NEWTABLE                         R44 0 1
      341 GETTABLEKS                       R45 R9 K53 ["Backends"]
      343 GETTABLEKS                       R45 R45 K65 ["RobloxTelemetryCounter"]
      345 SETLIST                          R44 R45 1 [1]
      347 SETTABLEKS                       R44 R43 K59 ["backends"]
      349 NEWTABLE                         R44 0 3
      351 LOADN                            R45 26
      352 LOADN                            R46 10
      353 LOADN                            R47 5
      354 SETLIST                          R44 R45 3 [1]
      356 SETTABLEKS                       R44 R43 K62 ["lastUpdated"]
      358 CALL                             R42 1 1
      359 GETIMPORT                        R43 K52 [table.freeze]
      361 DUPTABLE                         R44 K94 [{["eventName"], ["backends"], ["description"] = "User request journey duration in seconds. Time between sending first message to request ended.", ["lastUpdated"]}]
      362 LOADK                            R45 K95 ["StudioAssistantRequestJourney"]
      363 SETTABLEKS                       R45 R44 K58 ["eventName"]
      365 NEWTABLE                         R45 0 1
      367 GETTABLEKS                       R46 R9 K53 ["Backends"]
      369 GETTABLEKS                       R46 R46 K89 ["RobloxTelemetryStat"]
      371 SETLIST                          R45 R46 1 [1]
      373 SETTABLEKS                       R45 R44 K59 ["backends"]
      375 NEWTABLE                         R45 0 3
      377 LOADN                            R46 25
      378 LOADN                            R47 10
      379 LOADN                            R48 22
      380 SETLIST                          R45 R46 3 [1]
      382 SETTABLEKS                       R45 R44 K62 ["lastUpdated"]
      384 CALL                             R43 1 1
      385 GETIMPORT                        R44 K52 [table.freeze]
      387 DUPTABLE                         R45 K98 [{["eventName"] = "CAPRequestJourney", ["backends"], ["description"] = "User request journey detail.", ["lastUpdated"]}]
      388 SETTABLEKS                       R33 R45 K59 ["backends"]
      390 NEWTABLE                         R46 0 3
      392 LOADN                            R47 25
      393 LOADN                            R48 11
      394 LOADN                            R49 1
      395 SETLIST                          R46 R47 3 [1]
      397 SETTABLEKS                       R46 R45 K62 ["lastUpdated"]
      399 CALL                             R44 1 1
      400 GETIMPORT                        R45 K52 [table.freeze]
      402 DUPTABLE                         R46 K100 [{["eventName"], ["backends"], ["description"] = "Incrementing count of error events with error type attached.", ["lastUpdated"]}]
      403 LOADK                            R47 K101 ["StudioAssistantErrorEvent"]
      404 SETTABLEKS                       R47 R46 K58 ["eventName"]
      406 NEWTABLE                         R47 0 1
      408 GETTABLEKS                       R48 R9 K53 ["Backends"]
      410 GETTABLEKS                       R48 R48 K65 ["RobloxTelemetryCounter"]
      412 SETLIST                          R47 R48 1 [1]
      414 SETTABLEKS                       R47 R46 K59 ["backends"]
      416 NEWTABLE                         R47 0 3
      418 LOADN                            R48 25
      419 LOADN                            R49 7
      420 LOADN                            R50 21
      421 SETLIST                          R47 R48 3 [1]
      423 SETTABLEKS                       R47 R46 K62 ["lastUpdated"]
      425 CALL                             R45 1 1
      426 GETIMPORT                        R46 K52 [table.freeze]
      428 DUPTABLE                         R47 K104 [{["eventName"] = "CAPErrorEvent", ["backends"], ["description"] = "Assistant error detail.", ["lastUpdated"]}]
      429 SETTABLEKS                       R33 R47 K59 ["backends"]
      431 NEWTABLE                         R48 0 3
      433 LOADN                            R49 26
      434 LOADN                            R50 7
      435 LOADN                            R51 26
      436 SETLIST                          R48 R49 3 [1]
      438 SETTABLEKS                       R48 R47 K62 ["lastUpdated"]
      440 CALL                             R46 1 1
      441 GETIMPORT                        R47 K52 [table.freeze]
      443 DUPTABLE                         R48 K106 [{["eventName"], ["backends"], ["description"] = "Collection of markdown error events, with markdown attached.", ["throttlingPercentage"], ["lastUpdated"]}]
      444 LOADK                            R49 K107 ["StudioAssistantMarkdownError"]
      445 SETTABLEKS                       R49 R48 K58 ["eventName"]
      447 NEWTABLE                         R49 0 1
      449 GETTABLEKS                       R50 R9 K53 ["Backends"]
      451 GETTABLEKS                       R50 R50 K57 ["Points"]
      453 SETLIST                          R49 R50 1 [1]
      455 SETTABLEKS                       R49 R48 K59 ["backends"]
      457 GETTABLEKS                       R49 R7 K108 ["FIntMarkdownErrorEventThrottlingHundredthPercent"]
      459 SETTABLEKS                       R49 R48 K68 ["throttlingPercentage"]
      461 NEWTABLE                         R49 0 3
      463 LOADN                            R50 25
      464 LOADN                            R51 7
      465 LOADN                            R52 21
      466 SETLIST                          R49 R50 3 [1]
      468 SETTABLEKS                       R49 R48 K62 ["lastUpdated"]
      470 CALL                             R47 1 1
      471 GETIMPORT                        R48 K52 [table.freeze]
      473 DUPTABLE                         R49 K111 [{["eventName"] = "CAPMessageResubmitted", ["backends"], ["description"] = "User message retry/resubmit event with request ID.", ["lastUpdated"]}]
      474 SETTABLEKS                       R33 R49 K59 ["backends"]
      476 NEWTABLE                         R50 0 3
      478 LOADN                            R51 25
      479 LOADN                            R52 8
      480 LOADN                            R53 7
      481 SETLIST                          R50 R51 3 [1]
      483 SETTABLEKS                       R50 R49 K62 ["lastUpdated"]
      485 CALL                             R48 1 1
      486 GETIMPORT                        R49 K52 [table.freeze]
      488 DUPTABLE                         R50 K114 [{["eventName"] = "CAPStopGeneration", ["backends"], ["description"] = "User stop generation event with request ID.", ["lastUpdated"]}]
      489 SETTABLEKS                       R33 R50 K59 ["backends"]
      491 NEWTABLE                         R51 0 3
      493 LOADN                            R52 25
      494 LOADN                            R53 8
      495 LOADN                            R54 7
      496 SETLIST                          R51 R52 3 [1]
      498 SETTABLEKS                       R51 R50 K62 ["lastUpdated"]
      500 CALL                             R49 1 1
      501 GETIMPORT                        R50 K52 [table.freeze]
      503 DUPTABLE                         R51 K117 [{["eventName"] = "CAPToolEnded", ["backends"], ["description"] = "Tool invocation ended event with request ID and tool name", ["lastUpdated"]}]
      504 SETTABLEKS                       R33 R51 K59 ["backends"]
      506 NEWTABLE                         R52 0 3
      508 LOADN                            R53 25
      509 LOADN                            R54 7
      510 LOADN                            R55 21
      511 SETLIST                          R52 R53 3 [1]
      513 SETTABLEKS                       R52 R51 K62 ["lastUpdated"]
      515 CALL                             R50 1 1
      516 GETIMPORT                        R51 K52 [table.freeze]
      518 DUPTABLE                         R52 K120 [{["eventName"] = "StudioAssistantToolEndedCount", ["backends"], ["description"] = "Count of completed tool invocations.", ["lastUpdated"]}]
      519 NEWTABLE                         R53 0 1
      521 GETTABLEKS                       R54 R9 K53 ["Backends"]
      523 GETTABLEKS                       R54 R54 K65 ["RobloxTelemetryCounter"]
      525 SETLIST                          R53 R54 1 [1]
      527 SETTABLEKS                       R53 R52 K59 ["backends"]
      529 NEWTABLE                         R53 0 3
      531 LOADN                            R54 26
      532 LOADN                            R55 7
      533 LOADN                            R56 24
      534 SETLIST                          R53 R54 3 [1]
      536 SETTABLEKS                       R53 R52 K62 ["lastUpdated"]
      538 CALL                             R51 1 1
      539 GETIMPORT                        R52 K52 [table.freeze]
      541 DUPTABLE                         R53 K123 [{["eventName"] = "CAPToolStarted", ["backends"], ["description"] = "Tool invocation started event with request ID and tool name.", ["lastUpdated"]}]
      542 SETTABLEKS                       R33 R53 K59 ["backends"]
      544 NEWTABLE                         R54 0 3
      546 LOADN                            R55 25
      547 LOADN                            R56 8
      548 LOADN                            R57 7
      549 SETLIST                          R54 R55 3 [1]
      551 SETTABLEKS                       R54 R53 K62 ["lastUpdated"]
      553 CALL                             R52 1 1
      554 GETIMPORT                        R53 K52 [table.freeze]
      556 DUPTABLE                         R54 K126 [{["eventName"] = "StudioAssistantToolStartedCount", ["backends"], ["description"] = "Count of started tool invocations.", ["lastUpdated"]}]
      557 NEWTABLE                         R55 0 1
      559 GETTABLEKS                       R56 R9 K53 ["Backends"]
      561 GETTABLEKS                       R56 R56 K65 ["RobloxTelemetryCounter"]
      563 SETLIST                          R55 R56 1 [1]
      565 SETTABLEKS                       R55 R54 K59 ["backends"]
      567 NEWTABLE                         R55 0 3
      569 LOADN                            R56 26
      570 LOADN                            R57 7
      571 LOADN                            R58 24
      572 SETLIST                          R55 R56 3 [1]
      574 SETTABLEKS                       R55 R54 K62 ["lastUpdated"]
      576 CALL                             R53 1 1
      577 GETIMPORT                        R54 K52 [table.freeze]
      579 DUPTABLE                         R55 K129 [{["eventName"] = "StudioAssistantFailedToolInvocation", ["backends"], ["description"] = "Tool invocation failed before local execution began.", ["lastUpdated"]}]
      580 SETTABLEKS                       R33 R55 K59 ["backends"]
      582 NEWTABLE                         R56 0 3
      584 LOADN                            R57 26
      585 LOADN                            R58 7
      586 LOADN                            R59 24
      587 SETLIST                          R56 R57 3 [1]
      589 SETTABLEKS                       R56 R55 K62 ["lastUpdated"]
      591 CALL                             R54 1 1
      592 GETIMPORT                        R55 K52 [table.freeze]
      594 DUPTABLE                         R56 K132 [{["eventName"] = "StudioAssistantFailedToolInvocationCount", ["backends"], ["description"] = "Count of tool invocations that failed before local execution began.", ["lastUpdated"]}]
      595 NEWTABLE                         R57 0 1
      597 GETTABLEKS                       R58 R9 K53 ["Backends"]
      599 GETTABLEKS                       R58 R58 K65 ["RobloxTelemetryCounter"]
      601 SETLIST                          R57 R58 1 [1]
      603 SETTABLEKS                       R57 R56 K59 ["backends"]
      605 NEWTABLE                         R57 0 3
      607 LOADN                            R58 26
      608 LOADN                            R59 7
      609 LOADN                            R60 24
      610 SETLIST                          R57 R58 3 [1]
      612 SETTABLEKS                       R57 R56 K62 ["lastUpdated"]
      614 CALL                             R55 1 1
      615 GETIMPORT                        R56 K52 [table.freeze]
      617 DUPTABLE                         R57 K135 [{["eventName"] = "CAPToolConfirmationShown", ["backends"], ["description"] = "Tool confirmation dialog shown event with request ID, tool name, and warning message.", ["lastUpdated"]}]
      618 SETTABLEKS                       R33 R57 K59 ["backends"]
      620 NEWTABLE                         R58 0 3
      622 LOADN                            R59 25
      623 LOADN                            R60 9
      624 LOADN                            R61 19
      625 SETLIST                          R58 R59 3 [1]
      627 SETTABLEKS                       R58 R57 K62 ["lastUpdated"]
      629 CALL                             R56 1 1
      630 GETIMPORT                        R57 K52 [table.freeze]
      632 DUPTABLE                         R58 K138 [{["eventName"] = "CAPToolConfirmationResult", ["backends"], ["description"] = "Tool confirmation dialog result event with request ID and user choice.", ["lastUpdated"]}]
      633 SETTABLEKS                       R33 R58 K59 ["backends"]
      635 NEWTABLE                         R59 0 3
      637 LOADN                            R60 25
      638 LOADN                            R61 9
      639 LOADN                            R62 19
      640 SETLIST                          R59 R60 3 [1]
      642 SETTABLEKS                       R59 R58 K62 ["lastUpdated"]
      644 CALL                             R57 1 1
      645 GETIMPORT                        R58 K52 [table.freeze]
      647 DUPTABLE                         R59 K141 [{["eventName"] = "CAPExternalAPIError", ["backends"], ["description"] = "External LLM API error event with request ID, model, and HTTP status code.", ["lastUpdated"]}]
      648 SETTABLEKS                       R33 R59 K59 ["backends"]
      650 NEWTABLE                         R60 0 3
      652 LOADN                            R61 25
      653 LOADN                            R62 12
      654 LOADN                            R63 16
      655 SETLIST                          R60 R61 3 [1]
      657 SETTABLEKS                       R60 R59 K62 ["lastUpdated"]
      659 CALL                             R58 1 1
      660 GETIMPORT                        R59 K52 [table.freeze]
      662 DUPTABLE                         R60 K144 [{["eventName"] = "CAPMeshGenActivated", ["backends"], ["description"] = "Count of MeshGen tool activations.", ["lastUpdated"]}]
      663 NEWTABLE                         R61 0 1
      665 GETTABLEKS                       R62 R9 K53 ["Backends"]
      667 GETTABLEKS                       R62 R62 K65 ["RobloxTelemetryCounter"]
      669 SETLIST                          R61 R62 1 [1]
      671 SETTABLEKS                       R61 R60 K59 ["backends"]
      673 NEWTABLE                         R61 0 3
      675 LOADN                            R62 26
      676 LOADN                            R63 2
      677 LOADN                            R64 6
      678 SETLIST                          R61 R62 3 [1]
      680 SETTABLEKS                       R61 R60 K62 ["lastUpdated"]
      682 CALL                             R59 1 1
      683 GETIMPORT                        R60 K52 [table.freeze]
      685 DUPTABLE                         R61 K147 [{["eventName"] = "CAPMeshGenCompletedSuccess", ["backends"], ["description"] = "Count of successful MeshGen completions.", ["lastUpdated"]}]
      686 NEWTABLE                         R62 0 1
      688 GETTABLEKS                       R63 R9 K53 ["Backends"]
      690 GETTABLEKS                       R63 R63 K65 ["RobloxTelemetryCounter"]
      692 SETLIST                          R62 R63 1 [1]
      694 SETTABLEKS                       R62 R61 K59 ["backends"]
      696 NEWTABLE                         R62 0 3
      698 LOADN                            R63 26
      699 LOADN                            R64 2
      700 LOADN                            R65 6
      701 SETLIST                          R62 R63 3 [1]
      703 SETTABLEKS                       R62 R61 K62 ["lastUpdated"]
      705 CALL                             R60 1 1
      706 GETIMPORT                        R61 K52 [table.freeze]
      708 DUPTABLE                         R62 K150 [{["eventName"] = "CAPMeshGenCompletedFailure", ["backends"], ["description"] = "Count of failed MeshGen completions.", ["lastUpdated"]}]
      709 NEWTABLE                         R63 0 1
      711 GETTABLEKS                       R64 R9 K53 ["Backends"]
      713 GETTABLEKS                       R64 R64 K65 ["RobloxTelemetryCounter"]
      715 SETLIST                          R63 R64 1 [1]
      717 SETTABLEKS                       R63 R62 K59 ["backends"]
      719 NEWTABLE                         R63 0 3
      721 LOADN                            R64 26
      722 LOADN                            R65 2
      723 LOADN                            R66 6
      724 SETLIST                          R63 R64 3 [1]
      726 SETTABLEKS                       R63 R62 K62 ["lastUpdated"]
      728 CALL                             R61 1 1
      729 GETIMPORT                        R62 K52 [table.freeze]
      731 DUPTABLE                         R63 K153 [{["eventName"] = "CAPMeshGenCompleted", ["backends"], ["description"] = "MeshGen generation completed event with details.", ["lastUpdated"]}]
      732 SETTABLEKS                       R33 R63 K59 ["backends"]
      734 NEWTABLE                         R64 0 3
      736 LOADN                            R65 26
      737 LOADN                            R66 2
      738 LOADN                            R67 6
      739 SETLIST                          R64 R65 3 [1]
      741 SETTABLEKS                       R64 R63 K62 ["lastUpdated"]
      743 CALL                             R62 1 1
      744 GETIMPORT                        R63 K52 [table.freeze]
      746 DUPTABLE                         R64 K156 [{["eventName"] = "CAPMeshGenPublishedAssetsSuccess", ["backends"], ["description"] = "Count of successful MeshGen asset publications.", ["lastUpdated"]}]
      747 NEWTABLE                         R65 0 1
      749 GETTABLEKS                       R66 R9 K53 ["Backends"]
      751 GETTABLEKS                       R66 R66 K65 ["RobloxTelemetryCounter"]
      753 SETLIST                          R65 R66 1 [1]
      755 SETTABLEKS                       R65 R64 K59 ["backends"]
      757 NEWTABLE                         R65 0 3
      759 LOADN                            R66 26
      760 LOADN                            R67 2
      761 LOADN                            R68 6
      762 SETLIST                          R65 R66 3 [1]
      764 SETTABLEKS                       R65 R64 K62 ["lastUpdated"]
      766 CALL                             R63 1 1
      767 GETIMPORT                        R64 K52 [table.freeze]
      769 DUPTABLE                         R65 K159 [{["eventName"] = "CAPMeshGenPublishedAssetsFailure", ["backends"], ["description"] = "Count of failed MeshGen asset publications.", ["lastUpdated"]}]
      770 NEWTABLE                         R66 0 1
      772 GETTABLEKS                       R67 R9 K53 ["Backends"]
      774 GETTABLEKS                       R67 R67 K65 ["RobloxTelemetryCounter"]
      776 SETLIST                          R66 R67 1 [1]
      778 SETTABLEKS                       R66 R65 K59 ["backends"]
      780 NEWTABLE                         R66 0 3
      782 LOADN                            R67 26
      783 LOADN                            R68 2
      784 LOADN                            R69 6
      785 SETLIST                          R66 R67 3 [1]
      787 SETTABLEKS                       R66 R65 K62 ["lastUpdated"]
      789 CALL                             R64 1 1
      790 GETIMPORT                        R65 K52 [table.freeze]
      792 DUPTABLE                         R66 K162 [{["eventName"] = "CAPMeshGenPublishedAssets", ["backends"], ["description"] = "MeshGen assets published event with details.", ["lastUpdated"]}]
      793 SETTABLEKS                       R33 R66 K59 ["backends"]
      795 NEWTABLE                         R67 0 3
      797 LOADN                            R68 26
      798 LOADN                            R69 2
      799 LOADN                            R70 6
      800 SETLIST                          R67 R68 3 [1]
      802 SETTABLEKS                       R67 R66 K62 ["lastUpdated"]
      804 CALL                             R65 1 1
      805 GETIMPORT                        R66 K52 [table.freeze]
      807 DUPTABLE                         R67 K165 [{["eventName"] = "CAPMeshGenMeshInsertedSuccess", ["backends"], ["description"] = "Count of successful MeshGen mesh insertions.", ["lastUpdated"]}]
      808 NEWTABLE                         R68 0 1
      810 GETTABLEKS                       R69 R9 K53 ["Backends"]
      812 GETTABLEKS                       R69 R69 K65 ["RobloxTelemetryCounter"]
      814 SETLIST                          R68 R69 1 [1]
      816 SETTABLEKS                       R68 R67 K59 ["backends"]
      818 NEWTABLE                         R68 0 3
      820 LOADN                            R69 26
      821 LOADN                            R70 2
      822 LOADN                            R71 6
      823 SETLIST                          R68 R69 3 [1]
      825 SETTABLEKS                       R68 R67 K62 ["lastUpdated"]
      827 CALL                             R66 1 1
      828 GETIMPORT                        R67 K52 [table.freeze]
      830 DUPTABLE                         R68 K168 [{["eventName"] = "CAPMeshGenMeshInsertedFailure", ["backends"], ["description"] = "Count of failed MeshGen mesh insertions.", ["lastUpdated"]}]
      831 NEWTABLE                         R69 0 1
      833 GETTABLEKS                       R70 R9 K53 ["Backends"]
      835 GETTABLEKS                       R70 R70 K65 ["RobloxTelemetryCounter"]
      837 SETLIST                          R69 R70 1 [1]
      839 SETTABLEKS                       R69 R68 K59 ["backends"]
      841 NEWTABLE                         R69 0 3
      843 LOADN                            R70 26
      844 LOADN                            R71 2
      845 LOADN                            R72 6
      846 SETLIST                          R69 R70 3 [1]
      848 SETTABLEKS                       R69 R68 K62 ["lastUpdated"]
      850 CALL                             R67 1 1
      851 GETIMPORT                        R68 K52 [table.freeze]
      853 DUPTABLE                         R69 K171 [{["eventName"] = "CAPMeshGenMeshInserted", ["backends"], ["description"] = "MeshGen mesh inserted event with details.", ["lastUpdated"]}]
      854 SETTABLEKS                       R33 R69 K59 ["backends"]
      856 NEWTABLE                         R70 0 3
      858 LOADN                            R71 26
      859 LOADN                            R72 2
      860 LOADN                            R73 6
      861 SETLIST                          R70 R71 3 [1]
      863 SETTABLEKS                       R70 R69 K62 ["lastUpdated"]
      865 CALL                             R68 1 1
      866 GETIMPORT                        R69 K52 [table.freeze]
      868 DUPTABLE                         R70 K173 [{["eventName"], ["backends"], ["description"] = "Count of PrimitiveGen completions with success status.", ["lastUpdated"]}]
      869 LOADK                            R71 K174 ["StudioAssistantPrimitiveGenCompletedCount"]
      870 SETTABLEKS                       R71 R70 K58 ["eventName"]
      872 NEWTABLE                         R71 0 1
      874 GETTABLEKS                       R72 R9 K53 ["Backends"]
      876 GETTABLEKS                       R72 R72 K65 ["RobloxTelemetryCounter"]
      878 SETLIST                          R71 R72 1 [1]
      880 SETTABLEKS                       R71 R70 K59 ["backends"]
      882 NEWTABLE                         R71 0 3
      884 LOADN                            R72 26
      885 LOADN                            R73 3
      886 LOADN                            R74 12
      887 SETLIST                          R71 R72 3 [1]
      889 SETTABLEKS                       R71 R70 K62 ["lastUpdated"]
      891 CALL                             R69 1 1
      892 GETIMPORT                        R70 K52 [table.freeze]
      894 DUPTABLE                         R71 K176 [{["eventName"], ["backends"], ["description"] = "PrimitiveGen completion event with generation, prompt, render latency, and dependency details.", ["lastUpdated"]}]
      895 LOADK                            R72 K177 ["StudioAssistantPrimitiveGenCompleted"]
      896 SETTABLEKS                       R72 R71 K58 ["eventName"]
      898 SETTABLEKS                       R33 R71 K59 ["backends"]
      900 NEWTABLE                         R72 0 3
      902 LOADN                            R73 26
      903 LOADN                            R74 3
      904 LOADN                            R75 12
      905 SETLIST                          R72 R73 3 [1]
      907 SETTABLEKS                       R72 R71 K62 ["lastUpdated"]
      909 CALL                             R70 1 1
      910 GETIMPORT                        R71 K52 [table.freeze]
      912 DUPTABLE                         R72 K179 [{["eventName"], ["backends"], ["description"] = "MCP `auto_setup_avatar` tool call started.", ["lastUpdated"]}]
      913 LOADK                            R73 K180 ["StudioAssistantAvatarAutoSetupRequested"]
      914 SETTABLEKS                       R73 R72 K58 ["eventName"]
      916 SETTABLEKS                       R33 R72 K59 ["backends"]
      918 NEWTABLE                         R73 0 3
      920 LOADN                            R74 26
      921 LOADN                            R75 7
      922 LOADN                            R76 22
      923 SETLIST                          R73 R74 3 [1]
      925 SETTABLEKS                       R73 R72 K62 ["lastUpdated"]
      927 CALL                             R71 1 1
      928 GETIMPORT                        R72 K52 [table.freeze]
      930 DUPTABLE                         R73 K182 [{["eventName"], ["backends"], ["description"] = "Auto-setup options used for an MCP `auto_setup_avatar` call.", ["lastUpdated"]}]
      931 LOADK                            R74 K183 ["StudioAssistantAvatarAutoSetupOptions"]
      932 SETTABLEKS                       R74 R73 K58 ["eventName"]
      934 SETTABLEKS                       R33 R73 K59 ["backends"]
      936 NEWTABLE                         R74 0 3
      938 LOADN                            R75 26
      939 LOADN                            R76 7
      940 LOADN                            R77 22
      941 SETLIST                          R74 R75 3 [1]
      943 SETTABLEKS                       R74 R73 K62 ["lastUpdated"]
      945 CALL                             R72 1 1
      946 GETIMPORT                        R73 K52 [table.freeze]
      948 DUPTABLE                         R74 K185 [{["eventName"], ["backends"], ["description"] = "Engine assigned a job id to an MCP `auto_setup_avatar` call.", ["lastUpdated"]}]
      949 LOADK                            R75 K186 ["StudioAssistantAvatarAutoSetupJobInitialized"]
      950 SETTABLEKS                       R75 R74 K58 ["eventName"]
      952 SETTABLEKS                       R33 R74 K59 ["backends"]
      954 NEWTABLE                         R75 0 3
      956 LOADN                            R76 26
      957 LOADN                            R77 7
      958 LOADN                            R78 22
      959 SETLIST                          R75 R76 3 [1]
      961 SETTABLEKS                       R75 R74 K62 ["lastUpdated"]
      963 CALL                             R73 1 1
      964 GETIMPORT                        R74 K52 [table.freeze]
      966 DUPTABLE                         R75 K188 [{["eventName"], ["backends"], ["description"] = "MCP `auto_setup_avatar` tool call completed successfully.", ["lastUpdated"]}]
      967 LOADK                            R76 K189 ["StudioAssistantAvatarAutoSetupFinish"]
      968 SETTABLEKS                       R76 R75 K58 ["eventName"]
      970 SETTABLEKS                       R33 R75 K59 ["backends"]
      972 NEWTABLE                         R76 0 3
      974 LOADN                            R77 26
      975 LOADN                            R78 7
      976 LOADN                            R79 22
      977 SETLIST                          R76 R77 3 [1]
      979 SETTABLEKS                       R76 R75 K62 ["lastUpdated"]
      981 CALL                             R74 1 1
      982 GETIMPORT                        R75 K52 [table.freeze]
      984 DUPTABLE                         R76 K191 [{["eventName"], ["backends"], ["description"] = "MCP `auto_setup_avatar` tool call failed before returning a model.", ["lastUpdated"]}]
      985 LOADK                            R77 K192 ["StudioAssistantAvatarAutoSetupFailure"]
      986 SETTABLEKS                       R77 R76 K58 ["eventName"]
      988 SETTABLEKS                       R33 R76 K59 ["backends"]
      990 NEWTABLE                         R77 0 3
      992 LOADN                            R78 26
      993 LOADN                            R79 7
      994 LOADN                            R80 22
      995 SETLIST                          R77 R78 3 [1]
      997 SETTABLEKS                       R77 R76 K62 ["lastUpdated"]
      999 CALL                             R75 1 1
     1000 GETIMPORT                        R76 K52 [table.freeze]
     1002 DUPTABLE                         R77 K194 [{["eventName"], ["backends"], ["description"] = "Count of successful MCP `auto_setup_avatar` tool calls.", ["lastUpdated"]}]
     1003 LOADK                            R78 K195 ["StudioAssistantAvatarAutoSetupFinishCount"]
     1004 SETTABLEKS                       R78 R77 K58 ["eventName"]
     1006 NEWTABLE                         R78 0 1
     1008 GETTABLEKS                       R79 R9 K53 ["Backends"]
     1010 GETTABLEKS                       R79 R79 K65 ["RobloxTelemetryCounter"]
     1012 SETLIST                          R78 R79 1 [1]
     1014 SETTABLEKS                       R78 R77 K59 ["backends"]
     1016 NEWTABLE                         R78 0 3
     1018 LOADN                            R79 26
     1019 LOADN                            R80 7
     1020 LOADN                            R81 29
     1021 SETLIST                          R78 R79 3 [1]
     1023 SETTABLEKS                       R78 R77 K62 ["lastUpdated"]
     1025 CALL                             R76 1 1
     1026 GETIMPORT                        R77 K52 [table.freeze]
     1028 DUPTABLE                         R78 K197 [{["eventName"], ["backends"], ["description"] = "Count of failed MCP `auto_setup_avatar` tool calls.", ["lastUpdated"]}]
     1029 LOADK                            R79 K198 ["StudioAssistantAvatarAutoSetupFailureCount"]
     1030 SETTABLEKS                       R79 R78 K58 ["eventName"]
     1032 NEWTABLE                         R79 0 1
     1034 GETTABLEKS                       R80 R9 K53 ["Backends"]
     1036 GETTABLEKS                       R80 R80 K65 ["RobloxTelemetryCounter"]
     1038 SETLIST                          R79 R80 1 [1]
     1040 SETTABLEKS                       R79 R78 K59 ["backends"]
     1042 NEWTABLE                         R79 0 3
     1044 LOADN                            R80 26
     1045 LOADN                            R81 7
     1046 LOADN                            R82 29
     1047 SETLIST                          R79 R80 3 [1]
     1049 SETTABLEKS                       R79 R78 K62 ["lastUpdated"]
     1051 CALL                             R77 1 1
     1052 GETIMPORT                        R78 K52 [table.freeze]
     1054 DUPTABLE                         R79 K200 [{["eventName"], ["backends"], ["description"] = "Count of user clicks on the 'refresh' button of the suggest-segmentation row, labelled by modelFlow and inputFormat.", ["lastUpdated"]}]
     1055 LOADK                            R80 K201 ["StudioAssistantGen3DSegmentationRefresh"]
     1056 SETTABLEKS                       R80 R79 K58 ["eventName"]
     1058 NEWTABLE                         R80 0 1
     1060 GETTABLEKS                       R81 R9 K53 ["Backends"]
     1062 GETTABLEKS                       R81 R81 K65 ["RobloxTelemetryCounter"]
     1064 SETLIST                          R80 R81 1 [1]
     1066 SETTABLEKS                       R80 R79 K59 ["backends"]
     1068 NEWTABLE                         R80 0 3
     1070 LOADN                            R81 26
     1071 LOADN                            R82 6
     1072 LOADN                            R83 9
     1073 SETLIST                          R80 R81 3 [1]
     1075 SETTABLEKS                       R80 R79 K62 ["lastUpdated"]
     1077 CALL                             R78 1 1
     1078 GETIMPORT                        R79 K52 [table.freeze]
     1080 DUPTABLE                         R80 K203 [{["eventName"], ["backends"], ["description"] = "Fired when a tagged AI-generated instance is destroyed within the current Studio session. Join with the inserted event on generationId to compute % deleted within session.", ["lastUpdated"]}]
     1081 LOADK                            R81 K204 ["StudioAssistantGen3DInstanceDeleted"]
     1082 SETTABLEKS                       R81 R80 K58 ["eventName"]
     1084 SETTABLEKS                       R33 R80 K59 ["backends"]
     1086 NEWTABLE                         R81 0 3
     1088 LOADN                            R82 26
     1089 LOADN                            R83 6
     1090 LOADN                            R84 9
     1091 SETLIST                          R81 R82 3 [1]
     1093 SETTABLEKS                       R81 R80 K62 ["lastUpdated"]
     1095 CALL                             R79 1 1
     1096 GETIMPORT                        R80 K52 [table.freeze]
     1098 DUPTABLE                         R81 K206 [{["eventName"], ["backends"], ["description"] = "Fired once per image-preview batch (MeshGen/PrimitiveGen picker) with the option ids shown to the user.", ["lastUpdated"]}]
     1099 LOADK                            R82 K207 ["StudioAssistantGen3DImageImpression"]
     1100 SETTABLEKS                       R82 R81 K58 ["eventName"]
     1102 SETTABLEKS                       R33 R81 K59 ["backends"]
     1104 NEWTABLE                         R82 0 3
     1106 LOADN                            R83 26
     1107 LOADN                            R84 7
     1108 LOADN                            R85 30
     1109 SETLIST                          R82 R83 3 [1]
     1111 SETTABLEKS                       R82 R81 K62 ["lastUpdated"]
     1113 CALL                             R80 1 1
     1114 GETIMPORT                        R81 K52 [table.freeze]
     1116 DUPTABLE                         R82 K209 [{["eventName"], ["backends"], ["description"] = "Count of image-preview picker actions (select/refresh/refine/back), labelled by action and modelFlow.", ["lastUpdated"]}]
     1117 LOADK                            R83 K210 ["StudioAssistantGen3DImageActionCount"]
     1118 SETTABLEKS                       R83 R82 K58 ["eventName"]
     1120 NEWTABLE                         R83 0 1
     1122 GETTABLEKS                       R84 R9 K53 ["Backends"]
     1124 GETTABLEKS                       R84 R84 K65 ["RobloxTelemetryCounter"]
     1126 SETLIST                          R83 R84 1 [1]
     1128 SETTABLEKS                       R83 R82 K59 ["backends"]
     1130 NEWTABLE                         R83 0 3
     1132 LOADN                            R84 26
     1133 LOADN                            R85 7
     1134 LOADN                            R86 30
     1135 SETLIST                          R83 R84 3 [1]
     1137 SETTABLEKS                       R83 R82 K62 ["lastUpdated"]
     1139 CALL                             R81 1 1
     1140 GETIMPORT                        R82 K52 [table.freeze]
     1142 DUPTABLE                         R83 K212 [{["eventName"], ["backends"], ["description"] = "Fired for each user action taken on the image-preview picker (MeshGen/PrimitiveGen).", ["lastUpdated"]}]
     1143 LOADK                            R84 K213 ["StudioAssistantGen3DImageAction"]
     1144 SETTABLEKS                       R84 R83 K58 ["eventName"]
     1146 SETTABLEKS                       R33 R83 K59 ["backends"]
     1148 NEWTABLE                         R84 0 3
     1150 LOADN                            R85 26
     1151 LOADN                            R86 7
     1152 LOADN                            R87 30
     1153 SETLIST                          R84 R85 3 [1]
     1155 SETTABLEKS                       R84 R83 K62 ["lastUpdated"]
     1157 CALL                             R82 1 1
     1158 GETIMPORT                        R83 K52 [table.freeze]
     1160 DUPTABLE                         R84 K215 [{["eventName"], ["backends"], ["description"] = "Fired per distinct generationId still tagged in the DataModel when a place publish starts. Shared across MeshGen, PrimitiveGen, TextureGen, SegmentMesh, LayoutGen, and future Gen3D-style tools. modelFlow is mesh, procedural, texture1 (rbx-texture-1), texture2 (rbx-texture-2), segment (SegmentMesh), or scene (LayoutGen).", ["lastUpdated"]}]
     1161 LOADK                            R85 K216 ["StudioAssistantGen3DAssetPublished"]
     1162 SETTABLEKS                       R85 R84 K58 ["eventName"]
     1164 SETTABLEKS                       R33 R84 K59 ["backends"]
     1166 NEWTABLE                         R85 0 3
     1168 LOADN                            R86 26
     1169 LOADN                            R87 10
     1170 LOADN                            R88 27
     1171 SETLIST                          R85 R86 3 [1]
     1173 SETTABLEKS                       R85 R84 K62 ["lastUpdated"]
     1175 CALL                             R83 1 1
     1176 GETIMPORT                        R84 K52 [table.freeze]
     1178 DUPTABLE                         R85 K218 [{["eventName"], ["backends"], ["description"] = "Count of AI-generated assets still present at publish time, labelled by modelFlow.", ["lastUpdated"]}]
     1179 LOADK                            R86 K219 ["StudioAssistantGen3DAssetPublishedCount"]
     1180 SETTABLEKS                       R86 R85 K58 ["eventName"]
     1182 NEWTABLE                         R86 0 1
     1184 GETTABLEKS                       R87 R9 K53 ["Backends"]
     1186 GETTABLEKS                       R87 R87 K65 ["RobloxTelemetryCounter"]
     1188 SETLIST                          R86 R87 1 [1]
     1190 SETTABLEKS                       R86 R85 K59 ["backends"]
     1192 NEWTABLE                         R86 0 3
     1194 LOADN                            R87 26
     1195 LOADN                            R88 10
     1196 LOADN                            R89 27
     1197 SETLIST                          R86 R87 3 [1]
     1199 SETTABLEKS                       R86 R85 K62 ["lastUpdated"]
     1201 CALL                             R84 1 1
     1202 GETIMPORT                        R85 K52 [table.freeze]
     1204 DUPTABLE                         R86 K221 [{["eventName"], ["backends"], ["description"] = "Fired once per texture generation request (success, failure, or cancel) with the model and camera source used.", ["lastUpdated"]}]
     1205 LOADK                            R87 K222 ["StudioAssistantGen3DTextureGenCompleted"]
     1206 SETTABLEKS                       R87 R86 K58 ["eventName"]
     1208 SETTABLEKS                       R33 R86 K59 ["backends"]
     1210 NEWTABLE                         R87 0 3
     1212 LOADN                            R88 26
     1213 LOADN                            R89 10
     1214 LOADN                            R90 1
     1215 SETLIST                          R87 R88 3 [1]
     1217 SETTABLEKS                       R87 R86 K62 ["lastUpdated"]
     1219 CALL                             R85 1 1
     1220 GETIMPORT                        R86 K52 [table.freeze]
     1222 DUPTABLE                         R87 K224 [{["eventName"], ["backends"], ["description"] = "Count of texture generation requests, labelled by success, failureReason, model, and cameraSource.", ["lastUpdated"]}]
     1223 LOADK                            R88 K225 ["StudioAssistantGen3DTextureGenCompletedCount"]
     1224 SETTABLEKS                       R88 R87 K58 ["eventName"]
     1226 NEWTABLE                         R88 0 1
     1228 GETTABLEKS                       R89 R9 K53 ["Backends"]
     1230 GETTABLEKS                       R89 R89 K65 ["RobloxTelemetryCounter"]
     1232 SETLIST                          R88 R89 1 [1]
     1234 SETTABLEKS                       R88 R87 K59 ["backends"]
     1236 NEWTABLE                         R88 0 3
     1238 LOADN                            R89 26
     1239 LOADN                            R90 10
     1240 LOADN                            R91 1
     1241 SETLIST                          R88 R89 3 [1]
     1243 SETTABLEKS                       R88 R87 K62 ["lastUpdated"]
     1245 CALL                             R86 1 1
     1246 GETIMPORT                        R87 K52 [table.freeze]
     1248 DUPTABLE                         R88 K227 [{["eventName"], ["backends"], ["description"] = "Fired once per scene generation request (success, failure, or cancel). requestId equals the tool call id for Assistant and MCP requests, jobId is the gateway job id, and requestSource is Assistant, MCP, or Gen3dPanel.", ["lastUpdated"]}]
     1249 LOADK                            R89 K228 ["StudioAssistantGen3DSceneGenCompleted"]
     1250 SETTABLEKS                       R89 R88 K58 ["eventName"]
     1252 SETTABLEKS                       R33 R88 K59 ["backends"]
     1254 NEWTABLE                         R89 0 3
     1256 LOADN                            R90 26
     1257 LOADN                            R91 11
     1258 LOADN                            R92 6
     1259 SETLIST                          R89 R90 3 [1]
     1261 SETTABLEKS                       R89 R88 K62 ["lastUpdated"]
     1263 CALL                             R87 1 1
     1264 GETIMPORT                        R88 K52 [table.freeze]
     1266 DUPTABLE                         R89 K230 [{["eventName"], ["backends"], ["description"] = "Count of scene generation requests, labelled by success, failureReason, and requestSource.", ["lastUpdated"]}]
     1267 LOADK                            R90 K231 ["StudioAssistantGen3DSceneGenCompletedCount"]
     1268 SETTABLEKS                       R90 R89 K58 ["eventName"]
     1270 NEWTABLE                         R90 0 1
     1272 GETTABLEKS                       R91 R9 K53 ["Backends"]
     1274 GETTABLEKS                       R91 R91 K65 ["RobloxTelemetryCounter"]
     1276 SETLIST                          R90 R91 1 [1]
     1278 SETTABLEKS                       R90 R89 K59 ["backends"]
     1280 NEWTABLE                         R90 0 3
     1282 LOADN                            R91 26
     1283 LOADN                            R92 11
     1284 LOADN                            R93 6
     1285 SETLIST                          R90 R91 3 [1]
     1287 SETTABLEKS                       R90 R89 K62 ["lastUpdated"]
     1289 CALL                             R88 1 1
     1290 GETIMPORT                        R89 K52 [table.freeze]
     1292 DUPTABLE                         R90 K233 [{["eventName"], ["backends"], ["description"] = "Fired once per animation generation request (success or failure) with its mode, entry point, and rig.", ["lastUpdated"]}]
     1293 LOADK                            R91 K234 ["StudioAssistantAnimationGenCompleted"]
     1294 SETTABLEKS                       R91 R90 K58 ["eventName"]
     1296 SETTABLEKS                       R33 R90 K59 ["backends"]
     1298 NEWTABLE                         R91 0 3
     1300 LOADN                            R92 26
     1301 LOADN                            R93 10
     1302 LOADN                            R94 23
     1303 SETLIST                          R91 R92 3 [1]
     1305 SETTABLEKS                       R91 R90 K62 ["lastUpdated"]
     1307 CALL                             R89 1 1
     1308 GETIMPORT                        R90 K52 [table.freeze]
     1310 DUPTABLE                         R91 K236 [{["eventName"], ["backends"], ["description"] = "Count of animation generation requests, labelled by generationMode, entryPoint, success, and failureReason.", ["lastUpdated"]}]
     1311 LOADK                            R92 K237 ["StudioAssistantAnimationGenCompletedCount"]
     1312 SETTABLEKS                       R92 R91 K58 ["eventName"]
     1314 NEWTABLE                         R92 0 1
     1316 GETTABLEKS                       R93 R9 K53 ["Backends"]
     1318 GETTABLEKS                       R93 R93 K65 ["RobloxTelemetryCounter"]
     1320 SETLIST                          R92 R93 1 [1]
     1322 SETTABLEKS                       R92 R91 K59 ["backends"]
     1324 NEWTABLE                         R92 0 3
     1326 LOADN                            R93 26
     1327 LOADN                            R94 10
     1328 LOADN                            R95 23
     1329 SETLIST                          R92 R93 3 [1]
     1331 SETTABLEKS                       R92 R91 K62 ["lastUpdated"]
     1333 CALL                             R90 1 1
     1334 GETIMPORT                        R91 K52 [table.freeze]
     1336 DUPTABLE                         R92 K239 [{["eventName"], ["backends"], ["description"] = "Fired when an animation edit session ends, with its outcome and a tally of the pose edits made.", ["lastUpdated"]}]
     1337 LOADK                            R93 K240 ["StudioAssistantAnimationGenEditSession"]
     1338 SETTABLEKS                       R93 R92 K58 ["eventName"]
     1340 SETTABLEKS                       R33 R92 K59 ["backends"]
     1342 NEWTABLE                         R93 0 3
     1344 LOADN                            R94 26
     1345 LOADN                            R95 10
     1346 LOADN                            R96 23
     1347 SETLIST                          R93 R94 3 [1]
     1349 SETTABLEKS                       R93 R92 K62 ["lastUpdated"]
     1351 CALL                             R91 1 1
     1352 GETIMPORT                        R92 K52 [table.freeze]
     1354 DUPTABLE                         R93 K242 [{["eventName"], ["backends"], ["description"] = "Fired when a generated animation is published, opened in the Animation Clip Editor, or submitted from the upscale form.", ["lastUpdated"]}]
     1355 LOADK                            R94 K243 ["StudioAssistantAnimationGenClipAction"]
     1356 SETTABLEKS                       R94 R93 K58 ["eventName"]
     1358 SETTABLEKS                       R33 R93 K59 ["backends"]
     1360 NEWTABLE                         R94 0 3
     1362 LOADN                            R95 26
     1363 LOADN                            R96 10
     1364 LOADN                            R97 23
     1365 SETLIST                          R94 R95 3 [1]
     1367 SETTABLEKS                       R94 R93 K62 ["lastUpdated"]
     1369 CALL                             R92 1 1
     1370 GETIMPORT                        R93 K52 [table.freeze]
     1372 DUPTABLE                         R94 K245 [{["eventName"], ["backends"], ["description"] = "Count of generated animation clip actions, labelled by action.", ["lastUpdated"]}]
     1373 LOADK                            R95 K246 ["StudioAssistantAnimationGenClipActionCount"]
     1374 SETTABLEKS                       R95 R94 K58 ["eventName"]
     1376 NEWTABLE                         R95 0 1
     1378 GETTABLEKS                       R96 R9 K53 ["Backends"]
     1380 GETTABLEKS                       R96 R96 K65 ["RobloxTelemetryCounter"]
     1382 SETLIST                          R95 R96 1 [1]
     1384 SETTABLEKS                       R95 R94 K59 ["backends"]
     1386 NEWTABLE                         R95 0 3
     1388 LOADN                            R96 26
     1389 LOADN                            R97 10
     1390 LOADN                            R98 23
     1391 SETLIST                          R95 R96 3 [1]
     1393 SETTABLEKS                       R95 R94 K62 ["lastUpdated"]
     1395 CALL                             R93 1 1
     1396 GETIMPORT                        R94 K52 [table.freeze]
     1398 DUPTABLE                         R95 K248 [{["eventName"], ["backends"], ["description"] = "Integration event with action, label, and URL.", ["lastUpdated"]}]
     1399 LOADK                            R96 K249 ["StudioAssistantIntegrationAction"]
     1400 SETTABLEKS                       R96 R95 K58 ["eventName"]
     1402 SETTABLEKS                       R33 R95 K59 ["backends"]
     1404 NEWTABLE                         R96 0 3
     1406 LOADN                            R97 26
     1407 LOADN                            R98 2
     1408 LOADN                            R99 3
     1409 SETLIST                          R96 R97 3 [1]
     1411 SETTABLEKS                       R96 R95 K62 ["lastUpdated"]
     1413 CALL                             R94 1 1
     1414 GETIMPORT                        R95 K52 [table.freeze]
     1416 DUPTABLE                         R96 K251 [{["eventName"], ["backends"], ["description"] = "External server connected event with session ID", ["lastUpdated"]}]
     1417 LOADK                            R97 K252 ["StudioAssistantExternalServerConnectedEvent"]
     1418 SETTABLEKS                       R97 R96 K58 ["eventName"]
     1420 SETTABLEKS                       R33 R96 K59 ["backends"]
     1422 NEWTABLE                         R97 0 3
     1424 LOADN                            R98 26
     1425 LOADN                            R99 2
     1426 LOADN                            R100 25
     1427 SETLIST                          R97 R98 3 [1]
     1429 SETTABLEKS                       R97 R96 K62 ["lastUpdated"]
     1431 CALL                             R95 1 1
     1432 GETIMPORT                        R96 K52 [table.freeze]
     1434 DUPTABLE                         R97 K251 [{["eventName"], ["backends"], ["description"] = "External server connected event with session ID", ["lastUpdated"]}]
     1435 LOADK                            R98 K253 ["StudioAssistantExternalServerConnectedCounter"]
     1436 SETTABLEKS                       R98 R97 K58 ["eventName"]
     1438 NEWTABLE                         R98 0 1
     1440 GETTABLEKS                       R99 R9 K53 ["Backends"]
     1442 GETTABLEKS                       R99 R99 K65 ["RobloxTelemetryCounter"]
     1444 SETLIST                          R98 R99 1 [1]
     1446 SETTABLEKS                       R98 R97 K59 ["backends"]
     1448 NEWTABLE                         R98 0 3
     1450 LOADN                            R99 26
     1451 LOADN                            R100 2
     1452 LOADN                            R101 25
     1453 SETLIST                          R98 R99 3 [1]
     1455 SETTABLEKS                       R98 R97 K62 ["lastUpdated"]
     1457 CALL                             R96 1 1
     1458 GETIMPORT                        R97 K52 [table.freeze]
     1460 DUPTABLE                         R98 K255 [{["eventName"], ["backends"], ["description"] = "Studio read of the StudioMCP loopback token. outcome is ok, missing (no file), or threw.", ["lastUpdated"]}]
     1461 LOADK                            R99 K256 ["StudioAssistantMCPProxyTokenReadEvent"]
     1462 SETTABLEKS                       R99 R98 K58 ["eventName"]
     1464 SETTABLEKS                       R33 R98 K59 ["backends"]
     1466 NEWTABLE                         R99 0 3
     1468 LOADN                            R100 26
     1469 LOADN                            R101 9
     1470 LOADN                            R102 18
     1471 SETLIST                          R99 R100 3 [1]
     1473 SETTABLEKS                       R99 R98 K62 ["lastUpdated"]
     1475 CALL                             R97 1 1
     1476 GETIMPORT                        R98 K52 [table.freeze]
     1478 DUPTABLE                         R99 K258 [{["eventName"], ["backends"], ["description"] = "Count of StudioMCP loopback token reads, labelled by outcome (ok, missing, threw).", ["lastUpdated"]}]
     1479 LOADK                            R100 K259 ["StudioAssistantMCPProxyTokenReadCounter"]
     1480 SETTABLEKS                       R100 R99 K58 ["eventName"]
     1482 NEWTABLE                         R100 0 1
     1484 GETTABLEKS                       R101 R9 K53 ["Backends"]
     1486 GETTABLEKS                       R101 R101 K65 ["RobloxTelemetryCounter"]
     1488 SETLIST                          R100 R101 1 [1]
     1490 SETTABLEKS                       R100 R99 K59 ["backends"]
     1492 NEWTABLE                         R100 0 3
     1494 LOADN                            R101 26
     1495 LOADN                            R102 9
     1496 LOADN                            R103 18
     1497 SETLIST                          R100 R101 3 [1]
     1499 SETTABLEKS                       R100 R99 K62 ["lastUpdated"]
     1501 CALL                             R98 1 1
     1502 GETIMPORT                        R99 K52 [table.freeze]
     1504 DUPTABLE                         R100 K261 [{["eventName"], ["backends"], ["description"] = "StudioMCP proxy rejected the Studio WebSocket with 401. Logged once per rejection streak, with whether this Studio sends the token and the last token read outcome.", ["lastUpdated"]}]
     1505 LOADK                            R101 K262 ["StudioAssistantMCPProxyAuthRejectedEvent"]
     1506 SETTABLEKS                       R101 R100 K58 ["eventName"]
     1508 SETTABLEKS                       R33 R100 K59 ["backends"]
     1510 NEWTABLE                         R101 0 3
     1512 LOADN                            R102 26
     1513 LOADN                            R103 10
     1514 LOADN                            R104 2
     1515 SETLIST                          R101 R102 3 [1]
     1517 SETTABLEKS                       R101 R100 K62 ["lastUpdated"]
     1519 CALL                             R99 1 1
     1520 GETIMPORT                        R100 K52 [table.freeze]
     1522 DUPTABLE                         R101 K264 [{["eventName"], ["backends"], ["description"] = "Count of StudioMCP proxy 401 rejection streaks, labelled by whether this Studio sends the token.", ["lastUpdated"]}]
     1523 LOADK                            R102 K265 ["StudioAssistantMCPProxyAuthRejectedCounter"]
     1524 SETTABLEKS                       R102 R101 K58 ["eventName"]
     1526 NEWTABLE                         R102 0 1
     1528 GETTABLEKS                       R103 R9 K53 ["Backends"]
     1530 GETTABLEKS                       R103 R103 K65 ["RobloxTelemetryCounter"]
     1532 SETLIST                          R102 R103 1 [1]
     1534 SETTABLEKS                       R102 R101 K59 ["backends"]
     1536 NEWTABLE                         R102 0 3
     1538 LOADN                            R103 26
     1539 LOADN                            R104 10
     1540 LOADN                            R105 2
     1541 SETLIST                          R102 R103 3 [1]
     1543 SETTABLEKS                       R102 R101 K62 ["lastUpdated"]
     1545 CALL                             R100 1 1
     1546 GETIMPORT                        R101 K52 [table.freeze]
     1548 DUPTABLE                         R102 K268 [{["eventName"] = "CAPQuestionAnswerCompleted", ["backends"], ["description"] = "Question answer tool completed event with full question/answer context.", ["lastUpdated"]}]
     1549 SETTABLEKS                       R33 R102 K59 ["backends"]
     1551 NEWTABLE                         R103 0 3
     1553 LOADN                            R104 26
     1554 LOADN                            R105 4
     1555 LOADN                            R106 1
     1556 SETLIST                          R103 R104 3 [1]
     1558 SETTABLEKS                       R103 R102 K62 ["lastUpdated"]
     1560 CALL                             R101 1 1
     1561 GETIMPORT                        R102 K52 [table.freeze]
     1563 DUPTABLE                         R103 K270 [{["eventName"], ["backends"], ["description"] = "Count of question answer tool completions.", ["lastUpdated"]}]
     1564 LOADK                            R104 K271 ["StudioAssistantQuestionAnswerCompleted"]
     1565 SETTABLEKS                       R104 R103 K58 ["eventName"]
     1567 NEWTABLE                         R104 0 1
     1569 GETTABLEKS                       R105 R9 K53 ["Backends"]
     1571 GETTABLEKS                       R105 R105 K65 ["RobloxTelemetryCounter"]
     1573 SETLIST                          R104 R105 1 [1]
     1575 SETTABLEKS                       R104 R103 K59 ["backends"]
     1577 NEWTABLE                         R104 0 3
     1579 LOADN                            R105 26
     1580 LOADN                            R106 4
     1581 LOADN                            R107 1
     1582 SETLIST                          R104 R105 3 [1]
     1584 SETTABLEKS                       R104 R103 K62 ["lastUpdated"]
     1586 CALL                             R102 1 1
     1587 GETIMPORT                        R103 K52 [table.freeze]
     1589 DUPTABLE                         R104 K274 [{["eventName"] = "CAPPlanDecision", ["backends"], ["description"] = "Plan decision event with full plan context when user accepts or rejects a plan.", ["lastUpdated"]}]
     1590 SETTABLEKS                       R33 R104 K59 ["backends"]
     1592 NEWTABLE                         R105 0 3
     1594 LOADN                            R106 26
     1595 LOADN                            R107 4
     1596 LOADN                            R108 1
     1597 SETLIST                          R105 R106 3 [1]
     1599 SETTABLEKS                       R105 R104 K62 ["lastUpdated"]
     1601 CALL                             R103 1 1
     1602 GETIMPORT                        R104 K52 [table.freeze]
     1604 DUPTABLE                         R105 K276 [{["eventName"], ["backends"], ["description"] = "Count of plan decisions.", ["lastUpdated"]}]
     1605 LOADK                            R106 K277 ["StudioAssistantPlanDecision"]
     1606 SETTABLEKS                       R106 R105 K58 ["eventName"]
     1608 NEWTABLE                         R106 0 1
     1610 GETTABLEKS                       R107 R9 K53 ["Backends"]
     1612 GETTABLEKS                       R107 R107 K65 ["RobloxTelemetryCounter"]
     1614 SETLIST                          R106 R107 1 [1]
     1616 SETTABLEKS                       R106 R105 K59 ["backends"]
     1618 NEWTABLE                         R106 0 3
     1620 LOADN                            R107 26
     1621 LOADN                            R108 4
     1622 LOADN                            R109 1
     1623 SETLIST                          R106 R107 3 [1]
     1625 SETTABLEKS                       R106 R105 K62 ["lastUpdated"]
     1627 CALL                             R104 1 1
     1628 GETIMPORT                        R105 K52 [table.freeze]
     1630 DUPTABLE                         R106 K280 [{["eventName"] = "SBT_MaterialGeneratorSavedMaterial", ["backends"], ["description"] = "Counter to track number of saved materials", ["lastUpdated"]}]
     1631 NEWTABLE                         R107 0 1
     1633 GETTABLEKS                       R108 R9 K53 ["Backends"]
     1635 GETTABLEKS                       R108 R108 K65 ["RobloxTelemetryCounter"]
     1637 SETLIST                          R107 R108 1 [1]
     1639 SETTABLEKS                       R107 R106 K59 ["backends"]
     1641 NEWTABLE                         R107 0 3
     1643 LOADN                            R108 24
     1644 LOADN                            R109 10
     1645 LOADN                            R110 15
     1646 SETLIST                          R107 R108 3 [1]
     1648 SETTABLEKS                       R107 R106 K62 ["lastUpdated"]
     1650 CALL                             R105 1 1
     1651 GETIMPORT                        R106 K52 [table.freeze]
     1653 DUPTABLE                         R107 K282 [{["eventName"], ["backends"], ["description"] = "Thread created event with details.", ["lastUpdated"]}]
     1654 LOADK                            R108 K283 ["StudioAssistantThreadCreated"]
     1655 SETTABLEKS                       R108 R107 K58 ["eventName"]
     1657 SETTABLEKS                       R33 R107 K59 ["backends"]
     1659 NEWTABLE                         R108 0 3
     1661 LOADN                            R109 26
     1662 LOADN                            R110 3
     1663 LOADN                            R111 10
     1664 SETLIST                          R108 R109 3 [1]
     1666 SETTABLEKS                       R108 R107 K62 ["lastUpdated"]
     1668 CALL                             R106 1 1
     1669 GETIMPORT                        R107 K52 [table.freeze]
     1671 DUPTABLE                         R108 K285 [{["eventName"], ["backends"], ["description"] = "Thread named event with details.", ["lastUpdated"]}]
     1672 LOADK                            R109 K286 ["StudioAssistantThreadRenamed"]
     1673 SETTABLEKS                       R109 R108 K58 ["eventName"]
     1675 SETTABLEKS                       R33 R108 K59 ["backends"]
     1677 NEWTABLE                         R109 0 3
     1679 LOADN                            R110 26
     1680 LOADN                            R111 3
     1681 LOADN                            R112 10
     1682 SETLIST                          R109 R110 3 [1]
     1684 SETTABLEKS                       R109 R108 K62 ["lastUpdated"]
     1686 CALL                             R107 1 1
     1687 GETIMPORT                        R108 K52 [table.freeze]
     1689 DUPTABLE                         R109 K288 [{["eventName"], ["backends"], ["description"] = "Thread pinned changed event with details.", ["lastUpdated"]}]
     1690 LOADK                            R110 K289 ["StudioAssistantThreadPinnedChanged"]
     1691 SETTABLEKS                       R110 R109 K58 ["eventName"]
     1693 SETTABLEKS                       R33 R109 K59 ["backends"]
     1695 NEWTABLE                         R110 0 3
     1697 LOADN                            R111 26
     1698 LOADN                            R112 3
     1699 LOADN                            R113 10
     1700 SETLIST                          R110 R111 3 [1]
     1702 SETTABLEKS                       R110 R109 K62 ["lastUpdated"]
     1704 CALL                             R108 1 1
     1705 GETIMPORT                        R109 K52 [table.freeze]
     1707 DUPTABLE                         R110 K291 [{["eventName"], ["backends"], ["description"] = "Thread deleted event with details.", ["lastUpdated"]}]
     1708 LOADK                            R111 K292 ["StudioAssistantThreadDeleted"]
     1709 SETTABLEKS                       R111 R110 K58 ["eventName"]
     1711 SETTABLEKS                       R33 R110 K59 ["backends"]
     1713 NEWTABLE                         R111 0 3
     1715 LOADN                            R112 26
     1716 LOADN                            R113 3
     1717 LOADN                            R114 10
     1718 SETLIST                          R111 R112 3 [1]
     1720 SETTABLEKS                       R111 R110 K62 ["lastUpdated"]
     1722 CALL                             R109 1 1
     1723 GETIMPORT                        R110 K52 [table.freeze]
     1725 DUPTABLE                         R111 K294 [{["eventName"], ["backends"], ["description"] = "Thread duplicated event with details.", ["lastUpdated"]}]
     1726 LOADK                            R112 K295 ["StudioAssistantThreadDuplicated"]
     1727 SETTABLEKS                       R112 R111 K58 ["eventName"]
     1729 SETTABLEKS                       R33 R111 K59 ["backends"]
     1731 NEWTABLE                         R112 0 3
     1733 LOADN                            R113 26
     1734 LOADN                            R114 3
     1735 LOADN                            R115 10
     1736 SETLIST                          R112 R113 3 [1]
     1738 SETTABLEKS                       R112 R111 K62 ["lastUpdated"]
     1740 CALL                             R110 1 1
     1741 GETIMPORT                        R111 K52 [table.freeze]
     1743 DUPTABLE                         R112 K297 [{["eventName"], ["backends"], ["description"] = "Context compaction summarizer completed successfully.", ["lastUpdated"]}]
     1744 LOADK                            R113 K298 ["StudioAssistantCompactionSuccess"]
     1745 SETTABLEKS                       R113 R112 K58 ["eventName"]
     1747 SETTABLEKS                       R33 R112 K59 ["backends"]
     1749 NEWTABLE                         R113 0 3
     1751 LOADN                            R114 26
     1752 LOADN                            R115 4
     1753 LOADN                            R116 28
     1754 SETLIST                          R113 R114 3 [1]
     1756 SETTABLEKS                       R113 R112 K62 ["lastUpdated"]
     1758 CALL                             R111 1 1
     1759 GETIMPORT                        R112 K52 [table.freeze]
     1761 DUPTABLE                         R113 K300 [{["eventName"], ["backends"], ["description"] = "Count of successful compaction events.", ["lastUpdated"]}]
     1762 LOADK                            R114 K301 ["StudioAssistantCompactionSuccessCount"]
     1763 SETTABLEKS                       R114 R113 K58 ["eventName"]
     1765 NEWTABLE                         R114 0 1
     1767 GETTABLEKS                       R115 R9 K53 ["Backends"]
     1769 GETTABLEKS                       R115 R115 K65 ["RobloxTelemetryCounter"]
     1771 SETLIST                          R114 R115 1 [1]
     1773 SETTABLEKS                       R114 R113 K59 ["backends"]
     1775 NEWTABLE                         R114 0 3
     1777 LOADN                            R115 26
     1778 LOADN                            R116 4
     1779 LOADN                            R117 28
     1780 SETLIST                          R114 R115 3 [1]
     1782 SETTABLEKS                       R114 R113 K62 ["lastUpdated"]
     1784 CALL                             R112 1 1
     1785 GETIMPORT                        R113 K52 [table.freeze]
     1787 DUPTABLE                         R114 K303 [{["eventName"], ["backends"], ["description"] = "Context compaction summarizer failed. Includes the original context size, the serialized transcript, and the fallback message that replaced it.", ["lastUpdated"]}]
     1788 LOADK                            R115 K304 ["StudioAssistantCompactionFallback"]
     1789 SETTABLEKS                       R115 R114 K58 ["eventName"]
     1791 SETTABLEKS                       R33 R114 K59 ["backends"]
     1793 NEWTABLE                         R115 0 3
     1795 LOADN                            R116 26
     1796 LOADN                            R117 10
     1797 LOADN                            R118 28
     1798 SETLIST                          R115 R116 3 [1]
     1800 SETTABLEKS                       R115 R114 K62 ["lastUpdated"]
     1802 CALL                             R113 1 1
     1803 GETIMPORT                        R114 K52 [table.freeze]
     1805 DUPTABLE                         R115 K306 [{["eventName"], ["backends"], ["description"] = "Count of compaction fallback events.", ["lastUpdated"]}]
     1806 LOADK                            R116 K307 ["StudioAssistantCompactionFallbackCount"]
     1807 SETTABLEKS                       R116 R115 K58 ["eventName"]
     1809 NEWTABLE                         R116 0 1
     1811 GETTABLEKS                       R117 R9 K53 ["Backends"]
     1813 GETTABLEKS                       R117 R117 K65 ["RobloxTelemetryCounter"]
     1815 SETLIST                          R116 R117 1 [1]
     1817 SETTABLEKS                       R116 R115 K59 ["backends"]
     1819 NEWTABLE                         R116 0 3
     1821 LOADN                            R117 26
     1822 LOADN                            R118 4
     1823 LOADN                            R119 28
     1824 SETLIST                          R116 R117 3 [1]
     1826 SETTABLEKS                       R116 R115 K62 ["lastUpdated"]
     1828 CALL                             R114 1 1
     1829 GETIMPORT                        R115 K52 [table.freeze]
     1831 DUPTABLE                         R116 K309 [{["eventName"], ["backends"], ["description"] = "Quick setup toggled/copied.", ["lastUpdated"]}]
     1832 LOADK                            R117 K310 ["StudioAssistantMCPQuickSetup"]
     1833 SETTABLEKS                       R117 R116 K58 ["eventName"]
     1835 SETTABLEKS                       R33 R116 K59 ["backends"]
     1837 NEWTABLE                         R117 0 3
     1839 LOADN                            R118 26
     1840 LOADN                            R119 4
     1841 LOADN                            R120 15
     1842 SETLIST                          R117 R118 3 [1]
     1844 SETTABLEKS                       R117 R116 K62 ["lastUpdated"]
     1846 CALL                             R115 1 1
     1847 GETIMPORT                        R116 K52 [table.freeze]
     1849 DUPTABLE                         R117 K312 [{["eventName"], ["backends"], ["description"] = "MCP capture hook install outcome per AI client, sent when a client's outcome changes.", ["lastUpdated"]}]
     1850 LOADK                            R118 K313 ["StudioAssistantMcpCaptureHooksInstall"]
     1851 SETTABLEKS                       R118 R117 K58 ["eventName"]
     1853 NEWTABLE                         R118 0 1
     1855 GETTABLEKS                       R119 R9 K53 ["Backends"]
     1857 GETTABLEKS                       R119 R119 K57 ["Points"]
     1859 SETLIST                          R118 R119 1 [1]
     1861 SETTABLEKS                       R118 R117 K59 ["backends"]
     1863 NEWTABLE                         R118 0 3
     1865 LOADN                            R119 26
     1866 LOADN                            R120 11
     1867 LOADN                            R121 3
     1868 SETLIST                          R118 R119 3 [1]
     1870 SETTABLEKS                       R118 R117 K62 ["lastUpdated"]
     1872 CALL                             R116 1 1
     1873 GETIMPORT                        R117 K52 [table.freeze]
     1875 DUPTABLE                         R118 K315 [{["eventName"], ["backends"], ["description"] = "Count of MCP capture hook install outcome changes, labelled by harness, outcome and reason.", ["lastUpdated"]}]
     1876 LOADK                            R119 K316 ["StudioAssistantMcpCaptureHooksInstallCount"]
     1877 SETTABLEKS                       R119 R118 K58 ["eventName"]
     1879 NEWTABLE                         R119 0 1
     1881 GETTABLEKS                       R120 R9 K53 ["Backends"]
     1883 GETTABLEKS                       R120 R120 K65 ["RobloxTelemetryCounter"]
     1885 SETLIST                          R119 R120 1 [1]
     1887 SETTABLEKS                       R119 R118 K59 ["backends"]
     1889 NEWTABLE                         R119 0 3
     1891 LOADN                            R120 26
     1892 LOADN                            R121 11
     1893 LOADN                            R122 3
     1894 SETLIST                          R119 R120 3 [1]
     1896 SETTABLEKS                       R119 R118 K62 ["lastUpdated"]
     1898 CALL                             R117 1 1
     1899 GETIMPORT                        R118 K52 [table.freeze]
     1901 DUPTABLE                         R119 K318 [{["eventName"], ["backends"], ["description"] = "Count of MCP capture upload outcomes, labelled by harness, outcome and reason.", ["lastUpdated"]}]
     1902 LOADK                            R120 K319 ["StudioAssistantMcpCaptureUploadCount"]
     1903 SETTABLEKS                       R120 R119 K58 ["eventName"]
     1905 NEWTABLE                         R120 0 1
     1907 GETTABLEKS                       R121 R9 K53 ["Backends"]
     1909 GETTABLEKS                       R121 R121 K65 ["RobloxTelemetryCounter"]
     1911 SETLIST                          R120 R121 1 [1]
     1913 SETTABLEKS                       R120 R119 K59 ["backends"]
     1915 NEWTABLE                         R120 0 3
     1917 LOADN                            R121 26
     1918 LOADN                            R122 11
     1919 LOADN                            R123 4
     1920 SETLIST                          R120 R121 3 [1]
     1922 SETTABLEKS                       R120 R119 K62 ["lastUpdated"]
     1924 CALL                             R118 1 1
     1925 GETIMPORT                        R119 K52 [table.freeze]
     1927 DUPTABLE                         R120 K321 [{["eventName"], ["backends"], ["description"] = "Thread switched event with details.", ["lastUpdated"]}]
     1928 LOADK                            R121 K322 ["StudioAssistantThreadSwitched"]
     1929 SETTABLEKS                       R121 R120 K58 ["eventName"]
     1931 SETTABLEKS                       R33 R120 K59 ["backends"]
     1933 NEWTABLE                         R121 0 3
     1935 LOADN                            R122 26
     1936 LOADN                            R123 3
     1937 LOADN                            R124 10
     1938 SETLIST                          R121 R122 3 [1]
     1940 SETTABLEKS                       R121 R120 K62 ["lastUpdated"]
     1942 CALL                             R119 1 1
     1943 GETIMPORT                        R120 K52 [table.freeze]
     1945 DUPTABLE                         R121 K325 [{["eventName"] = "CAPUserSkillEvent", ["backends"], ["description"] = "User skill created or updated event with skill name and action.", ["lastUpdated"]}]
     1946 SETTABLEKS                       R33 R121 K59 ["backends"]
     1948 NEWTABLE                         R122 0 3
     1950 LOADN                            R123 26
     1951 LOADN                            R124 10
     1952 LOADN                            R125 20
     1953 SETLIST                          R122 R123 3 [1]
     1955 SETTABLEKS                       R122 R121 K62 ["lastUpdated"]
     1957 CALL                             R120 1 1
     1958 GETIMPORT                        R121 K52 [table.freeze]
     1960 DUPTABLE                         R122 K327 [{["eventName"], ["backends"], ["description"] = "Feedback an external MCP agent sent through the Studio MCP feedback tool.", ["lastUpdated"]}]
     1961 LOADK                            R123 K328 ["StudioAssistantMcpFeedback"]
     1962 SETTABLEKS                       R123 R122 K58 ["eventName"]
     1964 SETTABLEKS                       R33 R122 K59 ["backends"]
     1966 NEWTABLE                         R123 0 3
     1968 LOADN                            R124 26
     1969 LOADN                            R125 11
     1970 LOADN                            R126 5
     1971 SETLIST                          R123 R124 3 [1]
     1973 SETTABLEKS                       R123 R122 K62 ["lastUpdated"]
     1975 CALL                             R121 1 1
     1976 GETIMPORT                        R122 K52 [table.freeze]
     1978 DUPTABLE                         R123 K331 [{["eventName"] = "CAPThinkingBlock", ["backends"], ["description"] = "Thinking block completed event with thinking text, subagent attribution.", ["lastUpdated"]}]
     1979 SETTABLEKS                       R33 R123 K59 ["backends"]
     1981 NEWTABLE                         R124 0 3
     1983 LOADN                            R125 26
     1984 LOADN                            R126 7
     1985 LOADN                            R127 22
     1986 SETLIST                          R124 R125 3 [1]
     1988 SETTABLEKS                       R124 R123 K62 ["lastUpdated"]
     1990 CALL                             R122 1 1
     1991 GETIMPORT                        R123 K52 [table.freeze]
     1993 DUPTABLE                         R124 K333 [{["eventName"], ["backends"], ["description"] = "Count of successful persistence operations.", ["lastUpdated"]}]
     1994 LOADK                            R125 K334 ["StudioAssistantPersistenceSuccess"]
     1995 SETTABLEKS                       R125 R124 K58 ["eventName"]
     1997 NEWTABLE                         R125 0 1
     1999 GETTABLEKS                       R126 R9 K53 ["Backends"]
     2001 GETTABLEKS                       R126 R126 K65 ["RobloxTelemetryCounter"]
     2003 SETLIST                          R125 R126 1 [1]
     2005 SETTABLEKS                       R125 R124 K59 ["backends"]
     2007 NEWTABLE                         R125 0 3
     2009 LOADN                            R126 26
     2010 LOADN                            R127 3
     2011 LOADN                            R128 10
     2012 SETLIST                          R125 R126 3 [1]
     2014 SETTABLEKS                       R125 R124 K62 ["lastUpdated"]
     2016 CALL                             R123 1 1
     2017 GETIMPORT                        R124 K52 [table.freeze]
     2019 DUPTABLE                         R125 K336 [{["eventName"], ["backends"], ["description"] = "Count of failed persistence operations.", ["lastUpdated"]}]
     2020 LOADK                            R126 K337 ["StudioAssistantPersistenceFailure"]
     2021 SETTABLEKS                       R126 R125 K58 ["eventName"]
     2023 NEWTABLE                         R126 0 1
     2025 GETTABLEKS                       R127 R9 K53 ["Backends"]
     2027 GETTABLEKS                       R127 R127 K65 ["RobloxTelemetryCounter"]
     2029 SETLIST                          R126 R127 1 [1]
     2031 SETTABLEKS                       R126 R125 K59 ["backends"]
     2033 NEWTABLE                         R126 0 3
     2035 LOADN                            R127 26
     2036 LOADN                            R128 3
     2037 LOADN                            R129 10
     2038 SETLIST                          R126 R127 3 [1]
     2040 SETTABLEKS                       R126 R125 K62 ["lastUpdated"]
     2042 CALL                             R124 1 1
     2043 GETIMPORT                        R125 K52 [table.freeze]
     2045 DUPTABLE                         R126 K339 [{["eventName"], ["backends"], ["description"] = "Persistence operation latency in milliseconds.", ["lastUpdated"]}]
     2046 LOADK                            R127 K340 ["StudioAssistantPersistenceLatencyMs"]
     2047 SETTABLEKS                       R127 R126 K58 ["eventName"]
     2049 NEWTABLE                         R127 0 1
     2051 GETTABLEKS                       R128 R9 K53 ["Backends"]
     2053 GETTABLEKS                       R128 R128 K89 ["RobloxTelemetryStat"]
     2055 SETLIST                          R127 R128 1 [1]
     2057 SETTABLEKS                       R127 R126 K59 ["backends"]
     2059 NEWTABLE                         R127 0 3
     2061 LOADN                            R128 26
     2062 LOADN                            R129 3
     2063 LOADN                            R130 10
     2064 SETLIST                          R127 R128 3 [1]
     2066 SETTABLEKS                       R127 R126 K62 ["lastUpdated"]
     2068 CALL                             R125 1 1
     2069 DUPCLOSURE                       R126 K341 [PROTO_18]
     2070 CAPTURE                          VAL R5
     2071 CAPTURE                          VAL R11
     2072 GETTABLEKS                       R127 R7 K342 ["FStringAssistantGroupNameKey"]
     2074 GETTABLEKS                       R128 R6 K343 ["new"]
     2076 MOVE                             R129 R2
     2077 GETTABLEKS                       R130 R7 K344 ["FStringNewAssistantExperimentLayer"]
     2079 CALL                             R128 2 1
     2080 DUPCLOSURE                       R129 K345 [PROTO_19]
     2081 CAPTURE                          VAL R128
     2082 CAPTURE                          VAL R127
     2083 DUPCLOSURE                       R130 K346 [PROTO_20]
     2084 CAPTURE                          VAL R16
     2085 DUPCLOSURE                       R131 K347 [PROTO_21]
     2086 CAPTURE                          VAL R5
     2087 CAPTURE                          VAL R128
     2088 CAPTURE                          VAL R127
     2089 CAPTURE                          VAL R16
     2090 CAPTURE                          VAL R15
     2091 DUPCLOSURE                       R132 K348 [PROTO_82]
     2092 CAPTURE                          VAL R128
     2093 CAPTURE                          VAL R127
     2094 CAPTURE                          VAL R14
     2095 CAPTURE                          VAL R7
     2096 CAPTURE                          VAL R9
     2097 CAPTURE                          VAL R34
     2098 CAPTURE                          VAL R131
     2099 CAPTURE                          VAL R5
     2100 CAPTURE                          VAL R11
     2101 CAPTURE                          VAL R35
     2102 CAPTURE                          VAL R10
     2103 CAPTURE                          VAL R36
     2104 CAPTURE                          VAL R45
     2105 CAPTURE                          VAL R46
     2106 CAPTURE                          VAL R39
     2107 CAPTURE                          VAL R37
     2108 CAPTURE                          VAL R40
     2109 CAPTURE                          VAL R38
     2110 CAPTURE                          VAL R41
     2111 CAPTURE                          VAL R42
     2112 CAPTURE                          VAL R47
     2113 CAPTURE                          VAL R48
     2114 CAPTURE                          VAL R49
     2115 CAPTURE                          VAL R53
     2116 CAPTURE                          VAL R1
     2117 CAPTURE                          VAL R13
     2118 CAPTURE                          VAL R52
     2119 CAPTURE                          VAL R51
     2120 CAPTURE                          VAL R26
     2121 CAPTURE                          VAL R29
     2122 CAPTURE                          VAL R50
     2123 CAPTURE                          VAL R55
     2124 CAPTURE                          VAL R54
     2125 CAPTURE                          VAL R16
     2126 CAPTURE                          VAL R56
     2127 CAPTURE                          VAL R57
     2128 CAPTURE                          VAL R43
     2129 CAPTURE                          VAL R44
     2130 CAPTURE                          VAL R58
     2131 CAPTURE                          VAL R59
     2132 CAPTURE                          VAL R60
     2133 CAPTURE                          VAL R61
     2134 CAPTURE                          VAL R62
     2135 CAPTURE                          VAL R63
     2136 CAPTURE                          VAL R64
     2137 CAPTURE                          VAL R65
     2138 CAPTURE                          VAL R66
     2139 CAPTURE                          VAL R67
     2140 CAPTURE                          VAL R68
     2141 CAPTURE                          VAL R69
     2142 CAPTURE                          VAL R70
     2143 CAPTURE                          VAL R71
     2144 CAPTURE                          VAL R72
     2145 CAPTURE                          VAL R73
     2146 CAPTURE                          VAL R74
     2147 CAPTURE                          VAL R76
     2148 CAPTURE                          VAL R75
     2149 CAPTURE                          VAL R77
     2150 CAPTURE                          VAL R78
     2151 CAPTURE                          VAL R79
     2152 CAPTURE                          VAL R80
     2153 CAPTURE                          VAL R81
     2154 CAPTURE                          VAL R82
     2155 CAPTURE                          VAL R84
     2156 CAPTURE                          VAL R83
     2157 CAPTURE                          VAL R86
     2158 CAPTURE                          VAL R85
     2159 CAPTURE                          VAL R88
     2160 CAPTURE                          VAL R87
     2161 CAPTURE                          VAL R90
     2162 CAPTURE                          VAL R89
     2163 CAPTURE                          VAL R91
     2164 CAPTURE                          VAL R93
     2165 CAPTURE                          VAL R92
     2166 CAPTURE                          VAL R94
     2167 CAPTURE                          VAL R95
     2168 CAPTURE                          VAL R96
     2169 CAPTURE                          VAL R97
     2170 CAPTURE                          VAL R98
     2171 CAPTURE                          VAL R99
     2172 CAPTURE                          VAL R100
     2173 CAPTURE                          VAL R102
     2174 CAPTURE                          VAL R101
     2175 CAPTURE                          VAL R104
     2176 CAPTURE                          VAL R103
     2177 CAPTURE                          VAL R105
     2178 CAPTURE                          VAL R106
     2179 CAPTURE                          VAL R107
     2180 CAPTURE                          VAL R108
     2181 CAPTURE                          VAL R109
     2182 CAPTURE                          VAL R110
     2183 CAPTURE                          VAL R115
     2184 CAPTURE                          VAL R116
     2185 CAPTURE                          VAL R117
     2186 CAPTURE                          VAL R118
     2187 CAPTURE                          VAL R119
     2188 CAPTURE                          VAL R112
     2189 CAPTURE                          VAL R111
     2190 CAPTURE                          VAL R114
     2191 CAPTURE                          VAL R113
     2192 CAPTURE                          VAL R120
     2193 CAPTURE                          VAL R8
     2194 CAPTURE                          VAL R121
     2195 CAPTURE                          VAL R122
     2196 CAPTURE                          VAL R125
     2197 CAPTURE                          VAL R123
     2198 CAPTURE                          VAL R124
     2199 DUPCLOSURE                       R133 K349 [PROTO_83]
     2200 CAPTURE                          VAL R132
     2201 DUPTABLE                         R134 K352 [{"makeStudioTelemetryEvents", "createStudioEventLogger"}]
     2202 SETTABLEKS                       R132 R134 K350 ["makeStudioTelemetryEvents"]
     2204 SETTABLEKS                       R133 R134 K351 ["createStudioEventLogger"]
     2206 RETURN                           R134 1
