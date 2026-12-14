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
        0 NEWTABLE                         R0 0 4
        2 GETIMPORT                        R1 K3 [Enum.TelemetryStandardizedField.AddPlaceId]
        4 GETIMPORT                        R2 K5 [Enum.TelemetryStandardizedField.AddUniverseId]
        6 GETIMPORT                        R3 K7 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
        8 GETIMPORT                        R4 K9 [Enum.TelemetryStandardizedField.AddSessionInfo]
       10 SETLIST                          R0 R1 4 [1]
       12 RETURN                           R0 1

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
      115 NEWTABLE                         R7 0 4
      117 GETIMPORT                        R8 K34 [Enum.TelemetryStandardizedField.AddPlaceId]
      119 GETIMPORT                        R9 K36 [Enum.TelemetryStandardizedField.AddUniverseId]
      121 GETIMPORT                        R10 K38 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
      123 GETIMPORT                        R11 K40 [Enum.TelemetryStandardizedField.AddSessionInfo]
      125 SETLIST                          R7 R8 4 [1]
      127 SETTABLEKS                       R7 R6 K29 ["standardizedFields"]
      129 CALL                             R4 2 0
      130 GETUPVAL                         R4 10
      131 JUMPIFNOT                        R4 ; [+10]
      132 GETUPVAL                         R4 10
      133 LOADK                            R6 K41 ["user_message_sent"]
      134 DUPTABLE                         R7 K42 [{"requestId"}]
      135 GETTABLEKS                       R8 R0 K10 ["messageGuid"]
      137 SETTABLEKS                       R8 R7 K0 ["requestId"]
      139 NAMECALL                         R4 R4 K43 ["LogEventAsync"]
      141 CALL                             R4 3 0
      142 RETURN                           R0 0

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
       67 NEWTABLE                         R5 0 4
       69 GETIMPORT                        R6 K26 [Enum.TelemetryStandardizedField.AddPlaceId]
       71 GETIMPORT                        R7 K28 [Enum.TelemetryStandardizedField.AddUniverseId]
       73 GETIMPORT                        R8 K30 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       75 GETIMPORT                        R9 K32 [Enum.TelemetryStandardizedField.AddSessionInfo]
       77 SETLIST                          R5 R6 4 [1]
       79 SETTABLEKS                       R5 R4 K21 ["standardizedFields"]
       81 CALL                             R2 2 0
       82 RETURN                           R0 0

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
       23 NEWTABLE                         R5 0 4
       25 GETIMPORT                        R6 K13 [Enum.TelemetryStandardizedField.AddPlaceId]
       27 GETIMPORT                        R7 K15 [Enum.TelemetryStandardizedField.AddUniverseId]
       29 GETIMPORT                        R8 K17 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       31 GETIMPORT                        R9 K19 [Enum.TelemetryStandardizedField.AddSessionInfo]
       33 SETLIST                          R5 R6 4 [1]
       35 SETTABLEKS                       R5 R4 K8 ["standardizedFields"]
       37 CALL                             R2 2 0
       38 RETURN                           R0 0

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
       61 NEWTABLE                         R6 0 4
       63 GETIMPORT                        R7 K20 [Enum.TelemetryStandardizedField.AddPlaceId]
       65 GETIMPORT                        R8 K22 [Enum.TelemetryStandardizedField.AddUniverseId]
       67 GETIMPORT                        R9 K24 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       69 GETIMPORT                        R10 K26 [Enum.TelemetryStandardizedField.AddSessionInfo]
       71 SETLIST                          R6 R7 4 [1]
       73 SETTABLEKS                       R6 R5 K15 ["standardizedFields"]
       75 CALL                             R3 2 0
       76 RETURN                           R0 0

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
       50 NEWTABLE                         R5 0 4
       52 GETIMPORT                        R6 K20 [Enum.TelemetryStandardizedField.AddPlaceId]
       54 GETIMPORT                        R7 K22 [Enum.TelemetryStandardizedField.AddUniverseId]
       56 GETIMPORT                        R8 K24 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       58 GETIMPORT                        R9 K26 [Enum.TelemetryStandardizedField.AddSessionInfo]
       60 SETLIST                          R5 R6 4 [1]
       62 SETTABLEKS                       R5 R4 K15 ["standardizedFields"]
       64 CALL                             R2 2 0
       65 GETUPVAL                         R2 6
       66 JUMPIFNOT                        R2 ; [+10]
       67 GETUPVAL                         R2 6
       68 LOADK                            R4 K27 ["thumbs_up"]
       69 DUPTABLE                         R5 K28 [{"requestId"}]
       70 GETTABLEKS                       R6 R0 K8 ["messageGuid"]
       72 SETTABLEKS                       R6 R5 K3 ["requestId"]
       74 NAMECALL                         R2 R2 K29 ["LogEventAsync"]
       76 CALL                             R2 3 0
       77 RETURN                           R0 0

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
       50 NEWTABLE                         R5 0 4
       52 GETIMPORT                        R6 K20 [Enum.TelemetryStandardizedField.AddPlaceId]
       54 GETIMPORT                        R7 K22 [Enum.TelemetryStandardizedField.AddUniverseId]
       56 GETIMPORT                        R8 K24 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       58 GETIMPORT                        R9 K26 [Enum.TelemetryStandardizedField.AddSessionInfo]
       60 SETLIST                          R5 R6 4 [1]
       62 SETTABLEKS                       R5 R4 K15 ["standardizedFields"]
       64 CALL                             R2 2 0
       65 GETUPVAL                         R2 6
       66 JUMPIFNOT                        R2 ; [+10]
       67 GETUPVAL                         R2 6
       68 LOADK                            R4 K27 ["thumbs_down"]
       69 DUPTABLE                         R5 K28 [{"requestId"}]
       70 GETTABLEKS                       R6 R0 K8 ["messageGuid"]
       72 SETTABLEKS                       R6 R5 K3 ["requestId"]
       74 NAMECALL                         R2 R2 K29 ["LogEventAsync"]
       76 CALL                             R2 3 0
       77 RETURN                           R0 0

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
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K6 [{"reason", "recovered", "loadSucceeded"}]
        8 GETTABLEKS                       R7 R0 K3 ["reason"]
       10 SETTABLEKS                       R7 R6 K3 ["reason"]
       12 GETTABLEKS                       R8 R0 K4 ["recovered"]
       14 FASTCALL1                        TOSTRING R8 ; [+2]
       15 GETIMPORT                        R7 K8 [tostring]
       17 CALL                             R7 1 1
       18 SETTABLEKS                       R7 R6 K4 ["recovered"]
       20 GETTABLEKS                       R8 R0 K5 ["loadSucceeded"]
       22 FASTCALL1                        TOSTRING R8 ; [+2]
       23 GETIMPORT                        R7 K8 [tostring]
       25 CALL                             R7 1 1
       26 SETTABLEKS                       R7 R6 K5 ["loadSucceeded"]
       28 CALL                             R5 1 1
       29 SETTABLEKS                       R5 R4 K1 ["customFields"]
       31 CALL                             R1 3 0
       32 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"customFields"}]
        5 DUPTABLE                         R4 K4 [{"markdown"}]
        6 SETTABLEKS                       R0 R4 K3 ["markdown"]
        8 SETTABLEKS                       R4 R3 K1 ["customFields"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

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
       29 NEWTABLE                         R5 0 4
       31 GETIMPORT                        R6 K16 [Enum.TelemetryStandardizedField.AddPlaceId]
       33 GETIMPORT                        R7 K18 [Enum.TelemetryStandardizedField.AddUniverseId]
       35 GETIMPORT                        R8 K20 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       37 GETIMPORT                        R9 K22 [Enum.TelemetryStandardizedField.AddSessionInfo]
       39 SETLIST                          R5 R6 4 [1]
       41 SETTABLEKS                       R5 R4 K11 ["standardizedFields"]
       43 CALL                             R2 2 0
       44 GETUPVAL                         R2 4
       45 JUMPIFNOT                        R2 ; [+10]
       46 GETUPVAL                         R2 4
       47 LOADK                            R4 K23 ["retry"]
       48 DUPTABLE                         R5 K24 [{"requestId"}]
       49 GETTABLEKS                       R6 R0 K3 ["messageGuid"]
       51 SETTABLEKS                       R6 R5 K0 ["requestId"]
       53 NAMECALL                         R2 R2 K25 ["LogEventAsync"]
       55 CALL                             R2 3 0
       56 RETURN                           R0 0

PROTO_33:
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
       29 NEWTABLE                         R5 0 4
       31 GETIMPORT                        R6 K16 [Enum.TelemetryStandardizedField.AddPlaceId]
       33 GETIMPORT                        R7 K18 [Enum.TelemetryStandardizedField.AddUniverseId]
       35 GETIMPORT                        R8 K20 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       37 GETIMPORT                        R9 K22 [Enum.TelemetryStandardizedField.AddSessionInfo]
       39 SETLIST                          R5 R6 4 [1]
       41 SETTABLEKS                       R5 R4 K11 ["standardizedFields"]
       43 CALL                             R2 2 0
       44 RETURN                           R0 0

PROTO_34:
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
      193 NEWTABLE                         R6 0 4
      195 GETIMPORT                        R7 K43 [Enum.TelemetryStandardizedField.AddPlaceId]
      197 GETIMPORT                        R8 K45 [Enum.TelemetryStandardizedField.AddUniverseId]
      199 GETIMPORT                        R9 K47 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
      201 GETIMPORT                        R10 K49 [Enum.TelemetryStandardizedField.AddSessionInfo]
      203 SETLIST                          R6 R7 4 [1]
      205 SETTABLEKS                       R6 R5 K38 ["standardizedFields"]
      207 CALL                             R3 2 0
      208 RETURN                           R0 0

PROTO_35:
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
      173 NEWTABLE                         R7 0 4
      175 GETIMPORT                        R8 K41 [Enum.TelemetryStandardizedField.AddPlaceId]
      177 GETIMPORT                        R9 K43 [Enum.TelemetryStandardizedField.AddUniverseId]
      179 GETIMPORT                        R10 K45 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
      181 GETIMPORT                        R11 K47 [Enum.TelemetryStandardizedField.AddSessionInfo]
      183 SETLIST                          R7 R8 4 [1]
      185 SETTABLEKS                       R7 R6 K36 ["standardizedFields"]
      187 CALL                             R4 2 0
      188 RETURN                           R0 0

PROTO_36:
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
      123 NEWTABLE                         R4 0 4
      125 GETIMPORT                        R5 K35 [Enum.TelemetryStandardizedField.AddPlaceId]
      127 GETIMPORT                        R6 K37 [Enum.TelemetryStandardizedField.AddUniverseId]
      129 GETIMPORT                        R7 K39 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
      131 GETIMPORT                        R8 K41 [Enum.TelemetryStandardizedField.AddSessionInfo]
      133 SETLIST                          R4 R5 4 [1]
      135 SETTABLEKS                       R4 R3 K9 ["standardizedFields"]
      137 CALL                             R1 2 0
      138 RETURN                           R0 0

PROTO_37:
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
       37 NEWTABLE                         R5 0 4
       39 GETIMPORT                        R6 K17 [Enum.TelemetryStandardizedField.AddPlaceId]
       41 GETIMPORT                        R7 K19 [Enum.TelemetryStandardizedField.AddUniverseId]
       43 GETIMPORT                        R8 K21 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       45 GETIMPORT                        R9 K23 [Enum.TelemetryStandardizedField.AddSessionInfo]
       47 SETLIST                          R5 R6 4 [1]
       49 SETTABLEKS                       R5 R4 K12 ["standardizedFields"]
       51 CALL                             R2 2 0
       52 RETURN                           R0 0

PROTO_38:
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
       29 NEWTABLE                         R5 0 4
       31 GETIMPORT                        R6 K15 [Enum.TelemetryStandardizedField.AddPlaceId]
       33 GETIMPORT                        R7 K17 [Enum.TelemetryStandardizedField.AddUniverseId]
       35 GETIMPORT                        R8 K19 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       37 GETIMPORT                        R9 K21 [Enum.TelemetryStandardizedField.AddSessionInfo]
       39 SETLIST                          R5 R6 4 [1]
       41 SETTABLEKS                       R5 R4 K10 ["standardizedFields"]
       43 CALL                             R2 2 0
       44 RETURN                           R0 0

PROTO_39:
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
      103 NEWTABLE                         R5 0 4
      105 GETIMPORT                        R6 K31 [Enum.TelemetryStandardizedField.AddPlaceId]
      107 GETIMPORT                        R7 K33 [Enum.TelemetryStandardizedField.AddUniverseId]
      109 GETIMPORT                        R8 K35 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
      111 GETIMPORT                        R9 K37 [Enum.TelemetryStandardizedField.AddSessionInfo]
      113 SETLIST                          R5 R6 4 [1]
      115 SETTABLEKS                       R5 R4 K26 ["standardizedFields"]
      117 CALL                             R2 2 0
      118 RETURN                           R0 0

PROTO_40:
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
       33 NEWTABLE                         R5 0 4
       35 GETIMPORT                        R6 K16 [Enum.TelemetryStandardizedField.AddPlaceId]
       37 GETIMPORT                        R7 K18 [Enum.TelemetryStandardizedField.AddUniverseId]
       39 GETIMPORT                        R8 K20 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       41 GETIMPORT                        R9 K22 [Enum.TelemetryStandardizedField.AddSessionInfo]
       43 SETLIST                          R5 R6 4 [1]
       45 SETTABLEKS                       R5 R4 K11 ["standardizedFields"]
       47 CALL                             R2 2 0
       48 RETURN                           R0 0

PROTO_41:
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
      121 NEWTABLE                         R5 0 4
      123 GETIMPORT                        R6 K26 [Enum.TelemetryStandardizedField.AddPlaceId]
      125 GETIMPORT                        R7 K28 [Enum.TelemetryStandardizedField.AddUniverseId]
      127 GETIMPORT                        R8 K30 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
      129 GETIMPORT                        R9 K32 [Enum.TelemetryStandardizedField.AddSessionInfo]
      131 SETLIST                          R5 R6 4 [1]
      133 SETTABLEKS                       R5 R4 K21 ["standardizedFields"]
      135 CALL                             R2 2 0
      136 RETURN                           R0 0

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
       75 NEWTABLE                         R5 0 4
       77 GETIMPORT                        R6 K20 [Enum.TelemetryStandardizedField.AddPlaceId]
       79 GETIMPORT                        R7 K22 [Enum.TelemetryStandardizedField.AddUniverseId]
       81 GETIMPORT                        R8 K24 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       83 GETIMPORT                        R9 K26 [Enum.TelemetryStandardizedField.AddSessionInfo]
       85 SETLIST                          R5 R6 4 [1]
       87 SETTABLEKS                       R5 R4 K15 ["standardizedFields"]
       89 CALL                             R2 2 0
       90 RETURN                           R0 0

PROTO_44:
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
       75 NEWTABLE                         R5 0 4
       77 GETIMPORT                        R6 K20 [Enum.TelemetryStandardizedField.AddPlaceId]
       79 GETIMPORT                        R7 K22 [Enum.TelemetryStandardizedField.AddUniverseId]
       81 GETIMPORT                        R8 K24 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       83 GETIMPORT                        R9 K26 [Enum.TelemetryStandardizedField.AddSessionInfo]
       85 SETLIST                          R5 R6 4 [1]
       87 SETTABLEKS                       R5 R4 K15 ["standardizedFields"]
       89 CALL                             R2 2 0
       90 RETURN                           R0 0

PROTO_45:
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
      131 NEWTABLE                         R5 0 4
      133 GETIMPORT                        R6 K32 [Enum.TelemetryStandardizedField.AddPlaceId]
      135 GETIMPORT                        R7 K34 [Enum.TelemetryStandardizedField.AddUniverseId]
      137 GETIMPORT                        R8 K36 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
      139 GETIMPORT                        R9 K38 [Enum.TelemetryStandardizedField.AddSessionInfo]
      141 SETLIST                          R5 R6 4 [1]
      143 SETTABLEKS                       R5 R4 K27 ["standardizedFields"]
      145 CALL                             R2 2 0
      146 RETURN                           R0 0

PROTO_46:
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
       46 NEWTABLE                         R7 0 4
       48 GETIMPORT                        R8 K24 [Enum.TelemetryStandardizedField.AddPlaceId]
       50 GETIMPORT                        R9 K26 [Enum.TelemetryStandardizedField.AddUniverseId]
       52 GETIMPORT                        R10 K28 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       54 GETIMPORT                        R11 K30 [Enum.TelemetryStandardizedField.AddSessionInfo]
       56 SETLIST                          R7 R8 4 [1]
       58 SETTABLEKS                       R7 R6 K15 ["standardizedFields"]
       60 CALL                             R4 2 0
       61 RETURN                           R0 0

PROTO_47:
        0 DUPTABLE                         R2 K2 [{"clientJobId", "setupType"}]
        1 SETTABLEKS                       R1 R2 K0 ["clientJobId"]
        3 GETTABLEKS                       R3 R0 K3 ["SetupType"]
        5 SETTABLEKS                       R3 R2 K1 ["setupType"]
        7 GETTABLEKS                       R3 R0 K3 ["SetupType"]
        9 JUMPIFEQKS                       R3 K4 ["Unspecified"] ; [+45]
       11 GETTABLEKS                       R3 R0 K5 ["R15Plus"]
       13 SETTABLEKS                       R3 R2 K6 ["r15Plus"]
       15 GETTABLEKS                       R3 R0 K7 ["AlignFrontAngle"]
       17 SETTABLEKS                       R3 R2 K8 ["alignFrontAngle"]
       19 GETTABLEKS                       R3 R0 K9 ["EnableAdditionalHeadProcessing"]
       21 SETTABLEKS                       R3 R2 K10 ["enableAdditionalHeadProcessing"]
       23 GETTABLEKS                       R3 R0 K11 ["DecalToDynamicHead"]
       25 SETTABLEKS                       R3 R2 K12 ["decalToDynamicHead"]
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K13 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       30 JUMPIFNOT                        R3 ; [+4]
       31 GETTABLEKS                       R3 R0 K14 ["NonHumanoidRigging"]
       33 SETTABLEKS                       R3 R2 K15 ["nonHumanoidRigging"]
       35 GETTABLEKS                       R3 R0 K16 ["PipelineStageSelect"]
       37 JUMPIFEQKNIL                     R3 ; [+17]
       39 GETTABLEKS                       R4 R3 K17 ["EnableCaging"]
       41 SETTABLEKS                       R4 R2 K18 ["enableCaging"]
       43 GETTABLEKS                       R4 R3 K19 ["EnableR15Split"]
       45 SETTABLEKS                       R4 R2 K20 ["enableR15Split"]
       47 GETTABLEKS                       R4 R3 K21 ["EnableFACSShim"]
       49 SETTABLEKS                       R4 R2 K22 ["enableFACSShim"]
       51 GETTABLEKS                       R4 R3 K23 ["EnableImproveFacialCaging"]
       53 SETTABLEKS                       R4 R2 K24 ["enableImproveFacialCaging"]
       55 GETTABLEKS                       R3 R0 K3 ["SetupType"]
       57 JUMPIFNOTEQKS                    R3 K25 ["Development"] ; [+5]
       59 GETTABLEKS                       R3 R0 K26 ["DecimationOptions"]
       61 SETTABLEKS                       R3 R2 K27 ["decimationOptions"]
       63 GETUPVAL                         R3 1
       64 GETTABLEKS                       R3 R3 K28 ["logEvent"]
       66 GETUPVAL                         R4 2
       67 DUPTABLE                         R5 K31 [{"customFields", "standardizedFields"}]
       68 GETUPVAL                         R6 3
       69 GETTABLEKS                       R6 R6 K32 ["assign"]
       71 MOVE                             R7 R2
       72 DUPTABLE                         R8 K34 [{"timestampMilliseconds"}]
       73 GETUPVAL                         R9 4
       74 GETTABLEKS                       R9 R9 K35 ["getTimestampMilliseconds"]
       76 CALL                             R9 0 1
       77 SETTABLEKS                       R9 R8 K33 ["timestampMilliseconds"]
       79 CALL                             R6 2 1
       80 SETTABLEKS                       R6 R5 K29 ["customFields"]
       82 NEWTABLE                         R6 0 4
       84 GETIMPORT                        R7 K39 [Enum.TelemetryStandardizedField.AddPlaceId]
       86 GETIMPORT                        R8 K41 [Enum.TelemetryStandardizedField.AddUniverseId]
       88 GETIMPORT                        R9 K43 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       90 GETIMPORT                        R10 K45 [Enum.TelemetryStandardizedField.AddSessionInfo]
       92 SETLIST                          R6 R7 4 [1]
       94 SETTABLEKS                       R6 R5 K30 ["standardizedFields"]
       96 CALL                             R3 2 0
       97 RETURN                           R0 0

PROTO_48:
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
       25 NEWTABLE                         R5 0 4
       27 GETIMPORT                        R6 K14 [Enum.TelemetryStandardizedField.AddPlaceId]
       29 GETIMPORT                        R7 K16 [Enum.TelemetryStandardizedField.AddUniverseId]
       31 GETIMPORT                        R8 K18 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       33 GETIMPORT                        R9 K20 [Enum.TelemetryStandardizedField.AddSessionInfo]
       35 SETLIST                          R5 R6 4 [1]
       37 SETTABLEKS                       R5 R4 K2 ["standardizedFields"]
       39 CALL                             R2 2 0
       40 RETURN                           R0 0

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
       27 NEWTABLE                         R6 0 4
       29 GETIMPORT                        R7 K15 [Enum.TelemetryStandardizedField.AddPlaceId]
       31 GETIMPORT                        R8 K17 [Enum.TelemetryStandardizedField.AddUniverseId]
       33 GETIMPORT                        R9 K19 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       35 GETIMPORT                        R10 K21 [Enum.TelemetryStandardizedField.AddSessionInfo]
       37 SETLIST                          R6 R7 4 [1]
       39 SETTABLEKS                       R6 R5 K2 ["standardizedFields"]
       41 CALL                             R3 2 0
       42 GETUPVAL                         R3 0
       43 GETTABLEKS                       R3 R3 K22 ["logCounter"]
       45 GETUPVAL                         R4 4
       46 LOADN                            R5 1
       47 DUPTABLE                         R6 K23 [{"customFields"}]
       48 GETUPVAL                         R7 5
       49 NEWTABLE                         R8 0 0
       51 CALL                             R7 1 1
       52 SETTABLEKS                       R7 R6 K1 ["customFields"]
       54 CALL                             R3 3 0
       55 RETURN                           R0 0

PROTO_50:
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
       27 NEWTABLE                         R6 0 4
       29 GETIMPORT                        R7 K15 [Enum.TelemetryStandardizedField.AddPlaceId]
       31 GETIMPORT                        R8 K17 [Enum.TelemetryStandardizedField.AddUniverseId]
       33 GETIMPORT                        R9 K19 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       35 GETIMPORT                        R10 K21 [Enum.TelemetryStandardizedField.AddSessionInfo]
       37 SETLIST                          R6 R7 4 [1]
       39 SETTABLEKS                       R6 R5 K2 ["standardizedFields"]
       41 CALL                             R3 2 0
       42 GETUPVAL                         R3 0
       43 GETTABLEKS                       R3 R3 K22 ["logCounter"]
       45 GETUPVAL                         R4 4
       46 LOADN                            R5 1
       47 DUPTABLE                         R6 K23 [{"customFields"}]
       48 GETUPVAL                         R7 5
       49 NEWTABLE                         R8 0 0
       51 CALL                             R7 1 1
       52 SETTABLEKS                       R7 R6 K1 ["customFields"]
       54 CALL                             R3 3 0
       55 RETURN                           R0 0

PROTO_51:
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

PROTO_52:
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
       42 NEWTABLE                         R4 0 4
       44 GETIMPORT                        R5 K17 [Enum.TelemetryStandardizedField.AddPlaceId]
       46 GETIMPORT                        R6 K19 [Enum.TelemetryStandardizedField.AddUniverseId]
       48 GETIMPORT                        R7 K21 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       50 GETIMPORT                        R8 K23 [Enum.TelemetryStandardizedField.AddSessionInfo]
       52 SETLIST                          R4 R5 4 [1]
       54 SETTABLEKS                       R4 R3 K3 ["standardizedFields"]
       56 CALL                             R1 2 0
       57 RETURN                           R0 0

PROTO_53:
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
       61 NEWTABLE                         R4 0 4
       63 GETIMPORT                        R5 K20 [Enum.TelemetryStandardizedField.AddPlaceId]
       65 GETIMPORT                        R6 K22 [Enum.TelemetryStandardizedField.AddUniverseId]
       67 GETIMPORT                        R7 K24 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       69 GETIMPORT                        R8 K26 [Enum.TelemetryStandardizedField.AddSessionInfo]
       71 SETLIST                          R4 R5 4 [1]
       73 SETTABLEKS                       R4 R3 K3 ["standardizedFields"]
       75 CALL                             R1 2 0
       76 RETURN                           R0 0

PROTO_54:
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
       66 NEWTABLE                         R4 0 4
       68 GETIMPORT                        R5 K21 [Enum.TelemetryStandardizedField.AddPlaceId]
       70 GETIMPORT                        R6 K23 [Enum.TelemetryStandardizedField.AddUniverseId]
       72 GETIMPORT                        R7 K25 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       74 GETIMPORT                        R8 K27 [Enum.TelemetryStandardizedField.AddSessionInfo]
       76 SETLIST                          R4 R5 4 [1]
       78 SETTABLEKS                       R4 R3 K8 ["standardizedFields"]
       80 CALL                             R1 2 0
       81 RETURN                           R0 0

PROTO_55:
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
       50 NEWTABLE                         R4 0 4
       52 GETIMPORT                        R5 K18 [Enum.TelemetryStandardizedField.AddPlaceId]
       54 GETIMPORT                        R6 K20 [Enum.TelemetryStandardizedField.AddUniverseId]
       56 GETIMPORT                        R7 K22 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       58 GETIMPORT                        R8 K24 [Enum.TelemetryStandardizedField.AddSessionInfo]
       60 SETLIST                          R4 R5 4 [1]
       62 SETTABLEKS                       R4 R3 K7 ["standardizedFields"]
       64 CALL                             R1 2 0
       65 RETURN                           R0 0

PROTO_56:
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
      105 NEWTABLE                         R4 0 4
      107 GETIMPORT                        R5 K29 [Enum.TelemetryStandardizedField.AddPlaceId]
      109 GETIMPORT                        R6 K31 [Enum.TelemetryStandardizedField.AddUniverseId]
      111 GETIMPORT                        R7 K33 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
      113 GETIMPORT                        R8 K35 [Enum.TelemetryStandardizedField.AddSessionInfo]
      115 SETLIST                          R4 R5 4 [1]
      117 SETTABLEKS                       R4 R3 K9 ["standardizedFields"]
      119 CALL                             R1 2 0
      120 RETURN                           R0 0

PROTO_57:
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
       90 NEWTABLE                         R4 0 4
       92 GETIMPORT                        R5 K23 [Enum.TelemetryStandardizedField.AddPlaceId]
       94 GETIMPORT                        R6 K25 [Enum.TelemetryStandardizedField.AddUniverseId]
       96 GETIMPORT                        R7 K27 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       98 GETIMPORT                        R8 K29 [Enum.TelemetryStandardizedField.AddSessionInfo]
      100 SETLIST                          R4 R5 4 [1]
      102 SETTABLEKS                       R4 R3 K8 ["standardizedFields"]
      104 CALL                             R1 2 0
      105 RETURN                           R0 0

PROTO_58:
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
      196 NEWTABLE                         R4 0 4
      198 GETIMPORT                        R5 K40 [Enum.TelemetryStandardizedField.AddPlaceId]
      200 GETIMPORT                        R6 K42 [Enum.TelemetryStandardizedField.AddUniverseId]
      202 GETIMPORT                        R7 K44 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
      204 GETIMPORT                        R8 K46 [Enum.TelemetryStandardizedField.AddSessionInfo]
      206 SETLIST                          R4 R5 4 [1]
      208 SETTABLEKS                       R4 R3 K9 ["standardizedFields"]
      210 CALL                             R1 2 0
      211 RETURN                           R0 0

PROTO_59:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logCounter"]
        3 GETUPVAL                         R2 1
        4 LOADN                            R3 1
        5 DUPTABLE                         R4 K2 [{"customFields"}]
        6 GETUPVAL                         R5 2
        7 DUPTABLE                         R6 K6 [{"entryPoint", "success", "failureReason"}]
        8 GETTABLEKS                       R7 R0 K3 ["entryPoint"]
       10 SETTABLEKS                       R7 R6 K3 ["entryPoint"]
       12 GETTABLEKS                       R7 R0 K4 ["success"]
       14 SETTABLEKS                       R7 R6 K4 ["success"]
       16 GETTABLEKS                       R7 R0 K5 ["failureReason"]
       18 SETTABLEKS                       R7 R6 K5 ["failureReason"]
       20 CALL                             R5 1 1
       21 SETTABLEKS                       R5 R4 K1 ["customFields"]
       23 CALL                             R1 3 0
       24 GETUPVAL                         R1 0
       25 GETTABLEKS                       R1 R1 K7 ["logEvent"]
       27 GETUPVAL                         R2 3
       28 DUPTABLE                         R3 K9 [{"customFields", "standardizedFields"}]
       29 DUPTABLE                         R5 K15 [{"requestId", "entryPoint", "success", "failureReason", "durationMilliseconds", "fileSizeBytes", "published", "cancelled"}]
       30 GETTABLEKS                       R6 R0 K10 ["requestId"]
       32 SETTABLEKS                       R6 R5 K10 ["requestId"]
       34 GETTABLEKS                       R6 R0 K3 ["entryPoint"]
       36 SETTABLEKS                       R6 R5 K3 ["entryPoint"]
       38 GETTABLEKS                       R6 R0 K4 ["success"]
       40 SETTABLEKS                       R6 R5 K4 ["success"]
       42 GETTABLEKS                       R6 R0 K5 ["failureReason"]
       44 SETTABLEKS                       R6 R5 K5 ["failureReason"]
       46 GETTABLEKS                       R6 R0 K11 ["durationMilliseconds"]
       48 SETTABLEKS                       R6 R5 K11 ["durationMilliseconds"]
       50 GETTABLEKS                       R6 R0 K12 ["fileSizeBytes"]
       52 SETTABLEKS                       R6 R5 K12 ["fileSizeBytes"]
       54 GETTABLEKS                       R6 R0 K13 ["published"]
       56 SETTABLEKS                       R6 R5 K13 ["published"]
       58 GETTABLEKS                       R6 R0 K14 ["cancelled"]
       60 SETTABLEKS                       R6 R5 K14 ["cancelled"]
       62 GETUPVAL                         R6 4
       63 GETTABLEKS                       R6 R6 K16 ["assign"]
       65 MOVE                             R7 R5
       66 DUPTABLE                         R8 K18 [{"timestampMilliseconds"}]
       67 GETUPVAL                         R9 5
       68 GETTABLEKS                       R9 R9 K19 ["getTimestampMilliseconds"]
       70 CALL                             R9 0 1
       71 SETTABLEKS                       R9 R8 K17 ["timestampMilliseconds"]
       73 CALL                             R6 2 1
       74 MOVE                             R4 R6
       75 SETTABLEKS                       R4 R3 K1 ["customFields"]
       77 NEWTABLE                         R4 0 4
       79 GETIMPORT                        R5 K23 [Enum.TelemetryStandardizedField.AddPlaceId]
       81 GETIMPORT                        R6 K25 [Enum.TelemetryStandardizedField.AddUniverseId]
       83 GETIMPORT                        R7 K27 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       85 GETIMPORT                        R8 K29 [Enum.TelemetryStandardizedField.AddSessionInfo]
       87 SETLIST                          R4 R5 4 [1]
       89 SETTABLEKS                       R4 R3 K8 ["standardizedFields"]
       91 CALL                             R1 2 0
       92 RETURN                           R0 0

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
       19 NEWTABLE                         R4 0 4
       21 GETIMPORT                        R5 K11 [Enum.TelemetryStandardizedField.AddPlaceId]
       23 GETIMPORT                        R6 K13 [Enum.TelemetryStandardizedField.AddUniverseId]
       25 GETIMPORT                        R7 K15 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       27 GETIMPORT                        R8 K17 [Enum.TelemetryStandardizedField.AddSessionInfo]
       29 SETLIST                          R4 R5 4 [1]
       31 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       33 CALL                             R1 2 0
       34 RETURN                           R0 0

PROTO_61:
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
       35 NEWTABLE                         R4 0 4
       37 GETIMPORT                        R5 K15 [Enum.TelemetryStandardizedField.AddPlaceId]
       39 GETIMPORT                        R6 K17 [Enum.TelemetryStandardizedField.AddUniverseId]
       41 GETIMPORT                        R7 K19 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       43 GETIMPORT                        R8 K21 [Enum.TelemetryStandardizedField.AddSessionInfo]
       45 SETLIST                          R4 R5 4 [1]
       47 SETTABLEKS                       R4 R3 K6 ["standardizedFields"]
       49 CALL                             R1 2 0
       50 RETURN                           R0 0

PROTO_62:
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
       19 NEWTABLE                         R4 0 4
       21 GETIMPORT                        R5 K11 [Enum.TelemetryStandardizedField.AddPlaceId]
       23 GETIMPORT                        R6 K13 [Enum.TelemetryStandardizedField.AddUniverseId]
       25 GETIMPORT                        R7 K15 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       27 GETIMPORT                        R8 K17 [Enum.TelemetryStandardizedField.AddSessionInfo]
       29 SETLIST                          R4 R5 4 [1]
       31 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       33 CALL                             R1 2 0
       34 RETURN                           R0 0

PROTO_63:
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
       19 NEWTABLE                         R4 0 4
       21 GETIMPORT                        R5 K11 [Enum.TelemetryStandardizedField.AddPlaceId]
       23 GETIMPORT                        R6 K13 [Enum.TelemetryStandardizedField.AddUniverseId]
       25 GETIMPORT                        R7 K15 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       27 GETIMPORT                        R8 K17 [Enum.TelemetryStandardizedField.AddSessionInfo]
       29 SETLIST                          R4 R5 4 [1]
       31 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       33 CALL                             R1 2 0
       34 GETUPVAL                         R1 0
       35 GETTABLEKS                       R1 R1 K18 ["logCounter"]
       37 GETUPVAL                         R2 4
       38 LOADN                            R3 1
       39 DUPTABLE                         R4 K19 [{"customFields"}]
       40 GETUPVAL                         R5 5
       41 NEWTABLE                         R6 0 0
       43 CALL                             R5 1 1
       44 SETTABLEKS                       R5 R4 K1 ["customFields"]
       46 CALL                             R1 3 0
       47 RETURN                           R0 0

PROTO_64:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["logEvent"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"customFields", "standardizedFields"}]
        5 DUPTABLE                         R5 K9 [{"outcome", "errorMessage", "source", "copiesDiffer", "fallbackUsed"}]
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
       27 LOADK                            R10 K10 ["..."]
       28 CONCAT                           R6 R9 R10
       29 SETTABLEKS                       R6 R5 K5 ["errorMessage"]
       31 GETTABLEKS                       R6 R0 K6 ["source"]
       33 SETTABLEKS                       R6 R5 K6 ["source"]
       35 GETTABLEKS                       R6 R0 K7 ["copiesDiffer"]
       37 SETTABLEKS                       R6 R5 K7 ["copiesDiffer"]
       39 GETTABLEKS                       R6 R0 K8 ["fallbackUsed"]
       41 SETTABLEKS                       R6 R5 K8 ["fallbackUsed"]
       43 GETUPVAL                         R6 3
       44 GETTABLEKS                       R6 R6 K11 ["assign"]
       46 MOVE                             R7 R5
       47 DUPTABLE                         R8 K13 [{"timestampMilliseconds"}]
       48 GETUPVAL                         R9 4
       49 GETTABLEKS                       R9 R9 K14 ["getTimestampMilliseconds"]
       51 CALL                             R9 0 1
       52 SETTABLEKS                       R9 R8 K12 ["timestampMilliseconds"]
       54 CALL                             R6 2 1
       55 MOVE                             R4 R6
       56 SETTABLEKS                       R4 R3 K1 ["customFields"]
       58 NEWTABLE                         R4 0 4
       60 GETIMPORT                        R5 K18 [Enum.TelemetryStandardizedField.AddPlaceId]
       62 GETIMPORT                        R6 K20 [Enum.TelemetryStandardizedField.AddUniverseId]
       64 GETIMPORT                        R7 K22 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       66 GETIMPORT                        R8 K24 [Enum.TelemetryStandardizedField.AddSessionInfo]
       68 SETLIST                          R4 R5 4 [1]
       70 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       72 CALL                             R1 2 0
       73 GETUPVAL                         R1 0
       74 GETTABLEKS                       R1 R1 K25 ["logCounter"]
       76 GETUPVAL                         R2 5
       77 LOADN                            R3 1
       78 DUPTABLE                         R4 K26 [{"customFields"}]
       79 GETUPVAL                         R5 6
       80 GETUPVAL                         R7 7
       81 GETTABLEKS                       R7 R7 K27 ["EngineFeatureAssistantMCPProxyTokenSharedReadEnabled"]
       83 JUMPIFNOT                        R7 ; [+23]
       84 DUPTABLE                         R6 K28 [{"outcome", "source", "fallbackUsed"}]
       85 GETTABLEKS                       R7 R0 K4 ["outcome"]
       87 SETTABLEKS                       R7 R6 K4 ["outcome"]
       89 GETTABLEKS                       R8 R0 K6 ["source"]
       91 ORK                              R7 R8 K29 ["unknown"]
       92 SETTABLEKS                       R7 R6 K6 ["source"]
       94 GETTABLEKS                       R9 R0 K8 ["fallbackUsed"]
       96 JUMPIFEQKB                       R9 TRUE ; [+2]
       98 LOADB                            R8 0 +1
       99 LOADB                            R8 1
      100 FASTCALL1                        TOSTRING R8 ; [+2]
      101 GETIMPORT                        R7 K31 [tostring]
      103 CALL                             R7 1 1
      104 SETTABLEKS                       R7 R6 K8 ["fallbackUsed"]
      106 JUMP                             ; [+5]
      107 DUPTABLE                         R6 K32 [{"outcome"}]
      108 GETTABLEKS                       R7 R0 K4 ["outcome"]
      110 SETTABLEKS                       R7 R6 K4 ["outcome"]
      112 CALL                             R5 1 1
      113 SETTABLEKS                       R5 R4 K1 ["customFields"]
      115 CALL                             R1 3 0
      116 RETURN                           R0 0

