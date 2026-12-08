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
        0 DUPTABLE                         R1 K1 [{"Transparency"}]
        1 SETTABLEKS                       R0 R1 K0 ["Transparency"]
        3 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 0
        6 DUPCLOSURE                       R2 K0 [PROTO_2]
        7 NAMECALL                         R0 R0 K1 ["map"]
        9 CALL                             R0 2 -1
       10 RETURN                           R0 -1

PROTO_4:
        0 DUPTABLE                         R1 K2 [{"Color3", "Transparency"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["Color3"]
        4 SETTABLEKS                       R2 R1 K0 ["Color3"]
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K1 ["Transparency"]
        9 SUBRK                            R4 K3 [1] R5
       10 SUBRK                            R5 K3 [1] R0
       11 MUL                              R3 R4 R5
       12 SUBRK                            R2 K3 [1] R3
       13 SETTABLEKS                       R2 R1 K1 ["Transparency"]
       15 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Color"]
        3 GETTABLEKS                       R0 R0 K1 ["Content"]
        5 GETTABLEKS                       R0 R0 K2 ["Emphasis"]
        7 GETUPVAL                         R1 1
        8 JUMPIFNOTEQKNIL                  R1 ; [+2]
       10 RETURN                           R0 1
       11 GETUPVAL                         R1 1
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          VAL R0
       14 NAMECALL                         R1 R1 K3 ["map"]
       16 CALL                             R1 2 -1
       17 RETURN                           R1 -1

PROTO_6:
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

PROTO_7:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_8:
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

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADK                            R1 K0 [""]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_10:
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

PROTO_11:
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

PROTO_12:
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

PROTO_13:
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

PROTO_14:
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
       81 GETUPVAL                         R22 4
       82 GETTABLEKS                       R22 R22 K19 ["useRef"]
       84 LOADNIL                          R23
       85 CALL                             R22 1 1
       86 GETTABLEKS                       R23 R0 K20 ["labelTransparency"]
       88 GETUPVAL                         R24 4
       89 GETTABLEKS                       R24 R24 K21 ["useMemo"]
       91 NEWCLOSURE                       R25 P0
       92 CAPTURE                          VAL R23
       93 NEWTABLE                         R26 0 1
       95 MOVE                             R27 R23
       96 SETLIST                          R26 R27 1 [1]
       98 CALL                             R24 2 1
       99 GETUPVAL                         R25 4
      100 GETTABLEKS                       R25 R25 K21 ["useMemo"]
      102 NEWCLOSURE                       R26 P1
      103 CAPTURE                          VAL R2
      104 CAPTURE                          VAL R23
      105 NEWTABLE                         R27 0 2
      107 MOVE                             R28 R23
      108 MOVE                             R29 R2
      109 SETLIST                          R27 R28 2 [1]
      111 CALL                             R25 2 1
      112 JUMPIFNOT                        R5 ; [+3]
      113 GETTABLEKS                       R26 R5 K22 ["selectedCreator"]
      115 JUMP                             ; [+1]
      116 MOVE                             R26 R13
      117 GETUPVAL                         R27 4
      118 GETTABLEKS                       R27 R27 K23 ["useEffect"]
      120 NEWCLOSURE                       R28 P2
      121 CAPTURE                          UPVAL U8
      122 CAPTURE                          UPVAL U9
      123 CAPTURE                          VAL R12
      124 CAPTURE                          VAL R10
      125 NEWTABLE                         R29 0 0
      127 CALL                             R27 2 0
      128 GETUPVAL                         R27 4
      129 GETTABLEKS                       R27 R27 K21 ["useMemo"]
      131 NEWCLOSURE                       R28 P3
      132 CAPTURE                          UPVAL U10
      133 CAPTURE                          VAL R11
      134 CAPTURE                          VAL R19
      135 NEWTABLE                         R29 0 2
      137 MOVE                             R30 R11
      138 MOVE                             R31 R19
      139 SETLIST                          R29 R30 2 [1]
      141 CALL                             R27 2 1
      142 GETUPVAL                         R29 9
      143 JUMPIFNOT                        R29 ; [+2]
      144 MOVE                             R28 R27
      145 JUMP                             ; [+1]
      146 MOVE                             R28 R9
      147 LOADK                            R31 K24 ["Plugin"]
      148 LOADK                            R32 K25 ["GroupSelector.You"]
      149 NAMECALL                         R29 R1 K26 ["getText"]
      151 CALL                             R29 3 1
      152 GETTABLEKS                       R31 R26 K8 ["creatorType"]
      154 GETIMPORT                        R32 K28 [Enum.CreatorType.Group]
      156 JUMPIFEQ                         R31 R32 ; [+2]
      158 LOADB                            R30 0 +1
      159 LOADB                            R30 1
      160 LENGTH                           R32 R28
      161 LOADN                            R33 0
      162 JUMPIFLT                         R33 R32 ; [+2]
      164 LOADB                            R31 0 +1
      165 LOADB                            R31 1
      166 LENGTH                           R34 R28
      167 ADDK                             R33 R34 K29 [1]
      168 GETUPVAL                         R34 11
      169 JUMPIFLT                         R34 R33 ; [+2]
      171 LOADB                            R32 0 +1
      172 LOADB                            R32 1
      173 GETUPVAL                         R34 9
      174 JUMPIFNOT                        R34 ; [+5]
      175 JUMPIFNOT                        R32 ; [+4]
      176 GETUPVAL                         R33 12
      177 GETTABLEKS                       R33 R33 K30 ["GROUP_LIST_MAX_HEIGHT"]
      179 JUMP                             ; [+1]
      180 GETUPVAL                         R33 13
      181 NEWCLOSURE                       R34 P4
      182 CAPTURE                          VAL R16
      183 CAPTURE                          VAL R18
      184 NEWCLOSURE                       R35 P5
      185 CAPTURE                          VAL R5
      186 CAPTURE                          VAL R14
      187 CAPTURE                          VAL R16
      188 CAPTURE                          VAL R18
      189 NEWCLOSURE                       R36 P6
      190 CAPTURE                          VAL R17
      191 NEWTABLE                         R37 0 0
      193 GETTABLEKS                       R39 R8 K10 ["name"]
      195 JUMPIFNOTEQKS                    R17 K16 [""] ; [+3]
      197 LOADB                            R38 1
      198 JUMP                             ; [+17]
      199 GETIMPORT                        R40 K33 [string.find]
      201 GETIMPORT                        R41 K35 [string.lower]
      203 MOVE                             R42 R39
      204 CALL                             R41 1 1
      205 GETIMPORT                        R42 K35 [string.lower]
      207 MOVE                             R43 R17
      208 CALL                             R42 1 1
      209 LOADN                            R43 1
      210 LOADB                            R44 1
      211 CALL                             R40 4 1
      212 JUMPIFNOTEQKNIL                  R40 ; [+2]
      214 LOADB                            R38 0 +1
      215 LOADB                            R38 1
      216 JUMPIFNOT                        R38 ; [+53]
      217 DUPTABLE                         R40 K40 [{"id", "text", "leading", "trailing", "isChecked"}]
      218 LOADK                            R41 K41 ["%*:%*"]
      219 GETTABLEKS                       R43 R8 K8 ["creatorType"]
      221 GETTABLEKS                       R43 R43 K42 ["Name"]
      223 GETTABLEKS                       R44 R8 K9 ["id"]
      225 NAMECALL                         R41 R41 K43 ["format"]
      227 CALL                             R41 3 1
      228 SETTABLEKS                       R41 R40 K9 ["id"]
      230 GETTABLEKS                       R41 R8 K10 ["name"]
      232 SETTABLEKS                       R41 R40 K36 ["text"]
      234 DUPTABLE                         R41 K46 [{"type", "userId"}]
      235 GETUPVAL                         R42 14
      236 GETTABLEKS                       R42 R42 K47 ["Avatar"]
      238 SETTABLEKS                       R42 R41 K44 ["type"]
      240 GETTABLEKS                       R42 R8 K9 ["id"]
      242 SETTABLEKS                       R42 R41 K45 ["userId"]
      244 SETTABLEKS                       R41 R40 K37 ["leading"]
      246 GETUPVAL                         R42 9
      247 JUMPIF                           R42 ; [+1]
      248 JUMPIFNOT                        R30 ; [+9]
      249 DUPTABLE                         R41 K50 [{["type"] = "Badge", ["text"], ["variant"]}]
      250 SETTABLEKS                       R29 R41 K36 ["text"]
      252 GETUPVAL                         R42 15
      253 GETTABLEKS                       R42 R42 K51 ["Neutral"]
      255 SETTABLEKS                       R42 R41 K49 ["variant"]
      257 JUMP                             ; [+1]
      258 LOADNIL                          R41
      259 SETTABLEKS                       R41 R40 K38 ["trailing"]
      261 NOT                              R41 R30
      262 SETTABLEKS                       R41 R40 K39 ["isChecked"]
      264 FASTCALL2                        TABLE_INSERT R37 R40 ; [+4]
      266 MOVE                             R39 R37
      267 GETIMPORT                        R38 K54 [table.insert]
      269 CALL                             R38 2 0
      270 MOVE                             R38 R28
      271 LOADNIL                          R39
      272 LOADNIL                          R40
      273 FORGPREP                         R38
      274 GETTABLEKS                       R44 R42 K10 ["name"]
      276 JUMPIFNOTEQKS                    R17 K16 [""] ; [+3]
      278 LOADB                            R43 1
      279 JUMP                             ; [+17]
      280 GETIMPORT                        R45 K33 [string.find]
      282 GETIMPORT                        R46 K35 [string.lower]
      284 MOVE                             R47 R44
      285 CALL                             R46 1 1
      286 GETIMPORT                        R47 K35 [string.lower]
      288 MOVE                             R48 R17
      289 CALL                             R47 1 1
      290 LOADN                            R48 1
      291 LOADB                            R49 1
      292 CALL                             R45 4 1
      293 JUMPIFNOTEQKNIL                  R45 ; [+2]
      295 LOADB                            R43 0 +1
      296 LOADB                            R43 1
      297 JUMPIFNOT                        R43 ; [+48]
      298 DUPTABLE                         R45 K56 [{"id", "text", "icon", "isChecked"}]
      299 LOADK                            R46 K41 ["%*:%*"]
      300 GETTABLEKS                       R48 R42 K8 ["creatorType"]
      302 GETTABLEKS                       R48 R48 K42 ["Name"]
      304 GETTABLEKS                       R49 R42 K9 ["id"]
      306 NAMECALL                         R46 R46 K43 ["format"]
      308 CALL                             R46 3 1
      309 SETTABLEKS                       R46 R45 K9 ["id"]
      311 GETTABLEKS                       R46 R42 K10 ["name"]
      313 SETTABLEKS                       R46 R45 K36 ["text"]
      315 GETUPVAL                         R46 16
      316 GETUPVAL                         R48 17
      317 GETTABLEKS                       R49 R42 K8 ["creatorType"]
      319 GETTABLE                         R47 R48 R49
      320 GETTABLEKS                       R48 R42 K9 ["id"]
      322 GETUPVAL                         R49 18
      323 GETTABLEKS                       R49 R49 K57 ["Medium"]
      325 CALL                             R46 3 1
      326 SETTABLEKS                       R46 R45 K55 ["icon"]
      328 MOVE                             R46 R30
      329 JUMPIFNOT                        R46 ; [+8]
      330 GETTABLEKS                       R47 R26 K9 ["id"]
      332 GETTABLEKS                       R48 R42 K9 ["id"]
      334 JUMPIFEQ                         R47 R48 ; [+2]
      336 LOADB                            R46 0 +1
      337 LOADB                            R46 1
      338 SETTABLEKS                       R46 R45 K39 ["isChecked"]
      340 FASTCALL2                        TABLE_INSERT R37 R45 ; [+4]
      342 MOVE                             R44 R37
      343 GETIMPORT                        R43 K54 [table.insert]
      345 CALL                             R43 2 0
      346 FORGLOOP                         R38 2 ; [-73]
      348 LOADB                            R38 0
      349 MOVE                             R39 R37
      350 LOADNIL                          R40
      351 LOADNIL                          R41
      352 FORGPREP                         R39
      353 GETTABLEKS                       R44 R43 K39 ["isChecked"]
      355 JUMPIFNOT                        R44 ; [+2]
      356 LOADB                            R38 1
      357 JUMP                             ; [+2]
      358 FORGLOOP                         R39 2 ; [-6]
      360 NEWTABLE                         R39 0 0
      362 MOVE                             R40 R37
      363 LOADNIL                          R41
      364 LOADNIL                          R42
      365 FORGPREP                         R40
      366 GETTABLEKS                       R45 R44 K9 ["id"]
      368 GETUPVAL                         R46 4
      369 GETTABLEKS                       R46 R46 K58 ["createElement"]
      371 GETUPVAL                         R47 19
      372 GETTABLEKS                       R47 R47 K59 ["Item"]
      374 DUPTABLE                         R48 K66 [{["LayoutOrder"], ["id"], ["text"], ["icon"], ["leading"], ["trailing"], ["isChecked"], ["menuHasLeading"] = True, ["menuHasCheck"], ["testId"] = "--foundation-menu-item"}]
      375 SETTABLEKS                       R43 R48 K60 ["LayoutOrder"]
      377 GETTABLEKS                       R49 R44 K9 ["id"]
      379 SETTABLEKS                       R49 R48 K9 ["id"]
      381 GETTABLEKS                       R49 R44 K36 ["text"]
      383 SETTABLEKS                       R49 R48 K36 ["text"]
      385 GETTABLEKS                       R49 R44 K55 ["icon"]
      387 SETTABLEKS                       R49 R48 K55 ["icon"]
      389 GETTABLEKS                       R49 R44 K37 ["leading"]
      391 SETTABLEKS                       R49 R48 K37 ["leading"]
      393 GETTABLEKS                       R49 R44 K38 ["trailing"]
      395 SETTABLEKS                       R49 R48 K38 ["trailing"]
      397 GETTABLEKS                       R49 R44 K39 ["isChecked"]
      399 SETTABLEKS                       R49 R48 K39 ["isChecked"]
      401 SETTABLEKS                       R38 R48 K63 ["menuHasCheck"]
      403 CALL                             R46 2 1
      404 SETTABLE                         R46 R39 R45
      405 FORGLOOP                         R40 2 ; [-40]
      407 LENGTH                           R41 R37
      408 LOADN                            R42 0
      409 JUMPIFNOTLT                      R42 R41 ; [+3]
      411 MOVE                             R40 R39
      412 JUMP                             ; [+16]
      413 DUPTABLE                         R40 K68 [{"Empty"}]
      414 GETUPVAL                         R41 4
      415 GETTABLEKS                       R41 R41 K58 ["createElement"]
      417 GETUPVAL                         R42 20
      418 DUPTABLE                         R43 K72 [{["LayoutOrder"] = 1, ["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default"}]
      419 LOADK                            R46 K24 ["Plugin"]
      420 LOADK                            R47 K73 ["NoSearchResultsToDisplay"]
      421 NAMECALL                         R44 R1 K26 ["getText"]
      423 CALL                             R44 3 1
      424 SETTABLEKS                       R44 R43 K69 ["Text"]
      426 CALL                             R41 2 1
      427 SETTABLEKS                       R41 R40 K67 ["Empty"]
      429 GETUPVAL                         R41 4
      430 GETTABLEKS                       R41 R41 K58 ["createElement"]
      432 GETUPVAL                         R42 19
      433 GETTABLEKS                       R42 R42 K74 ["Root"]
      435 DUPTABLE                         R43 K80 [{["LayoutOrder"] = 2, ["size"], ["width"], ["maxHeight"], ["onActivated"]}]
      436 GETUPVAL                         R44 21
      437 GETTABLEKS                       R44 R44 K57 ["Medium"]
      439 SETTABLEKS                       R44 R43 K76 ["size"]
      441 GETIMPORT                        R44 K83 [UDim.new]
      443 LOADN                            R45 0
      444 GETUPVAL                         R46 22
      445 CALL                             R44 2 1
      446 SETTABLEKS                       R44 R43 K77 ["width"]
      448 SETTABLEKS                       R33 R43 K78 ["maxHeight"]
      450 NEWCLOSURE                       R44 P7
      451 CAPTURE                          VAL R8
      452 CAPTURE                          VAL R5
      453 CAPTURE                          VAL R14
      454 CAPTURE                          VAL R16
      455 CAPTURE                          VAL R18
      456 CAPTURE                          VAL R28
      457 SETTABLEKS                       R44 R43 K79 ["onActivated"]
      459 DUPTABLE                         R44 K85 [{"Items"}]
      460 GETUPVAL                         R45 4
      461 GETTABLEKS                       R45 R45 K58 ["createElement"]
      463 GETUPVAL                         R46 19
      464 GETTABLEKS                       R46 R46 K27 ["Group"]
      466 DUPTABLE                         R47 K86 [{["LayoutOrder"] = 1}]
      467 MOVE                             R48 R40
      468 CALL                             R45 3 1
      469 SETTABLEKS                       R45 R44 K84 ["Items"]
      471 CALL                             R41 3 1
      472 NEWCLOSURE                       R42 P8
      473 CAPTURE                          VAL R15
      474 CAPTURE                          VAL R16
      475 CAPTURE                          VAL R18
      476 GETUPVAL                         R43 4
      477 GETTABLEKS                       R43 R43 K58 ["createElement"]
      479 GETUPVAL                         R44 23
      480 DUPTABLE                         R45 K91 [{["LayoutOrder"], ["Size"], ["onActivated"], ["onStateChanged"], ["ref"], ["tag"], ["testId"] = "--start-page-GroupSelector"}]
      481 GETUPVAL                         R47 24
      482 JUMPIFNOT                        R47 ; [+3]
      483 GETTABLEKS                       R46 R0 K60 ["LayoutOrder"]
      485 JUMP                             ; [+1]
      486 LOADNIL                          R46
      487 SETTABLEKS                       R46 R45 K60 ["LayoutOrder"]
      489 GETTABLEKS                       R47 R0 K92 ["isCollapsed"]
      491 JUMPIFNOT                        R47 ; [+6]
      492 GETIMPORT                        R46 K95 [UDim2.fromOffset]
      494 LOADN                            R47 0
      495 LOADN                            R48 0
      496 CALL                             R46 2 1
      497 JUMP                             ; [+13]
      498 GETUPVAL                         R47 24
      499 JUMPIFNOT                        R47 ; [+6]
      500 GETIMPORT                        R46 K97 [UDim2.fromScale]
      502 LOADN                            R47 1
      503 LOADN                            R48 0
      504 CALL                             R46 2 1
      505 JUMP                             ; [+5]
      506 GETIMPORT                        R46 K95 [UDim2.fromOffset]
      508 GETUPVAL                         R47 25
      509 LOADN                            R48 0
      510 CALL                             R46 2 1
      511 SETTABLEKS                       R46 R45 K87 ["Size"]
      513 JUMPIFNOT                        R31 ; [+2]
      514 MOVE                             R46 R42
      515 JUMP                             ; [+1]
      516 LOADNIL                          R46
      517 SETTABLEKS                       R46 R45 K79 ["onActivated"]
      519 JUMPIFNOT                        R31 ; [+2]
      520 MOVE                             R46 R4
      521 JUMP                             ; [+1]
      522 LOADNIL                          R46
      523 SETTABLEKS                       R46 R45 K88 ["onStateChanged"]
      525 GETUPVAL                         R47 24
      526 JUMPIFNOT                        R47 ; [+2]
      527 MOVE                             R46 R22
      528 JUMP                             ; [+1]
      529 LOADNIL                          R46
      530 SETTABLEKS                       R46 R45 K89 ["ref"]
      532 LOADK                            R46 K98 ["row align-x-left align-y-center radius-medium %* %*"]
      533 GETTABLEKS                       R49 R0 K92 ["isCollapsed"]
      535 JUMPIFNOT                        R49 ; [+2]
      536 LOADK                            R48 K99 ["auto-xy"]
      537 JUMP                             ; [+1]
      538 LOADK                            R48 K100 ["auto-y"]
      539 GETUPVAL                         R50 24
      540 JUMPIFNOT                        R50 ; [+2]
      541 LOADK                            R49 K101 ["gap-large padding-x-medium padding-y-small"]
      542 JUMP                             ; [+1]
      543 LOADK                            R49 K102 ["gap-medium padding-medium"]
      544 NAMECALL                         R46 R46 K43 ["format"]
      546 CALL                             R46 3 1
      547 SETTABLEKS                       R46 R45 K70 ["tag"]
      549 DUPTABLE                         R46 K105 [{"Icon", "Name", "Chevron"}]
      550 GETUPVAL                         R47 4
      551 GETTABLEKS                       R47 R47 K58 ["createElement"]
      553 GETUPVAL                         R48 26
      554 DUPTABLE                         R49 K108 [{["creatorType"], ["id"], ["layoutOrder"] = 1, ["testId"] = "--start-page-GroupSelector-TriggerIcon"}]
      555 GETTABLEKS                       R50 R26 K8 ["creatorType"]
      557 SETTABLEKS                       R50 R49 K8 ["creatorType"]
      559 GETTABLEKS                       R50 R26 K9 ["id"]
      561 SETTABLEKS                       R50 R49 K9 ["id"]
      563 CALL                             R47 2 1
      564 SETTABLEKS                       R47 R46 K103 ["Icon"]
      566 GETTABLEKS                       R48 R0 K92 ["isCollapsed"]
      568 JUMPIFNOT                        R48 ; [+2]
      569 LOADNIL                          R47
      570 JUMP                             ; [+12]
      571 GETUPVAL                         R47 4
      572 GETTABLEKS                       R47 R47 K58 ["createElement"]
      574 GETUPVAL                         R48 20
      575 DUPTABLE                         R49 K111 [{["LayoutOrder"] = 2, ["Text"], ["textStyle"], ["tag"] = "fill text-title-medium text-align-x-left text-truncate-end content-emphasis"}]
      576 GETTABLEKS                       R50 R26 K10 ["name"]
      578 SETTABLEKS                       R50 R49 K69 ["Text"]
      580 SETTABLEKS                       R24 R49 K109 ["textStyle"]
      582 CALL                             R47 2 1
      583 SETTABLEKS                       R47 R46 K42 ["Name"]
      585 GETTABLEKS                       R48 R0 K92 ["isCollapsed"]
      587 JUMPIF                           R48 ; [+1]
      588 JUMPIF                           R31 ; [+2]
      589 LOADNIL                          R47
      590 JUMP                             ; [+28]
      591 GETUPVAL                         R47 4
      592 GETTABLEKS                       R47 R47 K58 ["createElement"]
      594 GETUPVAL                         R48 27
      595 DUPTABLE                         R49 K115 [{["LayoutOrder"] = 3, ["name"], ["size"], ["variant"], ["style"], ["testId"] = "--start-page-GroupSelector-Chevron"}]
      596 JUMPIFNOT                        R15 ; [+4]
      597 GETUPVAL                         R50 28
      598 GETTABLEKS                       R50 R50 K116 ["ChevronSmallUp"]
      600 JUMP                             ; [+3]
      601 GETUPVAL                         R50 28
      602 GETTABLEKS                       R50 R50 K117 ["ChevronSmallDown"]
      604 SETTABLEKS                       R50 R49 K10 ["name"]
      606 GETUPVAL                         R50 29
      607 GETTABLEKS                       R50 R50 K118 ["Small"]
      609 SETTABLEKS                       R50 R49 K76 ["size"]
      611 GETUPVAL                         R50 30
      612 GETTABLEKS                       R50 R50 K119 ["Filled"]
      614 SETTABLEKS                       R50 R49 K49 ["variant"]
      616 SETTABLEKS                       R25 R49 K113 ["style"]
      618 CALL                             R47 2 1
      619 SETTABLEKS                       R47 R46 K104 ["Chevron"]
      621 CALL                             R43 3 1
      622 GETUPVAL                         R44 24
      623 JUMPIFNOT                        R44 ; [+9]
      624 GETTABLEKS                       R44 R0 K92 ["isCollapsed"]
      626 JUMPIFNOT                        R44 ; [+6]
      627 GETTABLEKS                       R45 R26 K10 ["name"]
      629 JUMPIFNOTEQKS                    R45 K16 [""] ; [+2]
      631 LOADB                            R44 0 +1
      632 LOADB                            R44 1
      633 JUMPIFNOT                        R44 ; [+21]
      634 GETUPVAL                         R45 4
      635 GETTABLEKS                       R45 R45 K58 ["createElement"]
      637 GETUPVAL                         R46 31
      638 DUPTABLE                         R47 K123 [{["title"], ["align"], ["LayoutOrder"], ["testId"] = "--start-page-GroupSelector-Tooltip"}]
      639 GETTABLEKS                       R48 R26 K10 ["name"]
      641 SETTABLEKS                       R48 R47 K120 ["title"]
      643 GETUPVAL                         R48 32
      644 GETTABLEKS                       R48 R48 K124 ["Center"]
      646 SETTABLEKS                       R48 R47 K121 ["align"]
      648 GETTABLEKS                       R48 R0 K60 ["LayoutOrder"]
      650 SETTABLEKS                       R48 R47 K60 ["LayoutOrder"]
      652 MOVE                             R48 R43
      653 CALL                             R45 3 1
      654 JUMP                             ; [+1]
      655 MOVE                             R45 R43
      656 GETUPVAL                         R46 4
      657 GETTABLEKS                       R46 R46 K58 ["createElement"]
      659 GETUPVAL                         R47 33
      660 GETTABLEKS                       R47 R47 K74 ["Root"]
      662 DUPTABLE                         R48 K127 [{["isOpen"], ["testId"] = "--start-page-GroupSelector-Menu"}]
      663 SETTABLEKS                       R15 R48 K125 ["isOpen"]
      665 DUPTABLE                         R49 K131 [{"Trigger", "Anchor", "Content"}]
      666 GETUPVAL                         R51 24
      667 JUMPIFNOT                        R51 ; [+2]
      668 MOVE                             R50 R45
      669 JUMP                             ; [+1]
      670 LOADNIL                          R50
      671 SETTABLEKS                       R50 R49 K128 ["Trigger"]
      673 GETUPVAL                         R51 24
      674 JUMPIFNOT                        R51 ; [+11]
      675 GETUPVAL                         R50 4
      676 GETTABLEKS                       R50 R50 K58 ["createElement"]
      678 GETUPVAL                         R51 33
      679 GETTABLEKS                       R51 R51 K129 ["Anchor"]
      681 DUPTABLE                         R52 K133 [{"anchorRef"}]
      682 SETTABLEKS                       R22 R52 K132 ["anchorRef"]
      684 CALL                             R50 2 1
      685 JUMP                             ; [+15]
      686 GETUPVAL                         R50 4
      687 GETTABLEKS                       R50 R50 K58 ["createElement"]
      689 GETUPVAL                         R51 33
      690 GETTABLEKS                       R51 R51 K129 ["Anchor"]
      692 DUPTABLE                         R52 K134 [{"LayoutOrder"}]
      693 GETTABLEKS                       R53 R0 K60 ["LayoutOrder"]
      695 SETTABLEKS                       R53 R52 K60 ["LayoutOrder"]
      697 DUPTABLE                         R53 K135 [{"Trigger"}]
      698 SETTABLEKS                       R43 R53 K128 ["Trigger"]
      700 CALL                             R50 3 1
      701 SETTABLEKS                       R50 R49 K129 ["Anchor"]
      703 GETUPVAL                         R50 4
      704 GETTABLEKS                       R50 R50 K58 ["createElement"]
      706 GETUPVAL                         R51 33
      707 GETTABLEKS                       R51 R51 K130 ["Content"]
      709 DUPTABLE                         R52 K142 [{["side"], ["align"], ["hasArrow"] = False, ["onPressedOutside"], ["backgroundStyle"], ["radius"]}]
      710 DUPTABLE                         R53 K145 [{"position", "offset"}]
      711 GETUPVAL                         R54 34
      712 GETTABLEKS                       R54 R54 K146 ["Bottom"]
      714 SETTABLEKS                       R54 R53 K143 ["position"]
      716 GETTABLEKS                       R55 R2 K147 ["Stroke"]
      718 GETTABLEKS                       R55 R55 K148 ["Standard"]
      720 GETTABLEKS                       R56 R2 K149 ["Padding"]
      722 GETTABLEKS                       R56 R56 K118 ["Small"]
      724 ADD                              R54 R55 R56
      725 SETTABLEKS                       R54 R53 K144 ["offset"]
      727 SETTABLEKS                       R53 R52 K136 ["side"]
      729 GETUPVAL                         R53 32
      730 GETTABLEKS                       R53 R53 K150 ["Start"]
      732 SETTABLEKS                       R53 R52 K121 ["align"]
      734 SETTABLEKS                       R34 R52 K139 ["onPressedOutside"]
      736 GETTABLEKS                       R53 R2 K151 ["Color"]
      738 GETTABLEKS                       R53 R53 K152 ["Surface"]
      740 GETTABLEKS                       R53 R53 K153 ["Surface_200"]
      742 SETTABLEKS                       R53 R52 K140 ["backgroundStyle"]
      744 GETUPVAL                         R53 35
      745 GETTABLEKS                       R53 R53 K57 ["Medium"]
      747 SETTABLEKS                       R53 R52 K141 ["radius"]
      749 DUPTABLE                         R53 K155 [{"Panel"}]
      750 GETUPVAL                         R54 4
      751 GETTABLEKS                       R54 R54 K58 ["createElement"]
      753 GETUPVAL                         R55 23
      754 DUPTABLE                         R56 K158 [{["Size"], ["backgroundStyle"], ["tag"] = "col auto-y radius-medium clip", ["testId"] = "--start-page-GroupSelector-Panel"}]
      755 GETIMPORT                        R57 K95 [UDim2.fromOffset]
      757 GETUPVAL                         R58 22
      758 LOADN                            R59 0
      759 CALL                             R57 2 1
      760 SETTABLEKS                       R57 R56 K87 ["Size"]
      762 GETTABLEKS                       R57 R2 K151 ["Color"]
      764 GETTABLEKS                       R57 R57 K152 ["Surface"]
      766 GETTABLEKS                       R57 R57 K153 ["Surface_200"]
      768 SETTABLEKS                       R57 R56 K140 ["backgroundStyle"]
      770 DUPTABLE                         R57 K161 [{"Search", "Menu"}]
      771 JUMPIFNOT                        R32 ; [+115]
      772 GETUPVAL                         R59 9
      773 JUMPIFNOT                        R59 ; [+69]
      774 GETUPVAL                         R58 4
      775 GETTABLEKS                       R58 R58 K58 ["createElement"]
      777 GETUPVAL                         R59 23
      778 DUPTABLE                         R60 K164 [{["LayoutOrder"] = 1, ["tag"] = "row align-y-center gap-small size-full-0 auto-y padding-small", ["ref"], ["testId"] = "--start-page-GroupSelector-Search"}]
      779 SETTABLEKS                       R21 R60 K89 ["ref"]
      781 DUPTABLE                         R61 K167 [{"Input", "Sort"}]
      782 GETUPVAL                         R62 4
      783 GETTABLEKS                       R62 R62 K58 ["createElement"]
      785 GETUPVAL                         R63 23
      786 DUPTABLE                         R64 K169 [{["LayoutOrder"] = 1, ["tag"] = "grow size-0-full auto-y"}]
      787 DUPTABLE                         R65 K170 [{"Input"}]
      788 GETUPVAL                         R66 4
      789 GETTABLEKS                       R66 R66 K58 ["createElement"]
      791 GETUPVAL                         R67 36
      792 DUPTABLE                         R68 K174 [{"text", "width", "size", "shape", "placeholder", "onChanged"}]
      793 SETTABLEKS                       R17 R68 K36 ["text"]
      795 GETIMPORT                        R69 K83 [UDim.new]
      797 LOADN                            R70 1
      798 LOADN                            R71 0
      799 CALL                             R69 2 1
      800 SETTABLEKS                       R69 R68 K77 ["width"]
      802 GETUPVAL                         R69 21
      803 GETTABLEKS                       R69 R69 K118 ["Small"]
      805 SETTABLEKS                       R69 R68 K76 ["size"]
      807 GETUPVAL                         R69 37
      808 GETTABLEKS                       R69 R69 K175 ["Rounded"]
      810 SETTABLEKS                       R69 R68 K171 ["shape"]
      812 LOADK                            R71 K24 ["Plugin"]
      813 LOADK                            R72 K159 ["Search"]
      814 NAMECALL                         R69 R1 K26 ["getText"]
      816 CALL                             R69 3 1
      817 SETTABLEKS                       R69 R68 K172 ["placeholder"]
      819 SETTABLEKS                       R18 R68 K173 ["onChanged"]
      821 CALL                             R66 2 1
      822 SETTABLEKS                       R66 R65 K165 ["Input"]
      824 CALL                             R62 3 1
      825 SETTABLEKS                       R62 R61 K165 ["Input"]
      827 GETUPVAL                         R62 4
      828 GETTABLEKS                       R62 R62 K58 ["createElement"]
      830 GETUPVAL                         R63 38
      831 DUPTABLE                         R64 K178 [{["LayoutOrder"] = 2, ["anchorRef"], ["sort"], ["onSortChanged"]}]
      832 SETTABLEKS                       R21 R64 K132 ["anchorRef"]
      834 SETTABLEKS                       R19 R64 K176 ["sort"]
      836 SETTABLEKS                       R20 R64 K177 ["onSortChanged"]
      838 CALL                             R62 2 1
      839 SETTABLEKS                       R62 R61 K166 ["Sort"]
      841 CALL                             R58 3 1
      842 JUMP                             ; [+45]
      843 GETUPVAL                         R58 4
      844 GETTABLEKS                       R58 R58 K58 ["createElement"]
      846 GETUPVAL                         R59 23
      847 DUPTABLE                         R60 K180 [{["LayoutOrder"] = 1, ["tag"] = "size-full-0 auto-y padding-small", ["testId"] = "--start-page-GroupSelector-Search"}]
      848 DUPTABLE                         R61 K170 [{"Input"}]
      849 GETUPVAL                         R62 4
      850 GETTABLEKS                       R62 R62 K58 ["createElement"]
      852 GETUPVAL                         R63 36
      853 DUPTABLE                         R64 K174 [{"text", "width", "size", "shape", "placeholder", "onChanged"}]
      854 SETTABLEKS                       R17 R64 K36 ["text"]
      856 GETIMPORT                        R65 K83 [UDim.new]
      858 LOADN                            R66 1
      859 LOADN                            R67 0
      860 CALL                             R65 2 1
      861 SETTABLEKS                       R65 R64 K77 ["width"]
      863 GETUPVAL                         R65 21
      864 GETTABLEKS                       R65 R65 K118 ["Small"]
      866 SETTABLEKS                       R65 R64 K76 ["size"]
      868 GETUPVAL                         R65 37
      869 GETTABLEKS                       R65 R65 K175 ["Rounded"]
      871 SETTABLEKS                       R65 R64 K171 ["shape"]
      873 LOADK                            R67 K24 ["Plugin"]
      874 LOADK                            R68 K159 ["Search"]
      875 NAMECALL                         R65 R1 K26 ["getText"]
      877 CALL                             R65 3 1
      878 SETTABLEKS                       R65 R64 K172 ["placeholder"]
      880 SETTABLEKS                       R18 R64 K173 ["onChanged"]
      882 CALL                             R62 2 1
      883 SETTABLEKS                       R62 R61 K165 ["Input"]
      885 CALL                             R58 3 1
      886 JUMP                             ; [+1]
      887 LOADNIL                          R58
      888 SETTABLEKS                       R58 R57 K159 ["Search"]
      890 GETUPVAL                         R59 9
      891 JUMPIFNOT                        R59 ; [+10]
      892 GETUPVAL                         R58 4
      893 GETTABLEKS                       R58 R58 K58 ["createElement"]
      895 GETUPVAL                         R59 23
      896 DUPTABLE                         R60 K183 [{["LayoutOrder"] = 2, ["tag"] = "size-full-0 auto-y clip", ["testId"] = "--start-page-GroupSelector-MenuClip"}]
      897 DUPTABLE                         R61 K184 [{"Menu"}]
      898 SETTABLEKS                       R41 R61 K160 ["Menu"]
      900 CALL                             R58 3 1
      901 JUMP                             ; [+1]
      902 MOVE                             R58 R41
      903 SETTABLEKS                       R58 R57 K160 ["Menu"]
      905 CALL                             R54 3 1
      906 SETTABLEKS                       R54 R53 K154 ["Panel"]
      908 CALL                             R50 3 1
      909 SETTABLEKS                       R50 R49 K130 ["Content"]
      911 CALL                             R46 3 -1
      912 RETURN                           R46 -1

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
       42 GETTABLEKS                       R9 R4 K18 ["Tooltip"]
       44 GETTABLEKS                       R10 R4 K19 ["Popover"]
       46 GETTABLEKS                       R11 R4 K20 ["SearchInput"]
       48 GETTABLEKS                       R12 R4 K21 ["UNSTABLE"]
       50 GETTABLEKS                       R12 R12 K22 ["BaseMenu"]
       52 GETTABLEKS                       R13 R4 K23 ["Hooks"]
       54 GETTABLEKS                       R13 R13 K24 ["useTokens"]
       56 GETTABLEKS                       R14 R4 K25 ["Utility"]
       58 GETTABLEKS                       R14 R14 K26 ["getRbxThumb"]
       60 GETTABLEKS                       R15 R4 K27 ["Enums"]
       62 GETTABLEKS                       R15 R15 K28 ["IconName"]
       64 GETTABLEKS                       R16 R4 K27 ["Enums"]
       66 GETTABLEKS                       R16 R16 K29 ["IconSize"]
       68 GETTABLEKS                       R17 R4 K27 ["Enums"]
       70 GETTABLEKS                       R17 R17 K30 ["IconVariant"]
       72 GETTABLEKS                       R18 R4 K27 ["Enums"]
       74 GETTABLEKS                       R18 R18 K31 ["BadgeVariant"]
       76 GETTABLEKS                       R19 R4 K27 ["Enums"]
       78 GETTABLEKS                       R19 R19 K32 ["AccessoryType"]
       80 GETTABLEKS                       R20 R4 K27 ["Enums"]
       82 GETTABLEKS                       R20 R20 K33 ["InputSize"]
       84 GETTABLEKS                       R21 R4 K27 ["Enums"]
       86 GETTABLEKS                       R21 R21 K34 ["PopoverAlign"]
       88 GETTABLEKS                       R22 R4 K27 ["Enums"]
       90 GETTABLEKS                       R22 R22 K35 ["PopoverSide"]
       92 GETTABLEKS                       R23 R4 K27 ["Enums"]
       94 GETTABLEKS                       R23 R23 K36 ["Radius"]
       96 GETTABLEKS                       R24 R4 K27 ["Enums"]
       98 GETTABLEKS                       R24 R24 K37 ["SearchInputShape"]
      100 GETTABLEKS                       R25 R4 K27 ["Enums"]
      102 GETTABLEKS                       R25 R25 K38 ["ThumbnailType"]
      104 GETTABLEKS                       R26 R4 K27 ["Enums"]
      106 GETTABLEKS                       R26 R26 K39 ["ThumbnailSize"]
      108 GETIMPORT                        R27 K5 [require]
      110 GETTABLEKS                       R28 R0 K11 ["Src"]
      112 GETTABLEKS                       R28 R28 K23 ["Hooks"]
      114 GETTABLEKS                       R28 R28 K40 ["useOnStateChangedCursor"]
      116 CALL                             R27 1 1
      117 GETIMPORT                        R28 K5 [require]
      119 GETTABLEKS                       R29 R0 K11 ["Src"]
      121 GETTABLEKS                       R29 R29 K23 ["Hooks"]
      123 GETTABLEKS                       R29 R29 K41 ["useUsername"]
      125 CALL                             R28 1 1
      126 GETIMPORT                        R29 K5 [require]
      128 GETTABLEKS                       R30 R0 K11 ["Src"]
      130 GETTABLEKS                       R30 R30 K42 ["Network"]
      132 GETTABLEKS                       R30 R30 K43 ["DiscoverGroups"]
      134 CALL                             R29 1 1
      135 GETIMPORT                        R30 K5 [require]
      137 GETTABLEKS                       R31 R0 K11 ["Src"]
      139 GETTABLEKS                       R31 R31 K44 ["Contexts"]
      141 GETTABLEKS                       R31 R31 K45 ["SelectedCreator"]
      143 CALL                             R30 1 1
      144 GETIMPORT                        R31 K5 [require]
      146 GETTABLEKS                       R32 R0 K11 ["Src"]
      148 GETTABLEKS                       R32 R32 K12 ["Util"]
      150 GETTABLEKS                       R32 R32 K46 ["Services"]
      152 CALL                             R31 1 1
      153 GETIMPORT                        R32 K5 [require]
      155 GETTABLEKS                       R33 R0 K11 ["Src"]
      157 GETTABLEKS                       R33 R33 K47 ["Types"]
      159 CALL                             R32 1 1
      160 GETIMPORT                        R33 K5 [require]
      162 GETTABLEKS                       R34 R0 K11 ["Src"]
      164 GETTABLEKS                       R34 R34 K48 ["SharedFlags"]
      166 GETTABLEKS                       R34 R34 K49 ["getFFlagLuaStartPageGroupSelectorAlignment"]
      168 CALL                             R33 1 1
      169 CALL                             R33 0 1
      170 GETIMPORT                        R34 K5 [require]
      172 GETIMPORT                        R35 K1 [script]
      174 GETTABLEKS                       R35 R35 K50 ["Parent"]
      176 GETTABLEKS                       R35 R35 K51 ["Constants"]
      178 CALL                             R34 1 1
      179 GETIMPORT                        R35 K5 [require]
      181 GETIMPORT                        R36 K1 [script]
      183 GETTABLEKS                       R36 R36 K50 ["Parent"]
      185 GETTABLEKS                       R36 R36 K52 ["GroupSortButton"]
      187 CALL                             R35 1 1
      188 GETIMPORT                        R36 K5 [require]
      190 GETIMPORT                        R37 K1 [script]
      192 GETTABLEKS                       R37 R37 K50 ["Parent"]
      194 GETTABLEKS                       R37 R37 K53 ["GroupSort"]
      196 CALL                             R36 1 1
      197 GETTABLEKS                       R37 R36 K53 ["GroupSort"]
      199 GETTABLEKS                       R38 R36 K54 ["sortGroups"]
      201 GETIMPORT                        R39 K5 [require]
      203 GETTABLEKS                       R40 R0 K11 ["Src"]
      205 GETTABLEKS                       R40 R40 K48 ["SharedFlags"]
      207 GETTABLEKS                       R40 R40 K55 ["getFFlagLuaStartPageNavigationRail"]
      209 CALL                             R39 1 1
      210 CALL                             R39 0 1
      211 GETTABLEKS                       R40 R34 K56 ["MENU_CONTENT_WIDTH"]
      213 JUMPIFNOT                        R33 ; [+3]
      214 GETTABLEKS                       R41 R34 K57 ["GROUP_MENU_WIDTH"]
      216 JUMP                             ; [+2]
      217 GETTABLEKS                       R41 R34 K56 ["MENU_CONTENT_WIDTH"]
      219 GETTABLEKS                       R42 R34 K58 ["MENU_MAX_HEIGHT"]
      221 GETTABLEKS                       R43 R34 K59 ["GROUP_SEARCH_THRESHOLD"]
      223 DUPCLOSURE                       R44 K60 [PROTO_0]
      224 NEWTABLE                         R45 2 0
      226 GETIMPORT                        R46 K64 [Enum.CreatorType.User]
      228 GETTABLEKS                       R47 R25 K65 ["AvatarHeadShot"]
      230 SETTABLE                         R47 R45 R46
      231 GETIMPORT                        R46 K67 [Enum.CreatorType.Group]
      233 GETTABLEKS                       R47 R25 K68 ["GroupIcon"]
      235 SETTABLE                         R47 R45 R46
      236 DUPCLOSURE                       R46 K69 [PROTO_1]
      237 CAPTURE                          VAL R1
      238 CAPTURE                          VAL R7
      239 CAPTURE                          VAL R14
      240 CAPTURE                          VAL R45
      241 CAPTURE                          VAL R26
      242 DUPCLOSURE                       R47 K70 [PROTO_14]
      243 CAPTURE                          VAL R3
      244 CAPTURE                          VAL R13
      245 CAPTURE                          VAL R28
      246 CAPTURE                          VAL R27
      247 CAPTURE                          VAL R1
      248 CAPTURE                          VAL R30
      249 CAPTURE                          VAL R31
      250 CAPTURE                          VAL R37
      251 CAPTURE                          VAL R29
      252 CAPTURE                          VAL R33
      253 CAPTURE                          VAL R38
      254 CAPTURE                          VAL R43
      255 CAPTURE                          VAL R34
      256 CAPTURE                          VAL R42
      257 CAPTURE                          VAL R19
      258 CAPTURE                          VAL R18
      259 CAPTURE                          VAL R14
      260 CAPTURE                          VAL R45
      261 CAPTURE                          VAL R26
      262 CAPTURE                          VAL R12
      263 CAPTURE                          VAL R6
      264 CAPTURE                          VAL R20
      265 CAPTURE                          VAL R41
      266 CAPTURE                          VAL R5
      267 CAPTURE                          VAL R39
      268 CAPTURE                          VAL R40
      269 CAPTURE                          VAL R46
      270 CAPTURE                          VAL R8
      271 CAPTURE                          VAL R15
      272 CAPTURE                          VAL R16
      273 CAPTURE                          VAL R17
      274 CAPTURE                          VAL R9
      275 CAPTURE                          VAL R21
      276 CAPTURE                          VAL R10
      277 CAPTURE                          VAL R22
      278 CAPTURE                          VAL R23
      279 CAPTURE                          VAL R11
      280 CAPTURE                          VAL R24
      281 CAPTURE                          VAL R35
      282 RETURN                           R47 1
