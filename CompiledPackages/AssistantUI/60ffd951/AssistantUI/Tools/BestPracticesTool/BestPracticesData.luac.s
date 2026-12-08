PROTO_0:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+5]
        8 JUMPIFNOTEQKS                    R0 K3 [""] ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_1:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+5]
        8 JUMPIFNOTEQKS                    R0 K3 [""] ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 JUMPIFNOT                        R1 ; [+1]
       13 RETURN                           R0 1
       14 LOADNIL                          R1
       15 RETURN                           R1 1

PROTO_2:
        0 NEWTABLE                         R1 0 0
        2 FASTCALL1                        TYPEOF R0 ; [+3]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R2 K1 [typeof]
        6 CALL                             R2 1 1
        7 JUMPIFEQKS                       R2 K2 ["table"] ; [+2]
        9 RETURN                           R1 1
       10 MOVE                             R2 R0
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 LOADB                            R7 0
       15 FASTCALL1                        TYPEOF R6 ; [+3]
       16 MOVE                             R9 R6
       17 GETIMPORT                        R8 K1 [typeof]
       19 CALL                             R8 1 1
       20 JUMPIFNOTEQKS                    R8 K3 ["string"] ; [+5]
       22 JUMPIFNOTEQKS                    R6 K4 [""] ; [+2]
       24 LOADB                            R7 0 +1
       25 LOADB                            R7 1
       26 JUMPIFNOT                        R7 ; [+7]
       27 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       29 MOVE                             R8 R1
       30 MOVE                             R9 R6
       31 GETIMPORT                        R7 K6 [table.insert]
       33 CALL                             R7 2 0
       34 FORGLOOP                         R2 2 ; [-21]
       36 RETURN                           R1 1

PROTO_3:
        0 GETIMPORT                        R2 K2 [string.find]
        2 LOADK                            R3 K3 [""]
        3 MOVE                             R4 R0
        4 FASTPCALL                        pcall 3 ; [+2]
        5 GETIMPORT                        R1 K5 [pcall]
        7 CALL                             R1 3 1
        8 RETURN                           R1 1

