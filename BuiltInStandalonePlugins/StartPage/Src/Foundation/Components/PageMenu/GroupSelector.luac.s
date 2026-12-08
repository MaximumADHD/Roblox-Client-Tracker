PROTO_0:
        0 LOADK                            R1 K0 ["%*:%*"]
        1 GETTABLEKS                       R3 R0 K1 ["creatorType"]
        3 GETTABLEKS                       R3 R3 K2 ["Name"]
        5 GETTABLEKS                       R4 R0 K3 ["id"]
        7 NAMECALL                         R1 R1 K4 ["format"]
        9 CALL                             R1 3 1
       10 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K6 [{"LayoutOrder", "Image", "ScaleType", "tag", "testId"}]
        5 GETTABLEKS                       R4 R0 K7 ["layoutOrder"]
        7 SETTABLEKS                       R4 R3 K1 ["LayoutOrder"]
        9 GETUPVAL                         R4 2
       10 GETUPVAL                         R6 3
       11 GETTABLEKS                       R7 R0 K8 ["creatorType"]
       13 GETTABLE                         R5 R6 R7
       14 GETTABLEKS                       R6 R0 K9 ["id"]
       16 GETUPVAL                         R7 4
       17 GETTABLEKS                       R7 R7 K10 ["Medium"]
       19 CALL                             R4 3 1
       20 SETTABLEKS                       R4 R3 K2 ["Image"]
       22 GETIMPORT                        R4 K13 [Enum.ScaleType.Crop]
       24 SETTABLEKS                       R4 R3 K3 ["ScaleType"]
       26 NEWTABLE                         R4 4 0
       28 LOADB                            R5 1
       29 SETTABLEKS                       R5 R4 K14 ["size-600 clip"]
       31 GETTABLEKS                       R6 R0 K8 ["creatorType"]
       33 GETIMPORT                        R7 K17 [Enum.CreatorType.User]
       35 JUMPIFEQ                         R6 R7 ; [+2]
       37 LOADB                            R5 0 +1
       38 LOADB                            R5 1
       39 SETTABLEKS                       R5 R4 K18 ["radius-circle"]
       41 GETTABLEKS                       R6 R0 K8 ["creatorType"]
       43 GETIMPORT                        R7 K20 [Enum.CreatorType.Group]
       45 JUMPIFEQ                         R6 R7 ; [+2]
       47 LOADB                            R5 0 +1
       48 LOADB                            R5 1
       49 SETTABLEKS                       R5 R4 K21 ["radius-small"]
       51 SETTABLEKS                       R4 R3 K4 ["tag"]
       53 GETTABLEKS                       R4 R0 K5 ["testId"]
       55 SETTABLEKS                       R4 R3 K5 ["testId"]
       57 CALL                             R1 2 -1
       58 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+52]
        2 NEWTABLE                         R1 0 0
        4 MOVE                             R2 R0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETTABLEKS                       R8 R6 K0 ["Key"]
       10 FASTCALL1                        TONUMBER R8 ; [+2]
       11 GETIMPORT                        R7 K2 [tonumber]
       13 CALL                             R7 1 1
       14 JUMPIFEQKNIL                     R7 ; [+33]
       16 GETTABLEKS                       R9 R6 K3 ["DropdownLabel"]
       18 FASTCALL1                        TYPEOF R9 ; [+2]
       19 GETIMPORT                        R8 K5 [typeof]
       21 CALL                             R8 1 1
       22 JUMPIFNOTEQKS                    R8 K6 ["string"] ; [+25]
       24 DUPTABLE                         R10 K9 [{"identity", "createdAt"}]
       25 DUPTABLE                         R11 K13 [{"creatorType", "id", "name"}]
       26 GETIMPORT                        R12 K17 [Enum.CreatorType.Group]
       28 SETTABLEKS                       R12 R11 K10 ["creatorType"]
       30 SETTABLEKS                       R7 R11 K11 ["id"]
       32 GETTABLEKS                       R12 R6 K3 ["DropdownLabel"]
       34 SETTABLEKS                       R12 R11 K12 ["name"]
       36 SETTABLEKS                       R11 R10 K7 ["identity"]
       38 GETTABLEKS                       R11 R6 K18 ["CreatedAt"]
       40 SETTABLEKS                       R11 R10 K8 ["createdAt"]
       42 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       44 MOVE                             R9 R1
       45 GETIMPORT                        R8 K21 [table.insert]
       47 CALL                             R8 2 0
       48 FORGLOOP                         R2 2 ; [-41]
       50 GETUPVAL                         R2 1
       51 MOVE                             R3 R1
       52 CALL                             R2 1 0
       53 RETURN                           R0 0
       54 NEWTABLE                         R1 0 0
       56 MOVE                             R2 R0
       57 LOADNIL                          R3
       58 LOADNIL                          R4
       59 FORGPREP                         R2
       60 GETTABLEKS                       R8 R6 K0 ["Key"]
       62 FASTCALL1                        TONUMBER R8 ; [+2]
       63 GETIMPORT                        R7 K2 [tonumber]
       65 CALL                             R7 1 1
       66 JUMPIFEQKNIL                     R7 ; [+26]
       68 GETTABLEKS                       R9 R6 K3 ["DropdownLabel"]
       70 FASTCALL1                        TYPEOF R9 ; [+2]
       71 GETIMPORT                        R8 K5 [typeof]
       73 CALL                             R8 1 1
       74 JUMPIFNOTEQKS                    R8 K6 ["string"] ; [+18]
       76 DUPTABLE                         R10 K13 [{"creatorType", "id", "name"}]
       77 GETIMPORT                        R11 K17 [Enum.CreatorType.Group]
       79 SETTABLEKS                       R11 R10 K10 ["creatorType"]
       81 SETTABLEKS                       R7 R10 K11 ["id"]
       83 GETTABLEKS                       R11 R6 K3 ["DropdownLabel"]
       85 SETTABLEKS                       R11 R10 K12 ["name"]
       87 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       89 MOVE                             R9 R1
       90 GETIMPORT                        R8 K21 [table.insert]
       92 CALL                             R8 2 0
       93 FORGLOOP                         R2 2 ; [-34]
       95 GETUPVAL                         R2 2
       96 MOVE                             R3 R1
       97 CALL                             R2 1 0
       98 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_4:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 CALL                             R1 2 3
        6 FORGPREP                         R1
        7 GETTABLEKS                       R8 R5 K0 ["identity"]
        9 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       11 MOVE                             R7 R0
       12 GETIMPORT                        R6 K3 [table.insert]
       14 CALL                             R6 2 0
       15 FORGLOOP                         R1 2 ; [-9]
       17 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADK                            R1 K0 [""]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["setSelectedCreator"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 JUMP                             ; [+3]
        8 GETUPVAL                         R1 1
        9 MOVE                             R2 R0
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 2
       12 LOADB                            R2 0
       13 CALL                             R1 1 0
       14 GETUPVAL                         R1 3
       15 LOADK                            R2 K1 [""]
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKS                    R1 K0 [""] ; [+3]
        3 LOADB                            R1 1
        4 RETURN                           R1 1
        5 GETIMPORT                        R2 K3 [string.find]
        7 GETIMPORT                        R3 K5 [string.lower]
        9 MOVE                             R4 R0
       10 CALL                             R3 1 1
       11 GETIMPORT                        R4 K5 [string.lower]
       13 GETUPVAL                         R5 0
       14 CALL                             R4 1 1
       15 LOADN                            R5 1
       16 LOADB                            R6 1
       17 CALL                             R2 4 1
       18 JUMPIFNOTEQKNIL                  R2 ; [+2]
       20 LOADB                            R1 0 +1
       21 LOADB                            R1 1
       22 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["%*:%*"]
        2 GETTABLEKS                       R5 R2 K1 ["creatorType"]
        4 GETTABLEKS                       R5 R5 K2 ["Name"]
        6 GETTABLEKS                       R6 R2 K3 ["id"]
        8 NAMECALL                         R3 R3 K4 ["format"]
       10 CALL                             R3 3 1
       11 MOVE                             R1 R3
       12 JUMPIFNOTEQ                      R0 R1 ; [+20]
       14 GETUPVAL                         R1 0
       15 GETUPVAL                         R2 1
       16 JUMPIFNOT                        R2 ; [+6]
       17 GETUPVAL                         R2 1
       18 GETTABLEKS                       R2 R2 K5 ["setSelectedCreator"]
       20 MOVE                             R3 R1
       21 CALL                             R2 1 0
       22 JUMP                             ; [+3]
       23 GETUPVAL                         R2 2
       24 MOVE                             R3 R1
       25 CALL                             R2 1 0
       26 GETUPVAL                         R2 3
       27 LOADB                            R3 0
       28 CALL                             R2 1 0
       29 GETUPVAL                         R2 4
       30 LOADK                            R3 K6 [""]
       31 CALL                             R2 1 0
       32 RETURN                           R0 0
       33 GETUPVAL                         R1 5
       34 LOADNIL                          R2
       35 LOADNIL                          R3
       36 FORGPREP                         R1
       37 LOADK                            R6 K0 ["%*:%*"]
       38 GETTABLEKS                       R8 R5 K1 ["creatorType"]
       40 GETTABLEKS                       R8 R8 K2 ["Name"]
       42 GETTABLEKS                       R9 R5 K3 ["id"]
       44 NAMECALL                         R6 R6 K4 ["format"]
       46 CALL                             R6 3 1
       47 JUMPIFNOTEQ                      R0 R6 ; [+19]
       49 GETUPVAL                         R6 1
       50 JUMPIFNOT                        R6 ; [+6]
       51 GETUPVAL                         R6 1
       52 GETTABLEKS                       R6 R6 K5 ["setSelectedCreator"]
       54 MOVE                             R7 R5
       55 CALL                             R6 1 0
       56 JUMP                             ; [+3]
       57 GETUPVAL                         R6 2
       58 MOVE                             R7 R5
       59 CALL                             R6 1 0
       60 GETUPVAL                         R6 3
       61 LOADB                            R7 0
       62 CALL                             R6 1 0
       63 GETUPVAL                         R6 4
       64 LOADK                            R7 K6 [""]
       65 CALL                             R6 1 0
       66 RETURN                           R0 0
       67 FORGLOOP                         R1 2 ; [-31]
       69 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+7]
        2 GETUPVAL                         R0 1
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 LOADK                            R1 K0 [""]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0
        9 GETUPVAL                         R0 1
       10 LOADB                            R1 1
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 2
        7 CALL                             R3 0 1
        8 GETUPVAL                         R4 3
        9 LOADK                            R5 K1 ["PointingHand"]
       10 CALL                             R4 1 1
       11 GETUPVAL                         R5 4
       12 GETTABLEKS                       R5 R5 K2 ["useContext"]
       14 GETUPVAL                         R6 5
       15 CALL                             R5 1 1
       16 GETUPVAL                         R6 6
       17 GETTABLEKS                       R6 R6 K3 ["StudioService"]
       19 NAMECALL                         R6 R6 K4 ["GetUserId"]
       21 CALL                             R6 1 1
       22 FASTCALL1                        TYPEOF R6 ; [+3]
       23 MOVE                             R9 R6
       24 GETIMPORT                        R8 K6 [typeof]
       26 CALL                             R8 1 1
       27 JUMPIFNOTEQKS                    R8 K7 ["number"] ; [+3]
       29 MOVE                             R7 R6
       30 JUMP                             ; [+1]
       31 LOADN                            R7 0
       32 DUPTABLE                         R8 K11 [{"creatorType", "id", "name"}]
       33 GETIMPORT                        R9 K15 [Enum.CreatorType.User]
       35 SETTABLEKS                       R9 R8 K8 ["creatorType"]
       37 SETTABLEKS                       R7 R8 K9 ["id"]
       39 ORK                              R9 R3 K16 [""]
       40 SETTABLEKS                       R9 R8 K10 ["name"]
       42 GETUPVAL                         R9 4
       43 GETTABLEKS                       R9 R9 K17 ["useState"]
       45 NEWTABLE                         R10 0 0
       47 CALL                             R9 1 2
       48 GETUPVAL                         R11 4
       49 GETTABLEKS                       R11 R11 K17 ["useState"]
       51 NEWTABLE                         R12 0 0
       53 CALL                             R11 1 2
       54 GETUPVAL                         R13 4
       55 GETTABLEKS                       R13 R13 K17 ["useState"]
       57 MOVE                             R14 R8
       58 CALL                             R13 1 2
       59 GETUPVAL                         R15 4
       60 GETTABLEKS                       R15 R15 K17 ["useState"]
       62 LOADB                            R16 0
       63 CALL                             R15 1 2
       64 GETUPVAL                         R17 4
       65 GETTABLEKS                       R17 R17 K17 ["useState"]
       67 LOADK                            R18 K16 [""]
       68 CALL                             R17 1 2
       69 GETUPVAL                         R19 4
       70 GETTABLEKS                       R19 R19 K17 ["useState"]
       72 GETUPVAL                         R20 7
       73 GETTABLEKS                       R20 R20 K18 ["Alphabetical"]
       75 CALL                             R19 1 2
       76 GETUPVAL                         R21 4
       77 GETTABLEKS                       R21 R21 K19 ["useRef"]
       79 LOADNIL                          R22
       80 CALL                             R21 1 1
       81 JUMPIFNOT                        R5 ; [+3]
       82 GETTABLEKS                       R22 R5 K20 ["selectedCreator"]
       84 JUMP                             ; [+1]
       85 MOVE                             R22 R13
       86 GETUPVAL                         R23 4
       87 GETTABLEKS                       R23 R23 K21 ["useEffect"]
       89 NEWCLOSURE                       R24 P0
       90 CAPTURE                          UPVAL U8
       91 CAPTURE                          UPVAL U9
       92 CAPTURE                          VAL R12
       93 CAPTURE                          VAL R10
       94 NEWTABLE                         R25 0 0
       96 CALL                             R23 2 0
       97 GETUPVAL                         R23 4
       98 GETTABLEKS                       R23 R23 K22 ["useMemo"]
      100 NEWCLOSURE                       R24 P1
      101 CAPTURE                          UPVAL U10
      102 CAPTURE                          VAL R11
      103 CAPTURE                          VAL R19
      104 NEWTABLE                         R25 0 2
      106 MOVE                             R26 R11
      107 MOVE                             R27 R19
      108 SETLIST                          R25 R26 2 [1]
      110 CALL                             R23 2 1
      111 GETUPVAL                         R25 9
      112 JUMPIFNOT                        R25 ; [+2]
      113 MOVE                             R24 R23
      114 JUMP                             ; [+1]
      115 MOVE                             R24 R9
      116 LOADK                            R27 K23 ["Plugin"]
      117 LOADK                            R28 K24 ["GroupSelector.You"]
      118 NAMECALL                         R25 R1 K25 ["getText"]
      120 CALL                             R25 3 1
      121 GETTABLEKS                       R27 R22 K8 ["creatorType"]
      123 GETIMPORT                        R28 K27 [Enum.CreatorType.Group]
      125 JUMPIFEQ                         R27 R28 ; [+2]
      127 LOADB                            R26 0 +1
      128 LOADB                            R26 1
      129 LENGTH                           R28 R24
      130 LOADN                            R29 0
      131 JUMPIFLT                         R29 R28 ; [+2]
      133 LOADB                            R27 0 +1
      134 LOADB                            R27 1
      135 LENGTH                           R30 R24
      136 ADDK                             R29 R30 K28 [1]
      137 GETUPVAL                         R30 11
      138 JUMPIFLT                         R30 R29 ; [+2]
      140 LOADB                            R28 0 +1
      141 LOADB                            R28 1
      142 GETUPVAL                         R30 9
      143 JUMPIFNOT                        R30 ; [+5]
      144 JUMPIFNOT                        R28 ; [+4]
      145 GETUPVAL                         R29 12
      146 GETTABLEKS                       R29 R29 K29 ["GROUP_LIST_MAX_HEIGHT"]
      148 JUMP                             ; [+1]
      149 GETUPVAL                         R29 13
      150 NEWCLOSURE                       R30 P2
      151 CAPTURE                          VAL R16
      152 CAPTURE                          VAL R18
      153 NEWCLOSURE                       R31 P3
      154 CAPTURE                          VAL R5
      155 CAPTURE                          VAL R14
      156 CAPTURE                          VAL R16
      157 CAPTURE                          VAL R18
      158 NEWCLOSURE                       R32 P4
      159 CAPTURE                          VAL R17
      160 NEWTABLE                         R33 0 0
      162 GETTABLEKS                       R35 R8 K10 ["name"]
      164 JUMPIFNOTEQKS                    R17 K16 [""] ; [+3]
      166 LOADB                            R34 1
      167 JUMP                             ; [+17]
      168 GETIMPORT                        R36 K32 [string.find]
      170 GETIMPORT                        R37 K34 [string.lower]
      172 MOVE                             R38 R35
      173 CALL                             R37 1 1
      174 GETIMPORT                        R38 K34 [string.lower]
      176 MOVE                             R39 R17
      177 CALL                             R38 1 1
      178 LOADN                            R39 1
      179 LOADB                            R40 1
      180 CALL                             R36 4 1
      181 JUMPIFNOTEQKNIL                  R36 ; [+2]
      183 LOADB                            R34 0 +1
      184 LOADB                            R34 1
      185 JUMPIFNOT                        R34 ; [+53]
      186 DUPTABLE                         R36 K39 [{"id", "text", "leading", "trailing", "isChecked"}]
      187 LOADK                            R37 K40 ["%*:%*"]
      188 GETTABLEKS                       R39 R8 K8 ["creatorType"]
      190 GETTABLEKS                       R39 R39 K41 ["Name"]
      192 GETTABLEKS                       R40 R8 K9 ["id"]
      194 NAMECALL                         R37 R37 K42 ["format"]
      196 CALL                             R37 3 1
      197 SETTABLEKS                       R37 R36 K9 ["id"]
      199 GETTABLEKS                       R37 R8 K10 ["name"]
      201 SETTABLEKS                       R37 R36 K35 ["text"]
      203 DUPTABLE                         R37 K45 [{"type", "userId"}]
      204 GETUPVAL                         R38 14
      205 GETTABLEKS                       R38 R38 K46 ["Avatar"]
      207 SETTABLEKS                       R38 R37 K43 ["type"]
      209 GETTABLEKS                       R38 R8 K9 ["id"]
      211 SETTABLEKS                       R38 R37 K44 ["userId"]
      213 SETTABLEKS                       R37 R36 K36 ["leading"]
      215 GETUPVAL                         R38 9
      216 JUMPIF                           R38 ; [+1]
      217 JUMPIFNOT                        R26 ; [+9]
      218 DUPTABLE                         R37 K49 [{["type"] = "Badge", ["text"], ["variant"]}]
      219 SETTABLEKS                       R25 R37 K35 ["text"]
      221 GETUPVAL                         R38 15
      222 GETTABLEKS                       R38 R38 K50 ["Neutral"]
      224 SETTABLEKS                       R38 R37 K48 ["variant"]
      226 JUMP                             ; [+1]
      227 LOADNIL                          R37
      228 SETTABLEKS                       R37 R36 K37 ["trailing"]
      230 NOT                              R37 R26
      231 SETTABLEKS                       R37 R36 K38 ["isChecked"]
      233 FASTCALL2                        TABLE_INSERT R33 R36 ; [+4]
      235 MOVE                             R35 R33
      236 GETIMPORT                        R34 K53 [table.insert]
      238 CALL                             R34 2 0
      239 MOVE                             R34 R24
      240 LOADNIL                          R35
      241 LOADNIL                          R36
      242 FORGPREP                         R34
      243 GETTABLEKS                       R40 R38 K10 ["name"]
      245 JUMPIFNOTEQKS                    R17 K16 [""] ; [+3]
      247 LOADB                            R39 1
      248 JUMP                             ; [+17]
      249 GETIMPORT                        R41 K32 [string.find]
      251 GETIMPORT                        R42 K34 [string.lower]
      253 MOVE                             R43 R40
      254 CALL                             R42 1 1
      255 GETIMPORT                        R43 K34 [string.lower]
      257 MOVE                             R44 R17
      258 CALL                             R43 1 1
      259 LOADN                            R44 1
      260 LOADB                            R45 1
      261 CALL                             R41 4 1
      262 JUMPIFNOTEQKNIL                  R41 ; [+2]
      264 LOADB                            R39 0 +1
      265 LOADB                            R39 1
      266 JUMPIFNOT                        R39 ; [+48]
      267 DUPTABLE                         R41 K55 [{"id", "text", "icon", "isChecked"}]
      268 LOADK                            R42 K40 ["%*:%*"]
      269 GETTABLEKS                       R44 R38 K8 ["creatorType"]
      271 GETTABLEKS                       R44 R44 K41 ["Name"]
      273 GETTABLEKS                       R45 R38 K9 ["id"]
      275 NAMECALL                         R42 R42 K42 ["format"]
      277 CALL                             R42 3 1
      278 SETTABLEKS                       R42 R41 K9 ["id"]
      280 GETTABLEKS                       R42 R38 K10 ["name"]
      282 SETTABLEKS                       R42 R41 K35 ["text"]
      284 GETUPVAL                         R42 16
      285 GETUPVAL                         R44 17
      286 GETTABLEKS                       R45 R38 K8 ["creatorType"]
      288 GETTABLE                         R43 R44 R45
      289 GETTABLEKS                       R44 R38 K9 ["id"]
      291 GETUPVAL                         R45 18
      292 GETTABLEKS                       R45 R45 K56 ["Medium"]
      294 CALL                             R42 3 1
      295 SETTABLEKS                       R42 R41 K54 ["icon"]
      297 MOVE                             R42 R26
      298 JUMPIFNOT                        R42 ; [+8]
      299 GETTABLEKS                       R43 R22 K9 ["id"]
      301 GETTABLEKS                       R44 R38 K9 ["id"]
      303 JUMPIFEQ                         R43 R44 ; [+2]
      305 LOADB                            R42 0 +1
      306 LOADB                            R42 1
      307 SETTABLEKS                       R42 R41 K38 ["isChecked"]
      309 FASTCALL2                        TABLE_INSERT R33 R41 ; [+4]
      311 MOVE                             R40 R33
      312 GETIMPORT                        R39 K53 [table.insert]
      314 CALL                             R39 2 0
      315 FORGLOOP                         R34 2 ; [-73]
      317 LOADB                            R34 0
      318 MOVE                             R35 R33
      319 LOADNIL                          R36
      320 LOADNIL                          R37
      321 FORGPREP                         R35
      322 GETTABLEKS                       R40 R39 K38 ["isChecked"]
      324 JUMPIFNOT                        R40 ; [+2]
      325 LOADB                            R34 1
      326 JUMP                             ; [+2]
      327 FORGLOOP                         R35 2 ; [-6]
      329 NEWTABLE                         R35 0 0
      331 MOVE                             R36 R33
      332 LOADNIL                          R37
      333 LOADNIL                          R38
      334 FORGPREP                         R36
      335 GETTABLEKS                       R41 R40 K9 ["id"]
      337 GETUPVAL                         R42 4
      338 GETTABLEKS                       R42 R42 K57 ["createElement"]
      340 GETUPVAL                         R43 19
      341 GETTABLEKS                       R43 R43 K58 ["Item"]
      343 DUPTABLE                         R44 K65 [{["LayoutOrder"], ["id"], ["text"], ["icon"], ["leading"], ["trailing"], ["isChecked"], ["menuHasLeading"] = True, ["menuHasCheck"], ["testId"] = "--foundation-menu-item"}]
      344 SETTABLEKS                       R39 R44 K59 ["LayoutOrder"]
      346 GETTABLEKS                       R45 R40 K9 ["id"]
      348 SETTABLEKS                       R45 R44 K9 ["id"]
      350 GETTABLEKS                       R45 R40 K35 ["text"]
      352 SETTABLEKS                       R45 R44 K35 ["text"]
      354 GETTABLEKS                       R45 R40 K54 ["icon"]
      356 SETTABLEKS                       R45 R44 K54 ["icon"]
      358 GETTABLEKS                       R45 R40 K36 ["leading"]
      360 SETTABLEKS                       R45 R44 K36 ["leading"]
      362 GETTABLEKS                       R45 R40 K37 ["trailing"]
      364 SETTABLEKS                       R45 R44 K37 ["trailing"]
      366 GETTABLEKS                       R45 R40 K38 ["isChecked"]
      368 SETTABLEKS                       R45 R44 K38 ["isChecked"]
      370 SETTABLEKS                       R34 R44 K62 ["menuHasCheck"]
      372 CALL                             R42 2 1
      373 SETTABLE                         R42 R35 R41
      374 FORGLOOP                         R36 2 ; [-40]
      376 LENGTH                           R37 R33
      377 LOADN                            R38 0
      378 JUMPIFNOTLT                      R38 R37 ; [+3]
      380 MOVE                             R36 R35
      381 JUMP                             ; [+16]
      382 DUPTABLE                         R36 K67 [{"Empty"}]
      383 GETUPVAL                         R37 4
      384 GETTABLEKS                       R37 R37 K57 ["createElement"]
      386 GETUPVAL                         R38 20
      387 DUPTABLE                         R39 K71 [{["LayoutOrder"] = 1, ["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default"}]
      388 LOADK                            R42 K23 ["Plugin"]
      389 LOADK                            R43 K72 ["NoSearchResultsToDisplay"]
      390 NAMECALL                         R40 R1 K25 ["getText"]
      392 CALL                             R40 3 1
      393 SETTABLEKS                       R40 R39 K68 ["Text"]
      395 CALL                             R37 2 1
      396 SETTABLEKS                       R37 R36 K66 ["Empty"]
      398 GETUPVAL                         R37 4
      399 GETTABLEKS                       R37 R37 K57 ["createElement"]
      401 GETUPVAL                         R38 19
      402 GETTABLEKS                       R38 R38 K73 ["Root"]
      404 DUPTABLE                         R39 K79 [{["LayoutOrder"] = 2, ["size"], ["width"], ["maxHeight"], ["onActivated"]}]
      405 GETUPVAL                         R40 21
      406 GETTABLEKS                       R40 R40 K56 ["Medium"]
      408 SETTABLEKS                       R40 R39 K75 ["size"]
      410 GETIMPORT                        R40 K82 [UDim.new]
      412 LOADN                            R41 0
      413 GETUPVAL                         R42 22
      414 CALL                             R40 2 1
      415 SETTABLEKS                       R40 R39 K76 ["width"]
      417 SETTABLEKS                       R29 R39 K77 ["maxHeight"]
      419 NEWCLOSURE                       R40 P5
      420 CAPTURE                          VAL R8
      421 CAPTURE                          VAL R5
      422 CAPTURE                          VAL R14
      423 CAPTURE                          VAL R16
      424 CAPTURE                          VAL R18
      425 CAPTURE                          VAL R24
      426 SETTABLEKS                       R40 R39 K78 ["onActivated"]
      428 DUPTABLE                         R40 K84 [{"Items"}]
      429 GETUPVAL                         R41 4
      430 GETTABLEKS                       R41 R41 K57 ["createElement"]
      432 GETUPVAL                         R42 19
      433 GETTABLEKS                       R42 R42 K26 ["Group"]
      435 DUPTABLE                         R43 K85 [{["LayoutOrder"] = 1}]
      436 MOVE                             R44 R36
      437 CALL                             R41 3 1
      438 SETTABLEKS                       R41 R40 K83 ["Items"]
      440 CALL                             R37 3 1
      441 NEWCLOSURE                       R38 P6
      442 CAPTURE                          VAL R15
      443 CAPTURE                          VAL R16
      444 CAPTURE                          VAL R18
      445 GETUPVAL                         R39 4
      446 GETTABLEKS                       R39 R39 K57 ["createElement"]
      448 GETUPVAL                         R40 23
      449 GETTABLEKS                       R40 R40 K73 ["Root"]
      451 DUPTABLE                         R41 K88 [{["isOpen"], ["testId"] = "--start-page-GroupSelector-Menu"}]
      452 SETTABLEKS                       R15 R41 K86 ["isOpen"]
      454 DUPTABLE                         R42 K91 [{"Anchor", "Content"}]
      455 GETUPVAL                         R43 4
      456 GETTABLEKS                       R43 R43 K57 ["createElement"]
      458 GETUPVAL                         R44 23
      459 GETTABLEKS                       R44 R44 K89 ["Anchor"]
      461 DUPTABLE                         R45 K92 [{"LayoutOrder"}]
      462 GETTABLEKS                       R46 R0 K59 ["LayoutOrder"]
      464 SETTABLEKS                       R46 R45 K59 ["LayoutOrder"]
      466 DUPTABLE                         R46 K94 [{"Trigger"}]
      467 GETUPVAL                         R47 4
      468 GETTABLEKS                       R47 R47 K57 ["createElement"]
      470 GETUPVAL                         R48 24
      471 DUPTABLE                         R49 K98 [{["Size"], ["onActivated"], ["onStateChanged"], ["tag"], ["testId"] = "--start-page-GroupSelector"}]
      472 GETTABLEKS                       R51 R0 K99 ["isCollapsed"]
      474 JUMPIFNOT                        R51 ; [+6]
      475 GETIMPORT                        R50 K102 [UDim2.fromOffset]
      477 LOADN                            R51 0
      478 LOADN                            R52 0
      479 CALL                             R50 2 1
      480 JUMP                             ; [+5]
      481 GETIMPORT                        R50 K102 [UDim2.fromOffset]
      483 GETUPVAL                         R51 25
      484 LOADN                            R52 0
      485 CALL                             R50 2 1
      486 SETTABLEKS                       R50 R49 K95 ["Size"]
      488 JUMPIFNOT                        R27 ; [+2]
      489 MOVE                             R50 R38
      490 JUMP                             ; [+1]
      491 LOADNIL                          R50
      492 SETTABLEKS                       R50 R49 K78 ["onActivated"]
      494 JUMPIFNOT                        R27 ; [+2]
      495 MOVE                             R50 R4
      496 JUMP                             ; [+1]
      497 LOADNIL                          R50
      498 SETTABLEKS                       R50 R49 K96 ["onStateChanged"]
      500 NEWTABLE                         R50 4 0
      502 LOADB                            R51 1
      503 SETTABLEKS                       R51 R50 K103 ["row align-x-left align-y-center gap-medium padding-medium radius-medium"]
      505 GETTABLEKS                       R51 R0 K99 ["isCollapsed"]
      507 SETTABLEKS                       R51 R50 K104 ["auto-xy"]
      509 GETTABLEKS                       R52 R0 K99 ["isCollapsed"]
      511 NOT                              R51 R52
      512 SETTABLEKS                       R51 R50 K105 ["auto-y"]
      514 SETTABLEKS                       R50 R49 K69 ["tag"]
      516 DUPTABLE                         R50 K108 [{"Icon", "Name", "Chevron"}]
      517 GETUPVAL                         R51 4
      518 GETTABLEKS                       R51 R51 K57 ["createElement"]
      520 GETUPVAL                         R52 26
      521 DUPTABLE                         R53 K111 [{["creatorType"], ["id"], ["layoutOrder"] = 1, ["testId"] = "--start-page-GroupSelector-TriggerIcon"}]
      522 GETTABLEKS                       R54 R22 K8 ["creatorType"]
      524 SETTABLEKS                       R54 R53 K8 ["creatorType"]
      526 GETTABLEKS                       R54 R22 K9 ["id"]
      528 SETTABLEKS                       R54 R53 K9 ["id"]
      530 CALL                             R51 2 1
      531 SETTABLEKS                       R51 R50 K106 ["Icon"]
      533 GETTABLEKS                       R52 R0 K99 ["isCollapsed"]
      535 JUMPIFNOT                        R52 ; [+2]
      536 LOADNIL                          R51
      537 JUMP                             ; [+10]
      538 GETUPVAL                         R51 4
      539 GETTABLEKS                       R51 R51 K57 ["createElement"]
      541 GETUPVAL                         R52 20
      542 DUPTABLE                         R53 K113 [{["LayoutOrder"] = 2, ["Text"], ["tag"] = "grow shrink text-title-medium text-align-x-left text-truncate-end content-emphasis"}]
      543 GETTABLEKS                       R54 R22 K10 ["name"]
      545 SETTABLEKS                       R54 R53 K68 ["Text"]
      547 CALL                             R51 2 1
      548 SETTABLEKS                       R51 R50 K41 ["Name"]
      550 GETTABLEKS                       R52 R0 K99 ["isCollapsed"]
      552 JUMPIF                           R52 ; [+1]
      553 JUMPIF                           R27 ; [+2]
      554 LOADNIL                          R51
      555 JUMP                             ; [+34]
      556 GETUPVAL                         R51 4
      557 GETTABLEKS                       R51 R51 K57 ["createElement"]
      559 GETUPVAL                         R52 27
      560 DUPTABLE                         R53 K117 [{["LayoutOrder"] = 3, ["name"], ["size"], ["variant"], ["style"], ["testId"] = "--start-page-GroupSelector-Chevron"}]
      561 JUMPIFNOT                        R15 ; [+4]
      562 GETUPVAL                         R54 28
      563 GETTABLEKS                       R54 R54 K118 ["ChevronSmallUp"]
      565 JUMP                             ; [+3]
      566 GETUPVAL                         R54 28
      567 GETTABLEKS                       R54 R54 K119 ["ChevronSmallDown"]
      569 SETTABLEKS                       R54 R53 K10 ["name"]
      571 GETUPVAL                         R54 29
      572 GETTABLEKS                       R54 R54 K120 ["Small"]
      574 SETTABLEKS                       R54 R53 K75 ["size"]
      576 GETUPVAL                         R54 30
      577 GETTABLEKS                       R54 R54 K121 ["Filled"]
      579 SETTABLEKS                       R54 R53 K48 ["variant"]
      581 GETTABLEKS                       R54 R2 K122 ["Color"]
      583 GETTABLEKS                       R54 R54 K90 ["Content"]
      585 GETTABLEKS                       R54 R54 K123 ["Emphasis"]
      587 SETTABLEKS                       R54 R53 K115 ["style"]
      589 CALL                             R51 2 1
      590 SETTABLEKS                       R51 R50 K107 ["Chevron"]
      592 CALL                             R47 3 1
      593 SETTABLEKS                       R47 R46 K93 ["Trigger"]
      595 CALL                             R43 3 1
      596 SETTABLEKS                       R43 R42 K89 ["Anchor"]
      598 GETUPVAL                         R43 4
      599 GETTABLEKS                       R43 R43 K57 ["createElement"]
      601 GETUPVAL                         R44 23
      602 GETTABLEKS                       R44 R44 K90 ["Content"]
      604 DUPTABLE                         R45 K131 [{["side"], ["align"], ["hasArrow"] = False, ["onPressedOutside"], ["backgroundStyle"], ["radius"]}]
      605 DUPTABLE                         R46 K134 [{"position", "offset"}]
      606 GETUPVAL                         R47 31
      607 GETTABLEKS                       R47 R47 K135 ["Bottom"]
      609 SETTABLEKS                       R47 R46 K132 ["position"]
      611 GETTABLEKS                       R48 R2 K136 ["Stroke"]
      613 GETTABLEKS                       R48 R48 K137 ["Standard"]
      615 GETTABLEKS                       R49 R2 K138 ["Padding"]
      617 GETTABLEKS                       R49 R49 K120 ["Small"]
      619 ADD                              R47 R48 R49
      620 SETTABLEKS                       R47 R46 K133 ["offset"]
      622 SETTABLEKS                       R46 R45 K124 ["side"]
      624 GETUPVAL                         R46 32
      625 GETTABLEKS                       R46 R46 K139 ["Start"]
      627 SETTABLEKS                       R46 R45 K125 ["align"]
      629 SETTABLEKS                       R30 R45 K128 ["onPressedOutside"]
      631 GETTABLEKS                       R46 R2 K122 ["Color"]
      633 GETTABLEKS                       R46 R46 K140 ["Surface"]
      635 GETTABLEKS                       R46 R46 K141 ["Surface_200"]
      637 SETTABLEKS                       R46 R45 K129 ["backgroundStyle"]
      639 GETUPVAL                         R46 33
      640 GETTABLEKS                       R46 R46 K56 ["Medium"]
      642 SETTABLEKS                       R46 R45 K130 ["radius"]
      644 DUPTABLE                         R46 K143 [{"Panel"}]
      645 GETUPVAL                         R47 4
      646 GETTABLEKS                       R47 R47 K57 ["createElement"]
      648 GETUPVAL                         R48 24
      649 DUPTABLE                         R49 K146 [{["Size"], ["backgroundStyle"], ["tag"] = "col auto-y radius-medium clip", ["testId"] = "--start-page-GroupSelector-Panel"}]
      650 GETIMPORT                        R50 K102 [UDim2.fromOffset]
      652 GETUPVAL                         R51 22
      653 LOADN                            R52 0
      654 CALL                             R50 2 1
      655 SETTABLEKS                       R50 R49 K95 ["Size"]
      657 GETTABLEKS                       R50 R2 K122 ["Color"]
      659 GETTABLEKS                       R50 R50 K140 ["Surface"]
      661 GETTABLEKS                       R50 R50 K141 ["Surface_200"]
      663 SETTABLEKS                       R50 R49 K129 ["backgroundStyle"]
      665 DUPTABLE                         R50 K149 [{"Search", "Menu"}]
      666 JUMPIFNOT                        R28 ; [+115]
      667 GETUPVAL                         R52 9
      668 JUMPIFNOT                        R52 ; [+69]
      669 GETUPVAL                         R51 4
      670 GETTABLEKS                       R51 R51 K57 ["createElement"]
      672 GETUPVAL                         R52 24
      673 DUPTABLE                         R53 K153 [{["LayoutOrder"] = 1, ["tag"] = "row align-y-center gap-small size-full-0 auto-y padding-small", ["ref"], ["testId"] = "--start-page-GroupSelector-Search"}]
      674 SETTABLEKS                       R21 R53 K151 ["ref"]
      676 DUPTABLE                         R54 K156 [{"Input", "Sort"}]
      677 GETUPVAL                         R55 4
      678 GETTABLEKS                       R55 R55 K57 ["createElement"]
      680 GETUPVAL                         R56 24
      681 DUPTABLE                         R57 K158 [{["LayoutOrder"] = 1, ["tag"] = "grow size-0-full auto-y"}]
      682 DUPTABLE                         R58 K159 [{"Input"}]
      683 GETUPVAL                         R59 4
      684 GETTABLEKS                       R59 R59 K57 ["createElement"]
      686 GETUPVAL                         R60 34
      687 DUPTABLE                         R61 K163 [{"text", "width", "size", "shape", "placeholder", "onChanged"}]
      688 SETTABLEKS                       R17 R61 K35 ["text"]
      690 GETIMPORT                        R62 K82 [UDim.new]
      692 LOADN                            R63 1
      693 LOADN                            R64 0
      694 CALL                             R62 2 1
      695 SETTABLEKS                       R62 R61 K76 ["width"]
      697 GETUPVAL                         R62 21
      698 GETTABLEKS                       R62 R62 K120 ["Small"]
      700 SETTABLEKS                       R62 R61 K75 ["size"]
      702 GETUPVAL                         R62 35
      703 GETTABLEKS                       R62 R62 K164 ["Rounded"]
      705 SETTABLEKS                       R62 R61 K160 ["shape"]
      707 LOADK                            R64 K23 ["Plugin"]
      708 LOADK                            R65 K147 ["Search"]
      709 NAMECALL                         R62 R1 K25 ["getText"]
      711 CALL                             R62 3 1
      712 SETTABLEKS                       R62 R61 K161 ["placeholder"]
      714 SETTABLEKS                       R18 R61 K162 ["onChanged"]
      716 CALL                             R59 2 1
      717 SETTABLEKS                       R59 R58 K154 ["Input"]
      719 CALL                             R55 3 1
      720 SETTABLEKS                       R55 R54 K154 ["Input"]
      722 GETUPVAL                         R55 4
      723 GETTABLEKS                       R55 R55 K57 ["createElement"]
      725 GETUPVAL                         R56 36
      726 DUPTABLE                         R57 K168 [{["LayoutOrder"] = 2, ["anchorRef"], ["sort"], ["onSortChanged"]}]
      727 SETTABLEKS                       R21 R57 K165 ["anchorRef"]
      729 SETTABLEKS                       R19 R57 K166 ["sort"]
      731 SETTABLEKS                       R20 R57 K167 ["onSortChanged"]
      733 CALL                             R55 2 1
      734 SETTABLEKS                       R55 R54 K155 ["Sort"]
      736 CALL                             R51 3 1
      737 JUMP                             ; [+45]
      738 GETUPVAL                         R51 4
      739 GETTABLEKS                       R51 R51 K57 ["createElement"]
      741 GETUPVAL                         R52 24
      742 DUPTABLE                         R53 K170 [{["LayoutOrder"] = 1, ["tag"] = "size-full-0 auto-y padding-small", ["testId"] = "--start-page-GroupSelector-Search"}]
      743 DUPTABLE                         R54 K159 [{"Input"}]
      744 GETUPVAL                         R55 4
      745 GETTABLEKS                       R55 R55 K57 ["createElement"]
      747 GETUPVAL                         R56 34
      748 DUPTABLE                         R57 K163 [{"text", "width", "size", "shape", "placeholder", "onChanged"}]
      749 SETTABLEKS                       R17 R57 K35 ["text"]
      751 GETIMPORT                        R58 K82 [UDim.new]
      753 LOADN                            R59 1
      754 LOADN                            R60 0
      755 CALL                             R58 2 1
      756 SETTABLEKS                       R58 R57 K76 ["width"]
      758 GETUPVAL                         R58 21
      759 GETTABLEKS                       R58 R58 K120 ["Small"]
      761 SETTABLEKS                       R58 R57 K75 ["size"]
      763 GETUPVAL                         R58 35
      764 GETTABLEKS                       R58 R58 K164 ["Rounded"]
      766 SETTABLEKS                       R58 R57 K160 ["shape"]
      768 LOADK                            R60 K23 ["Plugin"]
      769 LOADK                            R61 K147 ["Search"]
      770 NAMECALL                         R58 R1 K25 ["getText"]
      772 CALL                             R58 3 1
      773 SETTABLEKS                       R58 R57 K161 ["placeholder"]
      775 SETTABLEKS                       R18 R57 K162 ["onChanged"]
      777 CALL                             R55 2 1
      778 SETTABLEKS                       R55 R54 K154 ["Input"]
      780 CALL                             R51 3 1
      781 JUMP                             ; [+1]
      782 LOADNIL                          R51
      783 SETTABLEKS                       R51 R50 K147 ["Search"]
      785 GETUPVAL                         R52 9
      786 JUMPIFNOT                        R52 ; [+10]
      787 GETUPVAL                         R51 4
      788 GETTABLEKS                       R51 R51 K57 ["createElement"]
      790 GETUPVAL                         R52 24
      791 DUPTABLE                         R53 K173 [{["LayoutOrder"] = 2, ["tag"] = "size-full-0 auto-y clip", ["testId"] = "--start-page-GroupSelector-MenuClip"}]
      792 DUPTABLE                         R54 K174 [{"Menu"}]
      793 SETTABLEKS                       R37 R54 K148 ["Menu"]
      795 CALL                             R51 3 1
      796 JUMP                             ; [+1]
      797 MOVE                             R51 R37
      798 SETTABLEKS                       R51 R50 K148 ["Menu"]
      800 CALL                             R47 3 1
      801 SETTABLEKS                       R47 R46 K142 ["Panel"]
      803 CALL                             R43 3 1
      804 SETTABLEKS                       R43 R42 K90 ["Content"]
      806 CALL                             R39 3 -1
      807 RETURN                           R39 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R3 R3 K10 ["Localization"]
       25 GETIMPORT                        R4 K5 [require]
       27 GETTABLEKS                       R5 R0 K11 ["Src"]
       29 GETTABLEKS                       R5 R5 K12 ["Util"]
       31 GETTABLEKS                       R5 R5 K13 ["Foundation"]
       33 CALL                             R4 1 1
       34 GETTABLEKS                       R5 R4 K14 ["View"]
       36 GETTABLEKS                       R6 R4 K15 ["Text"]
       38 GETTABLEKS                       R7 R4 K16 ["Image"]
       40 GETTABLEKS                       R8 R4 K17 ["Icon"]
       42 GETTABLEKS                       R9 R4 K18 ["Popover"]
       44 GETTABLEKS                       R10 R4 K19 ["SearchInput"]
       46 GETTABLEKS                       R11 R4 K20 ["UNSTABLE"]
       48 GETTABLEKS                       R11 R11 K21 ["BaseMenu"]
       50 GETTABLEKS                       R12 R4 K22 ["Hooks"]
       52 GETTABLEKS                       R12 R12 K23 ["useTokens"]
       54 GETTABLEKS                       R13 R4 K24 ["Utility"]
       56 GETTABLEKS                       R13 R13 K25 ["getRbxThumb"]
       58 GETTABLEKS                       R14 R4 K26 ["Enums"]
       60 GETTABLEKS                       R14 R14 K27 ["IconName"]
       62 GETTABLEKS                       R15 R4 K26 ["Enums"]
       64 GETTABLEKS                       R15 R15 K28 ["IconSize"]
       66 GETTABLEKS                       R16 R4 K26 ["Enums"]
       68 GETTABLEKS                       R16 R16 K29 ["IconVariant"]
       70 GETTABLEKS                       R17 R4 K26 ["Enums"]
       72 GETTABLEKS                       R17 R17 K30 ["BadgeVariant"]
       74 GETTABLEKS                       R18 R4 K26 ["Enums"]
       76 GETTABLEKS                       R18 R18 K31 ["AccessoryType"]
       78 GETTABLEKS                       R19 R4 K26 ["Enums"]
       80 GETTABLEKS                       R19 R19 K32 ["InputSize"]
       82 GETTABLEKS                       R20 R4 K26 ["Enums"]
       84 GETTABLEKS                       R20 R20 K33 ["PopoverAlign"]
       86 GETTABLEKS                       R21 R4 K26 ["Enums"]
       88 GETTABLEKS                       R21 R21 K34 ["PopoverSide"]
       90 GETTABLEKS                       R22 R4 K26 ["Enums"]
       92 GETTABLEKS                       R22 R22 K35 ["Radius"]
       94 GETTABLEKS                       R23 R4 K26 ["Enums"]
       96 GETTABLEKS                       R23 R23 K36 ["SearchInputShape"]
       98 GETTABLEKS                       R24 R4 K26 ["Enums"]
      100 GETTABLEKS                       R24 R24 K37 ["ThumbnailType"]
      102 GETTABLEKS                       R25 R4 K26 ["Enums"]
      104 GETTABLEKS                       R25 R25 K38 ["ThumbnailSize"]
      106 GETIMPORT                        R26 K5 [require]
      108 GETTABLEKS                       R27 R0 K11 ["Src"]
      110 GETTABLEKS                       R27 R27 K22 ["Hooks"]
      112 GETTABLEKS                       R27 R27 K39 ["useOnStateChangedCursor"]
      114 CALL                             R26 1 1
      115 GETIMPORT                        R27 K5 [require]
      117 GETTABLEKS                       R28 R0 K11 ["Src"]
      119 GETTABLEKS                       R28 R28 K22 ["Hooks"]
      121 GETTABLEKS                       R28 R28 K40 ["useUsername"]
      123 CALL                             R27 1 1
      124 GETIMPORT                        R28 K5 [require]
      126 GETTABLEKS                       R29 R0 K11 ["Src"]
      128 GETTABLEKS                       R29 R29 K41 ["Network"]
      130 GETTABLEKS                       R29 R29 K42 ["DiscoverGroups"]
      132 CALL                             R28 1 1
      133 GETIMPORT                        R29 K5 [require]
      135 GETTABLEKS                       R30 R0 K11 ["Src"]
      137 GETTABLEKS                       R30 R30 K43 ["Contexts"]
      139 GETTABLEKS                       R30 R30 K44 ["SelectedCreator"]
      141 CALL                             R29 1 1
      142 GETIMPORT                        R30 K5 [require]
      144 GETTABLEKS                       R31 R0 K11 ["Src"]
      146 GETTABLEKS                       R31 R31 K12 ["Util"]
      148 GETTABLEKS                       R31 R31 K45 ["Services"]
      150 CALL                             R30 1 1
      151 GETIMPORT                        R31 K5 [require]
      153 GETTABLEKS                       R32 R0 K11 ["Src"]
      155 GETTABLEKS                       R32 R32 K46 ["Types"]
      157 CALL                             R31 1 1
      158 GETIMPORT                        R32 K5 [require]
      160 GETTABLEKS                       R33 R0 K11 ["Src"]
      162 GETTABLEKS                       R33 R33 K47 ["SharedFlags"]
      164 GETTABLEKS                       R33 R33 K48 ["getFFlagLuaStartPageGroupSelectorAlignment"]
      166 CALL                             R32 1 1
      167 CALL                             R32 0 1
      168 GETIMPORT                        R33 K5 [require]
      170 GETIMPORT                        R34 K1 [script]
      172 GETTABLEKS                       R34 R34 K49 ["Parent"]
      174 GETTABLEKS                       R34 R34 K50 ["Constants"]
      176 CALL                             R33 1 1
      177 GETIMPORT                        R34 K5 [require]
      179 GETIMPORT                        R35 K1 [script]
      181 GETTABLEKS                       R35 R35 K49 ["Parent"]
      183 GETTABLEKS                       R35 R35 K51 ["GroupSortButton"]
      185 CALL                             R34 1 1
      186 GETIMPORT                        R35 K5 [require]
      188 GETIMPORT                        R36 K1 [script]
      190 GETTABLEKS                       R36 R36 K49 ["Parent"]
      192 GETTABLEKS                       R36 R36 K52 ["GroupSort"]
      194 CALL                             R35 1 1
      195 GETTABLEKS                       R36 R35 K52 ["GroupSort"]
      197 GETTABLEKS                       R37 R35 K53 ["sortGroups"]
      199 GETTABLEKS                       R38 R33 K54 ["MENU_CONTENT_WIDTH"]
      201 JUMPIFNOT                        R32 ; [+3]
      202 GETTABLEKS                       R39 R33 K55 ["GROUP_MENU_WIDTH"]
      204 JUMP                             ; [+2]
      205 GETTABLEKS                       R39 R33 K54 ["MENU_CONTENT_WIDTH"]
      207 GETTABLEKS                       R40 R33 K56 ["MENU_MAX_HEIGHT"]
      209 GETTABLEKS                       R41 R33 K57 ["GROUP_SEARCH_THRESHOLD"]
      211 DUPCLOSURE                       R42 K58 [PROTO_0]
      212 NEWTABLE                         R43 2 0
      214 GETIMPORT                        R44 K62 [Enum.CreatorType.User]
      216 GETTABLEKS                       R45 R24 K63 ["AvatarHeadShot"]
      218 SETTABLE                         R45 R43 R44
      219 GETIMPORT                        R44 K65 [Enum.CreatorType.Group]
      221 GETTABLEKS                       R45 R24 K66 ["GroupIcon"]
      223 SETTABLE                         R45 R43 R44
      224 DUPCLOSURE                       R44 K67 [PROTO_1]
      225 CAPTURE                          VAL R1
      226 CAPTURE                          VAL R7
      227 CAPTURE                          VAL R13
      228 CAPTURE                          VAL R43
      229 CAPTURE                          VAL R25
      230 DUPCLOSURE                       R45 K68 [PROTO_10]
      231 CAPTURE                          VAL R3
      232 CAPTURE                          VAL R12
      233 CAPTURE                          VAL R27
      234 CAPTURE                          VAL R26
      235 CAPTURE                          VAL R1
      236 CAPTURE                          VAL R29
      237 CAPTURE                          VAL R30
      238 CAPTURE                          VAL R36
      239 CAPTURE                          VAL R28
      240 CAPTURE                          VAL R32
      241 CAPTURE                          VAL R37
      242 CAPTURE                          VAL R41
      243 CAPTURE                          VAL R33
      244 CAPTURE                          VAL R40
      245 CAPTURE                          VAL R18
      246 CAPTURE                          VAL R17
      247 CAPTURE                          VAL R13
      248 CAPTURE                          VAL R43
      249 CAPTURE                          VAL R25
      250 CAPTURE                          VAL R11
      251 CAPTURE                          VAL R6
      252 CAPTURE                          VAL R19
      253 CAPTURE                          VAL R39
      254 CAPTURE                          VAL R9
      255 CAPTURE                          VAL R5
      256 CAPTURE                          VAL R38
      257 CAPTURE                          VAL R44
      258 CAPTURE                          VAL R8
      259 CAPTURE                          VAL R14
      260 CAPTURE                          VAL R15
      261 CAPTURE                          VAL R16
      262 CAPTURE                          VAL R21
      263 CAPTURE                          VAL R20
      264 CAPTURE                          VAL R22
      265 CAPTURE                          VAL R10
      266 CAPTURE                          VAL R23
      267 CAPTURE                          VAL R34
      268 RETURN                           R45 1