PROTO_65:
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
       29 NEWTABLE                         R4 0 4
       31 GETIMPORT                        R5 K14 [Enum.TelemetryStandardizedField.AddPlaceId]
       33 GETIMPORT                        R6 K16 [Enum.TelemetryStandardizedField.AddUniverseId]
       35 GETIMPORT                        R7 K18 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       37 GETIMPORT                        R8 K20 [Enum.TelemetryStandardizedField.AddSessionInfo]
       39 SETLIST                          R4 R5 4 [1]
       41 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       43 CALL                             R1 2 0
       44 GETUPVAL                         R1 0
       45 GETTABLEKS                       R1 R1 K21 ["logCounter"]
       47 GETUPVAL                         R2 4
       48 LOADN                            R3 1
       49 DUPTABLE                         R4 K22 [{"customFields"}]
       50 GETUPVAL                         R5 5
       51 DUPTABLE                         R6 K23 [{"sendTokenEnabled"}]
       52 GETTABLEKS                       R8 R0 K4 ["sendTokenEnabled"]
       54 FASTCALL1                        TOSTRING R8 ; [+2]
       55 GETIMPORT                        R7 K25 [tostring]
       57 CALL                             R7 1 1
       58 SETTABLEKS                       R7 R6 K4 ["sendTokenEnabled"]
       60 CALL                             R5 1 1
       61 SETTABLEKS                       R5 R4 K1 ["customFields"]
       63 CALL                             R1 3 0
       64 RETURN                           R0 0

PROTO_66:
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
       77 NEWTABLE                         R5 0 4
       79 GETIMPORT                        R6 K27 [Enum.TelemetryStandardizedField.AddPlaceId]
       81 GETIMPORT                        R7 K29 [Enum.TelemetryStandardizedField.AddUniverseId]
       83 GETIMPORT                        R8 K31 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       85 GETIMPORT                        R9 K33 [Enum.TelemetryStandardizedField.AddSessionInfo]
       87 SETLIST                          R5 R6 4 [1]
       89 SETTABLEKS                       R5 R4 K22 ["standardizedFields"]
       91 CALL                             R2 2 0
       92 RETURN                           R0 0

PROTO_67:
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
       73 NEWTABLE                         R5 0 4
       75 GETIMPORT                        R6 K26 [Enum.TelemetryStandardizedField.AddPlaceId]
       77 GETIMPORT                        R7 K28 [Enum.TelemetryStandardizedField.AddUniverseId]
       79 GETIMPORT                        R8 K30 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       81 GETIMPORT                        R9 K32 [Enum.TelemetryStandardizedField.AddSessionInfo]
       83 SETLIST                          R5 R6 4 [1]
       85 SETTABLEKS                       R5 R4 K21 ["standardizedFields"]
       87 CALL                             R2 2 0
       88 RETURN                           R0 0

PROTO_68:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["logCounter"]
        3 GETUPVAL                         R1 1
        4 LOADN                            R2 1
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_69:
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
       49 NEWTABLE                         R4 0 4
       51 GETIMPORT                        R5 K19 [Enum.TelemetryStandardizedField.AddPlaceId]
       53 GETIMPORT                        R6 K21 [Enum.TelemetryStandardizedField.AddUniverseId]
       55 GETIMPORT                        R7 K23 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       57 GETIMPORT                        R8 K25 [Enum.TelemetryStandardizedField.AddSessionInfo]
       59 SETLIST                          R4 R5 4 [1]
       61 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       63 CALL                             R1 2 0
       64 RETURN                           R0 0

PROTO_70:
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
       41 NEWTABLE                         R4 0 4
       43 GETIMPORT                        R5 K17 [Enum.TelemetryStandardizedField.AddPlaceId]
       45 GETIMPORT                        R6 K19 [Enum.TelemetryStandardizedField.AddUniverseId]
       47 GETIMPORT                        R7 K21 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       49 GETIMPORT                        R8 K23 [Enum.TelemetryStandardizedField.AddSessionInfo]
       51 SETLIST                          R4 R5 4 [1]
       53 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       55 CALL                             R1 2 0
       56 RETURN                           R0 0

PROTO_71:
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
       33 NEWTABLE                         R4 0 4
       35 GETIMPORT                        R5 K15 [Enum.TelemetryStandardizedField.AddPlaceId]
       37 GETIMPORT                        R6 K17 [Enum.TelemetryStandardizedField.AddUniverseId]
       39 GETIMPORT                        R7 K19 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       41 GETIMPORT                        R8 K21 [Enum.TelemetryStandardizedField.AddSessionInfo]
       43 SETLIST                          R4 R5 4 [1]
       45 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       47 CALL                             R1 2 0
       48 RETURN                           R0 0

