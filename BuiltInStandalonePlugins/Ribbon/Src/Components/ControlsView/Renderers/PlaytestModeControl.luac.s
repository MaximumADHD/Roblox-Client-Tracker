PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["Id"]
        3 GETTABLE                         R1 R2 R3
        4 JUMPIFNOT                        R1 ; [+7]
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R0
        7 DUPTABLE                         R4 K2 [{"TextKey"}]
        8 SETTABLEKS                       R1 R4 K1 ["TextKey"]
       10 CALL                             R2 2 1
       11 RETURN                           R2 1
       12 MOVE                             R2 R0
       13 RETURN                           R2 1

PROTO_1:
        0 LOADK                            R3 K0 ["&"]
        1 LOADK                            R4 K1 ["&amp;"]
        2 NAMECALL                         R1 R0 K2 ["gsub"]
        4 CALL                             R1 3 1
        5 LOADK                            R3 K3 ["<"]
        6 LOADK                            R4 K4 ["&lt;"]
        7 NAMECALL                         R1 R1 K2 ["gsub"]
        9 CALL                             R1 3 1
       10 LOADK                            R3 K5 [">"]
       11 LOADK                            R4 K6 ["&gt;"]
       12 NAMECALL                         R1 R1 K2 ["gsub"]
       14 CALL                             R1 3 1
       15 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["child"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["WidgetUri"]
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K2 ["Id"]
        9 CALL                             R0 2 -1
       10 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 0
        5 MOVE                             R3 R0
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 2
        8 JUMPIFEQKNIL                     R1 ; [+20]
       10 GETUPVAL                         R1 3
       11 GETUPVAL                         R3 4
       12 GETTABLEKS                       R3 R3 K0 ["current"]
       14 JUMPIFEQKS                       R3 K1 ["TeamTest"] ; [+3]
       16 LOADK                            R2 K1 ["TeamTest"]
       17 JUMP                             ; [+1]
       18 LOADNIL                          R2
       19 CALL                             R1 1 0
       20 GETUPVAL                         R1 5
       21 GETTABLEKS                       R1 R1 K2 ["Select"]
       23 GETUPVAL                         R2 6
       24 GETTABLEKS                       R2 R2 K3 ["Setting"]
       26 GETUPVAL                         R3 2
       27 GETUPVAL                         R4 7
       28 CALL                             R1 3 0
       29 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+4]
        2 GETUPVAL                         R1 1
        3 GETUPVAL                         R2 0
        4 LOADNIL                          R3
        5 CALL                             R1 2 0
        6 GETUPVAL                         R1 2
        7 GETUPVAL                         R3 3
        8 GETTABLEKS                       R3 R3 K0 ["current"]
       10 JUMPIFEQ                         R0 R3 ; [+3]
       12 MOVE                             R2 R0
       13 JUMP                             ; [+1]
       14 LOADNIL                          R2
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+25]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["current"]
        5 JUMPIF                           R0 ; [+21]
        6 GETUPVAL                         R0 2
        7 JUMPIFNOT                        R0 ; [+11]
        8 GETUPVAL                         R0 3
        9 GETTABLEKS                       R0 R0 K1 ["telemetry"]
       11 GETUPVAL                         R1 4
       12 GETUPVAL                         R2 2
       13 JUMPIFNOT                        R0 ; [+3]
       14 GETTABLEKS                       R3 R0 K2 ["logListed"]
       16 JUMP                             ; [+1]
       17 LOADNIL                          R3
       18 CALL                             R1 2 0
       19 GETUPVAL                         R0 5
       20 GETUPVAL                         R1 6
       21 SETTABLEKS                       R1 R0 K0 ["current"]
       23 GETUPVAL                         R0 7
       24 GETUPVAL                         R1 2
       25 SETTABLEKS                       R1 R0 K0 ["current"]
       27 GETUPVAL                         R0 1
       28 GETUPVAL                         R1 0
       29 SETTABLEKS                       R1 R0 K0 ["current"]
       31 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 JUMPIFNOT                        R0 ; [+6]
        5 GETUPVAL                         R0 2
        6 GETUPVAL                         R1 3
        7 GETTABLEKS                       R1 R1 K0 ["current"]
        9 JUMPIFEQ                         R0 R1 ; [+6]
       11 GETUPVAL                         R0 4
       12 GETTABLEKS                       R0 R0 K1 ["CloseMenus"]
       14 CALL                             R0 0 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R0 5
       17 GETUPVAL                         R1 6
       18 GETTABLEKS                       R1 R1 K0 ["current"]
       20 JUMPIFEQ                         R0 R1 ; [+22]
       22 GETUPVAL                         R0 7
       23 GETTABLEKS                       R0 R0 K0 ["current"]
       25 JUMPIFNOT                        R0 ; [+17]
       26 GETUPVAL                         R0 6
       27 GETUPVAL                         R1 5
       28 SETTABLEKS                       R1 R0 K0 ["current"]
       30 GETUPVAL                         R0 4
       31 GETTABLEKS                       R0 R0 K2 ["UpdateMenu"]
       33 NEWTABLE                         R1 0 1
       35 GETUPVAL                         R2 7
       36 GETTABLEKS                       R2 R2 K0 ["current"]
       38 CALL                             R2 0 -1
       39 SETLIST                          R1 R2 -1 [1]
       41 GETUPVAL                         R2 8
       42 CALL                             R0 2 0
       43 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+8]
        3 GETUPVAL                         R0 0
        4 GETUPVAL                         R1 1
        5 JUMPIFNOTEQ                      R0 R1 ; [+4]
        7 GETUPVAL                         R0 2
        8 LOADNIL                          R1
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 1
       11 GETUPVAL                         R1 3
       12 GETTABLEKS                       R1 R1 K0 ["current"]
       14 JUMPIFNOTEQ                      R0 R1 ; [+2]
       16 RETURN                           R0 0
       17 GETUPVAL                         R0 3
       18 GETUPVAL                         R1 1
       19 SETTABLEKS                       R1 R0 K0 ["current"]
       21 GETUPVAL                         R0 2
       22 LOADNIL                          R1
       23 CALL                             R0 1 0
       24 GETUPVAL                         R0 1
       25 JUMPIFEQKNIL                     R0 ; [+10]
       27 GETUPVAL                         R0 1
       28 JUMPIFEQKS                       R0 K1 ["TeamTest"] ; [+7]
       30 GETUPVAL                         R0 4
       31 JUMPIFNOT                        R0 ; [+4]
       32 GETUPVAL                         R0 5
       33 GETUPVAL                         R1 4
       34 LOADNIL                          R2
       35 CALL                             R0 2 0
       36 RETURN                           R0 0

