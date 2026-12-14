PROTO_0:
        0 JUMPIFEQKNIL                     R0 ; [+4]
        2 LENGTH                           R1 R0
        3 JUMPIFNOTEQKN                    R1 K0 [0] ; [+3]
        5 LOADB                            R1 0
        6 RETURN                           R1 1
        7 MOVE                             R1 R0
        8 LOADNIL                          R2
        9 LOADNIL                          R3
       10 FORGPREP                         R1
       11 GETUPVAL                         R6 0
       12 LOADNIL                          R7
       13 LOADNIL                          R8
       14 FORGPREP                         R6
       15 MOVE                             R11 R10
       16 LOADNIL                          R12
       17 LOADNIL                          R13
       18 FORGPREP                         R11
       19 GETTABLEKS                       R16 R15 K1 ["CreateCustomInstanceFromSelection"]
       21 MOVE                             R17 R5
       22 CALL                             R16 1 1
       23 JUMPIFEQKNIL                     R16 ; [+10]
       25 FASTCALL1                        TYPEOF R16 ; [+3]
       26 MOVE                             R18 R16
       27 GETIMPORT                        R17 K3 [typeof]
       29 CALL                             R17 1 1
       30 JUMPIFEQKS                       R17 K4 ["string"] ; [+3]
       32 LOADB                            R17 1
       33 RETURN                           R17 1
       34 FORGLOOP                         R11 2 ; [-16]
       36 FORGLOOP                         R6 2 ; [-22]
       38 FORGLOOP                         R1 2 ; [-28]
       40 LOADB                            R1 0
       41 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 LENGTH                           R1 R0
        5 JUMPIFNOTEQKN                    R1 K1 [0] ; [+4]
        7 GETUPVAL                         R1 1
        8 CALL                             R1 0 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 2
       11 MOVE                             R2 R0
       12 CALL                             R1 1 1
       13 GETTABLEKS                       R3 R1 K2 ["invalidInstances"]
       15 LENGTH                           R2 R3
       16 LOADN                            R3 0
       17 JUMPIFNOTLT                      R3 R2 ; [+12]
       19 GETUPVAL                         R2 3
       20 DUPTABLE                         R3 K7 [{["type"] = "noPalette", ["instances"], ["extraErrors"]}]
       21 GETTABLEKS                       R4 R1 K2 ["invalidInstances"]
       23 SETTABLEKS                       R4 R3 K5 ["instances"]
       25 GETTABLEKS                       R4 R1 K6 ["extraErrors"]
       27 SETTABLEKS                       R4 R3 K6 ["extraErrors"]
       29 CALL                             R2 1 0
       30 GETUPVAL                         R2 4
       31 LOADK                            R4 K8 ["addUserItems"]
       32 LENGTH                           R5 R0
       33 LENGTH                           R7 R0
       34 GETTABLEKS                       R9 R1 K2 ["invalidInstances"]
       36 LENGTH                           R8 R9
       37 SUB                              R6 R7 R8
       38 NAMECALL                         R2 R2 K9 ["report"]
       40 CALL                             R2 4 0
       41 GETTABLEKS                       R2 R1 K10 ["activePalette"]
       43 JUMPIFEQKNIL                     R2 ; [+9]
       45 GETUPVAL                         R2 5
       46 GETTABLEKS                       R2 R2 K11 ["openPalette"]
       48 GETTABLEKS                       R3 R1 K10 ["activePalette"]
       50 GETTABLEKS                       R3 R3 K12 ["Key"]
       52 CALL                             R2 1 0
       53 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 NAMECALL                         R2 R2 K0 ["use"]
        3 CALL                             R2 1 1
        4 NAMECALL                         R2 R2 K1 ["get"]
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 1
        8 NAMECALL                         R3 R3 K0 ["use"]
       10 CALL                             R3 1 1
       11 GETUPVAL                         R4 2
       12 CALL                             R4 0 1
       13 GETUPVAL                         R5 3
       14 GETTABLEKS                       R5 R5 K2 ["useContext"]
       16 GETUPVAL                         R6 4
       17 GETTABLEKS                       R6 R6 K3 ["Context"]
       19 CALL                             R5 1 1
       20 GETUPVAL                         R6 3
       21 GETTABLEKS                       R6 R6 K4 ["useCallback"]
       23 NEWCLOSURE                       R7 P0
       24 CAPTURE                          VAL R2
       25 CAPTURE                          VAL R1
       26 CAPTURE                          VAL R4
       27 CAPTURE                          VAL R0
       28 CAPTURE                          VAL R3
       29 CAPTURE                          VAL R5
       30 NEWTABLE                         R8 0 6
       32 MOVE                             R9 R2
       33 MOVE                             R10 R3
       34 MOVE                             R11 R4
       35 MOVE                             R12 R5
       36 MOVE                             R13 R1
       37 MOVE                             R14 R0
       38 SETLIST                          R8 R9 6 [1]
       40 CALL                             R6 2 -1
       41 RETURN                           R6 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setMarketplaceImportOpen"]
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+35]
        3 GETUPVAL                         R0 0
        4 GETTABLEKS                       R0 R0 K0 ["type"]
        6 JUMPIFNOTEQKS                    R0 K1 ["noPalette"] ; [+30]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K2 ["instances"]
       11 LENGTH                           R0 R1
       12 JUMPIFNOTEQKN                    R0 K3 [1] ; [+24]
       14 GETUPVAL                         R0 0
       15 GETTABLEKS                       R0 R0 K4 ["extraErrors"]
       17 JUMPIFEQKNIL                     R0 ; [+19]
       19 GETIMPORT                        R0 K6 [next]
       21 GETUPVAL                         R1 0
       22 GETTABLEKS                       R1 R1 K4 ["extraErrors"]
       24 CALL                             R0 1 2
       25 LOADB                            R2 0
       26 JUMPIFNOTEQKS                    R1 K7 ["OnlyOneShoe"] ; [+9]
       28 GETUPVAL                         R4 0
       29 GETTABLEKS                       R4 R4 K2 ["instances"]
       31 GETTABLEN                        R3 R4 1
       32 JUMPIFEQ                         R3 R0 ; [+2]
       34 LOADB                            R2 0 +1
       35 LOADB                            R2 1
       36 RETURN                           R2 1
       37 LOADB                            R0 0
       38 RETURN                           R0 1