PROTO_72:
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
       33 NEWTABLE                         R4 0 4
       35 GETIMPORT                        R5 K15 [Enum.TelemetryStandardizedField.AddPlaceId]
       37 GETIMPORT                        R6 K17 [Enum.TelemetryStandardizedField.AddUniverseId]
       39 GETIMPORT                        R7 K19 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       41 GETIMPORT                        R8 K21 [Enum.TelemetryStandardizedField.AddSessionInfo]
       43 SETLIST                          R4 R5 4 [1]
       45 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       47 CALL                             R1 2 0
       48 RETURN                           R0 0

PROTO_73:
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
       41 NEWTABLE                         R4 0 4
       43 GETIMPORT                        R5 K17 [Enum.TelemetryStandardizedField.AddPlaceId]
       45 GETIMPORT                        R6 K19 [Enum.TelemetryStandardizedField.AddUniverseId]
       47 GETIMPORT                        R7 K21 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       49 GETIMPORT                        R8 K23 [Enum.TelemetryStandardizedField.AddSessionInfo]
       51 SETLIST                          R4 R5 4 [1]
       53 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       55 CALL                             R1 2 0
       56 RETURN                           R0 0

PROTO_74:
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
       29 NEWTABLE                         R4 0 4
       31 GETIMPORT                        R5 K14 [Enum.TelemetryStandardizedField.AddPlaceId]
       33 GETIMPORT                        R6 K16 [Enum.TelemetryStandardizedField.AddUniverseId]
       35 GETIMPORT                        R7 K18 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       37 GETIMPORT                        R8 K20 [Enum.TelemetryStandardizedField.AddSessionInfo]
       39 SETLIST                          R4 R5 4 [1]
       41 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       43 CALL                             R1 2 0
       44 RETURN                           R0 0

PROTO_75:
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

PROTO_76:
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

PROTO_77:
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
       37 NEWTABLE                         R4 0 4
       39 GETIMPORT                        R5 K16 [Enum.TelemetryStandardizedField.AddPlaceId]
       41 GETIMPORT                        R6 K18 [Enum.TelemetryStandardizedField.AddUniverseId]
       43 GETIMPORT                        R7 K20 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       45 GETIMPORT                        R8 K22 [Enum.TelemetryStandardizedField.AddSessionInfo]
       47 SETLIST                          R4 R5 4 [1]
       49 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       51 CALL                             R1 2 0
       52 RETURN                           R0 0

PROTO_78:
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
       42 NEWTABLE                         R4 0 4
       44 GETIMPORT                        R5 K16 [Enum.TelemetryStandardizedField.AddPlaceId]
       46 GETIMPORT                        R6 K18 [Enum.TelemetryStandardizedField.AddUniverseId]
       48 GETIMPORT                        R7 K20 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       50 GETIMPORT                        R8 K22 [Enum.TelemetryStandardizedField.AddSessionInfo]
       52 SETLIST                          R4 R5 4 [1]
       54 SETTABLEKS                       R4 R3 K4 ["standardizedFields"]
       56 CALL                             R1 2 0
       57 RETURN                           R0 0

PROTO_79:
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
       78 NEWTABLE                         R4 0 4
       80 GETIMPORT                        R5 K26 [Enum.TelemetryStandardizedField.AddPlaceId]
       82 GETIMPORT                        R6 K28 [Enum.TelemetryStandardizedField.AddUniverseId]
       84 GETIMPORT                        R7 K30 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       86 GETIMPORT                        R8 K32 [Enum.TelemetryStandardizedField.AddSessionInfo]
       88 SETLIST                          R4 R5 4 [1]
       90 SETTABLEKS                       R4 R3 K4 ["standardizedFields"]
       92 CALL                             R1 2 0
       93 RETURN                           R0 0

PROTO_80:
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
       46 NEWTABLE                         R4 0 4
       48 GETIMPORT                        R5 K18 [Enum.TelemetryStandardizedField.AddPlaceId]
       50 GETIMPORT                        R6 K20 [Enum.TelemetryStandardizedField.AddUniverseId]
       52 GETIMPORT                        R7 K22 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       54 GETIMPORT                        R8 K24 [Enum.TelemetryStandardizedField.AddSessionInfo]
       56 SETLIST                          R4 R5 4 [1]
       58 SETTABLEKS                       R4 R3 K2 ["standardizedFields"]
       60 CALL                             R1 2 0
       61 RETURN                           R0 0

PROTO_81:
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
       40 NEWTABLE                         R5 0 4
       42 GETIMPORT                        R6 K17 [Enum.TelemetryStandardizedField.AddPlaceId]
       44 GETIMPORT                        R7 K19 [Enum.TelemetryStandardizedField.AddUniverseId]
       46 GETIMPORT                        R8 K21 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       48 GETIMPORT                        R9 K23 [Enum.TelemetryStandardizedField.AddSessionInfo]
       50 SETLIST                          R5 R6 4 [1]
       52 SETTABLEKS                       R5 R4 K4 ["standardizedFields"]
       54 CALL                             R2 2 0
       55 RETURN                           R0 0

PROTO_82:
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
       55 NEWTABLE                         R5 0 4
       57 GETIMPORT                        R6 K22 [Enum.TelemetryStandardizedField.AddPlaceId]
       59 GETIMPORT                        R7 K24 [Enum.TelemetryStandardizedField.AddUniverseId]
       61 GETIMPORT                        R8 K26 [Enum.TelemetryStandardizedField.AddPlaceInstanceId]
       63 GETIMPORT                        R9 K28 [Enum.TelemetryStandardizedField.AddSessionInfo]
       65 SETLIST                          R5 R6 4 [1]
       67 SETTABLEKS                       R5 R4 K3 ["standardizedFields"]
       69 CALL                             R2 2 0
       70 RETURN                           R0 0

PROTO_83:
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

PROTO_84:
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
       11 CAPTURE                          VAL R0
       12 DUPCLOSURE                       R2 K0 [PROTO_23]
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U7
       16 CAPTURE                          UPVAL U8
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U9
       19 DUPCLOSURE                       R3 K1 [PROTO_24]
       20 CAPTURE                          UPVAL U7
       21 CAPTURE                          UPVAL U8
       22 CAPTURE                          UPVAL U4
       23 CAPTURE                          UPVAL U10
       24 DUPCLOSURE                       R4 K2 [PROTO_25]
       25 CAPTURE                          UPVAL U4
       26 CAPTURE                          UPVAL U11
       27 CAPTURE                          UPVAL U6
       28 CAPTURE                          UPVAL U7
       29 CAPTURE                          UPVAL U8
       30 CAPTURE                          UPVAL U12
       31 NEWCLOSURE                       R5 P4
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          UPVAL U13
       34 CAPTURE                          UPVAL U6
       35 CAPTURE                          UPVAL U7
       36 CAPTURE                          UPVAL U8
       37 CAPTURE                          UPVAL U14
       38 CAPTURE                          VAL R0
       39 NEWCLOSURE                       R6 P5
       40 CAPTURE                          UPVAL U4
       41 CAPTURE                          UPVAL U15
       42 CAPTURE                          UPVAL U6
       43 CAPTURE                          UPVAL U7
       44 CAPTURE                          UPVAL U8
       45 CAPTURE                          UPVAL U16
       46 CAPTURE                          VAL R0
       47 DUPCLOSURE                       R7 K3 [PROTO_28]
       48 CAPTURE                          UPVAL U4
       49 CAPTURE                          UPVAL U17
       50 CAPTURE                          UPVAL U6
       51 DUPCLOSURE                       R8 K4 [PROTO_29]
       52 CAPTURE                          UPVAL U4
       53 CAPTURE                          UPVAL U18
       54 CAPTURE                          UPVAL U6
       55 DUPCLOSURE                       R9 K5 [PROTO_30]
       56 CAPTURE                          UPVAL U4
       57 CAPTURE                          UPVAL U19
       58 CAPTURE                          UPVAL U6
       59 DUPCLOSURE                       R10 K6 [PROTO_31]
       60 CAPTURE                          UPVAL U4
       61 CAPTURE                          UPVAL U20
       62 NEWCLOSURE                       R11 P10
       63 CAPTURE                          UPVAL U7
       64 CAPTURE                          UPVAL U8
       65 CAPTURE                          UPVAL U4
       66 CAPTURE                          UPVAL U21
       67 CAPTURE                          VAL R0
       68 DUPCLOSURE                       R12 K7 [PROTO_33]
       69 CAPTURE                          UPVAL U7
       70 CAPTURE                          UPVAL U8
       71 CAPTURE                          UPVAL U4
       72 CAPTURE                          UPVAL U22
       73 DUPCLOSURE                       R13 K8 [PROTO_34]
       74 CAPTURE                          UPVAL U4
       75 CAPTURE                          UPVAL U23
       76 CAPTURE                          UPVAL U6
       77 CAPTURE                          UPVAL U0
       78 CAPTURE                          UPVAL U1
       79 CAPTURE                          UPVAL U7
       80 CAPTURE                          UPVAL U8
       81 CAPTURE                          UPVAL U24
       82 CAPTURE                          UPVAL U25
       83 CAPTURE                          UPVAL U26
       84 DUPCLOSURE                       R14 K9 [PROTO_35]
       85 CAPTURE                          UPVAL U4
       86 CAPTURE                          UPVAL U27
       87 CAPTURE                          UPVAL U6
       88 CAPTURE                          UPVAL U7
       89 CAPTURE                          UPVAL U8
       90 CAPTURE                          UPVAL U28
       91 CAPTURE                          UPVAL U29
       92 CAPTURE                          UPVAL U30
       93 DUPCLOSURE                       R15 K10 [PROTO_36]
       94 CAPTURE                          UPVAL U4
       95 CAPTURE                          UPVAL U31
       96 CAPTURE                          UPVAL U6
       97 CAPTURE                          UPVAL U32
       98 CAPTURE                          UPVAL U0
       99 CAPTURE                          UPVAL U1
      100 CAPTURE                          UPVAL U33
      101 CAPTURE                          UPVAL U7
      102 CAPTURE                          UPVAL U8
      103 DUPCLOSURE                       R16 K11 [PROTO_37]
      104 CAPTURE                          UPVAL U7
      105 CAPTURE                          UPVAL U8
      106 CAPTURE                          UPVAL U4
      107 CAPTURE                          UPVAL U34
      108 DUPCLOSURE                       R17 K12 [PROTO_38]
      109 CAPTURE                          UPVAL U7
      110 CAPTURE                          UPVAL U8
      111 CAPTURE                          UPVAL U4
      112 CAPTURE                          UPVAL U35
      113 DUPCLOSURE                       R18 K13 [PROTO_39]
      114 CAPTURE                          UPVAL U4
      115 CAPTURE                          UPVAL U36
      116 CAPTURE                          UPVAL U6
      117 CAPTURE                          UPVAL U0
      118 CAPTURE                          UPVAL U1
      119 CAPTURE                          UPVAL U7
      120 CAPTURE                          UPVAL U8
      121 CAPTURE                          UPVAL U2
      122 CAPTURE                          UPVAL U3
      123 CAPTURE                          UPVAL U37
      124 DUPCLOSURE                       R19 K14 [PROTO_40]
      125 CAPTURE                          UPVAL U7
      126 CAPTURE                          UPVAL U8
      127 CAPTURE                          UPVAL U4
      128 CAPTURE                          UPVAL U38
      129 DUPCLOSURE                       R20 K15 [PROTO_41]
      130 CAPTURE                          UPVAL U4
      131 CAPTURE                          UPVAL U39
      132 CAPTURE                          UPVAL U6
      133 DUPCLOSURE                       R21 K16 [PROTO_42]
      134 CAPTURE                          UPVAL U4
      135 CAPTURE                          UPVAL U40
      136 CAPTURE                          UPVAL U6
      137 CAPTURE                          UPVAL U41
      138 CAPTURE                          UPVAL U24
      139 CAPTURE                          UPVAL U7
      140 CAPTURE                          UPVAL U8
      141 CAPTURE                          UPVAL U42
      142 DUPCLOSURE                       R22 K17 [PROTO_43]
      143 CAPTURE                          UPVAL U4
      144 CAPTURE                          UPVAL U43
      145 CAPTURE                          UPVAL U6
      146 CAPTURE                          UPVAL U44
      147 CAPTURE                          UPVAL U7
      148 CAPTURE                          UPVAL U8
      149 CAPTURE                          UPVAL U45
      150 DUPCLOSURE                       R23 K18 [PROTO_44]
      151 CAPTURE                          UPVAL U4
      152 CAPTURE                          UPVAL U46
      153 CAPTURE                          UPVAL U6
      154 CAPTURE                          UPVAL U47
      155 CAPTURE                          UPVAL U7
      156 CAPTURE                          UPVAL U8
      157 CAPTURE                          UPVAL U48
      158 DUPCLOSURE                       R24 K19 [PROTO_45]
      159 CAPTURE                          UPVAL U4
      160 CAPTURE                          UPVAL U49
      161 CAPTURE                          UPVAL U6
      162 CAPTURE                          UPVAL U24
      163 CAPTURE                          UPVAL U7
      164 CAPTURE                          UPVAL U8
      165 CAPTURE                          UPVAL U50
      166 DUPCLOSURE                       R25 K20 [PROTO_46]
      167 CAPTURE                          UPVAL U4
      168 CAPTURE                          UPVAL U51
      169 CAPTURE                          UPVAL U7
      170 CAPTURE                          UPVAL U8
      171 DUPCLOSURE                       R26 K21 [PROTO_47]
      172 CAPTURE                          UPVAL U3
      173 CAPTURE                          UPVAL U4
      174 CAPTURE                          UPVAL U52
      175 CAPTURE                          UPVAL U7
      176 CAPTURE                          UPVAL U8
      177 DUPCLOSURE                       R27 K22 [PROTO_48]
      178 CAPTURE                          UPVAL U4
      179 CAPTURE                          UPVAL U53
      180 CAPTURE                          UPVAL U7
      181 CAPTURE                          UPVAL U8
      182 DUPCLOSURE                       R28 K23 [PROTO_49]
      183 CAPTURE                          UPVAL U4
      184 CAPTURE                          UPVAL U54
      185 CAPTURE                          UPVAL U7
      186 CAPTURE                          UPVAL U8
      187 CAPTURE                          UPVAL U55
      188 CAPTURE                          UPVAL U6
      189 DUPCLOSURE                       R29 K24 [PROTO_50]
      190 CAPTURE                          UPVAL U4
      191 CAPTURE                          UPVAL U56
      192 CAPTURE                          UPVAL U7
      193 CAPTURE                          UPVAL U8
      194 CAPTURE                          UPVAL U57
      195 CAPTURE                          UPVAL U6
      196 DUPCLOSURE                       R30 K25 [PROTO_51]
      197 CAPTURE                          UPVAL U3
      198 CAPTURE                          UPVAL U4
      199 CAPTURE                          UPVAL U58
      200 CAPTURE                          UPVAL U6
      201 DUPCLOSURE                       R31 K26 [PROTO_52]
      202 CAPTURE                          UPVAL U3
      203 CAPTURE                          UPVAL U4
      204 CAPTURE                          UPVAL U59
      205 CAPTURE                          UPVAL U7
      206 CAPTURE                          UPVAL U8
      207 DUPCLOSURE                       R32 K27 [PROTO_53]
      208 CAPTURE                          UPVAL U3
      209 CAPTURE                          UPVAL U4
      210 CAPTURE                          UPVAL U60
      211 CAPTURE                          UPVAL U24
      212 CAPTURE                          UPVAL U7
      213 CAPTURE                          UPVAL U8
      214 DUPCLOSURE                       R33 K28 [PROTO_54]
      215 CAPTURE                          UPVAL U3
      216 CAPTURE                          UPVAL U4
      217 CAPTURE                          UPVAL U61
      218 CAPTURE                          UPVAL U6
      219 CAPTURE                          UPVAL U62
      220 CAPTURE                          UPVAL U7
      221 CAPTURE                          UPVAL U8
      222 DUPCLOSURE                       R34 K29 [PROTO_55]
      223 CAPTURE                          UPVAL U3
      224 CAPTURE                          UPVAL U4
      225 CAPTURE                          UPVAL U63
      226 CAPTURE                          UPVAL U6
      227 CAPTURE                          UPVAL U64
      228 CAPTURE                          UPVAL U7
      229 CAPTURE                          UPVAL U8
      230 DUPCLOSURE                       R35 K30 [PROTO_56]
      231 CAPTURE                          UPVAL U4
      232 CAPTURE                          UPVAL U65
      233 CAPTURE                          UPVAL U6
      234 CAPTURE                          UPVAL U66
      235 CAPTURE                          UPVAL U7
      236 CAPTURE                          UPVAL U8
      237 DUPCLOSURE                       R36 K31 [PROTO_57]
      238 CAPTURE                          UPVAL U4
      239 CAPTURE                          UPVAL U67
      240 CAPTURE                          UPVAL U6
      241 CAPTURE                          UPVAL U68
      242 CAPTURE                          UPVAL U25
      243 CAPTURE                          UPVAL U7
      244 CAPTURE                          UPVAL U8
      245 DUPCLOSURE                       R37 K32 [PROTO_58]
      246 CAPTURE                          UPVAL U4
      247 CAPTURE                          UPVAL U69
      248 CAPTURE                          UPVAL U6
      249 CAPTURE                          UPVAL U70
      250 CAPTURE                          UPVAL U25
      251 CAPTURE                          UPVAL U7
      252 CAPTURE                          UPVAL U8
      253 DUPCLOSURE                       R38 K33 [PROTO_59]
      254 CAPTURE                          UPVAL U4
      255 CAPTURE                          UPVAL U71
      256 CAPTURE                          UPVAL U6
      257 CAPTURE                          UPVAL U72
      258 CAPTURE                          UPVAL U7
      259 CAPTURE                          UPVAL U8
      260 DUPCLOSURE                       R39 K34 [PROTO_60]
      261 CAPTURE                          UPVAL U4
      262 CAPTURE                          UPVAL U73
      263 CAPTURE                          UPVAL U7
      264 CAPTURE                          UPVAL U8
      265 DUPCLOSURE                       R40 K35 [PROTO_61]
      266 CAPTURE                          UPVAL U4
      267 CAPTURE                          UPVAL U74
      268 CAPTURE                          UPVAL U6
      269 CAPTURE                          UPVAL U75
      270 CAPTURE                          UPVAL U7
      271 CAPTURE                          UPVAL U8
      272 DUPCLOSURE                       R41 K36 [PROTO_62]
      273 CAPTURE                          UPVAL U4
      274 CAPTURE                          UPVAL U76
      275 CAPTURE                          UPVAL U7
      276 CAPTURE                          UPVAL U8
      277 DUPCLOSURE                       R42 K37 [PROTO_63]
      278 CAPTURE                          UPVAL U4
      279 CAPTURE                          UPVAL U77
      280 CAPTURE                          UPVAL U7
      281 CAPTURE                          UPVAL U8
      282 CAPTURE                          UPVAL U78
      283 CAPTURE                          UPVAL U6
      284 DUPCLOSURE                       R43 K38 [PROTO_64]
      285 CAPTURE                          UPVAL U4
      286 CAPTURE                          UPVAL U79
      287 CAPTURE                          UPVAL U25
      288 CAPTURE                          UPVAL U7
      289 CAPTURE                          UPVAL U8
      290 CAPTURE                          UPVAL U80
      291 CAPTURE                          UPVAL U6
      292 CAPTURE                          UPVAL U3
      293 DUPCLOSURE                       R44 K39 [PROTO_65]
      294 CAPTURE                          UPVAL U4
      295 CAPTURE                          UPVAL U81
      296 CAPTURE                          UPVAL U7
      297 CAPTURE                          UPVAL U8
      298 CAPTURE                          UPVAL U82
      299 CAPTURE                          UPVAL U6
      300 DUPCLOSURE                       R45 K40 [PROTO_66]
      301 CAPTURE                          UPVAL U4
      302 CAPTURE                          UPVAL U83
      303 CAPTURE                          UPVAL U6
      304 CAPTURE                          UPVAL U7
      305 CAPTURE                          UPVAL U8
      306 CAPTURE                          UPVAL U84
      307 DUPCLOSURE                       R46 K41 [PROTO_67]
      308 CAPTURE                          UPVAL U4
      309 CAPTURE                          UPVAL U85
      310 CAPTURE                          UPVAL U6
      311 CAPTURE                          UPVAL U7
      312 CAPTURE                          UPVAL U8
      313 CAPTURE                          UPVAL U86
      314 DUPCLOSURE                       R47 K42 [PROTO_68]
      315 CAPTURE                          UPVAL U4
      316 CAPTURE                          UPVAL U87
      317 DUPCLOSURE                       R48 K43 [PROTO_69]
      318 CAPTURE                          UPVAL U4
      319 CAPTURE                          UPVAL U88
      320 CAPTURE                          UPVAL U7
      321 CAPTURE                          UPVAL U8
      322 DUPCLOSURE                       R49 K44 [PROTO_70]
      323 CAPTURE                          UPVAL U4
      324 CAPTURE                          UPVAL U89
      325 CAPTURE                          UPVAL U7
      326 CAPTURE                          UPVAL U8
      327 DUPCLOSURE                       R50 K45 [PROTO_71]
      328 CAPTURE                          UPVAL U4
      329 CAPTURE                          UPVAL U90
      330 CAPTURE                          UPVAL U7
      331 CAPTURE                          UPVAL U8
      332 DUPCLOSURE                       R51 K46 [PROTO_72]
      333 CAPTURE                          UPVAL U4
      334 CAPTURE                          UPVAL U91
      335 CAPTURE                          UPVAL U7
      336 CAPTURE                          UPVAL U8
      337 DUPCLOSURE                       R52 K47 [PROTO_73]
      338 CAPTURE                          UPVAL U4
      339 CAPTURE                          UPVAL U92
      340 CAPTURE                          UPVAL U7
      341 CAPTURE                          UPVAL U8
      342 DUPCLOSURE                       R53 K48 [PROTO_74]
      343 CAPTURE                          UPVAL U4
      344 CAPTURE                          UPVAL U93
      345 CAPTURE                          UPVAL U7
      346 CAPTURE                          UPVAL U8
      347 DUPCLOSURE                       R54 K49 [PROTO_75]
      348 CAPTURE                          UPVAL U4
      349 CAPTURE                          UPVAL U94
      350 CAPTURE                          UPVAL U7
      351 CAPTURE                          UPVAL U8
      352 CAPTURE                          UPVAL U95
      353 CAPTURE                          UPVAL U6
      354 DUPCLOSURE                       R55 K50 [PROTO_76]
      355 CAPTURE                          UPVAL U4
      356 CAPTURE                          UPVAL U96
      357 CAPTURE                          UPVAL U6
      358 DUPCLOSURE                       R56 K51 [PROTO_77]
      359 CAPTURE                          UPVAL U4
      360 CAPTURE                          UPVAL U97
      361 CAPTURE                          UPVAL U7
      362 CAPTURE                          UPVAL U8
      363 DUPCLOSURE                       R57 K52 [PROTO_78]
      364 CAPTURE                          UPVAL U4
      365 CAPTURE                          UPVAL U98
      366 CAPTURE                          UPVAL U6
      367 CAPTURE                          UPVAL U99
      368 CAPTURE                          UPVAL U7
      369 CAPTURE                          UPVAL U8
      370 DUPCLOSURE                       R58 K53 [PROTO_79]
      371 CAPTURE                          UPVAL U4
      372 CAPTURE                          UPVAL U100
      373 CAPTURE                          UPVAL U6
      374 CAPTURE                          UPVAL U101
      375 CAPTURE                          UPVAL U7
      376 CAPTURE                          UPVAL U8
      377 DUPCLOSURE                       R59 K54 [PROTO_80]
      378 CAPTURE                          UPVAL U4
      379 CAPTURE                          UPVAL U102
      380 CAPTURE                          UPVAL U7
      381 CAPTURE                          UPVAL U8
      382 DUPCLOSURE                       R60 K55 [PROTO_81]
      383 CAPTURE                          UPVAL U103
      384 CAPTURE                          UPVAL U4
      385 CAPTURE                          UPVAL U104
      386 CAPTURE                          UPVAL U7
      387 CAPTURE                          UPVAL U8
      388 DUPCLOSURE                       R61 K56 [PROTO_82]
      389 CAPTURE                          UPVAL U4
      390 CAPTURE                          UPVAL U105
      391 CAPTURE                          UPVAL U7
      392 CAPTURE                          UPVAL U8
      393 DUPCLOSURE                       R62 K57 [PROTO_83]
      394 CAPTURE                          UPVAL U4
      395 CAPTURE                          UPVAL U106
      396 CAPTURE                          UPVAL U6
      397 CAPTURE                          UPVAL U107
      398 CAPTURE                          UPVAL U108
      399 NEWTABLE                         R63 64 0
      401 SETTABLEKS                       R1 R63 K58 ["logUserMessageSent"]
      403 SETTABLEKS                       R2 R63 K59 ["logAssistantMessageSent"]
      405 SETTABLEKS                       R3 R63 K60 ["logApiKeyAdded"]
      407 SETTABLEKS                       R4 R63 K61 ["logErrorEvent"]
      409 SETTABLEKS                       R19 R63 K62 ["logExternalAPIError"]
      411 SETTABLEKS                       R5 R63 K63 ["logThumbsUp"]
      413 SETTABLEKS                       R6 R63 K64 ["logThumbsDown"]
      415 SETTABLEKS                       R7 R63 K65 ["logInitialResponseLatency"]
      417 SETTABLEKS                       R8 R63 K66 ["logNotificationGapSkipped"]
      419 SETTABLEKS                       R9 R63 K67 ["logSessionCatchUp"]
      421 SETTABLEKS                       R10 R63 K68 ["logMarkdownError"]
      423 SETTABLEKS                       R11 R63 K69 ["logRetry"]
      425 SETTABLEKS                       R12 R63 K70 ["logStopGeneration"]
      427 SETTABLEKS                       R13 R63 K71 ["logToolStarted"]
      429 SETTABLEKS                       R14 R63 K72 ["logToolEnded"]
      431 SETTABLEKS                       R15 R63 K73 ["logFailedToolInvocation"]
      433 SETTABLEKS                       R16 R63 K74 ["logToolConfirmationShown"]
      435 SETTABLEKS                       R17 R63 K75 ["logToolConfirmationResult"]
      437 SETTABLEKS                       R18 R63 K76 ["logRequestJourney"]
      439 SETTABLEKS                       R20 R63 K77 ["logMeshGenActivated"]
      441 SETTABLEKS                       R21 R63 K78 ["logMeshGenCompleted"]
      443 SETTABLEKS                       R22 R63 K79 ["logMeshGenPublishedAssets"]
      445 SETTABLEKS                       R23 R63 K80 ["logMeshGenMeshInserted"]
      447 SETTABLEKS                       R24 R63 K81 ["logPrimitiveGen"]
      449 SETTABLEKS                       R25 R63 K82 ["logAvatarAutoSetupRequested"]
      451 SETTABLEKS                       R26 R63 K83 ["logAvatarAutoSetupOptions"]
      453 SETTABLEKS                       R27 R63 K84 ["logAvatarAutoSetupJobInitialized"]
      455 SETTABLEKS                       R28 R63 K85 ["logAvatarAutoSetupFinish"]
      457 SETTABLEKS                       R29 R63 K86 ["logAvatarAutoSetupFailure"]
      459 SETTABLEKS                       R30 R63 K87 ["logGen3DSegmentationRefresh"]
      461 SETTABLEKS                       R31 R63 K88 ["logGen3DInstanceDeleted"]
      463 SETTABLEKS                       R32 R63 K89 ["logGen3DImageImpression"]
      465 SETTABLEKS                       R33 R63 K90 ["logGen3DImageAction"]
      467 SETTABLEKS                       R34 R63 K91 ["logGen3DAssetPublished"]
      469 SETTABLEKS                       R35 R63 K92 ["logTextureGenCompleted"]
      471 SETTABLEKS                       R36 R63 K93 ["logSceneGenCompleted"]
      473 SETTABLEKS                       R37 R63 K94 ["logAnimationGenCompleted"]
      475 SETTABLEKS                       R39 R63 K95 ["logAnimationGenEditSession"]
      477 SETTABLEKS                       R40 R63 K96 ["logAnimationGenClipAction"]
      479 SETTABLEKS                       R38 R63 K97 ["logAnimationFromVideoCompleted"]
      481 SETTABLEKS                       R41 R63 K98 ["logIntegrationEvent"]
      483 SETTABLEKS                       R42 R63 K99 ["logExternalServerConnected"]
      485 SETTABLEKS                       R43 R63 K100 ["logMCPProxyTokenRead"]
      487 SETTABLEKS                       R44 R63 K101 ["logMCPProxyAuthRejected"]
      489 SETTABLEKS                       R45 R63 K102 ["logQuestionAnswerCompleted"]
      491 SETTABLEKS                       R46 R63 K103 ["logPlanDecision"]
      493 SETTABLEKS                       R53 R63 K104 ["logQuickSetupToggled"]
      495 SETTABLEKS                       R54 R63 K105 ["logMcpCaptureHooksInstall"]
      497 SETTABLEKS                       R55 R63 K106 ["logMcpCaptureUpload"]
      499 SETTABLEKS                       R47 R63 K107 ["logMaterialGeneratorSavedMaterial"]
      501 SETTABLEKS                       R57 R63 K108 ["logCompactionSuccess"]
      503 SETTABLEKS                       R58 R63 K109 ["logCompactionFallback"]
      505 SETTABLEKS                       R59 R63 K110 ["logUserSkillEvent"]
      507 SETTABLEKS                       R60 R63 K111 ["logMcpFeedback"]
      509 SETTABLEKS                       R61 R63 K112 ["logThinkingBlock"]
      511 SETTABLEKS                       R48 R63 K113 ["logThreadCreated"]
      513 SETTABLEKS                       R49 R63 K114 ["logThreadRenamed"]
      515 SETTABLEKS                       R50 R63 K115 ["logThreadPinnedChanged"]
      517 SETTABLEKS                       R51 R63 K116 ["logThreadDeleted"]
      519 SETTABLEKS                       R52 R63 K117 ["logThreadDuplicated"]
      521 SETTABLEKS                       R56 R63 K118 ["logThreadSwitched"]
      523 SETTABLEKS                       R62 R63 K119 ["logPersistenceOperation"]
      525 RETURN                           R63 1