PROTO_4:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 GETTABLEKS                       R2 R0 K3 ["id"]
       11 LOADB                            R1 0
       12 FASTCALL1                        TYPEOF R2 ; [+3]
       13 MOVE                             R4 R2
       14 GETIMPORT                        R3 K1 [typeof]
       16 CALL                             R3 1 1
       17 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+5]
       19 JUMPIFNOTEQKS                    R2 K5 [""] ; [+2]
       21 LOADB                            R1 0 +1
       22 LOADB                            R1 1
       23 JUMPIFNOT                        R1 ; [+30]
       24 GETTABLEKS                       R2 R0 K6 ["name"]
       26 LOADB                            R1 0
       27 FASTCALL1                        TYPEOF R2 ; [+3]
       28 MOVE                             R4 R2
       29 GETIMPORT                        R3 K1 [typeof]
       31 CALL                             R3 1 1
       32 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+5]
       34 JUMPIFNOTEQKS                    R2 K5 [""] ; [+2]
       36 LOADB                            R1 0 +1
       37 LOADB                            R1 1
       38 JUMPIFNOT                        R1 ; [+15]
       39 GETTABLEKS                       R2 R0 K7 ["summary"]
       41 LOADB                            R1 0
       42 FASTCALL1                        TYPEOF R2 ; [+3]
       43 MOVE                             R4 R2
       44 GETIMPORT                        R3 K1 [typeof]
       46 CALL                             R3 1 1
       47 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+5]
       49 JUMPIFNOTEQKS                    R2 K5 [""] ; [+2]
       51 LOADB                            R1 0 +1
       52 LOADB                            R1 1
       53 JUMPIF                           R1 ; [+2]
       54 LOADNIL                          R1
       55 RETURN                           R1 1
       56 GETTABLEKS                       R1 R0 K8 ["status"]
       58 JUMPIFNOTEQKNIL                  R1 ; [+3]
       60 LOADK                            R1 K9 ["stable"]
       61 JUMP                             ; [+12]
       62 FASTCALL1                        TYPEOF R1 ; [+3]
       63 MOVE                             R3 R1
       64 GETIMPORT                        R2 K1 [typeof]
       66 CALL                             R2 1 1
       67 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+4]
       69 GETUPVAL                         R3 0
       70 GETTABLE                         R2 R3 R1
       71 JUMPIF                           R2 ; [+2]
       72 LOADNIL                          R2
       73 RETURN                           R2 1
       74 NEWTABLE                         R2 0 0
       76 GETUPVAL                         R3 1
       77 GETTABLEKS                       R4 R0 K10 ["detect"]
       79 CALL                             R3 1 3
       80 FORGPREP                         R3
       81 GETIMPORT                        R9 K12 [string.find]
       83 LOADK                            R10 K5 [""]
       84 MOVE                             R11 R7
       85 FASTPCALL                        pcall 3 ; [+2]
       86 GETIMPORT                        R8 K14 [pcall]
       88 CALL                             R8 3 1
       89 JUMPIFNOT                        R8 ; [+7]
       90 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       92 MOVE                             R9 R2
       93 MOVE                             R10 R7
       94 GETIMPORT                        R8 K16 [table.insert]
       96 CALL                             R8 2 0
       97 FORGLOOP                         R3 2 ; [-17]
       99 DUPTABLE                         R3 K26 [{"id", "name", "summary", "status", "area", "releasedAt", "apis", "replaces", "guidance", "docsUrl", "guideUrl", "announcementUrl", "pinned", "detect"}]
      100 GETTABLEKS                       R4 R0 K3 ["id"]
      102 SETTABLEKS                       R4 R3 K3 ["id"]
      104 GETTABLEKS                       R4 R0 K6 ["name"]
      106 SETTABLEKS                       R4 R3 K6 ["name"]
      108 GETTABLEKS                       R4 R0 K7 ["summary"]
      110 SETTABLEKS                       R4 R3 K7 ["summary"]
      112 SETTABLEKS                       R1 R3 K8 ["status"]
      114 GETTABLEKS                       R5 R0 K17 ["area"]
      116 LOADB                            R6 0
      117 FASTCALL1                        TYPEOF R5 ; [+3]
      118 MOVE                             R8 R5
      119 GETIMPORT                        R7 K1 [typeof]
      121 CALL                             R7 1 1
      122 JUMPIFNOTEQKS                    R7 K4 ["string"] ; [+5]
      124 JUMPIFNOTEQKS                    R5 K5 [""] ; [+2]
      126 LOADB                            R6 0 +1
      127 LOADB                            R6 1
      128 JUMPIFNOT                        R6 ; [+2]
      129 MOVE                             R4 R5
      130 JUMP                             ; [+1]
      131 LOADNIL                          R4
      132 SETTABLEKS                       R4 R3 K17 ["area"]
      134 GETTABLEKS                       R5 R0 K18 ["releasedAt"]
      136 LOADB                            R6 0
      137 FASTCALL1                        TYPEOF R5 ; [+3]
      138 MOVE                             R8 R5
      139 GETIMPORT                        R7 K1 [typeof]
      141 CALL                             R7 1 1
      142 JUMPIFNOTEQKS                    R7 K4 ["string"] ; [+5]
      144 JUMPIFNOTEQKS                    R5 K5 [""] ; [+2]
      146 LOADB                            R6 0 +1
      147 LOADB                            R6 1
      148 JUMPIFNOT                        R6 ; [+2]
      149 MOVE                             R4 R5
      150 JUMP                             ; [+1]
      151 LOADNIL                          R4
      152 SETTABLEKS                       R4 R3 K18 ["releasedAt"]
      154 GETUPVAL                         R4 1
      155 GETTABLEKS                       R5 R0 K19 ["apis"]
      157 CALL                             R4 1 1
      158 SETTABLEKS                       R4 R3 K19 ["apis"]
      160 GETUPVAL                         R4 1
      161 GETTABLEKS                       R5 R0 K20 ["replaces"]
      163 CALL                             R4 1 1
      164 SETTABLEKS                       R4 R3 K20 ["replaces"]
      166 GETTABLEKS                       R5 R0 K21 ["guidance"]
      168 LOADB                            R6 0
      169 FASTCALL1                        TYPEOF R5 ; [+3]
      170 MOVE                             R8 R5
      171 GETIMPORT                        R7 K1 [typeof]
      173 CALL                             R7 1 1
      174 JUMPIFNOTEQKS                    R7 K4 ["string"] ; [+5]
      176 JUMPIFNOTEQKS                    R5 K5 [""] ; [+2]
      178 LOADB                            R6 0 +1
      179 LOADB                            R6 1
      180 JUMPIFNOT                        R6 ; [+2]
      181 MOVE                             R4 R5
      182 JUMP                             ; [+1]
      183 LOADNIL                          R4
      184 SETTABLEKS                       R4 R3 K21 ["guidance"]
      186 GETTABLEKS                       R5 R0 K22 ["docsUrl"]
      188 LOADB                            R6 0
      189 FASTCALL1                        TYPEOF R5 ; [+3]
      190 MOVE                             R8 R5
      191 GETIMPORT                        R7 K1 [typeof]
      193 CALL                             R7 1 1
      194 JUMPIFNOTEQKS                    R7 K4 ["string"] ; [+5]
      196 JUMPIFNOTEQKS                    R5 K5 [""] ; [+2]
      198 LOADB                            R6 0 +1
      199 LOADB                            R6 1
      200 JUMPIFNOT                        R6 ; [+2]
      201 MOVE                             R4 R5
      202 JUMP                             ; [+1]
      203 LOADNIL                          R4
      204 SETTABLEKS                       R4 R3 K22 ["docsUrl"]
      206 GETTABLEKS                       R5 R0 K23 ["guideUrl"]
      208 LOADB                            R6 0
      209 FASTCALL1                        TYPEOF R5 ; [+3]
      210 MOVE                             R8 R5
      211 GETIMPORT                        R7 K1 [typeof]
      213 CALL                             R7 1 1
      214 JUMPIFNOTEQKS                    R7 K4 ["string"] ; [+5]
      216 JUMPIFNOTEQKS                    R5 K5 [""] ; [+2]
      218 LOADB                            R6 0 +1
      219 LOADB                            R6 1
      220 JUMPIFNOT                        R6 ; [+2]
      221 MOVE                             R4 R5
      222 JUMP                             ; [+1]
      223 LOADNIL                          R4
      224 SETTABLEKS                       R4 R3 K23 ["guideUrl"]
      226 GETTABLEKS                       R5 R0 K24 ["announcementUrl"]
      228 LOADB                            R6 0
      229 FASTCALL1                        TYPEOF R5 ; [+3]
      230 MOVE                             R8 R5
      231 GETIMPORT                        R7 K1 [typeof]
      233 CALL                             R7 1 1
      234 JUMPIFNOTEQKS                    R7 K4 ["string"] ; [+5]
      236 JUMPIFNOTEQKS                    R5 K5 [""] ; [+2]
      238 LOADB                            R6 0 +1
      239 LOADB                            R6 1
      240 JUMPIFNOT                        R6 ; [+2]
      241 MOVE                             R4 R5
      242 JUMP                             ; [+1]
      243 LOADNIL                          R4
      244 SETTABLEKS                       R4 R3 K24 ["announcementUrl"]
      246 GETTABLEKS                       R5 R0 K25 ["pinned"]
      248 JUMPIFEQKB                       R5 TRUE ; [+2]
      250 LOADB                            R4 0 +1
      251 LOADB                            R4 1
      252 SETTABLEKS                       R4 R3 K25 ["pinned"]
      254 SETTABLEKS                       R2 R3 K10 ["detect"]
      256 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["JSONDecode"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_6:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIFNOT                        R1 ; [+7]
        8 FASTCALL1                        TYPEOF R2 ; [+3]
        9 MOVE                             R4 R2
       10 GETIMPORT                        R3 K3 [typeof]
       12 CALL                             R3 1 1
       13 JUMPIFEQKS                       R3 K4 ["table"] ; [+4]
       15 LOADNIL                          R3
       16 LOADK                            R4 K5 ["invalid JSON"]
       17 RETURN                           R3 2
       18 GETTABLEKS                       R3 R2 K6 ["schemaVersion"]
       20 JUMPIFEQKN                       R3 K7 [1] ; [+13]
       22 LOADNIL                          R3
       23 LOADK                            R4 K8 ["unsupported schemaVersion %*"]
       24 GETTABLEKS                       R7 R2 K6 ["schemaVersion"]
       26 FASTCALL1                        TOSTRING R7 ; [+2]
       27 GETIMPORT                        R6 K10 [tostring]
       29 CALL                             R6 1 1
       30 NAMECALL                         R4 R4 K11 ["format"]
       32 CALL                             R4 2 1
       33 RETURN                           R3 2
       34 GETTABLEKS                       R4 R2 K12 ["features"]
       36 FASTCALL1                        TYPEOF R4 ; [+2]
       37 GETIMPORT                        R3 K3 [typeof]
       39 CALL                             R3 1 1
       40 JUMPIFEQKS                       R3 K4 ["table"] ; [+4]
       42 LOADNIL                          R3
       43 LOADK                            R4 K13 ["missing features array"]
       44 RETURN                           R3 2
       45 NEWTABLE                         R3 0 0
       47 GETTABLEKS                       R4 R2 K12 ["features"]
       49 LOADNIL                          R5
       50 LOADNIL                          R6
       51 FORGPREP                         R4
       52 GETUPVAL                         R9 1
       53 MOVE                             R10 R8
       54 CALL                             R9 1 1
       55 JUMPIFNOT                        R9 ; [+7]
       56 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
       58 MOVE                             R11 R3
       59 MOVE                             R12 R9
       60 GETIMPORT                        R10 K15 [table.insert]
       62 CALL                             R10 2 0
       63 FORGLOOP                         R4 2 ; [-12]
       65 LENGTH                           R4 R3
       66 JUMPIFNOTEQKN                    R4 K16 [0] ; [+4]
       68 LOADNIL                          R4
       69 LOADK                            R5 K17 ["no valid features"]
       70 RETURN                           R4 2
       71 DUPTABLE                         R4 K19 [{"updatedAt", "features"}]
       72 GETTABLEKS                       R6 R2 K18 ["updatedAt"]
       74 LOADB                            R7 0
       75 FASTCALL1                        TYPEOF R6 ; [+3]
       76 MOVE                             R9 R6
       77 GETIMPORT                        R8 K3 [typeof]
       79 CALL                             R8 1 1
       80 JUMPIFNOTEQKS                    R8 K20 ["string"] ; [+5]
       82 JUMPIFNOTEQKS                    R6 K21 [""] ; [+2]
       84 LOADB                            R7 0 +1
       85 LOADB                            R7 1
       86 JUMPIFNOT                        R7 ; [+2]
       87 MOVE                             R5 R6
       88 JUMP                             ; [+1]
       89 LOADNIL                          R5
       90 SETTABLEKS                       R5 R4 K18 ["updatedAt"]
       92 SETTABLEKS                       R3 R4 K12 ["features"]
       94 LOADNIL                          R5
       95 RETURN                           R4 2

PROTO_7:
        0 NEWTABLE                         R1 0 5
        2 GETTABLEKS                       R2 R0 K0 ["id"]
        4 GETTABLEKS                       R3 R0 K1 ["name"]
        6 GETTABLEKS                       R5 R0 K3 ["area"]
        8 ORK                              R4 R5 K2 [""]
        9 GETTABLEKS                       R5 R0 K4 ["summary"]
       11 GETTABLEKS                       R7 R0 K5 ["guidance"]
       13 ORK                              R6 R7 K2 [""]
       14 SETLIST                          R1 R2 5 [1]
       16 GETTABLEKS                       R2 R0 K6 ["apis"]
       18 LOADNIL                          R3
       19 LOADNIL                          R4
       20 FORGPREP                         R2
       21 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       23 MOVE                             R8 R1
       24 MOVE                             R9 R6
       25 GETIMPORT                        R7 K9 [table.insert]
       27 CALL                             R7 2 0
       28 FORGLOOP                         R2 2 ; [-8]
       30 GETTABLEKS                       R2 R0 K10 ["replaces"]
       32 LOADNIL                          R3
       33 LOADNIL                          R4
       34 FORGPREP                         R2
       35 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       37 MOVE                             R8 R1
       38 MOVE                             R9 R6
       39 GETIMPORT                        R7 K9 [table.insert]
       41 CALL                             R7 2 0
       42 FORGLOOP                         R2 2 ; [-8]
       44 GETIMPORT                        R2 K12 [table.concat]
       46 MOVE                             R3 R1
       47 LOADK                            R4 K13 ["\n"]
       48 CALL                             R2 2 1
       49 NAMECALL                         R2 R2 K14 ["lower"]
       51 CALL                             R2 1 -1
       52 RETURN                           R2 -1

PROTO_8:
        0 GETTABLEKS                       R2 R0 K0 ["count"]
        2 GETTABLEKS                       R3 R1 K0 ["count"]
        4 JUMPIFEQ                         R2 R3 ; [+10]
        6 GETTABLEKS                       R3 R0 K0 ["count"]
        8 GETTABLEKS                       R4 R1 K0 ["count"]
       10 JUMPIFLT                         R4 R3 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1
       15 GETTABLEKS                       R3 R0 K1 ["index"]
       17 GETTABLEKS                       R4 R1 K1 ["index"]
       19 JUMPIFLT                         R3 R4 ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 RETURN                           R2 1

PROTO_9:
        0 JUMPIFNOT                        R2 ; [+6]
        1 JUMPIFEQKS                       R2 K0 [""] ; [+5]
        3 NAMECALL                         R3 R2 K1 ["lower"]
        5 CALL                             R3 1 1
        6 JUMP                             ; [+1]
        7 LOADNIL                          R3
        8 NEWTABLE                         R4 0 0
       10 MOVE                             R5 R0
       11 LOADNIL                          R6
       12 LOADNIL                          R7
       13 FORGPREP                         R5
       14 JUMPIFEQKNIL                     R3 ; [+12]
       16 GETTABLEKS                       R10 R9 K2 ["area"]
       18 JUMPIFEQKNIL                     R10 ; [+15]
       20 GETTABLEKS                       R10 R9 K2 ["area"]
       22 NAMECALL                         R10 R10 K1 ["lower"]
       24 CALL                             R10 1 1
       25 JUMPIFNOTEQ                      R10 R3 ; [+8]
       27 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       29 MOVE                             R11 R4
       30 MOVE                             R12 R9
       31 GETIMPORT                        R10 K5 [table.insert]
       33 CALL                             R10 2 0
       34 FORGLOOP                         R5 2 ; [-21]
       36 JUMPIFNOT                        R1 ; [+8]
       37 NAMECALL                         R5 R1 K1 ["lower"]
       39 CALL                             R5 1 1
       40 LOADK                            R7 K6 ["^%s*(.-)%s*$"]
       41 NAMECALL                         R5 R5 K7 ["match"]
       43 CALL                             R5 2 1
       44 JUMP                             ; [+1]
       45 LOADNIL                          R5
       46 JUMPIFEQKNIL                     R5 ; [+3]
       48 JUMPIFNOTEQKS                    R5 K0 [""] ; [+5]
       50 DUPTABLE                         R6 K13 [{["features"], ["omitted"] = 0, ["queried"] = False}]
       51 SETTABLEKS                       R4 R6 K8 ["features"]
       53 RETURN                           R6 1
       54 NEWTABLE                         R6 0 0
       56 NEWTABLE                         R7 0 0
       58 LOADK                            R10 K14 ["%S+"]
       59 NAMECALL                         R8 R5 K15 ["gmatch"]
       61 CALL                             R8 2 3
       62 FORGPREP                         R8
       63 GETTABLE                         R13 R7 R11
       64 JUMPIF                           R13 ; [+9]
       65 LOADB                            R13 1
       66 SETTABLE                         R13 R7 R11
       67 FASTCALL2                        TABLE_INSERT R6 R11 ; [+5]
       69 MOVE                             R14 R6
       70 MOVE                             R15 R11
       71 GETIMPORT                        R13 K5 [table.insert]
       73 CALL                             R13 2 0
       74 FORGLOOP                         R8 1 ; [-12]
       76 NEWTABLE                         R8 0 0
       78 MOVE                             R9 R4
       79 LOADNIL                          R10
       80 LOADNIL                          R11
       81 FORGPREP                         R9
       82 GETUPVAL                         R14 0
       83 MOVE                             R15 R13
       84 CALL                             R14 1 1
       85 LOADN                            R15 0
       86 MOVE                             R16 R6
       87 LOADNIL                          R17
       88 LOADNIL                          R18
       89 FORGPREP                         R16
       90 GETIMPORT                        R21 K18 [string.find]
       92 MOVE                             R22 R14
       93 MOVE                             R23 R20
       94 LOADN                            R24 1
       95 LOADB                            R25 1
       96 CALL                             R21 4 1
       97 JUMPIFNOT                        R21 ; [+1]
       98 ADDK                             R15 R15 K19 [1]
       99 FORGLOOP                         R16 2 ; [-10]
      101 LOADN                            R16 0
      102 JUMPIFNOTLT                      R16 R15 ; [+14]
      104 DUPTABLE                         R18 K23 [{"feature", "count", "index"}]
      105 SETTABLEKS                       R13 R18 K20 ["feature"]
      107 SETTABLEKS                       R15 R18 K21 ["count"]
      109 SETTABLEKS                       R12 R18 K22 ["index"]
      111 FASTCALL2                        TABLE_INSERT R8 R18 ; [+4]
      113 MOVE                             R17 R8
      114 GETIMPORT                        R16 K5 [table.insert]
      116 CALL                             R16 2 0
      117 FORGLOOP                         R9 2 ; [-36]
      119 GETIMPORT                        R9 K25 [table.sort]
      121 MOVE                             R10 R8
      122 DUPCLOSURE                       R11 K26 [PROTO_8]
      123 CALL                             R9 2 0
      124 NEWTABLE                         R9 0 0
      126 MOVE                             R10 R8
      127 LOADNIL                          R11
      128 LOADNIL                          R12
      129 FORGPREP                         R10
      130 GETTABLEKS                       R17 R14 K20 ["feature"]
      132 FASTCALL2                        TABLE_INSERT R9 R17 ; [+4]
      134 MOVE                             R16 R9
      135 GETIMPORT                        R15 K5 [table.insert]
      137 CALL                             R15 2 0
      138 FORGLOOP                         R10 2 ; [-9]
      140 NEWTABLE                         R10 0 0
      142 LOADN                            R13 1
      143 LENGTH                           R15 R9
      144 FASTCALL2K                       MATH_MIN R15 K27 ; [+4]
      146 LOADK                            R16 K27 [5]
      147 GETIMPORT                        R14 K30 [math.min]
      149 CALL                             R14 2 1
      150 MOVE                             R11 R14
      151 LOADN                            R12 1
      152 FORNPREP                         R11
      153 GETTABLE                         R16 R9 R13
      154 FASTCALL2                        TABLE_INSERT R10 R16 ; [+4]
      156 MOVE                             R15 R10
      157 GETIMPORT                        R14 K5 [table.insert]
      159 CALL                             R14 2 0
      160 FORNLOOP                         R11
      161 DUPTABLE                         R11 K32 [{["features"], ["omitted"], ["queried"] = True}]
      162 SETTABLEKS                       R10 R11 K8 ["features"]
      164 LOADN                            R13 0
      165 LENGTH                           R15 R9
      166 SUBK                             R14 R15 K27 [5]
      167 FASTCALL2                        MATH_MAX R13 R14 ; [+3]
      169 GETIMPORT                        R12 K34 [math.max]
      171 CALL                             R12 2 1
      172 SETTABLEKS                       R12 R11 K9 ["omitted"]
      174 RETURN                           R11 1

PROTO_10:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R3 R0
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 GETTABLEKS                       R8 R7 K0 ["area"]
       10 JUMPIFNOT                        R8 ; [+16]
       11 GETTABLEKS                       R9 R7 K0 ["area"]
       13 GETTABLE                         R8 R1 R9
       14 JUMPIF                           R8 ; [+12]
       15 GETTABLEKS                       R8 R7 K0 ["area"]
       17 LOADB                            R9 1
       18 SETTABLE                         R9 R1 R8
       19 GETTABLEKS                       R10 R7 K0 ["area"]
       21 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       23 MOVE                             R9 R2
       24 GETIMPORT                        R8 K3 [table.insert]
       26 CALL                             R8 2 0
       27 FORGLOOP                         R3 2 ; [-20]
       29 GETIMPORT                        R3 K5 [table.sort]
       31 MOVE                             R4 R2
       32 CALL                             R3 1 0
       33 RETURN                           R2 1

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["status"]
        2 JUMPIFNOTEQKS                    R1 K1 ["deprecated"] ; [+3]
        4 LOADK                            R1 K2 ["DEPRECATED"]
        5 RETURN                           R1 1
        6 GETTABLEKS                       R1 R0 K0 ["status"]
        8 JUMPIFNOTEQKS                    R1 K3 ["beta"] ; [+3]
       10 LOADK                            R1 K4 ["BETA"]
       11 RETURN                           R1 1
       12 LOADK                            R1 K5 [""]
       13 RETURN                           R1 1

PROTO_12:
        0 GETTABLEKS                       R2 R0 K0 ["status"]
        2 JUMPIFNOTEQKS                    R2 K1 ["deprecated"] ; [+3]
        4 LOADK                            R1 K2 ["DEPRECATED"]
        5 JUMP                             ; [+7]
        6 GETTABLEKS                       R2 R0 K0 ["status"]
        8 JUMPIFNOTEQKS                    R2 K3 ["beta"] ; [+3]
       10 LOADK                            R1 K4 ["BETA"]
       11 JUMP                             ; [+1]
       12 LOADK                            R1 K5 [""]
       13 NEWTABLE                         R2 0 0
       15 JUMPIFEQKS                       R1 K5 [""] ; [+8]
       17 FASTCALL2                        TABLE_INSERT R2 R1 ; [+5]
       19 MOVE                             R4 R2
       20 MOVE                             R5 R1
       21 GETIMPORT                        R3 K8 [table.insert]
       23 CALL                             R3 2 0
       24 GETTABLEKS                       R3 R0 K9 ["area"]
       26 JUMPIFNOT                        R3 ; [+8]
       27 GETTABLEKS                       R5 R0 K9 ["area"]
       29 FASTCALL2                        TABLE_INSERT R2 R5 ; [+4]
       31 MOVE                             R4 R2
       32 GETIMPORT                        R3 K8 [table.insert]
       34 CALL                             R3 2 0
       35 LENGTH                           R4 R2
       36 LOADN                            R5 0
       37 JUMPIFNOTLT                      R5 R4 ; [+13]
       39 LOADK                            R3 K10 ["## %* (%*)"]
       40 GETTABLEKS                       R5 R0 K11 ["name"]
       42 GETIMPORT                        R6 K13 [table.concat]
       44 MOVE                             R7 R2
       45 LOADK                            R8 K14 [", "]
       46 CALL                             R6 2 1
       47 NAMECALL                         R3 R3 K15 ["format"]
       49 CALL                             R3 3 1
       50 JUMP                             ; [+6]
       51 LOADK                            R3 K16 ["## %*"]
       52 GETTABLEKS                       R5 R0 K11 ["name"]
       54 NAMECALL                         R3 R3 K15 ["format"]
       56 CALL                             R3 2 1
       57 NEWTABLE                         R4 0 2
       59 MOVE                             R5 R3
       60 GETTABLEKS                       R6 R0 K17 ["summary"]
       62 SETLIST                          R4 R5 2 [1]
       64 GETTABLEKS                       R6 R0 K18 ["apis"]
       66 LENGTH                           R5 R6
       67 LOADN                            R6 0
       68 JUMPIFNOTLT                      R6 R5 ; [+25]
       70 GETTABLEKS                       R6 R0 K0 ["status"]
       72 JUMPIFNOTEQKS                    R6 K1 ["deprecated"] ; [+3]
       74 LOADK                            R5 K19 ["Deprecated, don't use"]
       75 JUMP                             ; [+1]
       76 LOADK                            R5 K20 ["APIs"]
       77 LOADK                            R8 K21 ["%*: %*"]
       78 MOVE                             R10 R5
       79 GETIMPORT                        R11 K13 [table.concat]
       81 GETTABLEKS                       R12 R0 K18 ["apis"]
       83 LOADK                            R13 K14 [", "]
       84 CALL                             R11 2 1
       85 NAMECALL                         R8 R8 K15 ["format"]
       87 CALL                             R8 3 1
       88 FASTCALL2                        TABLE_INSERT R4 R8 ; [+4]
       90 MOVE                             R7 R4
       91 GETIMPORT                        R6 K8 [table.insert]
       93 CALL                             R6 2 0
       94 GETTABLEKS                       R6 R0 K22 ["replaces"]
       96 LENGTH                           R5 R6
       97 LOADN                            R6 0
       98 JUMPIFNOTLT                      R6 R5 ; [+17]
      100 LOADK                            R7 K23 ["Instead of: %*"]
      101 GETIMPORT                        R9 K13 [table.concat]
      103 GETTABLEKS                       R10 R0 K22 ["replaces"]
      105 LOADK                            R11 K24 ["; "]
      106 CALL                             R9 2 1
      107 NAMECALL                         R7 R7 K15 ["format"]
      109 CALL                             R7 2 1
      110 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
      112 MOVE                             R6 R4
      113 GETIMPORT                        R5 K8 [table.insert]
      115 CALL                             R5 2 0
      116 GETTABLEKS                       R5 R0 K25 ["guidance"]
      118 JUMPIFNOT                        R5 ; [+12]
      119 LOADK                            R7 K26 ["Guidance: %*"]
      120 GETTABLEKS                       R9 R0 K25 ["guidance"]
      122 NAMECALL                         R7 R7 K15 ["format"]
      124 CALL                             R7 2 1
      125 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
      127 MOVE                             R6 R4
      128 GETIMPORT                        R5 K8 [table.insert]
      130 CALL                             R5 2 0
      131 GETTABLEKS                       R5 R0 K0 ["status"]
      133 JUMPIFNOTEQKS                    R5 K3 ["beta"] ; [+8]
      135 FASTCALL2K                       TABLE_INSERT R4 K27 ; [+5]
      137 MOVE                             R6 R4
      138 LOADK                            R7 K27 ["Beta: it might not be enabled in this place. If it has no effect in a playtest, tell the user it needs the beta instead of debugging it or faking it another way."]
      139 GETIMPORT                        R5 K8 [table.insert]
      141 CALL                             R5 2 0
      142 GETTABLEKS                       R5 R0 K28 ["docsUrl"]
      144 JUMPIFNOT                        R5 ; [+12]
      145 LOADK                            R7 K29 ["Docs: %*"]
      146 GETTABLEKS                       R9 R0 K28 ["docsUrl"]
      148 NAMECALL                         R7 R7 K15 ["format"]
      150 CALL                             R7 2 1
      151 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
      153 MOVE                             R6 R4
      154 GETIMPORT                        R5 K8 [table.insert]
      156 CALL                             R5 2 0
      157 GETTABLEKS                       R5 R0 K30 ["guideUrl"]
      159 JUMPIFNOT                        R5 ; [+12]
      160 LOADK                            R7 K31 ["Guide: %*"]
      161 GETTABLEKS                       R9 R0 K30 ["guideUrl"]
      163 NAMECALL                         R7 R7 K15 ["format"]
      165 CALL                             R7 2 1
      166 FASTCALL2                        TABLE_INSERT R4 R7 ; [+4]
      168 MOVE                             R6 R4
      169 GETIMPORT                        R5 K8 [table.insert]
      171 CALL                             R5 2 0
      172 GETIMPORT                        R5 K13 [table.concat]
      174 MOVE                             R6 R4
      175 LOADK                            R7 K32 ["\n"]
      176 CALL                             R5 2 -1
      177 RETURN                           R5 -1

PROTO_13:
        0 NEWTABLE                         R2 0 0
        2 LOADN                            R5 1
        3 LENGTH                           R7 R0
        4 FASTCALL2                        MATH_MIN R7 R1 ; [+4]
        6 MOVE                             R8 R1
        7 GETIMPORT                        R6 K2 [math.min]
        9 CALL                             R6 2 1
       10 MOVE                             R3 R6
       11 LOADN                            R4 1
       12 FORNPREP                         R3
       13 GETTABLE                         R8 R0 R5
       14 FASTCALL2                        TABLE_INSERT R2 R8 ; [+4]
       16 MOVE                             R7 R2
       17 GETIMPORT                        R6 K5 [table.insert]
       19 CALL                             R6 2 0
       20 FORNLOOP                         R3
       21 RETURN                           R2 1

PROTO_14:
        0 GETIMPORT                        R2 K2 [table.concat]
        2 GETTABLEKS                       R4 R0 K3 ["apis"]
        4 NEWTABLE                         R3 0 0
        6 LOADN                            R7 1
        7 LENGTH                           R9 R4
        8 FASTCALL2K                       MATH_MIN R9 K4 ; [+4]
       10 LOADK                            R10 K4 [3]
       11 GETIMPORT                        R8 K7 [math.min]
       13 CALL                             R8 2 1
       14 MOVE                             R5 R8
       15 LOADN                            R6 1
       16 FORNPREP                         R5
       17 GETTABLE                         R10 R4 R7
       18 FASTCALL2                        TABLE_INSERT R3 R10 ; [+4]
       20 MOVE                             R9 R3
       21 GETIMPORT                        R8 K9 [table.insert]
       23 CALL                             R8 2 0
       24 FORNLOOP                         R5
       25 LOADK                            R4 K10 [", "]
       26 CALL                             R2 2 1
       27 JUMPIFNOT                        R1 ; [+57]
       28 LOADK                            R3 K11 ["- %*"]
       29 GETTABLEKS                       R5 R0 K12 ["name"]
       31 NAMECALL                         R3 R3 K13 ["format"]
       33 CALL                             R3 2 1
       34 GETTABLEKS                       R4 R0 K14 ["status"]
       36 JUMPIFNOTEQKS                    R4 K15 ["deprecated"] ; [+8]
       38 MOVE                             R4 R3
       39 LOADK                            R5 K16 [" [DEPRECATED]; don't use %*"]
       40 MOVE                             R7 R2
       41 NAMECALL                         R5 R5 K13 ["format"]
       43 CALL                             R5 2 1
       44 CONCAT                           R3 R4 R5
       45 GETTABLEKS                       R5 R0 K17 ["replaces"]
       47 LENGTH                           R4 R5
       48 LOADN                            R5 0
       49 JUMPIFNOTLT                      R5 R4 ; [+34]
       51 MOVE                             R4 R3
       52 LOADK                            R5 K18 ["; replaces %*"]
       53 GETIMPORT                        R7 K2 [table.concat]
       55 GETTABLEKS                       R9 R0 K17 ["replaces"]
       57 NEWTABLE                         R8 0 0
       59 LOADN                            R12 1
       60 LENGTH                           R14 R9
       61 FASTCALL2K                       MATH_MIN R14 K19 ; [+4]
       63 LOADK                            R15 K19 [2]
       64 GETIMPORT                        R13 K7 [math.min]
       66 CALL                             R13 2 1
       67 MOVE                             R10 R13
       68 LOADN                            R11 1
       69 FORNPREP                         R10
       70 GETTABLE                         R15 R9 R12
       71 FASTCALL2                        TABLE_INSERT R8 R15 ; [+4]
       73 MOVE                             R14 R8
       74 GETIMPORT                        R13 K9 [table.insert]
       76 CALL                             R13 2 0
       77 FORNLOOP                         R10
       78 LOADK                            R9 K10 [", "]
       79 CALL                             R7 2 1
       80 NAMECALL                         R5 R5 K13 ["format"]
       82 CALL                             R5 2 1
       83 CONCAT                           R3 R4 R5
       84 RETURN                           R3 1
       85 GETTABLEKS                       R3 R0 K14 ["status"]
       87 JUMPIFNOTEQKS                    R3 K15 ["deprecated"] ; [+9]
       89 LOADK                            R3 K20 ["- %* (DEPRECATED): don't use %*"]
       90 GETTABLEKS                       R5 R0 K12 ["name"]
       92 MOVE                             R6 R2
       93 NAMECALL                         R3 R3 K13 ["format"]
       95 CALL                             R3 3 1
       96 RETURN                           R3 1
       97 LOADK                            R3 K11 ["- %*"]
       98 GETTABLEKS                       R5 R0 K12 ["name"]
      100 NAMECALL                         R3 R3 K13 ["format"]
      102 CALL                             R3 2 1
      103 GETTABLEKS                       R4 R0 K14 ["status"]
      105 JUMPIFNOTEQKS                    R4 K21 ["beta"] ; [+4]
      107 MOVE                             R4 R3
      108 LOADK                            R5 K22 [" (BETA)"]
      109 CONCAT                           R3 R4 R5
      110 JUMPIFEQKS                       R2 K23 [""] ; [+8]
      112 MOVE                             R4 R3
      113 LOADK                            R5 K24 [": %*"]
      114 MOVE                             R7 R2
      115 NAMECALL                         R5 R5 K13 ["format"]
      117 CALL                             R5 2 1
      118 CONCAT                           R3 R4 R5
      119 GETTABLEKS                       R5 R0 K17 ["replaces"]
      121 LENGTH                           R4 R5
      122 LOADN                            R5 0
      123 JUMPIFNOTLT                      R5 R4 ; [+13]
      125 MOVE                             R4 R3
      126 LOADK                            R5 K25 ["; instead of %*"]
      127 GETIMPORT                        R7 K2 [table.concat]
      129 GETTABLEKS                       R8 R0 K17 ["replaces"]
      131 LOADK                            R9 K26 ["; "]
      132 CALL                             R7 2 1
      133 NAMECALL                         R5 R5 K13 ["format"]
      135 CALL                             R5 2 1
      136 CONCAT                           R3 R4 R5
      137 RETURN                           R3 1

PROTO_15:
        0 GETIMPORT                        R2 K2 [table.create]
        2 LENGTH                           R3 R0
        3 CALL                             R2 1 1
        4 MOVE                             R3 R0
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 GETUPVAL                         R10 0
        9 MOVE                             R11 R7
       10 MOVE                             R12 R1
       11 CALL                             R10 2 1
       12 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       14 MOVE                             R9 R2
       15 GETIMPORT                        R8 K4 [table.insert]
       17 CALL                             R8 2 0
       18 FORGLOOP                         R3 2 ; [-11]
       20 GETIMPORT                        R3 K6 [table.concat]
       22 MOVE                             R4 R2
       23 LOADK                            R5 K7 ["\n"]
       24 CALL                             R3 2 -1
       25 RETURN                           R3 -1

PROTO_16:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["apis"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 LOADK                            R9 K1 ["([%w_]+)%s*$"]
        8 NAMECALL                         R7 R6 K2 ["match"]
       10 CALL                             R7 2 1
       11 JUMPIFNOT                        R7 ; [+11]
       12 LENGTH                           R8 R7
       13 LOADN                            R9 4
       14 JUMPIFNOTLE                      R9 R8 ; [+8]
       16 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       18 MOVE                             R9 R1
       19 MOVE                             R10 R7
       20 GETIMPORT                        R8 K5 [table.insert]
       22 CALL                             R8 2 0
       23 FORGLOOP                         R2 2 ; [-17]
       25 RETURN                           R1 1

PROTO_17:
        0 GETTABLEKS                       R2 R0 K0 ["detect"]
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETIMPORT                        R7 K3 [string.find]
        7 MOVE                             R8 R6
        8 MOVE                             R9 R1
        9 CALL                             R7 2 1
       10 JUMPIFNOT                        R7 ; [+2]
       11 LOADB                            R7 1
       12 RETURN                           R7 1
       13 FORGLOOP                         R2 2 ; [-9]
       15 LOADB                            R2 0
       16 RETURN                           R2 1

PROTO_18:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 3
        3 FORGPREP                         R2
        4 LOADK                            R7 K0 ["%%f[%%w_]%*%%f[^%%w_]"]
        5 MOVE                             R9 R6
        6 NAMECALL                         R7 R7 K1 ["format"]
        8 CALL                             R7 2 1
        9 GETUPVAL                         R8 1
       10 MOVE                             R9 R0
       11 MOVE                             R10 R7
       12 CALL                             R8 2 1
       13 JUMPIF                           R8 ; [+8]
       14 GETIMPORT                        R8 K4 [string.find]
       16 MOVE                             R9 R1
       17 MOVE                             R10 R7
       18 CALL                             R8 2 1
       19 JUMPIFNOT                        R8 ; [+2]
       20 LOADB                            R8 1
       21 RETURN                           R8 1
       22 FORGLOOP                         R2 2 ; [-19]
       24 LOADB                            R2 0
       25 RETURN                           R2 1

PROTO_19:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R9 R7 K0 ["detect"]
        8 LENGTH                           R8 R9
        9 JUMPIFEQKN                       R8 K1 [0] ; [+63]
       11 GETTABLEKS                       R8 R7 K2 ["status"]
       13 JUMPIFEQKS                       R8 K3 ["deprecated"] ; [+6]
       15 GETUPVAL                         R8 0
       16 MOVE                             R9 R7
       17 MOVE                             R10 R1
       18 CALL                             R8 2 1
       19 JUMPIF                           R8 ; [+53]
       20 GETTABLEKS                       R8 R7 K0 ["detect"]
       22 LOADNIL                          R9
       23 LOADNIL                          R10
       24 FORGPREP                         R8
       25 GETIMPORT                        R14 K6 [string.find]
       27 MOVE                             R15 R1
       28 MOVE                             R16 R12
       29 FASTPCALL                        pcall 3 ; [+2]
       30 GETIMPORT                        R13 K8 [pcall]
       32 CALL                             R13 3 3
       33 JUMPIFNOT                        R13 ; [+37]
       34 JUMPIFNOT                        R14 ; [+36]
       35 FASTCALL3                        STRING_SUB R1 R14 R15
       37 MOVE                             R17 R1
       38 MOVE                             R18 R14
       39 MOVE                             R19 R15
       40 GETIMPORT                        R16 K10 [string.sub]
       42 CALL                             R16 3 1
       43 LOADB                            R17 0
       44 LENGTH                           R18 R16
       45 LOADN                            R19 60
       46 JUMPIFNOTLE                      R18 R19 ; [+8]
       48 LOADK                            R20 K11 ["\n"]
       49 LOADN                            R21 1
       50 LOADB                            R22 1
       51 NAMECALL                         R18 R16 K5 ["find"]
       53 CALL                             R18 4 1
       54 NOT                              R17 R18
       55 DUPTABLE                         R20 K14 [{"feature", "matched"}]
       56 SETTABLEKS                       R7 R20 K12 ["feature"]
       58 JUMPIFNOT                        R17 ; [+2]
       59 MOVE                             R21 R16
       60 JUMP                             ; [+1]
       61 LOADNIL                          R21
       62 SETTABLEKS                       R21 R20 K13 ["matched"]
       64 FASTCALL2                        TABLE_INSERT R2 R20 ; [+4]
       66 MOVE                             R19 R2
       67 GETIMPORT                        R18 K17 [table.insert]
       69 CALL                             R18 2 0
       70 JUMP                             ; [+2]
       71 FORGLOOP                         R8 2 ; [-47]
       73 FORGLOOP                         R3 2 ; [-68]
       75 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K6 [table.freeze]
        9 DUPTABLE                         R2 K11 [{["beta"] = True, ["stable"] = True, ["deprecated"] = True}]
       10 CALL                             R1 1 1
       11 DUPCLOSURE                       R2 K12 [PROTO_0]
       12 DUPCLOSURE                       R3 K13 [PROTO_1]
       13 DUPCLOSURE                       R4 K14 [PROTO_2]
       14 DUPCLOSURE                       R5 K15 [PROTO_3]
       15 DUPCLOSURE                       R6 K16 [PROTO_4]
       16 CAPTURE                          VAL R1
       17 CAPTURE                          VAL R4
       18 DUPCLOSURE                       R7 K17 [PROTO_6]
       19 CAPTURE                          VAL R0
       20 CAPTURE                          VAL R6
       21 DUPCLOSURE                       R8 K18 [PROTO_7]
       22 DUPCLOSURE                       R9 K19 [PROTO_9]
       23 CAPTURE                          VAL R8
       24 DUPCLOSURE                       R10 K20 [PROTO_10]
       25 DUPCLOSURE                       R11 K21 [PROTO_11]
       26 DUPCLOSURE                       R12 K22 [PROTO_12]
       27 DUPCLOSURE                       R13 K23 [PROTO_13]
       28 DUPCLOSURE                       R14 K24 [PROTO_14]
       29 DUPCLOSURE                       R15 K25 [PROTO_15]
       30 CAPTURE                          VAL R14
       31 DUPCLOSURE                       R16 K26 [PROTO_16]
       32 DUPCLOSURE                       R17 K27 [PROTO_17]
       33 DUPCLOSURE                       R18 K28 [PROTO_18]
       34 CAPTURE                          VAL R16
       35 CAPTURE                          VAL R17
       36 DUPCLOSURE                       R19 K29 [PROTO_19]
       37 CAPTURE                          VAL R18
       38 DUPTABLE                         R20 K42 [{["MAX_SEARCH_RESULTS"] = 5, ["SUPPORTED_SCHEMA_VERSION"] = 1, ["findReplacedUsage"], ["formatFeature"], ["formatHeadline"], ["formatHeadlines"], ["getAreas"], ["parse"], ["search"], ["statusTag"]}]
       39 SETTABLEKS                       R19 R20 K34 ["findReplacedUsage"]
       41 SETTABLEKS                       R12 R20 K35 ["formatFeature"]
       43 SETTABLEKS                       R14 R20 K36 ["formatHeadline"]
       45 SETTABLEKS                       R15 R20 K37 ["formatHeadlines"]
       47 SETTABLEKS                       R10 R20 K38 ["getAreas"]
       49 SETTABLEKS                       R7 R20 K39 ["parse"]
       51 SETTABLEKS                       R9 R20 K40 ["search"]
       53 SETTABLEKS                       R11 R20 K41 ["statusTag"]
       55 RETURN                           R20 1