PROTO_8:
        0 NEWTABLE                         R0 0 0
        2 LOADNIL                          R1
        3 GETUPVAL                         R2 0
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 GETUPVAL                         R7 1
        8 CALL                             R7 0 1
        9 JUMPIFNOT                        R7 ; [+4]
       10 GETTABLEKS                       R7 R6 K0 ["Visible"]
       12 JUMPIFEQKB                       R7 FALSE ; [+64]
       14 DUPTABLE                         R7 K5 [{"value", "id", "text", "isChecked"}]
       15 SUBK                             R8 R5 K6 [1]
       16 SETTABLEKS                       R8 R7 K1 ["value"]
       18 GETTABLEKS                       R8 R6 K7 ["Id"]
       20 SETTABLEKS                       R8 R7 K2 ["id"]
       22 GETUPVAL                         R8 2
       23 GETUPVAL                         R9 3
       24 LOADK                            R10 K8 ["Text"]
       25 GETUPVAL                         R13 4
       26 GETTABLEKS                       R14 R6 K7 ["Id"]
       28 GETTABLE                         R12 R13 R14
       29 JUMPIFNOT                        R12 ; [+8]
       30 GETUPVAL                         R13 5
       31 MOVE                             R14 R6
       32 DUPTABLE                         R15 K10 [{"TextKey"}]
       33 SETTABLEKS                       R12 R15 K9 ["TextKey"]
       35 CALL                             R13 2 1
       36 MOVE                             R11 R13
       37 JUMP                             ; [+1]
       38 MOVE                             R11 R6
       39 GETUPVAL                         R12 6
       40 GETUPVAL                         R13 7
       41 CALL                             R8 5 1
       42 SETTABLEKS                       R8 R7 K3 ["text"]
       44 GETUPVAL                         R9 8
       45 JUMPIFNOT                        R9 ; [+8]
       46 GETTABLEKS                       R9 R6 K7 ["Id"]
       48 GETUPVAL                         R10 8
       49 JUMPIFEQ                         R9 R10 ; [+2]
       51 LOADB                            R8 0 +1
       52 LOADB                            R8 1
       53 JUMP                             ; [+8]
       54 SUBK                             R9 R5 K6 [1]
       55 GETUPVAL                         R10 7
       56 GETTABLEKS                       R10 R10 K11 ["Value"]
       58 JUMPIFEQ                         R9 R10 ; [+2]
       60 LOADB                            R8 0 +1
       61 LOADB                            R8 1
       62 SETTABLEKS                       R8 R7 K4 ["isChecked"]
       64 GETTABLEKS                       R8 R6 K7 ["Id"]
       66 JUMPIFNOTEQKS                    R8 K12 ["TeamTest"] ; [+3]
       68 MOVE                             R1 R7
       69 JUMP                             ; [+7]
       70 FASTCALL2                        TABLE_INSERT R0 R7 ; [+5]
       72 MOVE                             R9 R0
       73 MOVE                             R10 R7
       74 GETIMPORT                        R8 K15 [table.insert]
       76 CALL                             R8 2 0
       77 FORGLOOP                         R2 2 ; [-71]
       79 JUMPIFNOT                        R1 ; [+7]
       80 FASTCALL2                        TABLE_INSERT R0 R1 ; [+5]
       82 MOVE                             R3 R0
       83 MOVE                             R4 R1
       84 GETIMPORT                        R2 K15 [table.insert]
       86 CALL                             R2 2 0
       87 GETUPVAL                         R2 9
       88 DUPTABLE                         R3 K24 [{"localization", "setting", "modes", "rows", "now", "selectedSessionId", "onSelectMode", "onSelectSession"}]
       89 GETUPVAL                         R4 3
       90 SETTABLEKS                       R4 R3 K16 ["localization"]
       92 GETUPVAL                         R4 6
       93 GETTABLEKS                       R4 R4 K25 ["Setting"]
       95 SETTABLEKS                       R4 R3 K17 ["setting"]
       97 SETTABLEKS                       R0 R3 K18 ["modes"]
       99 GETUPVAL                         R4 10
      100 SETTABLEKS                       R4 R3 K19 ["rows"]
      102 GETIMPORT                        R4 K28 [os.time]
      104 CALL                             R4 0 1
      105 SETTABLEKS                       R4 R3 K20 ["now"]
      107 GETUPVAL                         R5 11
      108 GETTABLEKS                       R5 R5 K29 ["selectedSession"]
      110 JUMPIFNOT                        R5 ; [+6]
      111 GETUPVAL                         R4 11
      112 GETTABLEKS                       R4 R4 K29 ["selectedSession"]
      114 GETTABLEKS                       R4 R4 K30 ["sessionId"]
      116 JUMP                             ; [+1]
      117 LOADNIL                          R4
      118 SETTABLEKS                       R4 R3 K21 ["selectedSessionId"]
      120 GETUPVAL                         R4 12
      121 SETTABLEKS                       R4 R3 K22 ["onSelectMode"]
      123 GETUPVAL                         R4 13
      124 SETTABLEKS                       R4 R3 K23 ["onSelectSession"]
      126 CALL                             R2 1 -1
      127 RETURN                           R2 -1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["CloseMenus"]
        5 CALL                             R1 0 0
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["OpenMenu"]
       10 NEWTABLE                         R2 0 1
       12 GETUPVAL                         R3 2
       13 CALL                             R3 0 -1
       14 SETLIST                          R2 R3 -1 [1]
       16 MOVE                             R3 R0
       17 LOADNIL                          R4
       18 LOADNIL                          R5
       19 LOADB                            R6 1
       20 CALL                             R1 5 0
       21 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K1 ["Item"]
        6 GETTABLEKS                       R3 R0 K2 ["TeamTests"]
        8 GETTABLEKS                       R4 R3 K3 ["api"]
       10 GETTABLEKS                       R5 R3 K4 ["placeSessionId"]
       12 GETTABLEKS                       R6 R3 K5 ["refresh"]
       14 GETTABLEKS                       R7 R3 K6 ["rows"]
       16 GETTABLEKS                       R8 R3 K7 ["selectSession"]
       18 GETUPVAL                         R9 1
       19 GETTABLEKS                       R9 R9 K8 ["useMemo"]
       21 NEWCLOSURE                       R10 P0
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          VAL R0
       24 CAPTURE                          VAL R2
       25 NEWTABLE                         R11 0 2
       27 GETTABLEKS                       R12 R0 K9 ["WidgetUri"]
       29 GETTABLEKS                       R13 R2 K10 ["Id"]
       31 SETLIST                          R11 R12 2 [1]
       33 CALL                             R9 2 1
       34 GETTABLEKS                       R10 R0 K11 ["MenuData"]
       36 GETTABLEKS                       R10 R10 K12 ["isOpen"]
       38 JUMPIFNOT                        R10 ; [+13]
       39 GETTABLEKS                       R11 R0 K11 ["MenuData"]
       41 GETTABLEKS                       R11 R11 K13 ["widgetUriString"]
       43 GETUPVAL                         R12 2
       44 GETTABLEKS                       R12 R12 K14 ["toString"]
       46 MOVE                             R13 R9
       47 CALL                             R12 1 1
       48 JUMPIFEQ                         R11 R12 ; [+2]
       50 LOADB                            R10 0 +1
       51 LOADB                            R10 1
       52 GETTABLEKS                       R12 R0 K15 ["Items"]
       54 GETTABLEKS                       R12 R12 K16 ["Settings"]
       56 GETUPVAL                         R13 2
       57 GETTABLEKS                       R13 R13 K14 ["toString"]
       59 GETTABLEKS                       R14 R2 K17 ["Setting"]
       61 CALL                             R13 1 1
       62 GETTABLE                         R11 R12 R13
       63 LOADB                            R12 0
       64 JUMPIFEQKNIL                     R11 ; [+7]
       66 GETTABLEKS                       R13 R11 K18 ["Enabled"]
       68 JUMPIFNOTEQKB                    R13 FALSE ; [+2]
       70 LOADB                            R12 0 +1
       71 LOADB                            R12 1
       72 LOADNIL                          R13
       73 JUMPIFNOT                        R11 ; [+15]
       74 GETTABLEKS                       R14 R11 K19 ["Values"]
       76 JUMPIFNOT                        R14 ; [+12]
       77 GETTABLEKS                       R14 R11 K19 ["Values"]
       79 LOADNIL                          R15
       80 LOADNIL                          R16
       81 FORGPREP                         R14
       82 GETTABLEKS                       R19 R18 K10 ["Id"]
       84 JUMPIFNOTEQKS                    R19 K20 ["TeamTest"] ; [+2]
       86 SUBK                             R13 R17 K21 [1]
       87 FORGLOOP                         R14 2 ; [-6]
       89 GETUPVAL                         R14 1
       90 GETTABLEKS                       R14 R14 K22 ["useState"]
       92 LOADNIL                          R15
       93 CALL                             R14 1 2
       94 JUMPIFNOT                        R11 ; [+3]
       95 GETTABLEKS                       R16 R11 K19 ["Values"]
       97 JUMP                             ; [+1]
       98 LOADNIL                          R16
       99 JUMPIFNOT                        R16 ; [+13]
      100 GETTABLEKS                       R19 R11 K23 ["Value"]
      102 FASTCALL1                        TYPEOF R19 ; [+2]
      103 GETIMPORT                        R18 K25 [typeof]
      105 CALL                             R18 1 1
      106 JUMPIFNOTEQKS                    R18 K26 ["number"] ; [+6]
      108 GETTABLEKS                       R19 R11 K23 ["Value"]
      110 ADDK                             R18 R19 K21 [1]
      111 GETTABLE                         R17 R16 R18
      112 JUMP                             ; [+1]
      113 LOADNIL                          R17
      114 JUMPIFNOT                        R17 ; [+3]
      115 GETTABLEKS                       R18 R17 K10 ["Id"]
      117 JUMP                             ; [+1]
      118 LOADNIL                          R18
      119 GETUPVAL                         R19 1
      120 GETTABLEKS                       R19 R19 K27 ["useRef"]
      122 MOVE                             R20 R18
      123 CALL                             R19 1 1
      124 SETTABLEKS                       R18 R19 K28 ["current"]
      126 GETUPVAL                         R20 1
      127 GETTABLEKS                       R20 R20 K29 ["useCallback"]
      129 NEWCLOSURE                       R21 P1
      130 CAPTURE                          VAL R5
      131 CAPTURE                          VAL R8
      132 CAPTURE                          REF R13
      133 CAPTURE                          VAL R15
      134 CAPTURE                          VAL R19
      135 CAPTURE                          VAL R0
      136 CAPTURE                          VAL R2
      137 CAPTURE                          VAL R9
      138 NEWTABLE                         R22 0 6
      140 MOVE                             R23 R5
      141 MOVE                             R24 R8
      142 MOVE                             R25 R13
      143 GETTABLEKS                       R26 R0 K30 ["Select"]
      145 GETTABLEKS                       R27 R2 K17 ["Setting"]
      147 MOVE                             R28 R9
      148 SETLIST                          R22 R23 6 [1]
      150 CALL                             R20 2 1
      151 GETUPVAL                         R21 1
      152 GETTABLEKS                       R21 R21 K29 ["useCallback"]
      154 NEWCLOSURE                       R22 P2
      155 CAPTURE                          VAL R5
      156 CAPTURE                          VAL R8
      157 CAPTURE                          VAL R15
      158 CAPTURE                          VAL R19
      159 NEWTABLE                         R23 0 2
      161 MOVE                             R24 R5
      162 MOVE                             R25 R8
      163 SETLIST                          R23 R24 2 [1]
      165 CALL                             R21 2 1
      166 GETUPVAL                         R22 1
      167 GETTABLEKS                       R22 R22 K27 ["useRef"]
      169 LOADNIL                          R23
      170 CALL                             R22 1 1
      171 GETUPVAL                         R23 1
      172 GETTABLEKS                       R23 R23 K27 ["useRef"]
      174 LOADNIL                          R24
      175 CALL                             R23 1 1
      176 GETUPVAL                         R24 1
      177 GETTABLEKS                       R24 R24 K27 ["useRef"]
      179 LOADNIL                          R25
      180 CALL                             R24 1 1
      181 GETUPVAL                         R25 1
      182 GETTABLEKS                       R25 R25 K27 ["useRef"]
      184 LOADB                            R26 0
      185 CALL                             R25 1 1
      186 GETUPVAL                         R26 1
      187 GETTABLEKS                       R26 R26 K31 ["useEffect"]
      189 NEWCLOSURE                       R27 P3
      190 CAPTURE                          VAL R10
      191 CAPTURE                          VAL R25
      192 CAPTURE                          VAL R5
      193 CAPTURE                          VAL R4
      194 CAPTURE                          VAL R6
      195 CAPTURE                          VAL R23
      196 CAPTURE                          VAL R7
      197 CAPTURE                          VAL R24
      198 NEWTABLE                         R28 0 5
      200 MOVE                             R29 R10
      201 MOVE                             R30 R4
      202 MOVE                             R31 R5
      203 MOVE                             R32 R7
      204 MOVE                             R33 R6
      205 SETLIST                          R28 R29 5 [1]
      207 CALL                             R26 2 0
      208 GETUPVAL                         R26 1
      209 GETTABLEKS                       R26 R26 K31 ["useEffect"]
      211 NEWCLOSURE                       R27 P4
      212 CAPTURE                          VAL R10
      213 CAPTURE                          VAL R12
      214 CAPTURE                          VAL R5
      215 CAPTURE                          VAL R24
      216 CAPTURE                          VAL R0
      217 CAPTURE                          VAL R7
      218 CAPTURE                          VAL R23
      219 CAPTURE                          VAL R22
      220 CAPTURE                          VAL R9
      221 NEWTABLE                         R28 0 7
      223 MOVE                             R29 R10
      224 MOVE                             R30 R12
      225 MOVE                             R31 R5
      226 MOVE                             R32 R7
      227 GETTABLEKS                       R33 R0 K32 ["CloseMenus"]
      229 GETTABLEKS                       R34 R0 K33 ["UpdateMenu"]
      231 MOVE                             R35 R9
      232 SETLIST                          R28 R29 7 [1]
      234 CALL                             R26 2 0
      235 GETUPVAL                         R26 1
      236 GETTABLEKS                       R26 R26 K27 ["useRef"]
      238 MOVE                             R27 R18
      239 CALL                             R26 1 1
      240 GETUPVAL                         R27 1
      241 GETTABLEKS                       R27 R27 K31 ["useEffect"]
      243 NEWCLOSURE                       R28 P5
      244 CAPTURE                          VAL R14
      245 CAPTURE                          VAL R18
      246 CAPTURE                          VAL R15
      247 CAPTURE                          VAL R26
      248 CAPTURE                          VAL R5
      249 CAPTURE                          VAL R8
      250 NEWTABLE                         R29 0 4
      252 MOVE                             R30 R18
      253 MOVE                             R31 R14
      254 MOVE                             R32 R5
      255 MOVE                             R33 R8
      256 SETLIST                          R29 R30 4 [1]
      258 CALL                             R27 2 0
      259 JUMPIFNOT                        R11 ; [+2]
      260 JUMPIFNOT                        R16 ; [+1]
      261 JUMPIF                           R17 ; [+12]
      262 GETTABLEKS                       R27 R0 K34 ["Warn"]
      264 LOADK                            R28 K35 ["Missing or invalid TestMode setting for SelectInput with id %*"]
      265 GETTABLEKS                       R30 R2 K10 ["Id"]
      267 NAMECALL                         R28 R28 K36 ["format"]
      269 CALL                             R28 2 1
      270 CALL                             R27 1 0
      271 LOADNIL                          R27
      272 CLOSEUPVALS                      R13
      273 RETURN                           R27 1
      274 NEWCLOSURE                       R27 P6
      275 CAPTURE                          VAL R16
      276 CAPTURE                          UPVAL U3
      277 CAPTURE                          UPVAL U4
      278 CAPTURE                          VAL R1
      279 CAPTURE                          UPVAL U5
      280 CAPTURE                          UPVAL U6
      281 CAPTURE                          VAL R2
      282 CAPTURE                          VAL R11
      283 CAPTURE                          VAL R14
      284 CAPTURE                          UPVAL U7
      285 CAPTURE                          VAL R7
      286 CAPTURE                          VAL R3
      287 CAPTURE                          VAL R21
      288 CAPTURE                          VAL R20
      289 SETTABLEKS                       R27 R22 K28 ["current"]
      291 NEWCLOSURE                       R28 P7
      292 CAPTURE                          VAL R10
      293 CAPTURE                          VAL R0
      294 CAPTURE                          VAL R27
      295 LOADNIL                          R29
      296 MOVE                             R30 R17
      297 MOVE                             R31 R16
      298 LOADNIL                          R32
      299 LOADNIL                          R33
      300 FORGPREP                         R31
      301 GETTABLEKS                       R36 R35 K10 ["Id"]
      303 JUMPIFNOTEQKS                    R36 K20 ["TeamTest"] ; [+2]
      305 MOVE                             R29 R35
      306 JUMPIFNOT                        R14 ; [+5]
      307 GETTABLEKS                       R36 R35 K10 ["Id"]
      309 JUMPIFNOTEQ                      R36 R14 ; [+2]
      311 MOVE                             R30 R35
      312 FORGLOOP                         R31 2 ; [-12]
      314 GETUPVAL                         R34 5
      315 GETTABLEKS                       R35 R30 K10 ["Id"]
      317 GETTABLE                         R33 R34 R35
      318 JUMPIFNOT                        R33 ; [+8]
      319 GETUPVAL                         R34 6
      320 MOVE                             R35 R30
      321 DUPTABLE                         R36 K38 [{"TextKey"}]
      322 SETTABLEKS                       R33 R36 K37 ["TextKey"]
      324 CALL                             R34 2 1
      325 MOVE                             R31 R34
      326 JUMP                             ; [+1]
      327 MOVE                             R31 R30
      328 GETUPVAL                         R32 4
      329 MOVE                             R33 R1
      330 LOADK                            R34 K39 ["Text"]
      331 MOVE                             R35 R31
      332 MOVE                             R36 R2
      333 MOVE                             R37 R11
      334 CALL                             R32 5 1
      335 JUMPIFNOT                        R29 ; [+13]
      336 GETTABLEKS                       R33 R3 K40 ["selectedSession"]
      338 JUMPIFNOT                        R33 ; [+10]
      339 GETTABLEKS                       R33 R30 K10 ["Id"]
      341 JUMPIFNOTEQKS                    R33 K20 ["TeamTest"] ; [+7]
      343 MOVE                             R31 R29
      344 GETTABLEKS                       R33 R3 K40 ["selectedSession"]
      346 GETTABLEKS                       R32 R33 K41 ["name"]
      348 JUMP                             ; [+15]
      349 JUMPIFNOT                        R29 ; [+14]
      350 JUMPIF                           R12 ; [+13]
      351 GETTABLEKS                       R33 R17 K10 ["Id"]
      353 JUMPIFNOTEQKS                    R33 K20 ["TeamTest"] ; [+10]
      355 MOVE                             R31 R29
      356 GETUPVAL                         R33 4
      357 MOVE                             R34 R1
      358 LOADK                            R35 K39 ["Text"]
      359 MOVE                             R36 R31
      360 MOVE                             R37 R2
      361 MOVE                             R38 R11
      362 CALL                             R33 5 1
      363 MOVE                             R32 R33
      364 GETUPVAL                         R33 8
      365 GETUPVAL                         R34 9
      366 NEWTABLE                         R35 16 0
      368 NOT                              R36 R12
      369 SETTABLEKS                       R36 R35 K42 ["Disabled"]
      371 GETTABLEKS                       R37 R11 K43 ["Visible"]
      373 JUMPIFEQKNIL                     R37 ; [+4]
      375 GETTABLEKS                       R36 R11 K43 ["Visible"]
      377 JUMP                             ; [+1]
      378 LOADB                            R36 1
      379 SETTABLEKS                       R36 R35 K43 ["Visible"]
      381 GETTABLEKS                       R36 R2 K44 ["Size"]
      383 SETTABLEKS                       R36 R35 K44 ["Size"]
      385 SETTABLEKS                       R32 R35 K39 ["Text"]
      387 GETTABLEKS                       R36 R31 K45 ["Icon"]
      389 JUMPIF                           R36 ; [+5]
      390 GETTABLEKS                       R36 R2 K45 ["Icon"]
      392 JUMPIF                           R36 ; [+2]
      393 GETTABLEKS                       R36 R11 K45 ["Icon"]
      395 SETTABLEKS                       R36 R35 K45 ["Icon"]
      397 GETTABLEKS                       R36 R2 K46 ["IconSide"]
      399 SETTABLEKS                       R36 R35 K46 ["IconSide"]
      401 GETTABLEKS                       R36 R0 K47 ["LayoutOrder"]
      403 SETTABLEKS                       R36 R35 K47 ["LayoutOrder"]
      405 SETTABLEKS                       R28 R35 K48 ["OnSelect"]
      407 GETTABLEKS                       R36 R0 K11 ["MenuData"]
      409 SETTABLEKS                       R36 R35 K11 ["MenuData"]
      411 SETTABLEKS                       R9 R35 K49 ["Uri"]
      413 GETUPVAL                         R36 4
      414 MOVE                             R37 R1
      415 LOADK                            R38 K50 ["Tooltip"]
      416 MOVE                             R39 R31
      417 MOVE                             R40 R2
      418 MOVE                             R41 R11
      419 CALL                             R36 5 1
      420 SETTABLEKS                       R36 R35 K50 ["Tooltip"]
      422 LOADK                            R40 K51 ["&"]
      423 LOADK                            R41 K52 ["&amp;"]
      424 NAMECALL                         R38 R32 K53 ["gsub"]
      426 CALL                             R38 3 1
      427 LOADK                            R40 K54 ["<"]
      428 LOADK                            R41 K55 ["&lt;"]
      429 NAMECALL                         R38 R38 K53 ["gsub"]
      431 CALL                             R38 3 1
      432 LOADK                            R40 K56 [">"]
      433 LOADK                            R41 K57 ["&gt;"]
      434 NAMECALL                         R38 R38 K53 ["gsub"]
      436 CALL                             R38 3 1
      437 MOVE                             R36 R38
      438 SETTABLEKS                       R36 R35 K58 ["TooltipTitle"]
      440 GETUPVAL                         R36 1
      441 GETTABLEKS                       R36 R36 K59 ["Tag"]
      443 LOADK                            R37 K60 ["Fit-Text"]
      444 SETTABLE                         R37 R35 R36
      445 CALL                             R33 2 -1
      446 CLOSEUPVALS                      R13
      447 RETURN                           R33 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+5]
        6 GETUPVAL                         R2 2
        7 GETUPVAL                         R3 3
        8 MOVE                             R4 R0
        9 CALL                             R2 2 -1
       10 RETURN                           R2 -1
       11 GETUPVAL                         R2 2
       12 GETUPVAL                         R3 4
       13 GETUPVAL                         R4 5
       14 MOVE                             R5 R0
       15 DUPTABLE                         R6 K2 [{"TeamTests"}]
       16 SETTABLEKS                       R1 R6 K1 ["TeamTests"]
       18 CALL                             R4 2 -1
       19 CALL                             R2 -1 -1
       20 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["createElement"]
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R0 K6 ["Packages"]
       20 GETTABLEKS                       R4 R4 K9 ["Dash"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R3 K10 ["join"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K6 ["Packages"]
       29 GETTABLEKS                       R6 R6 K11 ["Framework"]
       31 CALL                             R5 1 1
       32 GETTABLEKS                       R6 R5 K12 ["ContextServices"]
       34 GETTABLEKS                       R7 R6 K13 ["Localization"]
       36 GETIMPORT                        R8 K5 [require]
       38 GETTABLEKS                       R9 R0 K6 ["Packages"]
       40 GETTABLEKS                       R9 R9 K14 ["StudioFoundation"]
       42 CALL                             R8 1 1
       43 GETTABLEKS                       R9 R8 K15 ["Util"]
       45 GETTABLEKS                       R9 R9 K16 ["StudioUri"]
       47 GETIMPORT                        R10 K5 [require]
       49 GETTABLEKS                       R11 R0 K17 ["Src"]
       51 GETTABLEKS                       R11 R11 K18 ["Components"]
       53 GETTABLEKS                       R11 R11 K19 ["RibbonSelectInput"]
       55 CALL                             R10 1 1
       56 GETIMPORT                        R11 K5 [require]
       58 GETTABLEKS                       R12 R0 K17 ["Src"]
       60 GETTABLEKS                       R12 R12 K18 ["Components"]
       62 GETTABLEKS                       R12 R12 K20 ["ControlsView"]
       64 GETTABLEKS                       R12 R12 K21 ["Renderers"]
       66 GETTABLEKS                       R12 R12 K22 ["SelectInputControl"]
       68 CALL                             R11 1 1
       69 GETIMPORT                        R12 K5 [require]
       71 GETTABLEKS                       R13 R0 K17 ["Src"]
       73 GETTABLEKS                       R13 R13 K23 ["Contexts"]
       75 GETTABLEKS                       R13 R13 K24 ["TeamTestsContext"]
       77 CALL                             R12 1 1
       78 GETIMPORT                        R13 K5 [require]
       80 GETTABLEKS                       R14 R0 K17 ["Src"]
       82 GETTABLEKS                       R14 R14 K15 ["Util"]
       84 GETTABLEKS                       R14 R14 K25 ["TeamTests"]
       86 GETTABLEKS                       R14 R14 K26 ["buildPlaytestModeMenuItems"]
       88 CALL                             R13 1 1
       89 GETIMPORT                        R14 K5 [require]
       91 GETTABLEKS                       R15 R0 K17 ["Src"]
       93 GETTABLEKS                       R15 R15 K18 ["Components"]
       95 GETTABLEKS                       R15 R15 K20 ["ControlsView"]
       97 GETTABLEKS                       R15 R15 K27 ["getLocalizedField"]
       99 CALL                             R14 1 1
      100 GETIMPORT                        R15 K5 [require]
      102 GETTABLEKS                       R16 R0 K17 ["Src"]
      104 GETTABLEKS                       R16 R16 K15 ["Util"]
      106 GETTABLEKS                       R16 R16 K25 ["TeamTests"]
      108 GETTABLEKS                       R16 R16 K28 ["TeamTestsApi"]
      110 CALL                             R15 1 1
      111 GETIMPORT                        R16 K5 [require]
      113 GETTABLEKS                       R17 R0 K17 ["Src"]
      115 GETTABLEKS                       R17 R17 K29 ["SharedFlags"]
      117 GETTABLEKS                       R17 R17 K30 ["getFFlagStudioRibbonSettingsContextSupport"]
      119 CALL                             R16 1 1
      120 GETIMPORT                        R17 K5 [require]
      122 GETTABLEKS                       R18 R0 K17 ["Src"]
      124 GETTABLEKS                       R18 R18 K18 ["Components"]
      126 GETTABLEKS                       R18 R18 K20 ["ControlsView"]
      128 GETTABLEKS                       R18 R18 K31 ["ControlProps"]
      130 CALL                             R17 1 1
      131 GETIMPORT                        R18 K5 [require]
      133 GETTABLEKS                       R19 R0 K17 ["Src"]
      135 GETTABLEKS                       R19 R19 K32 ["Types"]
      137 CALL                             R18 1 1
      138 NEWTABLE                         R19 2 0
      140 LOADK                            R20 K33 ["Setting_TestingMode_ServerOnly"]
      141 SETTABLEKS                       R20 R19 K34 ["Run"]
      143 LOADK                            R20 K35 ["NewTeamTest"]
      144 SETTABLEKS                       R20 R19 K36 ["TeamTest"]
      146 DUPCLOSURE                       R20 K37 [PROTO_0]
      147 CAPTURE                          VAL R19
      148 CAPTURE                          VAL R4
      149 DUPCLOSURE                       R21 K38 [PROTO_1]
      150 DUPCLOSURE                       R22 K39 [PROTO_10]
      151 CAPTURE                          VAL R7
      152 CAPTURE                          VAL R1
      153 CAPTURE                          VAL R9
      154 CAPTURE                          VAL R16
      155 CAPTURE                          VAL R14
      156 CAPTURE                          VAL R19
      157 CAPTURE                          VAL R4
      158 CAPTURE                          VAL R13
      159 CAPTURE                          VAL R2
      160 CAPTURE                          VAL R10
      161 DUPCLOSURE                       R23 K40 [PROTO_11]
      162 CAPTURE                          VAL R1
      163 CAPTURE                          VAL R12
      164 CAPTURE                          VAL R2
      165 CAPTURE                          VAL R11
      166 CAPTURE                          VAL R22
      167 CAPTURE                          VAL R4
      168 RETURN                           R23 1