PROTO_85:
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
      133 GETTABLEKS                       R3 R1 K32 ["logAnimationFromVideoCompleted"]
      135 SETTABLEKS                       R3 R2 K32 ["logAnimationFromVideoCompleted"]
      137 GETTABLEKS                       R3 R1 K33 ["logIntegrationEvent"]
      139 SETTABLEKS                       R3 R2 K33 ["logIntegrationEvent"]
      141 GETTABLEKS                       R3 R1 K34 ["logExternalServerConnected"]
      143 SETTABLEKS                       R3 R2 K34 ["logExternalServerConnected"]
      145 GETTABLEKS                       R3 R1 K35 ["logMCPProxyTokenRead"]
      147 SETTABLEKS                       R3 R2 K35 ["logMCPProxyTokenRead"]
      149 GETTABLEKS                       R3 R1 K36 ["logMCPProxyAuthRejected"]
      151 SETTABLEKS                       R3 R2 K36 ["logMCPProxyAuthRejected"]
      153 GETTABLEKS                       R3 R1 K37 ["logQuestionAnswerCompleted"]
      155 SETTABLEKS                       R3 R2 K37 ["logQuestionAnswerCompleted"]
      157 GETTABLEKS                       R3 R1 K38 ["logPlanDecision"]
      159 SETTABLEKS                       R3 R2 K38 ["logPlanDecision"]
      161 GETTABLEKS                       R3 R1 K39 ["logQuickSetupToggled"]
      163 SETTABLEKS                       R3 R2 K39 ["logQuickSetupToggled"]
      165 GETTABLEKS                       R3 R1 K40 ["logMcpCaptureHooksInstall"]
      167 SETTABLEKS                       R3 R2 K40 ["logMcpCaptureHooksInstall"]
      169 GETTABLEKS                       R3 R1 K41 ["logMcpCaptureUpload"]
      171 SETTABLEKS                       R3 R2 K41 ["logMcpCaptureUpload"]
      173 GETTABLEKS                       R3 R1 K42 ["logMaterialGeneratorSavedMaterial"]
      175 SETTABLEKS                       R3 R2 K42 ["logMaterialGeneratorSavedMaterial"]
      177 GETTABLEKS                       R3 R1 K43 ["logCompactionSuccess"]
      179 SETTABLEKS                       R3 R2 K43 ["logCompactionSuccess"]
      181 GETTABLEKS                       R3 R1 K44 ["logCompactionFallback"]
      183 SETTABLEKS                       R3 R2 K44 ["logCompactionFallback"]
      185 GETTABLEKS                       R3 R1 K45 ["logUserSkillEvent"]
      187 SETTABLEKS                       R3 R2 K45 ["logUserSkillEvent"]
      189 GETTABLEKS                       R3 R1 K46 ["logMcpFeedback"]
      191 SETTABLEKS                       R3 R2 K46 ["logMcpFeedback"]
      193 GETTABLEKS                       R3 R1 K47 ["logThinkingBlock"]
      195 SETTABLEKS                       R3 R2 K47 ["logThinkingBlock"]
      197 GETTABLEKS                       R3 R1 K48 ["logThreadCreated"]
      199 SETTABLEKS                       R3 R2 K48 ["logThreadCreated"]
      201 GETTABLEKS                       R3 R1 K49 ["logThreadRenamed"]
      203 SETTABLEKS                       R3 R2 K49 ["logThreadRenamed"]
      205 GETTABLEKS                       R3 R1 K50 ["logThreadPinnedChanged"]
      207 SETTABLEKS                       R3 R2 K50 ["logThreadPinnedChanged"]
      209 GETTABLEKS                       R3 R1 K51 ["logThreadDeleted"]
      211 SETTABLEKS                       R3 R2 K51 ["logThreadDeleted"]
      213 GETTABLEKS                       R3 R1 K52 ["logThreadDuplicated"]
      215 SETTABLEKS                       R3 R2 K52 ["logThreadDuplicated"]
      217 GETTABLEKS                       R3 R1 K53 ["logThreadSwitched"]
      219 SETTABLEKS                       R3 R2 K53 ["logThreadSwitched"]
      221 GETTABLEKS                       R3 R1 K54 ["logPersistenceOperation"]
      223 SETTABLEKS                       R3 R2 K54 ["logPersistenceOperation"]
      225 RETURN                           R2 1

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
       80 GETTABLEKS                       R10 R3 K24 ["Utils"]
       82 GETTABLEKS                       R10 R10 K25 ["Time"]
       84 GETTABLEKS                       R11 R3 K24 ["Utils"]
       86 GETTABLEKS                       R11 R11 K26 ["ImageAttachmentUtils"]
       88 GETTABLEKS                       R12 R3 K24 ["Utils"]
       90 GETTABLEKS                       R12 R12 K27 ["truncateUtf8Safe"]
       92 GETTABLEKS                       R13 R3 K28 ["FlagUtils"]
       94 GETTABLEKS                       R13 R13 K29 ["getIsCreditMeteringEnabled"]
       96 GETTABLEKS                       R14 R3 K28 ["FlagUtils"]
       98 GETTABLEKS                       R14 R14 K30 ["getIsAssistantBuildParityUX"]
      100 GETTABLEKS                       R14 R14 K31 ["get"]
      102 GETTABLEKS                       R15 R3 K28 ["FlagUtils"]
      104 GETTABLEKS                       R15 R15 K32 ["getIsAssistantUseRemoteService"]
      106 GETTABLEKS                       R15 R15 K31 ["get"]
      108 DUPCLOSURE                       R16 K33 [PROTO_1]
      109 CAPTURE                          VAL R1
      110 DUPCLOSURE                       R17 K34 [PROTO_2]
      111 CAPTURE                          VAL R12
      112 DUPCLOSURE                       R18 K35 [PROTO_3]
      113 DUPCLOSURE                       R19 K36 [PROTO_4]
      114 DUPCLOSURE                       R20 K37 [PROTO_5]
      115 DUPCLOSURE                       R21 K38 [PROTO_6]
      116 DUPCLOSURE                       R22 K39 [PROTO_7]
      117 DUPCLOSURE                       R23 K40 [PROTO_8]
      118 DUPCLOSURE                       R24 K41 [PROTO_9]
      119 CAPTURE                          VAL R22
      120 DUPCLOSURE                       R25 K42 [PROTO_11]
      121 CAPTURE                          VAL R24
      122 CAPTURE                          VAL R1
      123 DUPCLOSURE                       R26 K43 [PROTO_12]
      124 DUPCLOSURE                       R27 K44 [PROTO_13]
      125 DUPCLOSURE                       R28 K45 [PROTO_14]
      126 CAPTURE                          VAL R11
      127 CAPTURE                          VAL R1
      128 DUPCLOSURE                       R29 K46 [PROTO_15]
      129 DUPCLOSURE                       R30 K47 [PROTO_16]
      130 DUPCLOSURE                       R31 K48 [PROTO_17]
      131 CAPTURE                          VAL R9
      132 GETIMPORT                        R32 K51 [table.freeze]
      134 NEWTABLE                         R33 0 0
      136 GETTABLEKS                       R36 R9 K52 ["Backends"]
      138 GETTABLEKS                       R36 R36 K53 ["EventIngest"]
      140 FASTCALL2                        TABLE_INSERT R33 R36 ; [+4]
      142 MOVE                             R35 R33
      143 GETIMPORT                        R34 K55 [table.insert]
      145 CALL                             R34 2 0
      146 GETTABLEKS                       R36 R9 K52 ["Backends"]
      148 GETTABLEKS                       R36 R36 K56 ["Points"]
      150 FASTCALL2                        TABLE_INSERT R33 R36 ; [+4]
      152 MOVE                             R35 R33
      153 GETIMPORT                        R34 K55 [table.insert]
      155 CALL                             R34 2 0
      156 CALL                             R32 1 1
      157 GETIMPORT                        R33 K51 [table.freeze]
      159 DUPTABLE                         R34 K62 [{["eventName"], ["backends"], ["description"] = "Incrementing count of user messages sent.", ["lastUpdated"]}]
      160 LOADK                            R35 K63 ["StudioAssistantUserMessageSent"]
      161 SETTABLEKS                       R35 R34 K57 ["eventName"]
      163 NEWTABLE                         R35 0 1
      165 GETTABLEKS                       R36 R9 K52 ["Backends"]
      167 GETTABLEKS                       R36 R36 K64 ["RobloxTelemetryCounter"]
      169 SETLIST                          R35 R36 1 [1]
      171 SETTABLEKS                       R35 R34 K58 ["backends"]
      173 NEWTABLE                         R35 0 3
      175 LOADN                            R36 26
      176 LOADN                            R37 8
      177 LOADN                            R38 19
      178 SETLIST                          R35 R36 3 [1]
      180 SETTABLEKS                       R35 R34 K61 ["lastUpdated"]
      182 CALL                             R33 1 1
      183 GETIMPORT                        R34 K51 [table.freeze]
      185 DUPTABLE                         R35 K68 [{["eventName"] = "CAPMessageSent", ["backends"], ["description"] = "User message sent event with request ID.", ["throttlingPercentage"], ["lastUpdated"]}]
      186 SETTABLEKS                       R32 R35 K58 ["backends"]
      188 GETTABLEKS                       R36 R7 K69 ["FIntUserMessageSentEventThrottlingHundredthPercent"]
      190 SETTABLEKS                       R36 R35 K67 ["throttlingPercentage"]
      192 NEWTABLE                         R36 0 3
      194 LOADN                            R37 26
      195 LOADN                            R38 8
      196 LOADN                            R39 19
      197 SETLIST                          R36 R37 3 [1]
      199 SETTABLEKS                       R36 R35 K61 ["lastUpdated"]
      201 CALL                             R34 1 1
      202 GETIMPORT                        R35 K51 [table.freeze]
      204 DUPTABLE                         R36 K72 [{["eventName"] = "CAPAPIKeyAdded", ["backends"], ["description"] = "User added an API key for an LLM provider.", ["lastUpdated"]}]
      205 SETTABLEKS                       R32 R36 K58 ["backends"]
      207 NEWTABLE                         R37 0 3
      209 LOADN                            R38 25
      210 LOADN                            R39 11
      211 LOADN                            R40 4
      212 SETLIST                          R37 R38 3 [1]
      214 SETTABLEKS                       R37 R36 K61 ["lastUpdated"]
      216 CALL                             R35 1 1
      217 GETIMPORT                        R36 K51 [table.freeze]
      219 DUPTABLE                         R37 K75 [{["eventName"] = "CAPUserFeedbackThumbsUp", ["backends"], ["description"] = "User feedback thumbs up event with message context.", ["lastUpdated"]}]
      220 SETTABLEKS                       R32 R37 K58 ["backends"]
      222 NEWTABLE                         R38 0 3
      224 LOADN                            R39 25
      225 LOADN                            R40 7
      226 LOADN                            R41 25
      227 SETLIST                          R38 R39 3 [1]
      229 SETTABLEKS                       R38 R37 K61 ["lastUpdated"]
      231 CALL                             R36 1 1
      232 GETIMPORT                        R37 K51 [table.freeze]
      234 DUPTABLE                         R38 K78 [{["eventName"] = "CAPUserFeedbackThumbsDown", ["backends"], ["description"] = "User feedback thumbs down event with message context.", ["lastUpdated"]}]
      235 SETTABLEKS                       R32 R38 K58 ["backends"]
      237 NEWTABLE                         R39 0 3
      239 LOADN                            R40 25
      240 LOADN                            R41 7
      241 LOADN                            R42 25
      242 SETLIST                          R39 R40 3 [1]
      244 SETTABLEKS                       R39 R38 K61 ["lastUpdated"]
      246 CALL                             R37 1 1
      247 GETIMPORT                        R38 K51 [table.freeze]
      249 DUPTABLE                         R39 K80 [{["eventName"], ["backends"], ["description"] = "Incrementing count of thumbs up events.", ["lastUpdated"]}]
      250 LOADK                            R40 K81 ["StudioAssistantThumbsUp"]
      251 SETTABLEKS                       R40 R39 K57 ["eventName"]
      253 NEWTABLE                         R40 0 1
      255 GETTABLEKS                       R41 R9 K52 ["Backends"]
      257 GETTABLEKS                       R41 R41 K64 ["RobloxTelemetryCounter"]
      259 SETLIST                          R40 R41 1 [1]
      261 SETTABLEKS                       R40 R39 K58 ["backends"]
      263 NEWTABLE                         R40 0 3
      265 LOADN                            R41 25
      266 LOADN                            R42 7
      267 LOADN                            R43 21
      268 SETLIST                          R40 R41 3 [1]
      270 SETTABLEKS                       R40 R39 K61 ["lastUpdated"]
      272 CALL                             R38 1 1
      273 GETIMPORT                        R39 K51 [table.freeze]
      275 DUPTABLE                         R40 K83 [{["eventName"], ["backends"], ["description"] = "Incrementing count of thumbs down events.", ["lastUpdated"]}]
      276 LOADK                            R41 K84 ["StudioAssistantThumbsDown"]
      277 SETTABLEKS                       R41 R40 K57 ["eventName"]
      279 NEWTABLE                         R41 0 1
      281 GETTABLEKS                       R42 R9 K52 ["Backends"]
      283 GETTABLEKS                       R42 R42 K64 ["RobloxTelemetryCounter"]
      285 SETLIST                          R41 R42 1 [1]
      287 SETTABLEKS                       R41 R40 K58 ["backends"]
      289 NEWTABLE                         R41 0 3
      291 LOADN                            R42 25
      292 LOADN                            R43 7
      293 LOADN                            R44 21
      294 SETLIST                          R41 R42 3 [1]
      296 SETTABLEKS                       R41 R40 K61 ["lastUpdated"]
      298 CALL                             R39 1 1
      299 GETIMPORT                        R40 K51 [table.freeze]
      301 DUPTABLE                         R41 K86 [{["eventName"], ["backends"], ["description"] = "Initial response latency, in seconds. Time between making initial HTTP request and receiving first SignalR message.", ["lastUpdated"]}]
      302 LOADK                            R42 K87 ["StudioAssistantInitialResponseLatency"]
      303 SETTABLEKS                       R42 R41 K57 ["eventName"]
      305 NEWTABLE                         R42 0 1
      307 GETTABLEKS                       R43 R9 K52 ["Backends"]
      309 GETTABLEKS                       R43 R43 K88 ["RobloxTelemetryStat"]
      311 SETLIST                          R42 R43 1 [1]
      313 SETTABLEKS                       R42 R41 K58 ["backends"]
      315 NEWTABLE                         R42 0 3
      317 LOADN                            R43 25
      318 LOADN                            R44 7
      319 LOADN                            R45 21
      320 SETLIST                          R42 R43 3 [1]
      322 SETTABLEKS                       R42 R41 K61 ["lastUpdated"]
      324 CALL                             R40 1 1
      325 GETIMPORT                        R41 K51 [table.freeze]
      327 DUPTABLE                         R42 K90 [{["eventName"], ["backends"], ["description"] = "Count of LLM stream notification gaps that were skipped.", ["lastUpdated"]}]
      328 LOADK                            R43 K91 ["StudioAssistantNotificationGapSkippedCount"]
      329 SETTABLEKS                       R43 R42 K57 ["eventName"]
      331 NEWTABLE                         R43 0 1
      333 GETTABLEKS                       R44 R9 K52 ["Backends"]
      335 GETTABLEKS                       R44 R44 K64 ["RobloxTelemetryCounter"]
      337 SETLIST                          R43 R44 1 [1]
      339 SETTABLEKS                       R43 R42 K58 ["backends"]
      341 NEWTABLE                         R43 0 3
      343 LOADN                            R44 26
      344 LOADN                            R45 10
      345 LOADN                            R46 5
      346 SETLIST                          R43 R44 3 [1]
      348 SETTABLEKS                       R43 R42 K61 ["lastUpdated"]
      350 CALL                             R41 1 1
      351 GETIMPORT                        R42 K51 [table.freeze]
      353 DUPTABLE                         R43 K93 [{["eventName"], ["backends"], ["description"] = "Count of remote ACP session/load catch-ups, by trigger reason and whether they delivered missed session updates.", ["lastUpdated"]}]
      354 LOADK                            R44 K94 ["StudioAssistantSessionCatchUpCount"]
      355 SETTABLEKS                       R44 R43 K57 ["eventName"]
      357 NEWTABLE                         R44 0 1
      359 GETTABLEKS                       R45 R9 K52 ["Backends"]
      361 GETTABLEKS                       R45 R45 K64 ["RobloxTelemetryCounter"]
      363 SETLIST                          R44 R45 1 [1]
      365 SETTABLEKS                       R44 R43 K58 ["backends"]
      367 NEWTABLE                         R44 0 3
      369 LOADN                            R45 26
      370 LOADN                            R46 12
      371 LOADN                            R47 4
      372 SETLIST                          R44 R45 3 [1]
      374 SETTABLEKS                       R44 R43 K61 ["lastUpdated"]
      376 CALL                             R42 1 1
      377 GETIMPORT                        R43 K51 [table.freeze]
      379 DUPTABLE                         R44 K96 [{["eventName"], ["backends"], ["description"] = "User request journey duration in seconds. Time between sending first message to request ended.", ["lastUpdated"]}]
      380 LOADK                            R45 K97 ["StudioAssistantRequestJourney"]
      381 SETTABLEKS                       R45 R44 K57 ["eventName"]
      383 NEWTABLE                         R45 0 1
      385 GETTABLEKS                       R46 R9 K52 ["Backends"]
      387 GETTABLEKS                       R46 R46 K88 ["RobloxTelemetryStat"]
      389 SETLIST                          R45 R46 1 [1]
      391 SETTABLEKS                       R45 R44 K58 ["backends"]
      393 NEWTABLE                         R45 0 3
      395 LOADN                            R46 25
      396 LOADN                            R47 10
      397 LOADN                            R48 22
      398 SETLIST                          R45 R46 3 [1]
      400 SETTABLEKS                       R45 R44 K61 ["lastUpdated"]
      402 CALL                             R43 1 1
      403 GETIMPORT                        R44 K51 [table.freeze]
      405 DUPTABLE                         R45 K100 [{["eventName"] = "CAPRequestJourney", ["backends"], ["description"] = "User request journey detail.", ["lastUpdated"]}]
      406 SETTABLEKS                       R32 R45 K58 ["backends"]
      408 NEWTABLE                         R46 0 3
      410 LOADN                            R47 25
      411 LOADN                            R48 11
      412 LOADN                            R49 1
      413 SETLIST                          R46 R47 3 [1]
      415 SETTABLEKS                       R46 R45 K61 ["lastUpdated"]
      417 CALL                             R44 1 1
      418 GETIMPORT                        R45 K51 [table.freeze]
      420 DUPTABLE                         R46 K102 [{["eventName"], ["backends"], ["description"] = "Incrementing count of error events with error type attached.", ["lastUpdated"]}]
      421 LOADK                            R47 K103 ["StudioAssistantErrorEvent"]
      422 SETTABLEKS                       R47 R46 K57 ["eventName"]
      424 NEWTABLE                         R47 0 1
      426 GETTABLEKS                       R48 R9 K52 ["Backends"]
      428 GETTABLEKS                       R48 R48 K64 ["RobloxTelemetryCounter"]
      430 SETLIST                          R47 R48 1 [1]
      432 SETTABLEKS                       R47 R46 K58 ["backends"]
      434 NEWTABLE                         R47 0 3
      436 LOADN                            R48 25
      437 LOADN                            R49 7
      438 LOADN                            R50 21
      439 SETLIST                          R47 R48 3 [1]
      441 SETTABLEKS                       R47 R46 K61 ["lastUpdated"]
      443 CALL                             R45 1 1
      444 GETIMPORT                        R46 K51 [table.freeze]
      446 DUPTABLE                         R47 K106 [{["eventName"] = "CAPErrorEvent", ["backends"], ["description"] = "Assistant error detail.", ["lastUpdated"]}]
      447 SETTABLEKS                       R32 R47 K58 ["backends"]
      449 NEWTABLE                         R48 0 3
      451 LOADN                            R49 26
      452 LOADN                            R50 7
      453 LOADN                            R51 26
      454 SETLIST                          R48 R49 3 [1]
      456 SETTABLEKS                       R48 R47 K61 ["lastUpdated"]
      458 CALL                             R46 1 1
      459 GETIMPORT                        R47 K51 [table.freeze]
      461 DUPTABLE                         R48 K108 [{["eventName"], ["backends"], ["description"] = "Collection of markdown error events, with markdown attached.", ["throttlingPercentage"], ["lastUpdated"]}]
      462 LOADK                            R49 K109 ["StudioAssistantMarkdownError"]
      463 SETTABLEKS                       R49 R48 K57 ["eventName"]
      465 NEWTABLE                         R49 0 1
      467 GETTABLEKS                       R50 R9 K52 ["Backends"]
      469 GETTABLEKS                       R50 R50 K56 ["Points"]
      471 SETLIST                          R49 R50 1 [1]
      473 SETTABLEKS                       R49 R48 K58 ["backends"]
      475 GETTABLEKS                       R49 R7 K110 ["FIntMarkdownErrorEventThrottlingHundredthPercent"]
      477 SETTABLEKS                       R49 R48 K67 ["throttlingPercentage"]
      479 NEWTABLE                         R49 0 3
      481 LOADN                            R50 25
      482 LOADN                            R51 7
      483 LOADN                            R52 21
      484 SETLIST                          R49 R50 3 [1]
      486 SETTABLEKS                       R49 R48 K61 ["lastUpdated"]
      488 CALL                             R47 1 1
      489 GETIMPORT                        R48 K51 [table.freeze]
      491 DUPTABLE                         R49 K113 [{["eventName"] = "CAPMessageResubmitted", ["backends"], ["description"] = "User message retry/resubmit event with request ID.", ["lastUpdated"]}]
      492 SETTABLEKS                       R32 R49 K58 ["backends"]
      494 NEWTABLE                         R50 0 3
      496 LOADN                            R51 25
      497 LOADN                            R52 8
      498 LOADN                            R53 7
      499 SETLIST                          R50 R51 3 [1]
      501 SETTABLEKS                       R50 R49 K61 ["lastUpdated"]
      503 CALL                             R48 1 1
      504 GETIMPORT                        R49 K51 [table.freeze]
      506 DUPTABLE                         R50 K116 [{["eventName"] = "CAPStopGeneration", ["backends"], ["description"] = "User stop generation event with request ID.", ["lastUpdated"]}]
      507 SETTABLEKS                       R32 R50 K58 ["backends"]
      509 NEWTABLE                         R51 0 3
      511 LOADN                            R52 25
      512 LOADN                            R53 8
      513 LOADN                            R54 7
      514 SETLIST                          R51 R52 3 [1]
      516 SETTABLEKS                       R51 R50 K61 ["lastUpdated"]
      518 CALL                             R49 1 1
      519 GETIMPORT                        R50 K51 [table.freeze]
      521 DUPTABLE                         R51 K119 [{["eventName"] = "CAPToolEnded", ["backends"], ["description"] = "Tool invocation ended event with request ID and tool name", ["lastUpdated"]}]
      522 SETTABLEKS                       R32 R51 K58 ["backends"]
      524 NEWTABLE                         R52 0 3
      526 LOADN                            R53 25
      527 LOADN                            R54 7
      528 LOADN                            R55 21
      529 SETLIST                          R52 R53 3 [1]
      531 SETTABLEKS                       R52 R51 K61 ["lastUpdated"]
      533 CALL                             R50 1 1
      534 GETIMPORT                        R51 K51 [table.freeze]
      536 DUPTABLE                         R52 K122 [{["eventName"] = "StudioAssistantToolEndedCount", ["backends"], ["description"] = "Count of completed tool invocations.", ["lastUpdated"]}]
      537 NEWTABLE                         R53 0 1
      539 GETTABLEKS                       R54 R9 K52 ["Backends"]
      541 GETTABLEKS                       R54 R54 K64 ["RobloxTelemetryCounter"]
      543 SETLIST                          R53 R54 1 [1]
      545 SETTABLEKS                       R53 R52 K58 ["backends"]
      547 NEWTABLE                         R53 0 3
      549 LOADN                            R54 26
      550 LOADN                            R55 7
      551 LOADN                            R56 24
      552 SETLIST                          R53 R54 3 [1]
      554 SETTABLEKS                       R53 R52 K61 ["lastUpdated"]
      556 CALL                             R51 1 1
      557 GETIMPORT                        R52 K51 [table.freeze]
      559 DUPTABLE                         R53 K125 [{["eventName"] = "CAPToolStarted", ["backends"], ["description"] = "Tool invocation started event with request ID and tool name.", ["lastUpdated"]}]
      560 SETTABLEKS                       R32 R53 K58 ["backends"]
      562 NEWTABLE                         R54 0 3
      564 LOADN                            R55 25
      565 LOADN                            R56 8
      566 LOADN                            R57 7
      567 SETLIST                          R54 R55 3 [1]
      569 SETTABLEKS                       R54 R53 K61 ["lastUpdated"]
      571 CALL                             R52 1 1
      572 GETIMPORT                        R53 K51 [table.freeze]
      574 DUPTABLE                         R54 K128 [{["eventName"] = "StudioAssistantToolStartedCount", ["backends"], ["description"] = "Count of started tool invocations.", ["lastUpdated"]}]
      575 NEWTABLE                         R55 0 1
      577 GETTABLEKS                       R56 R9 K52 ["Backends"]
      579 GETTABLEKS                       R56 R56 K64 ["RobloxTelemetryCounter"]
      581 SETLIST                          R55 R56 1 [1]
      583 SETTABLEKS                       R55 R54 K58 ["backends"]
      585 NEWTABLE                         R55 0 3
      587 LOADN                            R56 26
      588 LOADN                            R57 7
      589 LOADN                            R58 24
      590 SETLIST                          R55 R56 3 [1]
      592 SETTABLEKS                       R55 R54 K61 ["lastUpdated"]
      594 CALL                             R53 1 1
      595 GETIMPORT                        R54 K51 [table.freeze]
      597 DUPTABLE                         R55 K131 [{["eventName"] = "StudioAssistantFailedToolInvocation", ["backends"], ["description"] = "Tool invocation failed before local execution began.", ["lastUpdated"]}]
      598 SETTABLEKS                       R32 R55 K58 ["backends"]
      600 NEWTABLE                         R56 0 3
      602 LOADN                            R57 26
      603 LOADN                            R58 7
      604 LOADN                            R59 24
      605 SETLIST                          R56 R57 3 [1]
      607 SETTABLEKS                       R56 R55 K61 ["lastUpdated"]
      609 CALL                             R54 1 1
      610 GETIMPORT                        R55 K51 [table.freeze]
      612 DUPTABLE                         R56 K134 [{["eventName"] = "StudioAssistantFailedToolInvocationCount", ["backends"], ["description"] = "Count of tool invocations that failed before local execution began.", ["lastUpdated"]}]
      613 NEWTABLE                         R57 0 1
      615 GETTABLEKS                       R58 R9 K52 ["Backends"]
      617 GETTABLEKS                       R58 R58 K64 ["RobloxTelemetryCounter"]
      619 SETLIST                          R57 R58 1 [1]
      621 SETTABLEKS                       R57 R56 K58 ["backends"]
      623 NEWTABLE                         R57 0 3
      625 LOADN                            R58 26
      626 LOADN                            R59 7
      627 LOADN                            R60 24
      628 SETLIST                          R57 R58 3 [1]
      630 SETTABLEKS                       R57 R56 K61 ["lastUpdated"]
      632 CALL                             R55 1 1
      633 GETIMPORT                        R56 K51 [table.freeze]
      635 DUPTABLE                         R57 K137 [{["eventName"] = "CAPToolConfirmationShown", ["backends"], ["description"] = "Tool confirmation dialog shown event with request ID, tool name, and warning message.", ["lastUpdated"]}]
      636 SETTABLEKS                       R32 R57 K58 ["backends"]
      638 NEWTABLE                         R58 0 3
      640 LOADN                            R59 25
      641 LOADN                            R60 9
      642 LOADN                            R61 19
      643 SETLIST                          R58 R59 3 [1]
      645 SETTABLEKS                       R58 R57 K61 ["lastUpdated"]
      647 CALL                             R56 1 1
      648 GETIMPORT                        R57 K51 [table.freeze]
      650 DUPTABLE                         R58 K140 [{["eventName"] = "CAPToolConfirmationResult", ["backends"], ["description"] = "Tool confirmation dialog result event with request ID and user choice.", ["lastUpdated"]}]
      651 SETTABLEKS                       R32 R58 K58 ["backends"]
      653 NEWTABLE                         R59 0 3
      655 LOADN                            R60 25
      656 LOADN                            R61 9
      657 LOADN                            R62 19
      658 SETLIST                          R59 R60 3 [1]
      660 SETTABLEKS                       R59 R58 K61 ["lastUpdated"]
      662 CALL                             R57 1 1
      663 GETIMPORT                        R58 K51 [table.freeze]
      665 DUPTABLE                         R59 K143 [{["eventName"] = "CAPExternalAPIError", ["backends"], ["description"] = "External LLM API error event with request ID, model, and HTTP status code.", ["lastUpdated"]}]
      666 SETTABLEKS                       R32 R59 K58 ["backends"]
      668 NEWTABLE                         R60 0 3
      670 LOADN                            R61 25
      671 LOADN                            R62 12
      672 LOADN                            R63 16
      673 SETLIST                          R60 R61 3 [1]
      675 SETTABLEKS                       R60 R59 K61 ["lastUpdated"]
      677 CALL                             R58 1 1
      678 GETIMPORT                        R59 K51 [table.freeze]
      680 DUPTABLE                         R60 K146 [{["eventName"] = "CAPMeshGenActivated", ["backends"], ["description"] = "Count of MeshGen tool activations.", ["lastUpdated"]}]
      681 NEWTABLE                         R61 0 1
      683 GETTABLEKS                       R62 R9 K52 ["Backends"]
      685 GETTABLEKS                       R62 R62 K64 ["RobloxTelemetryCounter"]
      687 SETLIST                          R61 R62 1 [1]
      689 SETTABLEKS                       R61 R60 K58 ["backends"]
      691 NEWTABLE                         R61 0 3
      693 LOADN                            R62 26
      694 LOADN                            R63 2
      695 LOADN                            R64 6
      696 SETLIST                          R61 R62 3 [1]
      698 SETTABLEKS                       R61 R60 K61 ["lastUpdated"]
      700 CALL                             R59 1 1
      701 GETIMPORT                        R60 K51 [table.freeze]
      703 DUPTABLE                         R61 K149 [{["eventName"] = "CAPMeshGenCompletedSuccess", ["backends"], ["description"] = "Count of successful MeshGen completions.", ["lastUpdated"]}]
      704 NEWTABLE                         R62 0 1
      706 GETTABLEKS                       R63 R9 K52 ["Backends"]
      708 GETTABLEKS                       R63 R63 K64 ["RobloxTelemetryCounter"]
      710 SETLIST                          R62 R63 1 [1]
      712 SETTABLEKS                       R62 R61 K58 ["backends"]
      714 NEWTABLE                         R62 0 3
      716 LOADN                            R63 26
      717 LOADN                            R64 2
      718 LOADN                            R65 6
      719 SETLIST                          R62 R63 3 [1]
      721 SETTABLEKS                       R62 R61 K61 ["lastUpdated"]
      723 CALL                             R60 1 1
      724 GETIMPORT                        R61 K51 [table.freeze]
      726 DUPTABLE                         R62 K152 [{["eventName"] = "CAPMeshGenCompletedFailure", ["backends"], ["description"] = "Count of failed MeshGen completions.", ["lastUpdated"]}]
      727 NEWTABLE                         R63 0 1
      729 GETTABLEKS                       R64 R9 K52 ["Backends"]
      731 GETTABLEKS                       R64 R64 K64 ["RobloxTelemetryCounter"]
      733 SETLIST                          R63 R64 1 [1]
      735 SETTABLEKS                       R63 R62 K58 ["backends"]
      737 NEWTABLE                         R63 0 3
      739 LOADN                            R64 26
      740 LOADN                            R65 2
      741 LOADN                            R66 6
      742 SETLIST                          R63 R64 3 [1]
      744 SETTABLEKS                       R63 R62 K61 ["lastUpdated"]
      746 CALL                             R61 1 1
      747 GETIMPORT                        R62 K51 [table.freeze]
      749 DUPTABLE                         R63 K155 [{["eventName"] = "CAPMeshGenCompleted", ["backends"], ["description"] = "MeshGen generation completed event with details.", ["lastUpdated"]}]
      750 SETTABLEKS                       R32 R63 K58 ["backends"]
      752 NEWTABLE                         R64 0 3
      754 LOADN                            R65 26
      755 LOADN                            R66 2
      756 LOADN                            R67 6
      757 SETLIST                          R64 R65 3 [1]
      759 SETTABLEKS                       R64 R63 K61 ["lastUpdated"]
      761 CALL                             R62 1 1
      762 GETIMPORT                        R63 K51 [table.freeze]
      764 DUPTABLE                         R64 K158 [{["eventName"] = "CAPMeshGenPublishedAssetsSuccess", ["backends"], ["description"] = "Count of successful MeshGen asset publications.", ["lastUpdated"]}]
      765 NEWTABLE                         R65 0 1
      767 GETTABLEKS                       R66 R9 K52 ["Backends"]
      769 GETTABLEKS                       R66 R66 K64 ["RobloxTelemetryCounter"]
      771 SETLIST                          R65 R66 1 [1]
      773 SETTABLEKS                       R65 R64 K58 ["backends"]
      775 NEWTABLE                         R65 0 3
      777 LOADN                            R66 26
      778 LOADN                            R67 2
      779 LOADN                            R68 6
      780 SETLIST                          R65 R66 3 [1]
      782 SETTABLEKS                       R65 R64 K61 ["lastUpdated"]
      784 CALL                             R63 1 1
      785 GETIMPORT                        R64 K51 [table.freeze]
      787 DUPTABLE                         R65 K161 [{["eventName"] = "CAPMeshGenPublishedAssetsFailure", ["backends"], ["description"] = "Count of failed MeshGen asset publications.", ["lastUpdated"]}]
      788 NEWTABLE                         R66 0 1
      790 GETTABLEKS                       R67 R9 K52 ["Backends"]
      792 GETTABLEKS                       R67 R67 K64 ["RobloxTelemetryCounter"]
      794 SETLIST                          R66 R67 1 [1]
      796 SETTABLEKS                       R66 R65 K58 ["backends"]
      798 NEWTABLE                         R66 0 3
      800 LOADN                            R67 26
      801 LOADN                            R68 2
      802 LOADN                            R69 6
      803 SETLIST                          R66 R67 3 [1]
      805 SETTABLEKS                       R66 R65 K61 ["lastUpdated"]
      807 CALL                             R64 1 1
      808 GETIMPORT                        R65 K51 [table.freeze]
      810 DUPTABLE                         R66 K164 [{["eventName"] = "CAPMeshGenPublishedAssets", ["backends"], ["description"] = "MeshGen assets published event with details.", ["lastUpdated"]}]
      811 SETTABLEKS                       R32 R66 K58 ["backends"]
      813 NEWTABLE                         R67 0 3
      815 LOADN                            R68 26
      816 LOADN                            R69 2
      817 LOADN                            R70 6
      818 SETLIST                          R67 R68 3 [1]
      820 SETTABLEKS                       R67 R66 K61 ["lastUpdated"]
      822 CALL                             R65 1 1
      823 GETIMPORT                        R66 K51 [table.freeze]
      825 DUPTABLE                         R67 K167 [{["eventName"] = "CAPMeshGenMeshInsertedSuccess", ["backends"], ["description"] = "Count of successful MeshGen mesh insertions.", ["lastUpdated"]}]
      826 NEWTABLE                         R68 0 1
      828 GETTABLEKS                       R69 R9 K52 ["Backends"]
      830 GETTABLEKS                       R69 R69 K64 ["RobloxTelemetryCounter"]
      832 SETLIST                          R68 R69 1 [1]
      834 SETTABLEKS                       R68 R67 K58 ["backends"]
      836 NEWTABLE                         R68 0 3
      838 LOADN                            R69 26
      839 LOADN                            R70 2
      840 LOADN                            R71 6
      841 SETLIST                          R68 R69 3 [1]
      843 SETTABLEKS                       R68 R67 K61 ["lastUpdated"]
      845 CALL                             R66 1 1
      846 GETIMPORT                        R67 K51 [table.freeze]
      848 DUPTABLE                         R68 K170 [{["eventName"] = "CAPMeshGenMeshInsertedFailure", ["backends"], ["description"] = "Count of failed MeshGen mesh insertions.", ["lastUpdated"]}]
      849 NEWTABLE                         R69 0 1
      851 GETTABLEKS                       R70 R9 K52 ["Backends"]
      853 GETTABLEKS                       R70 R70 K64 ["RobloxTelemetryCounter"]
      855 SETLIST                          R69 R70 1 [1]
      857 SETTABLEKS                       R69 R68 K58 ["backends"]
      859 NEWTABLE                         R69 0 3
      861 LOADN                            R70 26
      862 LOADN                            R71 2
      863 LOADN                            R72 6
      864 SETLIST                          R69 R70 3 [1]
      866 SETTABLEKS                       R69 R68 K61 ["lastUpdated"]
      868 CALL                             R67 1 1
      869 GETIMPORT                        R68 K51 [table.freeze]
      871 DUPTABLE                         R69 K173 [{["eventName"] = "CAPMeshGenMeshInserted", ["backends"], ["description"] = "MeshGen mesh inserted event with details.", ["lastUpdated"]}]
      872 SETTABLEKS                       R32 R69 K58 ["backends"]
      874 NEWTABLE                         R70 0 3
      876 LOADN                            R71 26
      877 LOADN                            R72 2
      878 LOADN                            R73 6
      879 SETLIST                          R70 R71 3 [1]
      881 SETTABLEKS                       R70 R69 K61 ["lastUpdated"]
      883 CALL                             R68 1 1
      884 GETIMPORT                        R69 K51 [table.freeze]
      886 DUPTABLE                         R70 K175 [{["eventName"], ["backends"], ["description"] = "Count of PrimitiveGen completions with success status.", ["lastUpdated"]}]
      887 LOADK                            R71 K176 ["StudioAssistantPrimitiveGenCompletedCount"]
      888 SETTABLEKS                       R71 R70 K57 ["eventName"]
      890 NEWTABLE                         R71 0 1
      892 GETTABLEKS                       R72 R9 K52 ["Backends"]
      894 GETTABLEKS                       R72 R72 K64 ["RobloxTelemetryCounter"]
      896 SETLIST                          R71 R72 1 [1]
      898 SETTABLEKS                       R71 R70 K58 ["backends"]
      900 NEWTABLE                         R71 0 3
      902 LOADN                            R72 26
      903 LOADN                            R73 3
      904 LOADN                            R74 12
      905 SETLIST                          R71 R72 3 [1]
      907 SETTABLEKS                       R71 R70 K61 ["lastUpdated"]
      909 CALL                             R69 1 1
      910 GETIMPORT                        R70 K51 [table.freeze]
      912 DUPTABLE                         R71 K178 [{["eventName"], ["backends"], ["description"] = "PrimitiveGen completion event with generation, prompt, render latency, and dependency details.", ["lastUpdated"]}]
      913 LOADK                            R72 K179 ["StudioAssistantPrimitiveGenCompleted"]
      914 SETTABLEKS                       R72 R71 K57 ["eventName"]
      916 SETTABLEKS                       R32 R71 K58 ["backends"]
      918 NEWTABLE                         R72 0 3
      920 LOADN                            R73 26
      921 LOADN                            R74 3
      922 LOADN                            R75 12
      923 SETLIST                          R72 R73 3 [1]
      925 SETTABLEKS                       R72 R71 K61 ["lastUpdated"]
      927 CALL                             R70 1 1
      928 GETIMPORT                        R71 K51 [table.freeze]
      930 DUPTABLE                         R72 K181 [{["eventName"], ["backends"], ["description"] = "MCP `auto_setup_avatar` tool call started.", ["lastUpdated"]}]
      931 LOADK                            R73 K182 ["StudioAssistantAvatarAutoSetupRequested"]
      932 SETTABLEKS                       R73 R72 K57 ["eventName"]
      934 SETTABLEKS                       R32 R72 K58 ["backends"]
      936 NEWTABLE                         R73 0 3
      938 LOADN                            R74 26
      939 LOADN                            R75 7
      940 LOADN                            R76 22
      941 SETLIST                          R73 R74 3 [1]
      943 SETTABLEKS                       R73 R72 K61 ["lastUpdated"]
      945 CALL                             R71 1 1
      946 GETIMPORT                        R72 K51 [table.freeze]
      948 DUPTABLE                         R73 K184 [{["eventName"], ["backends"], ["description"] = "Auto-setup options used for an MCP `auto_setup_avatar` call.", ["lastUpdated"]}]
      949 LOADK                            R74 K185 ["StudioAssistantAvatarAutoSetupOptions"]
      950 SETTABLEKS                       R74 R73 K57 ["eventName"]
      952 SETTABLEKS                       R32 R73 K58 ["backends"]
      954 NEWTABLE                         R74 0 3
      956 LOADN                            R75 26
      957 LOADN                            R76 7
      958 LOADN                            R77 22
      959 SETLIST                          R74 R75 3 [1]
      961 SETTABLEKS                       R74 R73 K61 ["lastUpdated"]
      963 CALL                             R72 1 1
      964 GETIMPORT                        R73 K51 [table.freeze]
      966 DUPTABLE                         R74 K187 [{["eventName"], ["backends"], ["description"] = "Engine assigned a job id to an MCP `auto_setup_avatar` call.", ["lastUpdated"]}]
      967 LOADK                            R75 K188 ["StudioAssistantAvatarAutoSetupJobInitialized"]
      968 SETTABLEKS                       R75 R74 K57 ["eventName"]
      970 SETTABLEKS                       R32 R74 K58 ["backends"]
      972 NEWTABLE                         R75 0 3
      974 LOADN                            R76 26
      975 LOADN                            R77 7
      976 LOADN                            R78 22
      977 SETLIST                          R75 R76 3 [1]
      979 SETTABLEKS                       R75 R74 K61 ["lastUpdated"]
      981 CALL                             R73 1 1
      982 GETIMPORT                        R74 K51 [table.freeze]
      984 DUPTABLE                         R75 K190 [{["eventName"], ["backends"], ["description"] = "MCP `auto_setup_avatar` tool call completed successfully.", ["lastUpdated"]}]
      985 LOADK                            R76 K191 ["StudioAssistantAvatarAutoSetupFinish"]
      986 SETTABLEKS                       R76 R75 K57 ["eventName"]
      988 SETTABLEKS                       R32 R75 K58 ["backends"]
      990 NEWTABLE                         R76 0 3
      992 LOADN                            R77 26
      993 LOADN                            R78 7
      994 LOADN                            R79 22
      995 SETLIST                          R76 R77 3 [1]
      997 SETTABLEKS                       R76 R75 K61 ["lastUpdated"]
      999 CALL                             R74 1 1
     1000 GETIMPORT                        R75 K51 [table.freeze]
     1002 DUPTABLE                         R76 K193 [{["eventName"], ["backends"], ["description"] = "MCP `auto_setup_avatar` tool call failed before returning a model.", ["lastUpdated"]}]
     1003 LOADK                            R77 K194 ["StudioAssistantAvatarAutoSetupFailure"]
     1004 SETTABLEKS                       R77 R76 K57 ["eventName"]
     1006 SETTABLEKS                       R32 R76 K58 ["backends"]
     1008 NEWTABLE                         R77 0 3
     1010 LOADN                            R78 26
     1011 LOADN                            R79 7
     1012 LOADN                            R80 22
     1013 SETLIST                          R77 R78 3 [1]
     1015 SETTABLEKS                       R77 R76 K61 ["lastUpdated"]
     1017 CALL                             R75 1 1
     1018 GETIMPORT                        R76 K51 [table.freeze]
     1020 DUPTABLE                         R77 K196 [{["eventName"], ["backends"], ["description"] = "Count of successful MCP `auto_setup_avatar` tool calls.", ["lastUpdated"]}]
     1021 LOADK                            R78 K197 ["StudioAssistantAvatarAutoSetupFinishCount"]
     1022 SETTABLEKS                       R78 R77 K57 ["eventName"]
     1024 NEWTABLE                         R78 0 1
     1026 GETTABLEKS                       R79 R9 K52 ["Backends"]
     1028 GETTABLEKS                       R79 R79 K64 ["RobloxTelemetryCounter"]
     1030 SETLIST                          R78 R79 1 [1]
     1032 SETTABLEKS                       R78 R77 K58 ["backends"]
     1034 NEWTABLE                         R78 0 3
     1036 LOADN                            R79 26
     1037 LOADN                            R80 7
     1038 LOADN                            R81 29
     1039 SETLIST                          R78 R79 3 [1]
     1041 SETTABLEKS                       R78 R77 K61 ["lastUpdated"]
     1043 CALL                             R76 1 1
     1044 GETIMPORT                        R77 K51 [table.freeze]
     1046 DUPTABLE                         R78 K199 [{["eventName"], ["backends"], ["description"] = "Count of failed MCP `auto_setup_avatar` tool calls.", ["lastUpdated"]}]
     1047 LOADK                            R79 K200 ["StudioAssistantAvatarAutoSetupFailureCount"]
     1048 SETTABLEKS                       R79 R78 K57 ["eventName"]
     1050 NEWTABLE                         R79 0 1
     1052 GETTABLEKS                       R80 R9 K52 ["Backends"]
     1054 GETTABLEKS                       R80 R80 K64 ["RobloxTelemetryCounter"]
     1056 SETLIST                          R79 R80 1 [1]
     1058 SETTABLEKS                       R79 R78 K58 ["backends"]
     1060 NEWTABLE                         R79 0 3
     1062 LOADN                            R80 26
     1063 LOADN                            R81 7
     1064 LOADN                            R82 29
     1065 SETLIST                          R79 R80 3 [1]
     1067 SETTABLEKS                       R79 R78 K61 ["lastUpdated"]
     1069 CALL                             R77 1 1
     1070 GETIMPORT                        R78 K51 [table.freeze]
     1072 DUPTABLE                         R79 K202 [{["eventName"], ["backends"], ["description"] = "Count of user clicks on the 'refresh' button of the suggest-segmentation row, labelled by modelFlow and inputFormat.", ["lastUpdated"]}]
     1073 LOADK                            R80 K203 ["StudioAssistantGen3DSegmentationRefresh"]
     1074 SETTABLEKS                       R80 R79 K57 ["eventName"]
     1076 NEWTABLE                         R80 0 1
     1078 GETTABLEKS                       R81 R9 K52 ["Backends"]
     1080 GETTABLEKS                       R81 R81 K64 ["RobloxTelemetryCounter"]
     1082 SETLIST                          R80 R81 1 [1]
     1084 SETTABLEKS                       R80 R79 K58 ["backends"]
     1086 NEWTABLE                         R80 0 3
     1088 LOADN                            R81 26
     1089 LOADN                            R82 6
     1090 LOADN                            R83 9
     1091 SETLIST                          R80 R81 3 [1]
     1093 SETTABLEKS                       R80 R79 K61 ["lastUpdated"]
     1095 CALL                             R78 1 1
     1096 GETIMPORT                        R79 K51 [table.freeze]
     1098 DUPTABLE                         R80 K205 [{["eventName"], ["backends"], ["description"] = "Fired when a tagged AI-generated instance is destroyed within the current Studio session. Join with the inserted event on generationId to compute % deleted within session.", ["lastUpdated"]}]
     1099 LOADK                            R81 K206 ["StudioAssistantGen3DInstanceDeleted"]
     1100 SETTABLEKS                       R81 R80 K57 ["eventName"]
     1102 SETTABLEKS                       R32 R80 K58 ["backends"]
     1104 NEWTABLE                         R81 0 3
     1106 LOADN                            R82 26
     1107 LOADN                            R83 6
     1108 LOADN                            R84 9
     1109 SETLIST                          R81 R82 3 [1]
     1111 SETTABLEKS                       R81 R80 K61 ["lastUpdated"]
     1113 CALL                             R79 1 1
     1114 GETIMPORT                        R80 K51 [table.freeze]
     1116 DUPTABLE                         R81 K208 [{["eventName"], ["backends"], ["description"] = "Fired once per image-preview batch (MeshGen/PrimitiveGen picker) with the option ids shown to the user.", ["lastUpdated"]}]
     1117 LOADK                            R82 K209 ["StudioAssistantGen3DImageImpression"]
     1118 SETTABLEKS                       R82 R81 K57 ["eventName"]
     1120 SETTABLEKS                       R32 R81 K58 ["backends"]
     1122 NEWTABLE                         R82 0 3
     1124 LOADN                            R83 26
     1125 LOADN                            R84 7
     1126 LOADN                            R85 30
     1127 SETLIST                          R82 R83 3 [1]
     1129 SETTABLEKS                       R82 R81 K61 ["lastUpdated"]
     1131 CALL                             R80 1 1
     1132 GETIMPORT                        R81 K51 [table.freeze]
     1134 DUPTABLE                         R82 K211 [{["eventName"], ["backends"], ["description"] = "Count of image-preview picker actions (select/refresh/refine/back), labelled by action and modelFlow.", ["lastUpdated"]}]
     1135 LOADK                            R83 K212 ["StudioAssistantGen3DImageActionCount"]
     1136 SETTABLEKS                       R83 R82 K57 ["eventName"]
     1138 NEWTABLE                         R83 0 1
     1140 GETTABLEKS                       R84 R9 K52 ["Backends"]
     1142 GETTABLEKS                       R84 R84 K64 ["RobloxTelemetryCounter"]
     1144 SETLIST                          R83 R84 1 [1]
     1146 SETTABLEKS                       R83 R82 K58 ["backends"]
     1148 NEWTABLE                         R83 0 3
     1150 LOADN                            R84 26
     1151 LOADN                            R85 7
     1152 LOADN                            R86 30
     1153 SETLIST                          R83 R84 3 [1]
     1155 SETTABLEKS                       R83 R82 K61 ["lastUpdated"]
     1157 CALL                             R81 1 1
     1158 GETIMPORT                        R82 K51 [table.freeze]
     1160 DUPTABLE                         R83 K214 [{["eventName"], ["backends"], ["description"] = "Fired for each user action taken on the image-preview picker (MeshGen/PrimitiveGen).", ["lastUpdated"]}]
     1161 LOADK                            R84 K215 ["StudioAssistantGen3DImageAction"]
     1162 SETTABLEKS                       R84 R83 K57 ["eventName"]
     1164 SETTABLEKS                       R32 R83 K58 ["backends"]
     1166 NEWTABLE                         R84 0 3
     1168 LOADN                            R85 26
     1169 LOADN                            R86 7
     1170 LOADN                            R87 30
     1171 SETLIST                          R84 R85 3 [1]
     1173 SETTABLEKS                       R84 R83 K61 ["lastUpdated"]
     1175 CALL                             R82 1 1
     1176 GETIMPORT                        R83 K51 [table.freeze]
     1178 DUPTABLE                         R84 K217 [{["eventName"], ["backends"], ["description"] = "Fired per distinct generationId still tagged in the DataModel when a place publish starts. Shared across MeshGen, PrimitiveGen, TextureGen, SegmentMesh, LayoutGen, and future Gen3D-style tools. modelFlow is mesh, procedural, texture1 (rbx-texture-1), texture2 (rbx-texture-2), segment (SegmentMesh), or scene (LayoutGen).", ["lastUpdated"]}]
     1179 LOADK                            R85 K218 ["StudioAssistantGen3DAssetPublished"]
     1180 SETTABLEKS                       R85 R84 K57 ["eventName"]
     1182 SETTABLEKS                       R32 R84 K58 ["backends"]
     1184 NEWTABLE                         R85 0 3
     1186 LOADN                            R86 26
     1187 LOADN                            R87 10
     1188 LOADN                            R88 27
     1189 SETLIST                          R85 R86 3 [1]
     1191 SETTABLEKS                       R85 R84 K61 ["lastUpdated"]
     1193 CALL                             R83 1 1
     1194 GETIMPORT                        R84 K51 [table.freeze]
     1196 DUPTABLE                         R85 K220 [{["eventName"], ["backends"], ["description"] = "Count of AI-generated assets still present at publish time, labelled by modelFlow.", ["lastUpdated"]}]
     1197 LOADK                            R86 K221 ["StudioAssistantGen3DAssetPublishedCount"]
     1198 SETTABLEKS                       R86 R85 K57 ["eventName"]
     1200 NEWTABLE                         R86 0 1
     1202 GETTABLEKS                       R87 R9 K52 ["Backends"]
     1204 GETTABLEKS                       R87 R87 K64 ["RobloxTelemetryCounter"]
     1206 SETLIST                          R86 R87 1 [1]
     1208 SETTABLEKS                       R86 R85 K58 ["backends"]
     1210 NEWTABLE                         R86 0 3
     1212 LOADN                            R87 26
     1213 LOADN                            R88 10
     1214 LOADN                            R89 27
     1215 SETLIST                          R86 R87 3 [1]
     1217 SETTABLEKS                       R86 R85 K61 ["lastUpdated"]
     1219 CALL                             R84 1 1
     1220 GETIMPORT                        R85 K51 [table.freeze]
     1222 DUPTABLE                         R86 K223 [{["eventName"], ["backends"], ["description"] = "Fired once per texture generation request (success, failure, or cancel) with the model and camera source used.", ["lastUpdated"]}]
     1223 LOADK                            R87 K224 ["StudioAssistantGen3DTextureGenCompleted"]
     1224 SETTABLEKS                       R87 R86 K57 ["eventName"]
     1226 SETTABLEKS                       R32 R86 K58 ["backends"]
     1228 NEWTABLE                         R87 0 3
     1230 LOADN                            R88 26
     1231 LOADN                            R89 10
     1232 LOADN                            R90 1
     1233 SETLIST                          R87 R88 3 [1]
     1235 SETTABLEKS                       R87 R86 K61 ["lastUpdated"]
     1237 CALL                             R85 1 1
     1238 GETIMPORT                        R86 K51 [table.freeze]
     1240 DUPTABLE                         R87 K226 [{["eventName"], ["backends"], ["description"] = "Count of texture generation requests, labelled by success, failureReason, model, and cameraSource.", ["lastUpdated"]}]
     1241 LOADK                            R88 K227 ["StudioAssistantGen3DTextureGenCompletedCount"]
     1242 SETTABLEKS                       R88 R87 K57 ["eventName"]
     1244 NEWTABLE                         R88 0 1
     1246 GETTABLEKS                       R89 R9 K52 ["Backends"]
     1248 GETTABLEKS                       R89 R89 K64 ["RobloxTelemetryCounter"]
     1250 SETLIST                          R88 R89 1 [1]
     1252 SETTABLEKS                       R88 R87 K58 ["backends"]
     1254 NEWTABLE                         R88 0 3
     1256 LOADN                            R89 26
     1257 LOADN                            R90 10
     1258 LOADN                            R91 1
     1259 SETLIST                          R88 R89 3 [1]
     1261 SETTABLEKS                       R88 R87 K61 ["lastUpdated"]
     1263 CALL                             R86 1 1
     1264 GETIMPORT                        R87 K51 [table.freeze]
     1266 DUPTABLE                         R88 K229 [{["eventName"], ["backends"], ["description"] = "Fired once per scene generation request (success, failure, or cancel). requestId equals the tool call id for Assistant and MCP requests, jobId is the gateway job id, and requestSource is Assistant, MCP, or Gen3dPanel.", ["lastUpdated"]}]
     1267 LOADK                            R89 K230 ["StudioAssistantGen3DSceneGenCompleted"]
     1268 SETTABLEKS                       R89 R88 K57 ["eventName"]
     1270 SETTABLEKS                       R32 R88 K58 ["backends"]
     1272 NEWTABLE                         R89 0 3
     1274 LOADN                            R90 26
     1275 LOADN                            R91 11
     1276 LOADN                            R92 6
     1277 SETLIST                          R89 R90 3 [1]
     1279 SETTABLEKS                       R89 R88 K61 ["lastUpdated"]
     1281 CALL                             R87 1 1
     1282 GETIMPORT                        R88 K51 [table.freeze]
     1284 DUPTABLE                         R89 K232 [{["eventName"], ["backends"], ["description"] = "Count of scene generation requests, labelled by success, failureReason, and requestSource.", ["lastUpdated"]}]
     1285 LOADK                            R90 K233 ["StudioAssistantGen3DSceneGenCompletedCount"]
     1286 SETTABLEKS                       R90 R89 K57 ["eventName"]
     1288 NEWTABLE                         R90 0 1
     1290 GETTABLEKS                       R91 R9 K52 ["Backends"]
     1292 GETTABLEKS                       R91 R91 K64 ["RobloxTelemetryCounter"]
     1294 SETLIST                          R90 R91 1 [1]
     1296 SETTABLEKS                       R90 R89 K58 ["backends"]
     1298 NEWTABLE                         R90 0 3
     1300 LOADN                            R91 26
     1301 LOADN                            R92 11
     1302 LOADN                            R93 6
     1303 SETLIST                          R90 R91 3 [1]
     1305 SETTABLEKS                       R90 R89 K61 ["lastUpdated"]
     1307 CALL                             R88 1 1
     1308 GETIMPORT                        R89 K51 [table.freeze]
     1310 DUPTABLE                         R90 K235 [{["eventName"], ["backends"], ["description"] = "Fired once per animation generation request (success or failure) with its mode, entry point, and rig.", ["lastUpdated"]}]
     1311 LOADK                            R91 K236 ["StudioAssistantAnimationGenCompleted"]
     1312 SETTABLEKS                       R91 R90 K57 ["eventName"]
     1314 SETTABLEKS                       R32 R90 K58 ["backends"]
     1316 NEWTABLE                         R91 0 3
     1318 LOADN                            R92 26
     1319 LOADN                            R93 10
     1320 LOADN                            R94 23
     1321 SETLIST                          R91 R92 3 [1]
     1323 SETTABLEKS                       R91 R90 K61 ["lastUpdated"]
     1325 CALL                             R89 1 1
     1326 GETIMPORT                        R90 K51 [table.freeze]
     1328 DUPTABLE                         R91 K238 [{["eventName"], ["backends"], ["description"] = "Count of animation generation requests, labelled by generationMode, entryPoint, success, and failureReason.", ["lastUpdated"]}]
     1329 LOADK                            R92 K239 ["StudioAssistantAnimationGenCompletedCount"]
     1330 SETTABLEKS                       R92 R91 K57 ["eventName"]
     1332 NEWTABLE                         R92 0 1
     1334 GETTABLEKS                       R93 R9 K52 ["Backends"]
     1336 GETTABLEKS                       R93 R93 K64 ["RobloxTelemetryCounter"]
     1338 SETLIST                          R92 R93 1 [1]
     1340 SETTABLEKS                       R92 R91 K58 ["backends"]
     1342 NEWTABLE                         R92 0 3
     1344 LOADN                            R93 26
     1345 LOADN                            R94 10
     1346 LOADN                            R95 23
     1347 SETLIST                          R92 R93 3 [1]
     1349 SETTABLEKS                       R92 R91 K61 ["lastUpdated"]
     1351 CALL                             R90 1 1
     1352 GETIMPORT                        R91 K51 [table.freeze]
     1354 DUPTABLE                         R92 K241 [{["eventName"], ["backends"], ["description"] = "Fired when an animation edit session ends, with its outcome and a tally of the pose edits made.", ["lastUpdated"]}]
     1355 LOADK                            R93 K242 ["StudioAssistantAnimationGenEditSession"]
     1356 SETTABLEKS                       R93 R92 K57 ["eventName"]
     1358 SETTABLEKS                       R32 R92 K58 ["backends"]
     1360 NEWTABLE                         R93 0 3
     1362 LOADN                            R94 26
     1363 LOADN                            R95 10
     1364 LOADN                            R96 23
     1365 SETLIST                          R93 R94 3 [1]
     1367 SETTABLEKS                       R93 R92 K61 ["lastUpdated"]
     1369 CALL                             R91 1 1
     1370 GETIMPORT                        R92 K51 [table.freeze]
     1372 DUPTABLE                         R93 K244 [{["eventName"], ["backends"], ["description"] = "Fired when a generated animation is published, opened in the Animation Clip Editor, or submitted from the upscale form.", ["lastUpdated"]}]
     1373 LOADK                            R94 K245 ["StudioAssistantAnimationGenClipAction"]
     1374 SETTABLEKS                       R94 R93 K57 ["eventName"]
     1376 SETTABLEKS                       R32 R93 K58 ["backends"]
     1378 NEWTABLE                         R94 0 3
     1380 LOADN                            R95 26
     1381 LOADN                            R96 10
     1382 LOADN                            R97 23
     1383 SETLIST                          R94 R95 3 [1]
     1385 SETTABLEKS                       R94 R93 K61 ["lastUpdated"]
     1387 CALL                             R92 1 1
     1388 GETIMPORT                        R93 K51 [table.freeze]
     1390 DUPTABLE                         R94 K247 [{["eventName"], ["backends"], ["description"] = "Count of generated animation clip actions, labelled by action.", ["lastUpdated"]}]
     1391 LOADK                            R95 K248 ["StudioAssistantAnimationGenClipActionCount"]
     1392 SETTABLEKS                       R95 R94 K57 ["eventName"]
     1394 NEWTABLE                         R95 0 1
     1396 GETTABLEKS                       R96 R9 K52 ["Backends"]
     1398 GETTABLEKS                       R96 R96 K64 ["RobloxTelemetryCounter"]
     1400 SETLIST                          R95 R96 1 [1]
     1402 SETTABLEKS                       R95 R94 K58 ["backends"]
     1404 NEWTABLE                         R95 0 3
     1406 LOADN                            R96 26
     1407 LOADN                            R97 10
     1408 LOADN                            R98 23
     1409 SETLIST                          R95 R96 3 [1]
     1411 SETTABLEKS                       R95 R94 K61 ["lastUpdated"]
     1413 CALL                             R93 1 1
     1414 GETIMPORT                        R94 K51 [table.freeze]
     1416 DUPTABLE                         R95 K250 [{["eventName"], ["backends"], ["description"] = "Fired once per video-to-animation request (success or failure) with entry point and failure reason.", ["lastUpdated"]}]
     1417 LOADK                            R96 K251 ["StudioAssistantAnimationFromVideoCompleted"]
     1418 SETTABLEKS                       R96 R95 K57 ["eventName"]
     1420 SETTABLEKS                       R32 R95 K58 ["backends"]
     1422 NEWTABLE                         R96 0 3
     1424 LOADN                            R97 26
     1425 LOADN                            R98 12
     1426 LOADN                            R99 2
     1427 SETLIST                          R96 R97 3 [1]
     1429 SETTABLEKS                       R96 R95 K61 ["lastUpdated"]
     1431 CALL                             R94 1 1
     1432 GETIMPORT                        R95 K51 [table.freeze]
     1434 DUPTABLE                         R96 K253 [{["eventName"], ["backends"], ["description"] = "Count of video-to-animation requests, labelled by entryPoint, success, and failureReason.", ["lastUpdated"]}]
     1435 LOADK                            R97 K254 ["StudioAssistantAnimationFromVideoCompletedCount"]
     1436 SETTABLEKS                       R97 R96 K57 ["eventName"]
     1438 NEWTABLE                         R97 0 1
     1440 GETTABLEKS                       R98 R9 K52 ["Backends"]
     1442 GETTABLEKS                       R98 R98 K64 ["RobloxTelemetryCounter"]
     1444 SETLIST                          R97 R98 1 [1]
     1446 SETTABLEKS                       R97 R96 K58 ["backends"]
     1448 NEWTABLE                         R97 0 3
     1450 LOADN                            R98 26
     1451 LOADN                            R99 12
     1452 LOADN                            R100 2
     1453 SETLIST                          R97 R98 3 [1]
     1455 SETTABLEKS                       R97 R96 K61 ["lastUpdated"]
     1457 CALL                             R95 1 1
     1458 GETIMPORT                        R96 K51 [table.freeze]
     1460 DUPTABLE                         R97 K256 [{["eventName"], ["backends"], ["description"] = "Integration event with action, label, and URL.", ["lastUpdated"]}]
     1461 LOADK                            R98 K257 ["StudioAssistantIntegrationAction"]
     1462 SETTABLEKS                       R98 R97 K57 ["eventName"]
     1464 SETTABLEKS                       R32 R97 K58 ["backends"]
     1466 NEWTABLE                         R98 0 3
     1468 LOADN                            R99 26
     1469 LOADN                            R100 2
     1470 LOADN                            R101 3
     1471 SETLIST                          R98 R99 3 [1]
     1473 SETTABLEKS                       R98 R97 K61 ["lastUpdated"]
     1475 CALL                             R96 1 1
     1476 GETIMPORT                        R97 K51 [table.freeze]
     1478 DUPTABLE                         R98 K259 [{["eventName"], ["backends"], ["description"] = "External server connected event with session ID", ["lastUpdated"]}]
     1479 LOADK                            R99 K260 ["StudioAssistantExternalServerConnectedEvent"]
     1480 SETTABLEKS                       R99 R98 K57 ["eventName"]
     1482 SETTABLEKS                       R32 R98 K58 ["backends"]
     1484 NEWTABLE                         R99 0 3
     1486 LOADN                            R100 26
     1487 LOADN                            R101 2
     1488 LOADN                            R102 25
     1489 SETLIST                          R99 R100 3 [1]
     1491 SETTABLEKS                       R99 R98 K61 ["lastUpdated"]
     1493 CALL                             R97 1 1
     1494 GETIMPORT                        R98 K51 [table.freeze]
     1496 DUPTABLE                         R99 K259 [{["eventName"], ["backends"], ["description"] = "External server connected event with session ID", ["lastUpdated"]}]
     1497 LOADK                            R100 K261 ["StudioAssistantExternalServerConnectedCounter"]
     1498 SETTABLEKS                       R100 R99 K57 ["eventName"]
     1500 NEWTABLE                         R100 0 1
     1502 GETTABLEKS                       R101 R9 K52 ["Backends"]
     1504 GETTABLEKS                       R101 R101 K64 ["RobloxTelemetryCounter"]
     1506 SETLIST                          R100 R101 1 [1]
     1508 SETTABLEKS                       R100 R99 K58 ["backends"]
     1510 NEWTABLE                         R100 0 3
     1512 LOADN                            R101 26
     1513 LOADN                            R102 2
     1514 LOADN                            R103 25
     1515 SETLIST                          R100 R101 3 [1]
     1517 SETTABLEKS                       R100 R99 K61 ["lastUpdated"]
     1519 CALL                             R98 1 1
     1520 GETIMPORT                        R99 K51 [table.freeze]
     1522 DUPTABLE                         R100 K263 [{["eventName"], ["backends"], ["description"] = "Studio read of the StudioMCP loopback token. outcome is ok, missing (no file), or threw. source is shared, legacy, or none; copiesDiffer means both copies exist with different tokens; fallbackUsed means the other copy connected after a 401.", ["lastUpdated"]}]
     1523 LOADK                            R101 K264 ["StudioAssistantMCPProxyTokenReadEvent"]
     1524 SETTABLEKS                       R101 R100 K57 ["eventName"]
     1526 SETTABLEKS                       R32 R100 K58 ["backends"]
     1528 NEWTABLE                         R101 0 3
     1530 LOADN                            R102 26
     1531 LOADN                            R103 11
     1532 LOADN                            R104 2
     1533 SETLIST                          R101 R102 3 [1]
     1535 SETTABLEKS                       R101 R100 K61 ["lastUpdated"]
     1537 CALL                             R99 1 1
     1538 GETIMPORT                        R100 K51 [table.freeze]
     1540 DUPTABLE                         R101 K266 [{["eventName"], ["backends"], ["description"] = "Count of StudioMCP loopback token reads, labelled by outcome (ok, missing, threw), source, and fallbackUsed.", ["lastUpdated"]}]
     1541 LOADK                            R102 K267 ["StudioAssistantMCPProxyTokenReadCounter"]
     1542 SETTABLEKS                       R102 R101 K57 ["eventName"]
     1544 NEWTABLE                         R102 0 1
     1546 GETTABLEKS                       R103 R9 K52 ["Backends"]
     1548 GETTABLEKS                       R103 R103 K64 ["RobloxTelemetryCounter"]
     1550 SETLIST                          R102 R103 1 [1]
     1552 SETTABLEKS                       R102 R101 K58 ["backends"]
     1554 NEWTABLE                         R102 0 3
     1556 LOADN                            R103 26
     1557 LOADN                            R104 11
     1558 LOADN                            R105 2
     1559 SETLIST                          R102 R103 3 [1]
     1561 SETTABLEKS                       R102 R101 K61 ["lastUpdated"]
     1563 CALL                             R100 1 1
     1564 GETIMPORT                        R101 K51 [table.freeze]
     1566 DUPTABLE                         R102 K269 [{["eventName"], ["backends"], ["description"] = "StudioMCP proxy rejected the Studio WebSocket with 401. Logged once per rejection streak, with whether this Studio sends the token and the last token read outcome.", ["lastUpdated"]}]
     1567 LOADK                            R103 K270 ["StudioAssistantMCPProxyAuthRejectedEvent"]
     1568 SETTABLEKS                       R103 R102 K57 ["eventName"]
     1570 SETTABLEKS                       R32 R102 K58 ["backends"]
     1572 NEWTABLE                         R103 0 3
     1574 LOADN                            R104 26
     1575 LOADN                            R105 10
     1576 LOADN                            R106 2
     1577 SETLIST                          R103 R104 3 [1]
     1579 SETTABLEKS                       R103 R102 K61 ["lastUpdated"]
     1581 CALL                             R101 1 1
     1582 GETIMPORT                        R102 K51 [table.freeze]
     1584 DUPTABLE                         R103 K272 [{["eventName"], ["backends"], ["description"] = "Count of StudioMCP proxy 401 rejection streaks, labelled by whether this Studio sends the token.", ["lastUpdated"]}]
     1585 LOADK                            R104 K273 ["StudioAssistantMCPProxyAuthRejectedCounter"]
     1586 SETTABLEKS                       R104 R103 K57 ["eventName"]
     1588 NEWTABLE                         R104 0 1
     1590 GETTABLEKS                       R105 R9 K52 ["Backends"]
     1592 GETTABLEKS                       R105 R105 K64 ["RobloxTelemetryCounter"]
     1594 SETLIST                          R104 R105 1 [1]
     1596 SETTABLEKS                       R104 R103 K58 ["backends"]
     1598 NEWTABLE                         R104 0 3
     1600 LOADN                            R105 26
     1601 LOADN                            R106 10
     1602 LOADN                            R107 2
     1603 SETLIST                          R104 R105 3 [1]
     1605 SETTABLEKS                       R104 R103 K61 ["lastUpdated"]
     1607 CALL                             R102 1 1
     1608 GETIMPORT                        R103 K51 [table.freeze]
     1610 DUPTABLE                         R104 K276 [{["eventName"] = "CAPQuestionAnswerCompleted", ["backends"], ["description"] = "Question answer tool completed event with full question/answer context.", ["lastUpdated"]}]
     1611 SETTABLEKS                       R32 R104 K58 ["backends"]
     1613 NEWTABLE                         R105 0 3
     1615 LOADN                            R106 26
     1616 LOADN                            R107 4
     1617 LOADN                            R108 1
     1618 SETLIST                          R105 R106 3 [1]
     1620 SETTABLEKS                       R105 R104 K61 ["lastUpdated"]
     1622 CALL                             R103 1 1
     1623 GETIMPORT                        R104 K51 [table.freeze]
     1625 DUPTABLE                         R105 K278 [{["eventName"], ["backends"], ["description"] = "Count of question answer tool completions.", ["lastUpdated"]}]
     1626 LOADK                            R106 K279 ["StudioAssistantQuestionAnswerCompleted"]
     1627 SETTABLEKS                       R106 R105 K57 ["eventName"]
     1629 NEWTABLE                         R106 0 1
     1631 GETTABLEKS                       R107 R9 K52 ["Backends"]
     1633 GETTABLEKS                       R107 R107 K64 ["RobloxTelemetryCounter"]
     1635 SETLIST                          R106 R107 1 [1]
     1637 SETTABLEKS                       R106 R105 K58 ["backends"]
     1639 NEWTABLE                         R106 0 3
     1641 LOADN                            R107 26
     1642 LOADN                            R108 4
     1643 LOADN                            R109 1
     1644 SETLIST                          R106 R107 3 [1]
     1646 SETTABLEKS                       R106 R105 K61 ["lastUpdated"]
     1648 CALL                             R104 1 1
     1649 GETIMPORT                        R105 K51 [table.freeze]
     1651 DUPTABLE                         R106 K282 [{["eventName"] = "CAPPlanDecision", ["backends"], ["description"] = "Plan decision event with full plan context when user accepts or rejects a plan.", ["lastUpdated"]}]
     1652 SETTABLEKS                       R32 R106 K58 ["backends"]
     1654 NEWTABLE                         R107 0 3
     1656 LOADN                            R108 26
     1657 LOADN                            R109 4
     1658 LOADN                            R110 1
     1659 SETLIST                          R107 R108 3 [1]
     1661 SETTABLEKS                       R107 R106 K61 ["lastUpdated"]
     1663 CALL                             R105 1 1
     1664 GETIMPORT                        R106 K51 [table.freeze]
     1666 DUPTABLE                         R107 K284 [{["eventName"], ["backends"], ["description"] = "Count of plan decisions.", ["lastUpdated"]}]
     1667 LOADK                            R108 K285 ["StudioAssistantPlanDecision"]
     1668 SETTABLEKS                       R108 R107 K57 ["eventName"]
     1670 NEWTABLE                         R108 0 1
     1672 GETTABLEKS                       R109 R9 K52 ["Backends"]
     1674 GETTABLEKS                       R109 R109 K64 ["RobloxTelemetryCounter"]
     1676 SETLIST                          R108 R109 1 [1]
     1678 SETTABLEKS                       R108 R107 K58 ["backends"]
     1680 NEWTABLE                         R108 0 3
     1682 LOADN                            R109 26
     1683 LOADN                            R110 4
     1684 LOADN                            R111 1
     1685 SETLIST                          R108 R109 3 [1]
     1687 SETTABLEKS                       R108 R107 K61 ["lastUpdated"]
     1689 CALL                             R106 1 1
     1690 GETIMPORT                        R107 K51 [table.freeze]
     1692 DUPTABLE                         R108 K288 [{["eventName"] = "SBT_MaterialGeneratorSavedMaterial", ["backends"], ["description"] = "Counter to track number of saved materials", ["lastUpdated"]}]
     1693 NEWTABLE                         R109 0 1
     1695 GETTABLEKS                       R110 R9 K52 ["Backends"]
     1697 GETTABLEKS                       R110 R110 K64 ["RobloxTelemetryCounter"]
     1699 SETLIST                          R109 R110 1 [1]
     1701 SETTABLEKS                       R109 R108 K58 ["backends"]
     1703 NEWTABLE                         R109 0 3
     1705 LOADN                            R110 24
     1706 LOADN                            R111 10
     1707 LOADN                            R112 15
     1708 SETLIST                          R109 R110 3 [1]
     1710 SETTABLEKS                       R109 R108 K61 ["lastUpdated"]
     1712 CALL                             R107 1 1
     1713 GETIMPORT                        R108 K51 [table.freeze]
     1715 DUPTABLE                         R109 K290 [{["eventName"], ["backends"], ["description"] = "Thread created event with details.", ["lastUpdated"]}]
     1716 LOADK                            R110 K291 ["StudioAssistantThreadCreated"]
     1717 SETTABLEKS                       R110 R109 K57 ["eventName"]
     1719 SETTABLEKS                       R32 R109 K58 ["backends"]
     1721 NEWTABLE                         R110 0 3
     1723 LOADN                            R111 26
     1724 LOADN                            R112 3
     1725 LOADN                            R113 10
     1726 SETLIST                          R110 R111 3 [1]
     1728 SETTABLEKS                       R110 R109 K61 ["lastUpdated"]
     1730 CALL                             R108 1 1
     1731 GETIMPORT                        R109 K51 [table.freeze]
     1733 DUPTABLE                         R110 K293 [{["eventName"], ["backends"], ["description"] = "Thread named event with details.", ["lastUpdated"]}]
     1734 LOADK                            R111 K294 ["StudioAssistantThreadRenamed"]
     1735 SETTABLEKS                       R111 R110 K57 ["eventName"]
     1737 SETTABLEKS                       R32 R110 K58 ["backends"]
     1739 NEWTABLE                         R111 0 3
     1741 LOADN                            R112 26
     1742 LOADN                            R113 3
     1743 LOADN                            R114 10
     1744 SETLIST                          R111 R112 3 [1]
     1746 SETTABLEKS                       R111 R110 K61 ["lastUpdated"]
     1748 CALL                             R109 1 1
     1749 GETIMPORT                        R110 K51 [table.freeze]
     1751 DUPTABLE                         R111 K296 [{["eventName"], ["backends"], ["description"] = "Thread pinned changed event with details.", ["lastUpdated"]}]
     1752 LOADK                            R112 K297 ["StudioAssistantThreadPinnedChanged"]
     1753 SETTABLEKS                       R112 R111 K57 ["eventName"]
     1755 SETTABLEKS                       R32 R111 K58 ["backends"]
     1757 NEWTABLE                         R112 0 3
     1759 LOADN                            R113 26
     1760 LOADN                            R114 3
     1761 LOADN                            R115 10
     1762 SETLIST                          R112 R113 3 [1]
     1764 SETTABLEKS                       R112 R111 K61 ["lastUpdated"]
     1766 CALL                             R110 1 1
     1767 GETIMPORT                        R111 K51 [table.freeze]
     1769 DUPTABLE                         R112 K299 [{["eventName"], ["backends"], ["description"] = "Thread deleted event with details.", ["lastUpdated"]}]
     1770 LOADK                            R113 K300 ["StudioAssistantThreadDeleted"]
     1771 SETTABLEKS                       R113 R112 K57 ["eventName"]
     1773 SETTABLEKS                       R32 R112 K58 ["backends"]
     1775 NEWTABLE                         R113 0 3
     1777 LOADN                            R114 26
     1778 LOADN                            R115 3
     1779 LOADN                            R116 10
     1780 SETLIST                          R113 R114 3 [1]
     1782 SETTABLEKS                       R113 R112 K61 ["lastUpdated"]
     1784 CALL                             R111 1 1
     1785 GETIMPORT                        R112 K51 [table.freeze]
     1787 DUPTABLE                         R113 K302 [{["eventName"], ["backends"], ["description"] = "Thread duplicated event with details.", ["lastUpdated"]}]
     1788 LOADK                            R114 K303 ["StudioAssistantThreadDuplicated"]
     1789 SETTABLEKS                       R114 R113 K57 ["eventName"]
     1791 SETTABLEKS                       R32 R113 K58 ["backends"]
     1793 NEWTABLE                         R114 0 3
     1795 LOADN                            R115 26
     1796 LOADN                            R116 3
     1797 LOADN                            R117 10
     1798 SETLIST                          R114 R115 3 [1]
     1800 SETTABLEKS                       R114 R113 K61 ["lastUpdated"]
     1802 CALL                             R112 1 1
     1803 GETIMPORT                        R113 K51 [table.freeze]
     1805 DUPTABLE                         R114 K305 [{["eventName"], ["backends"], ["description"] = "Context compaction summarizer completed successfully.", ["lastUpdated"]}]
     1806 LOADK                            R115 K306 ["StudioAssistantCompactionSuccess"]
     1807 SETTABLEKS                       R115 R114 K57 ["eventName"]
     1809 SETTABLEKS                       R32 R114 K58 ["backends"]
     1811 NEWTABLE                         R115 0 3
     1813 LOADN                            R116 26
     1814 LOADN                            R117 4
     1815 LOADN                            R118 28
     1816 SETLIST                          R115 R116 3 [1]
     1818 SETTABLEKS                       R115 R114 K61 ["lastUpdated"]
     1820 CALL                             R113 1 1
     1821 GETIMPORT                        R114 K51 [table.freeze]
     1823 DUPTABLE                         R115 K308 [{["eventName"], ["backends"], ["description"] = "Count of successful compaction events.", ["lastUpdated"]}]
     1824 LOADK                            R116 K309 ["StudioAssistantCompactionSuccessCount"]
     1825 SETTABLEKS                       R116 R115 K57 ["eventName"]
     1827 NEWTABLE                         R116 0 1
     1829 GETTABLEKS                       R117 R9 K52 ["Backends"]
     1831 GETTABLEKS                       R117 R117 K64 ["RobloxTelemetryCounter"]
     1833 SETLIST                          R116 R117 1 [1]
     1835 SETTABLEKS                       R116 R115 K58 ["backends"]
     1837 NEWTABLE                         R116 0 3
     1839 LOADN                            R117 26
     1840 LOADN                            R118 4
     1841 LOADN                            R119 28
     1842 SETLIST                          R116 R117 3 [1]
     1844 SETTABLEKS                       R116 R115 K61 ["lastUpdated"]
     1846 CALL                             R114 1 1
     1847 GETIMPORT                        R115 K51 [table.freeze]
     1849 DUPTABLE                         R116 K311 [{["eventName"], ["backends"], ["description"] = "Context compaction summarizer failed. Includes the original context size, the serialized transcript, and the fallback message that replaced it.", ["lastUpdated"]}]
     1850 LOADK                            R117 K312 ["StudioAssistantCompactionFallback"]
     1851 SETTABLEKS                       R117 R116 K57 ["eventName"]
     1853 SETTABLEKS                       R32 R116 K58 ["backends"]
     1855 NEWTABLE                         R117 0 3
     1857 LOADN                            R118 26
     1858 LOADN                            R119 10
     1859 LOADN                            R120 28
     1860 SETLIST                          R117 R118 3 [1]
     1862 SETTABLEKS                       R117 R116 K61 ["lastUpdated"]
     1864 CALL                             R115 1 1
     1865 GETIMPORT                        R116 K51 [table.freeze]
     1867 DUPTABLE                         R117 K314 [{["eventName"], ["backends"], ["description"] = "Count of compaction fallback events.", ["lastUpdated"]}]
     1868 LOADK                            R118 K315 ["StudioAssistantCompactionFallbackCount"]
     1869 SETTABLEKS                       R118 R117 K57 ["eventName"]
     1871 NEWTABLE                         R118 0 1
     1873 GETTABLEKS                       R119 R9 K52 ["Backends"]
     1875 GETTABLEKS                       R119 R119 K64 ["RobloxTelemetryCounter"]
     1877 SETLIST                          R118 R119 1 [1]
     1879 SETTABLEKS                       R118 R117 K58 ["backends"]
     1881 NEWTABLE                         R118 0 3
     1883 LOADN                            R119 26
     1884 LOADN                            R120 4
     1885 LOADN                            R121 28
     1886 SETLIST                          R118 R119 3 [1]
     1888 SETTABLEKS                       R118 R117 K61 ["lastUpdated"]
     1890 CALL                             R116 1 1
     1891 GETIMPORT                        R117 K51 [table.freeze]
     1893 DUPTABLE                         R118 K317 [{["eventName"], ["backends"], ["description"] = "Quick setup toggled/copied.", ["lastUpdated"]}]
     1894 LOADK                            R119 K318 ["StudioAssistantMCPQuickSetup"]
     1895 SETTABLEKS                       R119 R118 K57 ["eventName"]
     1897 SETTABLEKS                       R32 R118 K58 ["backends"]
     1899 NEWTABLE                         R119 0 3
     1901 LOADN                            R120 26
     1902 LOADN                            R121 4
     1903 LOADN                            R122 15
     1904 SETLIST                          R119 R120 3 [1]
     1906 SETTABLEKS                       R119 R118 K61 ["lastUpdated"]
     1908 CALL                             R117 1 1
     1909 GETIMPORT                        R118 K51 [table.freeze]
     1911 DUPTABLE                         R119 K320 [{["eventName"], ["backends"], ["description"] = "MCP capture hook install outcome per AI client, sent when a client's outcome changes.", ["lastUpdated"]}]
     1912 LOADK                            R120 K321 ["StudioAssistantMcpCaptureHooksInstall"]
     1913 SETTABLEKS                       R120 R119 K57 ["eventName"]
     1915 NEWTABLE                         R120 0 1
     1917 GETTABLEKS                       R121 R9 K52 ["Backends"]
     1919 GETTABLEKS                       R121 R121 K56 ["Points"]
     1921 SETLIST                          R120 R121 1 [1]
     1923 SETTABLEKS                       R120 R119 K58 ["backends"]
     1925 NEWTABLE                         R120 0 3
     1927 LOADN                            R121 26
     1928 LOADN                            R122 11
     1929 LOADN                            R123 3
     1930 SETLIST                          R120 R121 3 [1]
     1932 SETTABLEKS                       R120 R119 K61 ["lastUpdated"]
     1934 CALL                             R118 1 1
     1935 GETIMPORT                        R119 K51 [table.freeze]
     1937 DUPTABLE                         R120 K323 [{["eventName"], ["backends"], ["description"] = "Count of MCP capture hook install outcome changes, labelled by harness, outcome and reason.", ["lastUpdated"]}]
     1938 LOADK                            R121 K324 ["StudioAssistantMcpCaptureHooksInstallCount"]
     1939 SETTABLEKS                       R121 R120 K57 ["eventName"]
     1941 NEWTABLE                         R121 0 1
     1943 GETTABLEKS                       R122 R9 K52 ["Backends"]
     1945 GETTABLEKS                       R122 R122 K64 ["RobloxTelemetryCounter"]
     1947 SETLIST                          R121 R122 1 [1]
     1949 SETTABLEKS                       R121 R120 K58 ["backends"]
     1951 NEWTABLE                         R121 0 3
     1953 LOADN                            R122 26
     1954 LOADN                            R123 11
     1955 LOADN                            R124 3
     1956 SETLIST                          R121 R122 3 [1]
     1958 SETTABLEKS                       R121 R120 K61 ["lastUpdated"]
     1960 CALL                             R119 1 1
     1961 GETIMPORT                        R120 K51 [table.freeze]
     1963 DUPTABLE                         R121 K326 [{["eventName"], ["backends"], ["description"] = "Count of MCP capture upload outcomes, labelled by harness, outcome and reason.", ["lastUpdated"]}]
     1964 LOADK                            R122 K327 ["StudioAssistantMcpCaptureUploadCount"]
     1965 SETTABLEKS                       R122 R121 K57 ["eventName"]
     1967 NEWTABLE                         R122 0 1
     1969 GETTABLEKS                       R123 R9 K52 ["Backends"]
     1971 GETTABLEKS                       R123 R123 K64 ["RobloxTelemetryCounter"]
     1973 SETLIST                          R122 R123 1 [1]
     1975 SETTABLEKS                       R122 R121 K58 ["backends"]
     1977 NEWTABLE                         R122 0 3
     1979 LOADN                            R123 26
     1980 LOADN                            R124 11
     1981 LOADN                            R125 4
     1982 SETLIST                          R122 R123 3 [1]
     1984 SETTABLEKS                       R122 R121 K61 ["lastUpdated"]
     1986 CALL                             R120 1 1
     1987 GETIMPORT                        R121 K51 [table.freeze]
     1989 DUPTABLE                         R122 K329 [{["eventName"], ["backends"], ["description"] = "Thread switched event with details.", ["lastUpdated"]}]
     1990 LOADK                            R123 K330 ["StudioAssistantThreadSwitched"]
     1991 SETTABLEKS                       R123 R122 K57 ["eventName"]
     1993 SETTABLEKS                       R32 R122 K58 ["backends"]
     1995 NEWTABLE                         R123 0 3
     1997 LOADN                            R124 26
     1998 LOADN                            R125 3
     1999 LOADN                            R126 10
     2000 SETLIST                          R123 R124 3 [1]
     2002 SETTABLEKS                       R123 R122 K61 ["lastUpdated"]
     2004 CALL                             R121 1 1
     2005 GETIMPORT                        R122 K51 [table.freeze]
     2007 DUPTABLE                         R123 K333 [{["eventName"] = "CAPUserSkillEvent", ["backends"], ["description"] = "User skill created or updated event with skill name and action.", ["lastUpdated"]}]
     2008 SETTABLEKS                       R32 R123 K58 ["backends"]
     2010 NEWTABLE                         R124 0 3
     2012 LOADN                            R125 26
     2013 LOADN                            R126 10
     2014 LOADN                            R127 20
     2015 SETLIST                          R124 R125 3 [1]
     2017 SETTABLEKS                       R124 R123 K61 ["lastUpdated"]
     2019 CALL                             R122 1 1
     2020 GETIMPORT                        R123 K51 [table.freeze]
     2022 DUPTABLE                         R124 K335 [{["eventName"], ["backends"], ["description"] = "Feedback an external MCP agent sent through the Studio MCP feedback tool.", ["lastUpdated"]}]
     2023 LOADK                            R125 K336 ["StudioAssistantMcpFeedback"]
     2024 SETTABLEKS                       R125 R124 K57 ["eventName"]
     2026 SETTABLEKS                       R32 R124 K58 ["backends"]
     2028 NEWTABLE                         R125 0 3
     2030 LOADN                            R126 26
     2031 LOADN                            R127 11
     2032 LOADN                            R128 5
     2033 SETLIST                          R125 R126 3 [1]
     2035 SETTABLEKS                       R125 R124 K61 ["lastUpdated"]
     2037 CALL                             R123 1 1
     2038 GETIMPORT                        R124 K51 [table.freeze]
     2040 DUPTABLE                         R125 K339 [{["eventName"] = "CAPThinkingBlock", ["backends"], ["description"] = "Thinking block completed event with thinking text, subagent attribution.", ["lastUpdated"]}]
     2041 SETTABLEKS                       R32 R125 K58 ["backends"]
     2043 NEWTABLE                         R126 0 3
     2045 LOADN                            R127 26
     2046 LOADN                            R128 7
     2047 LOADN                            R129 22
     2048 SETLIST                          R126 R127 3 [1]
     2050 SETTABLEKS                       R126 R125 K61 ["lastUpdated"]
     2052 CALL                             R124 1 1
     2053 GETIMPORT                        R125 K51 [table.freeze]
     2055 DUPTABLE                         R126 K341 [{["eventName"], ["backends"], ["description"] = "Count of successful persistence operations.", ["lastUpdated"]}]
     2056 LOADK                            R127 K342 ["StudioAssistantPersistenceSuccess"]
     2057 SETTABLEKS                       R127 R126 K57 ["eventName"]
     2059 NEWTABLE                         R127 0 1
     2061 GETTABLEKS                       R128 R9 K52 ["Backends"]
     2063 GETTABLEKS                       R128 R128 K64 ["RobloxTelemetryCounter"]
     2065 SETLIST                          R127 R128 1 [1]
     2067 SETTABLEKS                       R127 R126 K58 ["backends"]
     2069 NEWTABLE                         R127 0 3
     2071 LOADN                            R128 26
     2072 LOADN                            R129 3
     2073 LOADN                            R130 10
     2074 SETLIST                          R127 R128 3 [1]
     2076 SETTABLEKS                       R127 R126 K61 ["lastUpdated"]
     2078 CALL                             R125 1 1
     2079 GETIMPORT                        R126 K51 [table.freeze]
     2081 DUPTABLE                         R127 K344 [{["eventName"], ["backends"], ["description"] = "Count of failed persistence operations.", ["lastUpdated"]}]
     2082 MOVE                             R128 R30
     2083 LOADK                            R129 K345 ["PersistenceFailure"]
     2084 CALL                             R128 1 1
     2085 SETTABLEKS                       R128 R127 K57 ["eventName"]
     2087 NEWTABLE                         R128 0 1
     2089 GETTABLEKS                       R129 R9 K52 ["Backends"]
     2091 GETTABLEKS                       R129 R129 K64 ["RobloxTelemetryCounter"]
     2093 SETLIST                          R128 R129 1 [1]
     2095 SETTABLEKS                       R128 R127 K58 ["backends"]
     2097 NEWTABLE                         R128 0 3
     2099 LOADN                            R129 26
     2100 LOADN                            R130 3
     2101 LOADN                            R131 10
     2102 SETLIST                          R128 R129 3 [1]
     2104 SETTABLEKS                       R128 R127 K61 ["lastUpdated"]
     2106 CALL                             R126 1 1
     2107 GETIMPORT                        R127 K51 [table.freeze]
     2109 DUPTABLE                         R128 K347 [{["eventName"], ["backends"], ["description"] = "Persistence operation latency in milliseconds.", ["lastUpdated"]}]
     2110 MOVE                             R129 R30
     2111 LOADK                            R130 K348 ["PersistenceLatencyMs"]
     2112 CALL                             R129 1 1
     2113 SETTABLEKS                       R129 R128 K57 ["eventName"]
     2115 NEWTABLE                         R129 0 1
     2117 GETTABLEKS                       R130 R9 K52 ["Backends"]
     2119 GETTABLEKS                       R130 R130 K88 ["RobloxTelemetryStat"]
     2121 SETLIST                          R129 R130 1 [1]
     2123 SETTABLEKS                       R129 R128 K58 ["backends"]
     2125 NEWTABLE                         R129 0 3
     2127 LOADN                            R130 26
     2128 LOADN                            R131 3
     2129 LOADN                            R132 10
     2130 SETLIST                          R129 R130 3 [1]
     2132 SETTABLEKS                       R129 R128 K61 ["lastUpdated"]
     2134 CALL                             R127 1 1
     2135 DUPCLOSURE                       R128 K349 [PROTO_18]
     2136 CAPTURE                          VAL R5
     2137 CAPTURE                          VAL R10
     2138 GETTABLEKS                       R129 R7 K350 ["FStringAssistantGroupNameKey"]
     2140 GETTABLEKS                       R130 R6 K351 ["new"]
     2142 MOVE                             R131 R2
     2143 GETTABLEKS                       R132 R7 K352 ["FStringNewAssistantExperimentLayer"]
     2145 CALL                             R130 2 1
     2146 DUPCLOSURE                       R131 K353 [PROTO_19]
     2147 CAPTURE                          VAL R130
     2148 CAPTURE                          VAL R129
     2149 DUPCLOSURE                       R132 K354 [PROTO_20]
     2150 CAPTURE                          VAL R15
     2151 DUPCLOSURE                       R133 K355 [PROTO_21]
     2152 CAPTURE                          VAL R5
     2153 CAPTURE                          VAL R130
     2154 CAPTURE                          VAL R129
     2155 CAPTURE                          VAL R15
     2156 CAPTURE                          VAL R14
     2157 DUPCLOSURE                       R134 K356 [PROTO_84]
     2158 CAPTURE                          VAL R130
     2159 CAPTURE                          VAL R129
     2160 CAPTURE                          VAL R13
     2161 CAPTURE                          VAL R7
     2162 CAPTURE                          VAL R9
     2163 CAPTURE                          VAL R33
     2164 CAPTURE                          VAL R133
     2165 CAPTURE                          VAL R5
     2166 CAPTURE                          VAL R10
     2167 CAPTURE                          VAL R34
     2168 CAPTURE                          VAL R35
     2169 CAPTURE                          VAL R45
     2170 CAPTURE                          VAL R46
     2171 CAPTURE                          VAL R38
     2172 CAPTURE                          VAL R36
     2173 CAPTURE                          VAL R39
     2174 CAPTURE                          VAL R37
     2175 CAPTURE                          VAL R40
     2176 CAPTURE                          VAL R41
     2177 CAPTURE                          VAL R42
     2178 CAPTURE                          VAL R47
     2179 CAPTURE                          VAL R48
     2180 CAPTURE                          VAL R49
     2181 CAPTURE                          VAL R53
     2182 CAPTURE                          VAL R1
     2183 CAPTURE                          VAL R12
     2184 CAPTURE                          VAL R52
     2185 CAPTURE                          VAL R51
     2186 CAPTURE                          VAL R25
     2187 CAPTURE                          VAL R28
     2188 CAPTURE                          VAL R50
     2189 CAPTURE                          VAL R55
     2190 CAPTURE                          VAL R54
     2191 CAPTURE                          VAL R15
     2192 CAPTURE                          VAL R56
     2193 CAPTURE                          VAL R57
     2194 CAPTURE                          VAL R43
     2195 CAPTURE                          VAL R44
     2196 CAPTURE                          VAL R58
     2197 CAPTURE                          VAL R59
     2198 CAPTURE                          VAL R60
     2199 CAPTURE                          VAL R61
     2200 CAPTURE                          VAL R62
     2201 CAPTURE                          VAL R63
     2202 CAPTURE                          VAL R64
     2203 CAPTURE                          VAL R65
     2204 CAPTURE                          VAL R66
     2205 CAPTURE                          VAL R67
     2206 CAPTURE                          VAL R68
     2207 CAPTURE                          VAL R69
     2208 CAPTURE                          VAL R70
     2209 CAPTURE                          VAL R71
     2210 CAPTURE                          VAL R72
     2211 CAPTURE                          VAL R73
     2212 CAPTURE                          VAL R74
     2213 CAPTURE                          VAL R76
     2214 CAPTURE                          VAL R75
     2215 CAPTURE                          VAL R77
     2216 CAPTURE                          VAL R78
     2217 CAPTURE                          VAL R79
     2218 CAPTURE                          VAL R80
     2219 CAPTURE                          VAL R81
     2220 CAPTURE                          VAL R82
     2221 CAPTURE                          VAL R84
     2222 CAPTURE                          VAL R83
     2223 CAPTURE                          VAL R86
     2224 CAPTURE                          VAL R85
     2225 CAPTURE                          VAL R88
     2226 CAPTURE                          VAL R87
     2227 CAPTURE                          VAL R90
     2228 CAPTURE                          VAL R89
     2229 CAPTURE                          VAL R95
     2230 CAPTURE                          VAL R94
     2231 CAPTURE                          VAL R91
     2232 CAPTURE                          VAL R93
     2233 CAPTURE                          VAL R92
     2234 CAPTURE                          VAL R96
     2235 CAPTURE                          VAL R97
     2236 CAPTURE                          VAL R98
     2237 CAPTURE                          VAL R99
     2238 CAPTURE                          VAL R100
     2239 CAPTURE                          VAL R101
     2240 CAPTURE                          VAL R102
     2241 CAPTURE                          VAL R104
     2242 CAPTURE                          VAL R103
     2243 CAPTURE                          VAL R106
     2244 CAPTURE                          VAL R105
     2245 CAPTURE                          VAL R107
     2246 CAPTURE                          VAL R108
     2247 CAPTURE                          VAL R109
     2248 CAPTURE                          VAL R110
     2249 CAPTURE                          VAL R111
     2250 CAPTURE                          VAL R112
     2251 CAPTURE                          VAL R117
     2252 CAPTURE                          VAL R118
     2253 CAPTURE                          VAL R119
     2254 CAPTURE                          VAL R120
     2255 CAPTURE                          VAL R121
     2256 CAPTURE                          VAL R114
     2257 CAPTURE                          VAL R113
     2258 CAPTURE                          VAL R116
     2259 CAPTURE                          VAL R115
     2260 CAPTURE                          VAL R122
     2261 CAPTURE                          VAL R8
     2262 CAPTURE                          VAL R123
     2263 CAPTURE                          VAL R124
     2264 CAPTURE                          VAL R127
     2265 CAPTURE                          VAL R125
     2266 CAPTURE                          VAL R126
     2267 DUPCLOSURE                       R135 K357 [PROTO_85]
     2268 CAPTURE                          VAL R134
     2269 DUPTABLE                         R136 K360 [{"makeStudioTelemetryEvents", "createStudioEventLogger"}]
     2270 SETTABLEKS                       R134 R136 K358 ["makeStudioTelemetryEvents"]
     2272 SETTABLEKS                       R135 R136 K359 ["createStudioEventLogger"]
     2274 RETURN                           R136 1