PROTO_6:
        0 GETTABLEKS                       R2 R1 K0 ["Name"]
        2 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["AddItems"]
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K1 ["getText"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NAMECALL                         R1 R1 K0 ["Get"]
        4 CALL                             R1 1 -1
        5 CALL                             R0 -1 1
        6 RETURN                           R0 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 NAMECALL                         R2 R2 K0 ["Get"]
        5 CALL                             R2 1 -1
        6 CALL                             R1 -1 1
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R2 K1 ["Y"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setFoundationMenuOpen"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["enabled"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 LOADK                            R4 K1 ["AddItemButton"]
        6 NAMECALL                         R2 R2 K0 ["use"]
        8 CALL                             R2 2 1
        9 GETUPVAL                         R3 2
       10 NAMECALL                         R3 R3 K0 ["use"]
       12 CALL                             R3 1 1
       13 NAMECALL                         R3 R3 K2 ["get"]
       15 CALL                             R3 1 1
       16 GETUPVAL                         R5 3
       17 CALL                             R5 0 1
       18 JUMPIF                           R5 ; [+8]
       19 GETUPVAL                         R4 4
       20 GETTABLEKS                       R4 R4 K3 ["useContext"]
       22 GETUPVAL                         R5 5
       23 GETTABLEKS                       R5 R5 K4 ["Context"]
       25 CALL                             R4 1 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R4
       28 GETUPVAL                         R6 3
       29 CALL                             R6 0 1
       30 JUMPIFNOT                        R6 ; [+4]
       31 GETUPVAL                         R5 6
       32 LOADB                            R6 0
       33 CALL                             R5 1 1
       34 JUMP                             ; [+1]
       35 LOADNIL                          R5
       36 GETUPVAL                         R7 7
       37 CALL                             R7 0 1
       38 JUMPIF                           R7 ; [+3]
       39 GETUPVAL                         R7 3
       40 CALL                             R7 0 1
       41 JUMPIFNOT                        R7 ; [+8]
       42 GETUPVAL                         R6 4
       43 GETTABLEKS                       R6 R6 K3 ["useContext"]
       45 GETUPVAL                         R7 8
       46 GETTABLEKS                       R7 R7 K4 ["Context"]
       48 CALL                             R6 1 1
       49 JUMP                             ; [+1]
       50 LOADNIL                          R6
       51 GETUPVAL                         R7 4
       52 GETTABLEKS                       R7 R7 K5 ["useState"]
       54 LOADNIL                          R8
       55 CALL                             R7 1 2
       56 GETUPVAL                         R9 4
       57 GETTABLEKS                       R9 R9 K6 ["useCallback"]
       59 NEWCLOSURE                       R10 P0
       60 CAPTURE                          VAL R8
       61 NEWTABLE                         R11 0 0
       63 CALL                             R9 2 1
       64 GETUPVAL                         R11 3
       65 CALL                             R11 0 1
       66 JUMPIFNOT                        R11 ; [+3]
       67 GETTABLEKS                       R10 R5 K7 ["enable"]
       69 JUMP                             ; [+11]
       70 GETUPVAL                         R10 4
       71 GETTABLEKS                       R10 R10 K6 ["useCallback"]
       73 NEWCLOSURE                       R11 P1
       74 CAPTURE                          VAL R4
       75 NEWTABLE                         R12 0 1
       77 MOVE                             R13 R4
       78 SETLIST                          R12 R13 1 [1]
       80 CALL                             R10 2 1
       81 GETUPVAL                         R12 3
       82 CALL                             R12 0 1
       83 JUMPIFNOT                        R12 ; [+3]
       84 GETUPVAL                         R11 9
       85 CALL                             R11 0 1
       86 JUMP                             ; [+1]
       87 LOADNIL                          R11
       88 GETUPVAL                         R12 10
       89 MOVE                             R13 R8
       90 MOVE                             R14 R10
       91 CALL                             R12 2 1
       92 GETUPVAL                         R13 11
       93 GETTABLEKS                       R13 R13 K8 ["new"]
       95 CALL                             R13 0 1
       96 NEWCLOSURE                       R14 P2
       97 CAPTURE                          VAL R7
       98 JUMPIFNOTEQKNIL                  R7 ; [+3]
      100 LOADNIL                          R15
      101 JUMP                             ; [+85]
      102 JUMPIFEQKNIL                     R7 ; [+30]
      104 GETTABLEKS                       R17 R7 K9 ["type"]
      106 JUMPIFNOTEQKS                    R17 K10 ["noPalette"] ; [+26]
      108 GETTABLEKS                       R18 R7 K11 ["instances"]
      110 LENGTH                           R17 R18
      111 JUMPIFNOTEQKN                    R17 K12 [1] ; [+21]
      113 GETTABLEKS                       R17 R7 K13 ["extraErrors"]
      115 JUMPIFEQKNIL                     R17 ; [+17]
      117 GETIMPORT                        R17 K15 [next]
      119 GETTABLEKS                       R18 R7 K13 ["extraErrors"]
      121 CALL                             R17 1 2
      122 LOADB                            R16 0
      123 JUMPIFNOTEQKS                    R18 K16 ["OnlyOneShoe"] ; [+10]
      125 GETTABLEKS                       R20 R7 K11 ["instances"]
      127 GETTABLEN                        R19 R20 1
      128 JUMPIFEQ                         R19 R17 ; [+2]
      130 LOADB                            R16 0 +1
      131 LOADB                            R16 1
      132 JUMP                             ; [+1]
      133 LOADB                            R16 0
      134 JUMPIFNOT                        R16 ; [+6]
      135 LOADK                            R17 K17 ["AddItems"]
      136 LOADK                            R18 K18 ["WarningHeaderOneShoe"]
      137 NAMECALL                         R15 R1 K19 ["getText"]
      139 CALL                             R15 3 1
      140 JUMP                             ; [+46]
      141 GETTABLEKS                       R16 R7 K9 ["type"]
      143 JUMPIFNOTEQKS                    R16 K10 ["noPalette"] ; [+12]
      145 GETTABLEKS                       R17 R7 K11 ["instances"]
      147 LENGTH                           R16 R17
      148 JUMPIFNOTEQKN                    R16 K12 [1] ; [+7]
      150 LOADK                            R17 K17 ["AddItems"]
      151 LOADK                            R18 K20 ["FailedAddNoPaletteHeaderSingle"]
      152 NAMECALL                         R15 R1 K19 ["getText"]
      154 CALL                             R15 3 1
      155 JUMP                             ; [+31]
      156 GETTABLEKS                       R16 R7 K9 ["type"]
      158 JUMPIFNOTEQKS                    R16 K10 ["noPalette"] ; [+27]
      160 GETTABLEKS                       R17 R7 K11 ["instances"]
      162 LENGTH                           R16 R17
      163 LOADN                            R17 1
      164 JUMPIFNOTLT                      R17 R16 ; [+21]
      166 LOADK                            R17 K17 ["AddItems"]
      167 LOADK                            R18 K21 ["FailedAddNoPaletteHeaderMultiple"]
      168 DUPTABLE                         R19 K23 [{"items"}]
      169 GETIMPORT                        R20 K26 [table.concat]
      171 GETUPVAL                         R21 12
      172 GETTABLEKS                       R21 R21 K27 ["collectArray"]
      174 GETTABLEKS                       R22 R7 K11 ["instances"]
      176 DUPCLOSURE                       R23 K28 [PROTO_6]
      177 CALL                             R21 2 1
      178 LOADK                            R22 K29 [", "]
      179 CALL                             R20 2 1
      180 SETTABLEKS                       R20 R19 K22 ["items"]
      182 NAMECALL                         R15 R1 K19 ["getText"]
      184 CALL                             R15 4 1
      185 JUMP                             ; [+1]
      186 LOADNIL                          R15
      187 JUMPIFNOT                        R7 ; [+29]
      188 GETTABLEKS                       R17 R7 K9 ["type"]
      190 JUMPIFNOTEQKS                    R17 K10 ["noPalette"] ; [+26]
      192 GETTABLEKS                       R17 R7 K13 ["extraErrors"]
      194 JUMPIFNOT                        R17 ; [+22]
      195 GETIMPORT                        R17 K15 [next]
      197 GETTABLEKS                       R18 R7 K13 ["extraErrors"]
      199 CALL                             R17 1 1
      200 JUMPIFEQKNIL                     R17 ; [+16]
      202 GETIMPORT                        R17 K26 [table.concat]
      204 GETUPVAL                         R18 12
      205 GETTABLEKS                       R18 R18 K27 ["collectArray"]
      207 GETTABLEKS                       R19 R7 K13 ["extraErrors"]
      209 NEWCLOSURE                       R20 P4
      210 CAPTURE                          VAL R1
      211 CALL                             R18 2 1
      212 LOADK                            R19 K30 [" "]
      213 CALL                             R17 2 1
      214 LOADK                            R18 K30 [" "]
      215 CONCAT                           R16 R17 R18
      216 JUMP                             ; [+1]
      217 LOADK                            R16 K31 [""]
      218 GETUPVAL                         R17 4
      219 GETTABLEKS                       R17 R17 K5 ["useState"]
      221 LOADN                            R18 100
      222 CALL                             R17 1 2
      223 GETUPVAL                         R19 13
      224 NAMECALL                         R19 R19 K0 ["use"]
      226 CALL                             R19 1 1
      227 NAMECALL                         R19 R19 K2 ["get"]
      229 CALL                             R19 1 1
      230 GETUPVAL                         R20 6
      231 LOADB                            R21 0
      232 CALL                             R20 1 1
      233 GETUPVAL                         R21 4
      234 GETTABLEKS                       R21 R21 K5 ["useState"]
      236 NEWCLOSURE                       R22 P5
      237 CAPTURE                          UPVAL U14
      238 CAPTURE                          VAL R19
      239 CALL                             R21 1 2
      240 GETUPVAL                         R23 15
      241 GETTABLEKS                       R24 R19 K32 ["SelectionChanged"]
      243 NEWCLOSURE                       R25 P6
      244 CAPTURE                          VAL R22
      245 CAPTURE                          UPVAL U14
      246 CAPTURE                          VAL R19
      247 NEWTABLE                         R26 0 0
      249 CALL                             R23 3 0
      250 LOADNIL                          R23
      251 JUMPIFEQKNIL                     R7 ; [+311]
      253 JUMPIFEQKNIL                     R7 ; [+30]
      255 GETTABLEKS                       R26 R7 K9 ["type"]
      257 JUMPIFNOTEQKS                    R26 K10 ["noPalette"] ; [+26]
      259 GETTABLEKS                       R27 R7 K11 ["instances"]
      261 LENGTH                           R26 R27
      262 JUMPIFNOTEQKN                    R26 K12 [1] ; [+21]
      264 GETTABLEKS                       R26 R7 K13 ["extraErrors"]
      266 JUMPIFEQKNIL                     R26 ; [+17]
      268 GETIMPORT                        R26 K15 [next]
      270 GETTABLEKS                       R27 R7 K13 ["extraErrors"]
      272 CALL                             R26 1 2
      273 LOADB                            R25 0
      274 JUMPIFNOTEQKS                    R27 K16 ["OnlyOneShoe"] ; [+10]
      276 GETTABLEKS                       R29 R7 K11 ["instances"]
      278 GETTABLEN                        R28 R29 1
      279 JUMPIFEQ                         R28 R26 ; [+2]
      281 LOADB                            R25 0 +1
      282 LOADB                            R25 1
      283 JUMP                             ; [+1]
      284 LOADB                            R25 0
      285 JUMPIFNOT                        R25 ; [+6]
      286 LOADK                            R26 K17 ["AddItems"]
      287 LOADK                            R27 K33 ["WarningTitle"]
      288 NAMECALL                         R24 R1 K19 ["getText"]
      290 CALL                             R24 3 1
      291 JUMP                             ; [+5]
      292 LOADK                            R26 K17 ["AddItems"]
      293 LOADK                            R27 K34 ["FailedTitle"]
      294 NAMECALL                         R24 R1 K19 ["getText"]
      296 CALL                             R24 3 1
      297 GETUPVAL                         R25 4
      298 GETTABLEKS                       R25 R25 K35 ["createElement"]
      300 GETUPVAL                         R26 16
      301 NEWTABLE                         R27 8 0
      303 GETIMPORT                        R28 K39 [Enum.AutomaticSize.Y]
      305 SETTABLEKS                       R28 R27 K37 ["AutomaticSize"]
      307 GETIMPORT                        R28 K42 [Enum.FillDirection.Vertical]
      309 SETTABLEKS                       R28 R27 K43 ["Layout"]
      311 GETIMPORT                        R28 K46 [Enum.HorizontalAlignment.Center]
      313 SETTABLEKS                       R28 R27 K44 ["HorizontalAlignment"]
      315 GETIMPORT                        R28 K49 [Enum.VerticalAlignment.Top]
      317 SETTABLEKS                       R28 R27 K47 ["VerticalAlignment"]
      319 GETTABLEKS                       R28 R2 K50 ["FailureDialogSpacing"]
      321 SETTABLEKS                       R28 R27 K51 ["Spacing"]
      323 GETUPVAL                         R28 4
      324 GETTABLEKS                       R28 R28 K52 ["Change"]
      326 GETTABLEKS                       R28 R28 K53 ["AbsoluteSize"]
      328 NEWCLOSURE                       R29 P7
      329 CAPTURE                          VAL R18
      330 SETTABLE                         R29 R27 R28
      331 DUPTABLE                         R28 K56 [{"Title", "Hint"}]
      332 MOVE                             R29 R15
      333 JUMPIFNOT                        R29 ; [+32]
      334 GETUPVAL                         R29 4
      335 GETTABLEKS                       R29 R29 K35 ["createElement"]
      337 GETUPVAL                         R30 17
      338 DUPTABLE                         R31 K64 [{["AutomaticSize"], ["Font"], ["LayoutOrder"], ["Size"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
      339 GETIMPORT                        R32 K39 [Enum.AutomaticSize.Y]
      341 SETTABLEKS                       R32 R31 K37 ["AutomaticSize"]
      343 GETIMPORT                        R32 K66 [Enum.Font.SourceSansBold]
      345 SETTABLEKS                       R32 R31 K57 ["Font"]
      347 NAMECALL                         R32 R13 K67 ["getNextOrder"]
      349 CALL                             R32 1 1
      350 SETTABLEKS                       R32 R31 K58 ["LayoutOrder"]
      352 GETIMPORT                        R32 K70 [UDim2.fromScale]
      354 LOADN                            R33 1
      355 LOADN                            R34 0
      356 CALL                             R32 2 1
      357 SETTABLEKS                       R32 R31 K59 ["Size"]
      359 SETTABLEKS                       R15 R31 K60 ["Text"]
      361 GETIMPORT                        R32 K72 [Enum.TextXAlignment.Left]
      363 SETTABLEKS                       R32 R31 K63 ["TextXAlignment"]
      365 CALL                             R29 2 1
      366 SETTABLEKS                       R29 R28 K54 ["Title"]
      368 GETUPVAL                         R29 4
      369 GETTABLEKS                       R29 R29 K35 ["createElement"]
      371 GETUPVAL                         R30 17
      372 DUPTABLE                         R31 K73 [{["AutomaticSize"], ["LayoutOrder"], ["Size"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
      373 GETIMPORT                        R32 K39 [Enum.AutomaticSize.Y]
      375 SETTABLEKS                       R32 R31 K37 ["AutomaticSize"]
      377 NAMECALL                         R32 R13 K67 ["getNextOrder"]
      379 CALL                             R32 1 1
      380 SETTABLEKS                       R32 R31 K58 ["LayoutOrder"]
      382 GETIMPORT                        R32 K70 [UDim2.fromScale]
      384 LOADN                            R33 1
      385 LOADN                            R34 0
      386 CALL                             R32 2 1
      387 SETTABLEKS                       R32 R31 K59 ["Size"]
      389 JUMPIFEQKNIL                     R7 ; [+30]
      391 GETTABLEKS                       R34 R7 K9 ["type"]
      393 JUMPIFNOTEQKS                    R34 K10 ["noPalette"] ; [+26]
      395 GETTABLEKS                       R35 R7 K11 ["instances"]
      397 LENGTH                           R34 R35
      398 JUMPIFNOTEQKN                    R34 K12 [1] ; [+21]
      400 GETTABLEKS                       R34 R7 K13 ["extraErrors"]
      402 JUMPIFEQKNIL                     R34 ; [+17]
      404 GETIMPORT                        R34 K15 [next]
      406 GETTABLEKS                       R35 R7 K13 ["extraErrors"]
      408 CALL                             R34 1 2
      409 LOADB                            R33 0
      410 JUMPIFNOTEQKS                    R35 K16 ["OnlyOneShoe"] ; [+10]
      412 GETTABLEKS                       R37 R7 K11 ["instances"]
      414 GETTABLEN                        R36 R37 1
      415 JUMPIFEQ                         R36 R34 ; [+2]
      417 LOADB                            R33 0 +1
      418 LOADB                            R33 1
      419 JUMP                             ; [+1]
      420 LOADB                            R33 0
      421 JUMPIFNOT                        R33 ; [+2]
      422 MOVE                             R32 R16
      423 JUMP                             ; [+7]
      424 MOVE                             R33 R16
      425 LOADK                            R36 K17 ["AddItems"]
      426 LOADK                            R37 K74 ["FailedAddHint"]
      427 NAMECALL                         R34 R1 K19 ["getText"]
      429 CALL                             R34 3 1
      430 CONCAT                           R32 R33 R34
      431 SETTABLEKS                       R32 R31 K60 ["Text"]
      433 GETIMPORT                        R32 K72 [Enum.TextXAlignment.Left]
      435 SETTABLEKS                       R32 R31 K63 ["TextXAlignment"]
      437 CALL                             R29 2 1
      438 SETTABLEKS                       R29 R28 K55 ["Hint"]
      440 CALL                             R25 3 1
      441 GETUPVAL                         R26 18
      442 CALL                             R26 0 1
      443 JUMPIFNOT                        R26 ; [+78]
      444 GETUPVAL                         R26 19
      445 GETTABLEKS                       R26 R26 K75 ["join"]
      447 NAMECALL                         R27 R3 K76 ["GetUri"]
      449 CALL                             R27 1 1
      450 DUPTABLE                         R28 K81 [{["Category"] = "Widget", ["ItemId"] = "Dialog/AddItemSplitFailure"}]
      451 CALL                             R26 2 1
      452 GETUPVAL                         R27 4
      453 GETTABLEKS                       R27 R27 K35 ["createElement"]
      455 GETUPVAL                         R28 20
      456 DUPTABLE                         R29 K92 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = True, ["width"] = 390, ["primaryAction"], ["escapeAction"]}]
      457 SETTABLEKS                       R26 R29 K82 ["uri"]
      459 SETTABLEKS                       R24 R29 K86 ["windowTitle"]
      461 DUPTABLE                         R30 K95 [{"uri", "text", "onActivated"}]
      462 GETUPVAL                         R31 19
      463 GETTABLEKS                       R31 R31 K96 ["child"]
      465 MOVE                             R32 R26
      466 LOADK                            R33 K97 ["OK"]
      467 CALL                             R31 2 1
      468 SETTABLEKS                       R31 R30 K82 ["uri"]
      470 LOADK                            R33 K17 ["AddItems"]
      471 LOADK                            R34 K97 ["OK"]
      472 NAMECALL                         R31 R1 K19 ["getText"]
      474 CALL                             R31 3 1
      475 SETTABLEKS                       R31 R30 K93 ["text"]
      477 SETTABLEKS                       R9 R30 K94 ["onActivated"]
      479 SETTABLEKS                       R30 R29 K90 ["primaryAction"]
      481 DUPTABLE                         R30 K99 [{"uri", "onClose"}]
      482 GETUPVAL                         R31 19
      483 GETTABLEKS                       R31 R31 K96 ["child"]
      485 MOVE                             R32 R26
      486 LOADK                            R33 K100 ["Escape"]
      487 CALL                             R31 2 1
      488 SETTABLEKS                       R31 R30 K82 ["uri"]
      490 SETTABLEKS                       R9 R30 K98 ["onClose"]
      492 SETTABLEKS                       R30 R29 K91 ["escapeAction"]
      494 DUPTABLE                         R30 K102 [{"Contents"}]
      495 GETUPVAL                         R31 4
      496 GETTABLEKS                       R31 R31 K35 ["createElement"]
      498 LOADK                            R32 K103 ["Frame"]
      499 DUPTABLE                         R33 K105 [{["BackgroundTransparency"] = 1, ["AutomaticSize"], ["Size"]}]
      500 GETIMPORT                        R34 K39 [Enum.AutomaticSize.Y]
      502 SETTABLEKS                       R34 R33 K37 ["AutomaticSize"]
      504 GETIMPORT                        R34 K106 [UDim2.new]
      506 LOADN                            R35 1
      507 LOADN                            R36 0
      508 LOADN                            R37 0
      509 LOADN                            R38 0
      510 CALL                             R34 4 1
      511 SETTABLEKS                       R34 R33 K59 ["Size"]
      513 DUPTABLE                         R34 K108 [{"Failure"}]
      514 SETTABLEKS                       R25 R34 K107 ["Failure"]
      516 CALL                             R31 3 1
      517 SETTABLEKS                       R31 R30 K101 ["Contents"]
      519 CALL                             R27 3 1
      520 MOVE                             R23 R27
      521 JUMP                             ; [+41]
      522 GETUPVAL                         R26 4
      523 GETTABLEKS                       R26 R26 K35 ["createElement"]
      525 GETUPVAL                         R27 21
      526 DUPTABLE                         R28 K116 [{["Title"], ["Enabled"] = True, ["MinContentSize"], ["Modal"] = True, ["OnClose"], ["OnButtonPressed"], ["Buttons"], ["ButtonHorizontalAlignment"]}]
      527 SETTABLEKS                       R24 R28 K54 ["Title"]
      529 GETIMPORT                        R29 K118 [Vector2.new]
      531 LOADN                            R30 350
      532 MOVE                             R31 R17
      533 CALL                             R29 2 1
      534 SETTABLEKS                       R29 R28 K110 ["MinContentSize"]
      536 SETTABLEKS                       R9 R28 K112 ["OnClose"]
      538 SETTABLEKS                       R9 R28 K113 ["OnButtonPressed"]
      540 NEWTABLE                         R29 0 1
      542 DUPTABLE                         R30 K120 [{["Key"] = "OK", ["Text"]}]
      543 LOADK                            R33 K17 ["AddItems"]
      544 LOADK                            R34 K97 ["OK"]
      545 NAMECALL                         R31 R1 K19 ["getText"]
      547 CALL                             R31 3 1
      548 SETTABLEKS                       R31 R30 K60 ["Text"]
      550 SETLIST                          R29 R30 1 [1]
      552 SETTABLEKS                       R29 R28 K114 ["Buttons"]
      554 GETIMPORT                        R29 K46 [Enum.HorizontalAlignment.Center]
      556 SETTABLEKS                       R29 R28 K115 ["ButtonHorizontalAlignment"]
      558 DUPTABLE                         R29 K102 [{"Contents"}]
      559 SETTABLEKS                       R25 R29 K101 ["Contents"]
      561 CALL                             R26 3 1
      562 MOVE                             R23 R26
      563 GETUPVAL                         R24 7
      564 CALL                             R24 0 1
      565 JUMPIFNOT                        R24 ; [+13]
      566 GETUPVAL                         R24 4
      567 GETTABLEKS                       R24 R24 K121 ["useEffect"]
      569 NEWCLOSURE                       R25 P8
      570 CAPTURE                          VAL R6
      571 CAPTURE                          VAL R20
      572 NEWTABLE                         R26 0 1
      574 GETTABLEKS                       R27 R20 K122 ["enabled"]
      576 SETLIST                          R26 R27 1 [1]
      578 CALL                             R24 2 0
      579 GETUPVAL                         R24 4
      580 GETTABLEKS                       R24 R24 K35 ["createElement"]
      582 GETUPVAL                         R25 22
      583 DUPTABLE                         R26 K125 [{["tag"] = "row align-x-center align-y-center gap-none size-full-1200 padding-y-xsmall padding-left-xsmall padding-right-small bg-surface-200", ["LayoutOrder"]}]
      584 GETTABLEKS                       R27 R0 K58 ["LayoutOrder"]
      586 SETTABLEKS                       R27 R26 K58 ["LayoutOrder"]
      588 DUPTABLE                         R27 K129 [{"SplitButtonContainer", "FailureDialog", "MarketplaceImportDialog"}]
      589 GETUPVAL                         R28 4
      590 GETTABLEKS                       R28 R28 K35 ["createElement"]
      592 GETUPVAL                         R29 22
      593 DUPTABLE                         R30 K131 [{["tag"] = "row align-x-center align-y-center gap-none size-full-1000 radius-small"}]
      594 DUPTABLE                         R31 K134 [{"AddButton", "AddItemMenu"}]
      595 GETUPVAL                         R32 4
      596 GETTABLEKS                       R32 R32 K35 ["createElement"]
      598 GETUPVAL                         R33 23
      599 DUPTABLE                         R34 K138 [{["icon"], ["size"], ["variant"], ["onActivated"], ["width"], ["LayoutOrder"] = 1}]
      600 GETUPVAL                         R35 24
      601 GETTABLEKS                       R35 R35 K139 ["PlusLarge"]
      603 SETTABLEKS                       R35 R34 K135 ["icon"]
      605 GETUPVAL                         R35 25
      606 GETTABLEKS                       R35 R35 K140 ["Medium"]
      608 SETTABLEKS                       R35 R34 K136 ["size"]
      610 GETUPVAL                         R35 26
      611 GETTABLEKS                       R35 R35 K141 ["Utility"]
      613 SETTABLEKS                       R35 R34 K137 ["variant"]
      615 SETTABLEKS                       R12 R34 K94 ["onActivated"]
      617 GETIMPORT                        R35 K143 [UDim.new]
      619 LOADN                            R36 0
      620 LOADN                            R37 48
      621 CALL                             R35 2 1
      622 SETTABLEKS                       R35 R34 K88 ["width"]
      624 CALL                             R32 2 1
      625 SETTABLEKS                       R32 R31 K132 ["AddButton"]
      627 GETUPVAL                         R32 4
      628 GETTABLEKS                       R32 R32 K35 ["createElement"]
      630 GETUPVAL                         R33 27
      631 DUPTABLE                         R34 K151 [{["isOpen"], ["onClose"], ["onAddSelectedInstances"], ["onAddFromAssetId"], ["validInstancesSelected"], ["LayoutOrder"] = 2, ["anchorSize"], ["anchor"]}]
      632 GETTABLEKS                       R35 R20 K122 ["enabled"]
      634 SETTABLEKS                       R35 R34 K144 ["isOpen"]
      636 GETTABLEKS                       R35 R20 K152 ["disable"]
      638 SETTABLEKS                       R35 R34 K98 ["onClose"]
      640 SETTABLEKS                       R12 R34 K145 ["onAddSelectedInstances"]
      642 SETTABLEKS                       R10 R34 K146 ["onAddFromAssetId"]
      644 SETTABLEKS                       R21 R34 K147 ["validInstancesSelected"]
      646 GETIMPORT                        R35 K70 [UDim2.fromScale]
      648 LOADK                            R36 K153 [0.43]
      649 LOADN                            R37 1
      650 CALL                             R35 2 1
      651 SETTABLEKS                       R35 R34 K149 ["anchorSize"]
      653 GETUPVAL                         R35 4
      654 GETTABLEKS                       R35 R35 K35 ["createElement"]
      656 GETUPVAL                         R36 22
      657 DUPTABLE                         R37 K156 [{["tag"] = "row align-x-center align-y-center size-full-1000 radius-small", ["Size"], ["LayoutOrder"] = 3, ["onActivated"], ["width"]}]
      658 GETIMPORT                        R38 K70 [UDim2.fromScale]
      660 LOADN                            R39 1
      661 LOADN                            R40 1
      662 CALL                             R38 2 1
      663 SETTABLEKS                       R38 R37 K59 ["Size"]
      665 GETTABLEKS                       R38 R20 K157 ["toggle"]
      667 SETTABLEKS                       R38 R37 K94 ["onActivated"]
      669 GETIMPORT                        R38 K143 [UDim.new]
      671 LOADN                            R39 0
      672 LOADN                            R40 38
      673 CALL                             R38 2 1
      674 SETTABLEKS                       R38 R37 K88 ["width"]
      676 DUPTABLE                         R38 K159 [{"Icon"}]
      677 GETUPVAL                         R39 4
      678 GETTABLEKS                       R39 R39 K35 ["createElement"]
      680 GETUPVAL                         R40 28
      681 DUPTABLE                         R41 K160 [{"icon", "size", "onActivated"}]
      682 DUPTABLE                         R42 K162 [{"name", "variant"}]
      683 GETUPVAL                         R43 24
      684 GETTABLEKS                       R43 R43 K163 ["CaretSmallDown"]
      686 SETTABLEKS                       R43 R42 K161 ["name"]
      688 GETUPVAL                         R43 29
      689 GETTABLEKS                       R43 R43 K164 ["Filled"]
      691 SETTABLEKS                       R43 R42 K137 ["variant"]
      693 SETTABLEKS                       R42 R41 K135 ["icon"]
      695 GETUPVAL                         R42 25
      696 GETTABLEKS                       R42 R42 K140 ["Medium"]
      698 SETTABLEKS                       R42 R41 K136 ["size"]
      700 GETTABLEKS                       R42 R20 K157 ["toggle"]
      702 SETTABLEKS                       R42 R41 K94 ["onActivated"]
      704 CALL                             R39 2 1
      705 SETTABLEKS                       R39 R38 K158 ["Icon"]
      707 CALL                             R35 3 1
      708 SETTABLEKS                       R35 R34 K150 ["anchor"]
      710 CALL                             R32 2 1
      711 SETTABLEKS                       R32 R31 K133 ["AddItemMenu"]
      713 CALL                             R28 3 1
      714 SETTABLEKS                       R28 R27 K126 ["SplitButtonContainer"]
      716 SETTABLEKS                       R23 R27 K127 ["FailureDialog"]
      718 GETUPVAL                         R29 3
      719 CALL                             R29 0 1
      720 JUMPIFNOT                        R29 ; [+16]
      721 GETTABLEKS                       R29 R5 K122 ["enabled"]
      723 JUMPIFNOT                        R29 ; [+13]
      724 GETUPVAL                         R28 4
      725 GETTABLEKS                       R28 R28 K35 ["createElement"]
      727 GETUPVAL                         R29 30
      728 DUPTABLE                         R30 K166 [{"onClose", "onAddItems"}]
      729 GETTABLEKS                       R31 R5 K152 ["disable"]
      731 SETTABLEKS                       R31 R30 K98 ["onClose"]
      733 SETTABLEKS                       R11 R30 K165 ["onAddItems"]
      735 CALL                             R28 2 1
      736 JUMP                             ; [+1]
      737 LOADNIL                          R28
      738 SETTABLEKS                       R28 R27 K128 ["MarketplaceImportDialog"]
      740 CALL                             R24 3 -1
      741 RETURN                           R24 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["React"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Packages"]
       39 GETTABLEKS                       R6 R6 K11 ["StudioFoundation"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETIMPORT                        R7 K1 [script]
       46 GETTABLEKS                       R7 R7 K12 ["Parent"]
       48 GETTABLEKS                       R7 R7 K13 ["AddItemMenu"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K14 ["Src"]
       55 GETTABLEKS                       R8 R8 K15 ["Components"]
       57 GETTABLEKS                       R8 R8 K16 ["AvatarScreenContext"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K14 ["Src"]
       64 GETTABLEKS                       R9 R9 K17 ["Resources"]
       66 GETTABLEKS                       R9 R9 K18 ["CatalogItems"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R0 K14 ["Src"]
       73 GETTABLEKS                       R10 R10 K15 ["Components"]
       75 GETTABLEKS                       R10 R10 K19 ["DEPRECATED_MarketplaceImportContext"]
       77 CALL                             R9 1 1
       78 GETIMPORT                        R10 K5 [require]
       80 GETTABLEKS                       R11 R0 K14 ["Src"]
       82 GETTABLEKS                       R11 R11 K15 ["Components"]
       84 GETTABLEKS                       R11 R11 K20 ["MarketplaceImportDialog"]
       86 CALL                             R10 1 1
       87 GETIMPORT                        R11 K5 [require]
       89 GETTABLEKS                       R12 R0 K14 ["Src"]
       91 GETTABLEKS                       R12 R12 K21 ["Util"]
       93 GETTABLEKS                       R12 R12 K22 ["SelectionWrapper"]
       95 CALL                             R11 1 1
       96 GETIMPORT                        R12 K5 [require]
       98 GETTABLEKS                       R13 R0 K14 ["Src"]
      100 GETTABLEKS                       R13 R13 K23 ["Hooks"]
      102 GETTABLEKS                       R13 R13 K24 ["useAddInstancesToUserCatalogAndEquip"]
      104 CALL                             R12 1 1
      105 GETIMPORT                        R13 K5 [require]
      107 GETTABLEKS                       R14 R0 K14 ["Src"]
      109 GETTABLEKS                       R14 R14 K23 ["Hooks"]
      111 GETTABLEKS                       R14 R14 K25 ["useAddMarketplaceItemsAndEquip"]
      113 CALL                             R13 1 1
      114 GETIMPORT                        R14 K5 [require]
      116 GETTABLEKS                       R15 R0 K14 ["Src"]
      118 GETTABLEKS                       R15 R15 K23 ["Hooks"]
      120 GETTABLEKS                       R15 R15 K26 ["useEventConnection"]
      122 CALL                             R14 1 1
      123 GETIMPORT                        R15 K5 [require]
      125 GETTABLEKS                       R16 R0 K14 ["Src"]
      127 GETTABLEKS                       R16 R16 K23 ["Hooks"]
      129 GETTABLEKS                       R16 R16 K27 ["useToggleState"]
      131 CALL                             R15 1 1
      132 GETIMPORT                        R16 K5 [require]
      134 GETTABLEKS                       R17 R0 K14 ["Src"]
      136 GETTABLEKS                       R17 R17 K28 ["Flags"]
      138 GETTABLEKS                       R17 R17 K29 ["getFFlagAvatarPreviewerStartFromAssetId"]
      140 CALL                             R16 1 1
      141 GETIMPORT                        R17 K5 [require]
      143 GETTABLEKS                       R18 R0 K14 ["Src"]
      145 GETTABLEKS                       R18 R18 K28 ["Flags"]
      147 GETTABLEKS                       R18 R18 K30 ["getFFlagAvatarPreviewerCatalogButtonUpdatedUi"]
      149 CALL                             R17 1 1
      150 GETIMPORT                        R18 K5 [require]
      152 GETTABLEKS                       R19 R0 K14 ["Src"]
      154 GETTABLEKS                       R19 R19 K28 ["Flags"]
      156 GETTABLEKS                       R19 R19 K31 ["getFFlagAvatarCompatibilityPreviewerMigrateStyledDialog"]
      158 CALL                             R18 1 1
      159 GETIMPORT                        R19 K5 [require]
      161 GETTABLEKS                       R20 R0 K14 ["Src"]
      163 GETTABLEKS                       R20 R20 K17 ["Resources"]
      165 GETTABLEKS                       R20 R20 K32 ["Theme"]
      167 CALL                             R19 1 1
      168 GETIMPORT                        R20 K5 [require]
      170 GETTABLEKS                       R21 R0 K14 ["Src"]
      172 GETTABLEKS                       R21 R21 K33 ["Types"]
      174 CALL                             R20 1 1
      175 GETTABLEKS                       R21 R2 K34 ["Button"]
      177 GETTABLEKS                       R22 R2 K35 ["IconButton"]
      179 GETTABLEKS                       R23 R2 K36 ["View"]
      181 GETTABLEKS                       R24 R2 K37 ["Enums"]
      183 GETTABLEKS                       R24 R24 K38 ["IconName"]
      185 GETTABLEKS                       R25 R2 K37 ["Enums"]
      187 GETTABLEKS                       R25 R25 K39 ["InputSize"]
      189 GETTABLEKS                       R26 R2 K37 ["Enums"]
      191 GETTABLEKS                       R26 R26 K40 ["ButtonVariant"]
      193 GETTABLEKS                       R27 R2 K37 ["Enums"]
      195 GETTABLEKS                       R27 R27 K41 ["IconVariant"]
      197 GETTABLEKS                       R28 R3 K42 ["UI"]
      199 GETTABLEKS                       R29 R28 K43 ["Pane"]
      201 GETTABLEKS                       R30 R28 K44 ["StyledDialog"]
      203 GETTABLEKS                       R31 R28 K45 ["TextLabel"]
      205 GETTABLEKS                       R32 R5 K15 ["Components"]
      207 GETTABLEKS                       R32 R32 K46 ["Dialog"]
      209 GETTABLEKS                       R33 R5 K21 ["Util"]
      211 GETTABLEKS                       R33 R33 K47 ["StudioUri"]
      213 GETTABLEKS                       R34 R3 K48 ["ContextServices"]
      215 GETTABLEKS                       R34 R34 K49 ["Analytics"]
      217 GETTABLEKS                       R35 R3 K48 ["ContextServices"]
      219 GETTABLEKS                       R35 R35 K50 ["Localization"]
      221 GETTABLEKS                       R36 R3 K48 ["ContextServices"]
      223 GETTABLEKS                       R36 R36 K51 ["Plugin"]
      225 GETTABLEKS                       R37 R3 K48 ["ContextServices"]
      227 GETTABLEKS                       R37 R37 K52 ["Stylizer"]
      229 GETTABLEKS                       R38 R3 K21 ["Util"]
      231 GETTABLEKS                       R38 R38 K53 ["LayoutOrderIterator"]
      233 DUPCLOSURE                       R39 K54 [PROTO_0]
      234 CAPTURE                          VAL R8
      235 DUPCLOSURE                       R40 K55 [PROTO_2]
      236 CAPTURE                          VAL R11
      237 CAPTURE                          VAL R34
      238 CAPTURE                          VAL R12
      239 CAPTURE                          VAL R4
      240 CAPTURE                          VAL R7
      241 DUPCLOSURE                       R41 K56 [PROTO_12]
      242 CAPTURE                          VAL R35
      243 CAPTURE                          VAL R37
      244 CAPTURE                          VAL R36
      245 CAPTURE                          VAL R16
      246 CAPTURE                          VAL R4
      247 CAPTURE                          VAL R9
      248 CAPTURE                          VAL R15
      249 CAPTURE                          VAL R17
      250 CAPTURE                          VAL R7
      251 CAPTURE                          VAL R13
      252 CAPTURE                          VAL R40
      253 CAPTURE                          VAL R38
      254 CAPTURE                          VAL R1
      255 CAPTURE                          VAL R11
      256 CAPTURE                          VAL R39
      257 CAPTURE                          VAL R14
      258 CAPTURE                          VAL R29
      259 CAPTURE                          VAL R31
      260 CAPTURE                          VAL R18
      261 CAPTURE                          VAL R33
      262 CAPTURE                          VAL R32
      263 CAPTURE                          VAL R30
      264 CAPTURE                          VAL R23
      265 CAPTURE                          VAL R21
      266 CAPTURE                          VAL R24
      267 CAPTURE                          VAL R25
      268 CAPTURE                          VAL R26
      269 CAPTURE                          VAL R6
      270 CAPTURE                          VAL R22
      271 CAPTURE                          VAL R27
      272 CAPTURE                          VAL R10
      273 RETURN                           R41 1
