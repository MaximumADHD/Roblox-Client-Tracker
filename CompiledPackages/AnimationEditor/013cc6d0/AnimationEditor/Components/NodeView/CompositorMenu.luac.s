PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsolutePosition"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 FASTCALL1                        TABLE_UNPACK R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [unpack]
        4 CALL                             R1 1 3
        5 JUMPIFEQKNIL                     R1 ; [+5]
        7 JUMPIFEQKNIL                     R2 ; [+3]
        9 JUMPIFNOTEQKNIL                  R3 ; [+7]
       11 GETIMPORT                        R4 K4 [UDim2.fromScale]
       13 LOADN                            R5 -1000
       14 LOADN                            R6 0
       15 CALL                             R4 2 -1
       16 RETURN                           R4 -1
       17 GETIMPORT                        R4 K6 [UDim2.fromOffset]
       19 LOADK                            R7 K7 [0.5]
       20 GETTABLEKS                       R9 R2 K8 ["X"]
       22 GETTABLEKS                       R10 R3 K8 ["X"]
       24 SUB                              R8 R9 R10
       25 MUL                              R6 R7 R8
       26 GETTABLEKS                       R7 R1 K8 ["X"]
       28 FASTCALL2                        MATH_MAX R6 R7 ; [+3]
       30 GETIMPORT                        R5 K11 [math.max]
       32 CALL                             R5 2 1
       33 LOADN                            R6 0
       34 CALL                             R4 2 -1
       35 RETURN                           R4 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useBinding"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 2
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["useBinding"]
        8 LOADNIL                          R3
        9 CALL                             R2 1 2
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K0 ["useBinding"]
       13 LOADNIL                          R5
       14 CALL                             R4 1 2
       15 GETUPVAL                         R6 0
       16 GETTABLEKS                       R6 R6 K1 ["useCallback"]
       18 NEWCLOSURE                       R7 P0
       19 CAPTURE                          VAL R1
       20 NEWTABLE                         R8 0 0
       22 CALL                             R6 2 1
       23 GETUPVAL                         R7 0
       24 GETTABLEKS                       R7 R7 K1 ["useCallback"]
       26 NEWCLOSURE                       R8 P1
       27 CAPTURE                          VAL R3
       28 NEWTABLE                         R9 0 0
       30 CALL                             R7 2 1
       31 GETUPVAL                         R8 0
       32 GETTABLEKS                       R8 R8 K1 ["useCallback"]
       34 NEWCLOSURE                       R9 P2
       35 CAPTURE                          VAL R5
       36 NEWTABLE                         R10 0 0
       38 CALL                             R8 2 1
       39 DUPTABLE                         R9 K6 [{"onAnchorPositionChanged", "onContainerSizeChanged", "onContentSizeChanged", "positionBinding"}]
       40 SETTABLEKS                       R6 R9 K2 ["onAnchorPositionChanged"]
       42 SETTABLEKS                       R7 R9 K3 ["onContainerSizeChanged"]
       44 SETTABLEKS                       R8 R9 K4 ["onContentSizeChanged"]
       46 GETUPVAL                         R10 0
       47 GETTABLEKS                       R10 R10 K7 ["joinBindings"]
       49 NEWTABLE                         R11 0 3
       51 MOVE                             R12 R0
       52 MOVE                             R13 R2
       53 MOVE                             R14 R4
       54 SETLIST                          R11 R12 3 [1]
       56 CALL                             R10 1 1
       57 DUPCLOSURE                       R12 K8 [PROTO_3]
       58 NAMECALL                         R10 R10 K9 ["map"]
       60 CALL                             R10 2 1
       61 SETTABLEKS                       R10 R9 K5 ["positionBinding"]
       63 RETURN                           R9 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setMenuOpen"]
        3 LOADK                            R1 K1 [""]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onActivated"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 1
        6 CALL                             R1 0 0
        7 RETURN                           R0 0

PROTO_7:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K3 ["text"]
        6 JUMPIFEQKNIL                     R2 ; [+34]
        8 GETUPVAL                         R2 0
        9 LOADK                            R4 K4 ["Common"]
       10 LOADK                            R5 K5 ["AnimationEditor"]
       11 LOADK                            R6 K6 ["Menu"]
       12 GETTABLEKS                       R7 R0 K3 ["text"]
       14 GETUPVAL                         R9 1
       15 CALL                             R9 0 1
       16 JUMPIFNOT                        R9 ; [+15]
       17 GETTABLEKS                       R9 R0 K7 ["textArgs"]
       19 JUMPIFEQKNIL                     R9 ; [+12]
       21 GETUPVAL                         R8 2
       22 GETTABLEKS                       R8 R8 K8 ["join"]
       24 DUPTABLE                         R9 K10 [{"selectionName"}]
       25 GETUPVAL                         R10 3
       26 SETTABLEKS                       R10 R9 K9 ["selectionName"]
       28 GETTABLEKS                       R10 R0 K7 ["textArgs"]
       30 CALL                             R8 2 1
       31 JUMP                             ; [+4]
       32 DUPTABLE                         R8 K10 [{"selectionName"}]
       33 GETUPVAL                         R9 3
       34 SETTABLEKS                       R9 R8 K9 ["selectionName"]
       36 NAMECALL                         R2 R2 K11 ["getExternalText"]
       38 CALL                             R2 6 1
       39 SETTABLEKS                       R2 R1 K3 ["text"]
       41 GETUPVAL                         R2 1
       42 CALL                             R2 0 1
       43 JUMPIF                           R2 ; [+3]
       44 GETUPVAL                         R2 4
       45 CALL                             R2 0 1
       46 JUMPIFNOT                        R2 ; [+62]
       47 GETTABLEKS                       R2 R0 K12 ["items"]
       49 JUMPIFEQKNIL                     R2 ; [+59]
       51 LOADNIL                          R2
       52 SETTABLEKS                       R2 R1 K7 ["textArgs"]
       54 NEWTABLE                         R2 0 0
       56 GETTABLEKS                       R3 R0 K12 ["items"]
       58 LOADNIL                          R4
       59 LOADNIL                          R5
       60 FORGPREP                         R3
       61 GETTABLEKS                       R8 R7 K13 ["id"]
       63 JUMPIFEQKNIL                     R8 ; [+10]
       65 MOVE                             R9 R2
       66 GETUPVAL                         R10 5
       67 MOVE                             R11 R7
       68 CALL                             R10 1 -1
       69 FASTCALL                         TABLE_INSERT ; [+2]
       70 GETIMPORT                        R8 K15 [table.insert]
       72 CALL                             R8 -1 0
       73 JUMP                             ; [+30]
       74 GETIMPORT                        R8 K2 [table.clone]
       76 MOVE                             R9 R7
       77 CALL                             R8 1 1
       78 NEWTABLE                         R9 0 0
       80 GETTABLEKS                       R10 R8 K12 ["items"]
       82 LOADNIL                          R11
       83 LOADNIL                          R12
       84 FORGPREP                         R10
       85 MOVE                             R16 R9
       86 GETUPVAL                         R17 5
       87 MOVE                             R18 R14
       88 CALL                             R17 1 -1
       89 FASTCALL                         TABLE_INSERT ; [+2]
       90 GETIMPORT                        R15 K15 [table.insert]
       92 CALL                             R15 -1 0
       93 FORGLOOP                         R10 2 ; [-9]
       95 SETTABLEKS                       R9 R8 K12 ["items"]
       97 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       99 MOVE                             R11 R2
      100 MOVE                             R12 R8
      101 GETIMPORT                        R10 K15 [table.insert]
      103 CALL                             R10 2 0
      104 FORGLOOP                         R3 2 ; [-44]
      106 SETTABLEKS                       R2 R1 K12 ["items"]
      108 RETURN                           R1 1
      109 GETUPVAL                         R2 1
      110 CALL                             R2 0 1
      111 JUMPIFNOT                        R2 ; [+3]
      112 LOADNIL                          R2
      113 SETTABLEKS                       R2 R1 K7 ["textArgs"]
      115 GETTABLEKS                       R2 R0 K16 ["onActivated"]
      117 JUMPIFNOTEQKNIL                  R2 ; [+5]
      119 LOADB                            R2 1
      120 SETTABLEKS                       R2 R1 K17 ["isDisabled"]
      122 RETURN                           R1 1
      123 NEWCLOSURE                       R2 P0
      124 CAPTURE                          VAL R0
      125 CAPTURE                          UPVAL U6
      126 SETTABLEKS                       R2 R1 K16 ["onActivated"]
      128 RETURN                           R1 1

PROTO_8:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          VAL R0
        7 CAPTURE                          UPVAL U5
        8 NEWTABLE                         R1 0 0
       10 GETUPVAL                         R2 6
       11 GETTABLEKS                       R2 R2 K0 ["menus"]
       13 LOADNIL                          R3
       14 LOADNIL                          R4
       15 FORGPREP                         R2
       16 GETIMPORT                        R7 K3 [table.clone]
       18 MOVE                             R8 R6
       19 CALL                             R7 1 1
       20 MOVE                             R6 R7
       21 GETUPVAL                         R7 7
       22 JUMPIFNOT                        R7 ; [+23]
       23 GETTABLEKS                       R7 R6 K4 ["text"]
       25 JUMPIFEQKNIL                     R7 ; [+20]
       27 GETTABLEKS                       R7 R6 K5 ["id"]
       29 JUMPIFEQKS                       R7 K6 ["debug"] ; [+16]
       31 GETUPVAL                         R7 0
       32 LOADK                            R9 K7 ["Common"]
       33 LOADK                            R10 K8 ["AnimationEditor"]
       34 LOADK                            R11 K9 ["Menu"]
       35 GETTABLEKS                       R12 R6 K4 ["text"]
       37 DUPTABLE                         R13 K11 [{"selectionName"}]
       38 GETUPVAL                         R14 3
       39 SETTABLEKS                       R14 R13 K10 ["selectionName"]
       41 NAMECALL                         R7 R7 K12 ["getExternalText"]
       43 CALL                             R7 6 1
       44 SETTABLEKS                       R7 R6 K4 ["text"]
       46 NEWTABLE                         R7 0 0
       48 GETTABLEKS                       R8 R6 K13 ["groups"]
       50 LOADNIL                          R9
       51 LOADNIL                          R10
       52 FORGPREP                         R8
       53 GETIMPORT                        R13 K3 [table.clone]
       55 MOVE                             R14 R12
       56 CALL                             R13 1 1
       57 NEWTABLE                         R14 0 0
       59 SETTABLEKS                       R14 R13 K14 ["items"]
       61 GETTABLEKS                       R14 R12 K14 ["items"]
       63 LOADNIL                          R15
       64 LOADNIL                          R16
       65 FORGPREP                         R14
       66 GETTABLEKS                       R20 R13 K14 ["items"]
       68 MOVE                             R21 R0
       69 MOVE                             R22 R18
       70 CALL                             R21 1 1
       71 FASTCALL2                        TABLE_INSERT R20 R21 ; [+3]
       73 GETIMPORT                        R19 K16 [table.insert]
       75 CALL                             R19 2 0
       76 FORGLOOP                         R14 2 ; [-11]
       78 FASTCALL2                        TABLE_INSERT R7 R13 ; [+5]
       80 MOVE                             R15 R7
       81 MOVE                             R16 R13
       82 GETIMPORT                        R14 K16 [table.insert]
       84 CALL                             R14 2 0
       85 FORGLOOP                         R8 2 ; [-33]
       87 SETTABLEKS                       R7 R6 K13 ["groups"]
       89 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       91 MOVE                             R9 R1
       92 MOVE                             R10 R6
       93 GETIMPORT                        R8 K16 [table.insert]
       95 CALL                             R8 2 0
       96 FORGLOOP                         R2 2 ; [-81]
       98 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+22]
        2 JUMPIFNOTEQKS                    R0 K0 ["Hover"] ; [+21]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["menuOpen"]
        7 JUMPIFEQKS                       R1 K2 [""] ; [+16]
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R1 R1 K3 ["id"]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K1 ["menuOpen"]
       15 JUMPIFEQ                         R1 R2 ; [+8]
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R1 R1 K4 ["setMenuOpen"]
       20 GETUPVAL                         R2 2
       21 GETTABLEKS                       R2 R2 K3 ["id"]
       23 CALL                             R1 1 0
       24 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Toggling menu {}"]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K1 ["id"]
        5 NAMECALL                         R0 R0 K2 ["trace"]
        7 CALL                             R0 3 0
        8 GETUPVAL                         R0 2
        9 GETTABLEKS                       R0 R0 K3 ["setMenuOpen"]
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K1 ["id"]
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K4 ["menuOpen"]
       17 JUMPIFNOTEQ                      R2 R3 ; [+3]
       19 LOADK                            R1 K5 [""]
       20 JUMP                             ; [+3]
       21 GETUPVAL                         R1 1
       22 GETTABLEKS                       R1 R1 K1 ["id"]
       24 CALL                             R0 1 0
       25 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K1 ["Context"]
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 3
       15 GETTABLEKS                       R3 R3 K2 ["ContextServices"]
       17 GETTABLEKS                       R3 R3 K3 ["Localization"]
       19 NAMECALL                         R3 R3 K4 ["use"]
       21 CALL                             R3 1 1
       22 GETUPVAL                         R4 4
       23 GETTABLEKS                       R4 R4 K5 ["createNextOrder"]
       25 CALL                             R4 0 1
       26 GETUPVAL                         R5 0
       27 GETTABLEKS                       R5 R5 K6 ["useCallback"]
       29 NEWCLOSURE                       R6 P0
       30 CAPTURE                          VAL R0
       31 NEWTABLE                         R7 0 1
       33 GETTABLEKS                       R8 R0 K7 ["setMenuOpen"]
       35 SETLIST                          R7 R8 1 [1]
       37 CALL                             R5 2 1
       38 GETUPVAL                         R6 0
       39 GETTABLEKS                       R6 R6 K8 ["createElement"]
       41 GETUPVAL                         R7 0
       42 GETTABLEKS                       R7 R7 K9 ["Fragment"]
       44 NEWTABLE                         R8 0 0
       46 DUPTABLE                         R9 K12 [{"GraphDropdown", "SaveToRobloxButton"}]
       47 GETUPVAL                         R10 0
       48 GETTABLEKS                       R10 R10 K8 ["createElement"]
       50 GETUPVAL                         R11 5
       51 DUPTABLE                         R12 K14 [{"LayoutOrder"}]
       52 MOVE                             R13 R4
       53 CALL                             R13 0 1
       54 SETTABLEKS                       R13 R12 K13 ["LayoutOrder"]
       56 CALL                             R10 2 1
       57 SETTABLEKS                       R10 R9 K10 ["GraphDropdown"]
       59 GETUPVAL                         R11 6
       60 CALL                             R11 0 1
       61 JUMPIFNOT                        R11 ; [+11]
       62 GETUPVAL                         R10 0
       63 GETTABLEKS                       R10 R10 K8 ["createElement"]
       65 GETUPVAL                         R11 7
       66 DUPTABLE                         R12 K14 [{"LayoutOrder"}]
       67 MOVE                             R13 R4
       68 CALL                             R13 0 1
       69 SETTABLEKS                       R13 R12 K13 ["LayoutOrder"]
       71 CALL                             R10 2 1
       72 JUMP                             ; [+1]
       73 LOADNIL                          R10
       74 SETTABLEKS                       R10 R9 K11 ["SaveToRobloxButton"]
       76 CALL                             R6 3 1
       77 GETUPVAL                         R8 8
       78 CALL                             R8 0 1
       79 JUMPIFNOT                        R8 ; [+19]
       80 GETTABLEKS                       R8 R0 K15 ["leading"]
       82 JUMPIFEQKNIL                     R8 ; [+16]
       84 GETUPVAL                         R7 0
       85 GETTABLEKS                       R7 R7 K8 ["createElement"]
       87 GETUPVAL                         R8 9
       88 GETTABLEKS                       R8 R8 K16 ["View"]
       90 DUPTABLE                         R9 K19 [{["tag"] = "row align-y-center gap-xsmall size-0-full auto-x", ["LayoutOrder"]}]
       91 MOVE                             R10 R4
       92 CALL                             R10 0 1
       93 SETTABLEKS                       R10 R9 K13 ["LayoutOrder"]
       95 GETTABLEKS                       R10 R0 K15 ["leading"]
       97 CALL                             R7 3 1
       98 JUMP                             ; [+1]
       99 LOADNIL                          R7
      100 GETUPVAL                         R9 8
      101 CALL                             R9 0 1
      102 JUMPIFNOT                        R9 ; [+3]
      103 GETTABLEKS                       R8 R0 K20 ["center"]
      105 JUMP                             ; [+1]
      106 LOADNIL                          R8
      107 GETUPVAL                         R10 8
      108 CALL                             R10 0 1
      109 JUMPIFNOT                        R10 ; [+3]
      110 GETTABLEKS                       R9 R0 K21 ["backgroundStyle"]
      112 JUMP                             ; [+1]
      113 LOADNIL                          R9
      114 GETUPVAL                         R10 8
      115 CALL                             R10 0 1
      116 JUMPIFNOT                        R10 ; [+9]
      117 LOADB                            R10 0
      118 GETTABLEKS                       R11 R0 K22 ["centerInRemainingSpace"]
      120 JUMPIFNOTEQKB                    R11 TRUE ; [+5]
      122 JUMPIFNOTEQKNIL                  R8 ; [+2]
      124 LOADB                            R10 0 +1
      125 LOADB                            R10 1
      126 GETTABLEKS                       R12 R1 K24 ["selectedTargetName"]
      128 ORK                              R11 R12 K23 [""]
      129 GETUPVAL                         R12 0
      130 GETTABLEKS                       R12 R12 K25 ["useMemo"]
      132 NEWCLOSURE                       R13 P1
      133 CAPTURE                          VAL R3
      134 CAPTURE                          UPVAL U10
      135 CAPTURE                          UPVAL U11
      136 CAPTURE                          VAL R11
      137 CAPTURE                          UPVAL U8
      138 CAPTURE                          VAL R5
      139 CAPTURE                          VAL R2
      140 CAPTURE                          UPVAL U12
      141 NEWTABLE                         R14 0 4
      143 MOVE                             R15 R3
      144 GETTABLEKS                       R16 R2 K26 ["menus"]
      146 MOVE                             R17 R11
      147 MOVE                             R18 R5
      148 SETLIST                          R14 R15 4 [1]
      150 CALL                             R12 2 1
      151 NEWTABLE                         R13 0 0
      153 MOVE                             R14 R12
      154 LOADNIL                          R15
      155 LOADNIL                          R16
      156 FORGPREP                         R14
      157 GETUPVAL                         R19 8
      158 CALL                             R19 0 1
      159 JUMPIFNOT                        R19 ; [+6]
      160 GETTABLEKS                       R20 R18 K27 ["isDisabled"]
      162 JUMPIFEQKB                       R20 TRUE ; [+2]
      164 LOADB                            R19 0 +1
      165 LOADB                            R19 1
      166 GETTABLEKS                       R20 R18 K28 ["id"]
      168 GETUPVAL                         R21 0
      169 GETTABLEKS                       R21 R21 K8 ["createElement"]
      171 GETUPVAL                         R22 9
      172 GETTABLEKS                       R22 R22 K29 ["Menu"]
      174 DUPTABLE                         R23 K34 [{"isOpen", "items", "size", "LayoutOrder", "onPressedOutside"}]
      175 LOADB                            R24 0
      176 GETTABLEKS                       R25 R18 K28 ["id"]
      178 GETTABLEKS                       R26 R0 K35 ["menuOpen"]
      180 JUMPIFNOTEQ                      R25 R26 ; [+2]
      182 NOT                              R24 R19
      183 SETTABLEKS                       R24 R23 K30 ["isOpen"]
      185 GETTABLEKS                       R24 R18 K36 ["groups"]
      187 SETTABLEKS                       R24 R23 K31 ["items"]
      189 GETUPVAL                         R24 9
      190 GETTABLEKS                       R24 R24 K37 ["Enums"]
      192 GETTABLEKS                       R24 R24 K38 ["InputSize"]
      194 GETTABLEKS                       R24 R24 K39 ["XSmall"]
      196 SETTABLEKS                       R24 R23 K32 ["size"]
      198 MOVE                             R24 R4
      199 CALL                             R24 0 1
      200 SETTABLEKS                       R24 R23 K13 ["LayoutOrder"]
      202 SETTABLEKS                       R5 R23 K33 ["onPressedOutside"]
      204 DUPTABLE                         R24 K41 [{"Button"}]
      205 GETUPVAL                         R25 0
      206 GETTABLEKS                       R25 R25 K8 ["createElement"]
      208 GETUPVAL                         R26 9
      209 GETTABLEKS                       R26 R26 K16 ["View"]
      211 DUPTABLE                         R27 K44 [{["tag"] = "auto-xy", ["onStateChanged"]}]
      212 NEWCLOSURE                       R28 P2
      213 CAPTURE                          VAL R19
      214 CAPTURE                          VAL R0
      215 CAPTURE                          VAL R18
      216 SETTABLEKS                       R28 R27 K43 ["onStateChanged"]
      218 GETUPVAL                         R28 0
      219 GETTABLEKS                       R28 R28 K8 ["createElement"]
      221 GETUPVAL                         R29 9
      222 GETTABLEKS                       R29 R29 K40 ["Button"]
      224 DUPTABLE                         R30 K49 [{"testId", "text", "size", "variant", "isDisabled", "onActivated"}]
      225 GETUPVAL                         R32 8
      226 CALL                             R32 0 1
      227 JUMPIFNOT                        R32 ; [+7]
      228 GETTABLEKS                       R32 R18 K45 ["testId"]
      230 JUMPIFEQKNIL                     R32 ; [+4]
      232 GETTABLEKS                       R31 R18 K45 ["testId"]
      234 JUMP                             ; [+4]
      235 LOADK                            R32 K50 ["compositormenu-"]
      236 GETTABLEKS                       R33 R18 K28 ["id"]
      238 CONCAT                           R31 R32 R33
      239 SETTABLEKS                       R31 R30 K45 ["testId"]
      241 GETTABLEKS                       R31 R18 K46 ["text"]
      243 SETTABLEKS                       R31 R30 K46 ["text"]
      245 GETUPVAL                         R31 9
      246 GETTABLEKS                       R31 R31 K37 ["Enums"]
      248 GETTABLEKS                       R31 R31 K38 ["InputSize"]
      250 GETTABLEKS                       R31 R31 K39 ["XSmall"]
      252 SETTABLEKS                       R31 R30 K32 ["size"]
      254 GETUPVAL                         R31 9
      255 GETTABLEKS                       R31 R31 K37 ["Enums"]
      257 GETTABLEKS                       R31 R31 K51 ["ButtonVariant"]
      259 GETTABLEKS                       R31 R31 K52 ["Text"]
      261 SETTABLEKS                       R31 R30 K47 ["variant"]
      263 SETTABLEKS                       R19 R30 K27 ["isDisabled"]
      265 NEWCLOSURE                       R31 P3
      266 CAPTURE                          UPVAL U13
      267 CAPTURE                          VAL R18
      268 CAPTURE                          VAL R0
      269 SETTABLEKS                       R31 R30 K48 ["onActivated"]
      271 CALL                             R28 2 -1
      272 CALL                             R25 -1 1
      273 SETTABLEKS                       R25 R24 K40 ["Button"]
      275 CALL                             R21 3 1
      276 SETTABLE                         R21 R13 R20
      277 FORGLOOP                         R14 2 ; [-121]
      279 GETUPVAL                         R14 14
      280 CALL                             R14 0 1
      281 GETUPVAL                         R15 0
      282 GETTABLEKS                       R15 R15 K8 ["createElement"]
      284 GETUPVAL                         R16 9
      285 GETTABLEKS                       R16 R16 K16 ["View"]
      287 DUPTABLE                         R17 K56 [{["tag"], ["backgroundStyle"], ["onAbsoluteSizeChanged"], ["LayoutOrder"], ["ZIndex"] = 10}]
      288 NEWTABLE                         R18 2 0
      290 LOADB                            R19 1
      291 SETTABLEKS                       R19 R18 K57 ["size-full-800 padding-xsmall padding-left-small"]
      293 JUMPIFEQKNIL                     R9 ; [+2]
      295 LOADB                            R19 0 +1
      296 LOADB                            R19 1
      297 SETTABLEKS                       R19 R18 K58 ["bg-surface-200"]
      299 SETTABLEKS                       R18 R17 K17 ["tag"]
      301 SETTABLEKS                       R9 R17 K21 ["backgroundStyle"]
      303 GETTABLEKS                       R18 R14 K59 ["onContainerSizeChanged"]
      305 SETTABLEKS                       R18 R17 K53 ["onAbsoluteSizeChanged"]
      307 GETTABLEKS                       R18 R0 K13 ["LayoutOrder"]
      309 SETTABLEKS                       R18 R17 K13 ["LayoutOrder"]
      311 DUPTABLE                         R18 K62 [{"Toolbar", "PlaybackToolbar"}]
      312 GETUPVAL                         R19 0
      313 GETTABLEKS                       R19 R19 K8 ["createElement"]
      315 GETUPVAL                         R20 9
      316 GETTABLEKS                       R20 R20 K16 ["View"]
      318 DUPTABLE                         R21 K65 [{["tag"] = "row align-y-top gap-xsmall size-full", ["testId"] = "--animationeditor--mainmenutoolbar", ["ZIndex"]}]
      319 MOVE                             R22 R4
      320 CALL                             R22 0 1
      321 SETTABLEKS                       R22 R21 K54 ["ZIndex"]
      323 DUPTABLE                         R22 K73 [{"GraphDropdownWithSaveButton", "Leading", "AfterMenus", "RemainingSpaceTracker", "RemainingSpace", "Trailing", "ChildMenus"}]
      324 JUMPIFNOTEQKNIL                  R7 ; [+3]
      326 MOVE                             R23 R6
      327 JUMP                             ; [+1]
      328 LOADNIL                          R23
      329 SETTABLEKS                       R23 R22 K66 ["GraphDropdownWithSaveButton"]
      331 SETTABLEKS                       R7 R22 K67 ["Leading"]
      333 GETUPVAL                         R24 8
      334 CALL                             R24 0 1
      335 JUMPIFNOT                        R24 ; [+19]
      336 GETTABLEKS                       R24 R0 K74 ["afterMenus"]
      338 JUMPIFEQKNIL                     R24 ; [+16]
      340 GETUPVAL                         R23 0
      341 GETTABLEKS                       R23 R23 K8 ["createElement"]
      343 GETUPVAL                         R24 9
      344 GETTABLEKS                       R24 R24 K16 ["View"]
      346 DUPTABLE                         R25 K19 [{["tag"] = "row align-y-center gap-xsmall size-0-full auto-x", ["LayoutOrder"]}]
      347 MOVE                             R26 R4
      348 CALL                             R26 0 1
      349 SETTABLEKS                       R26 R25 K13 ["LayoutOrder"]
      351 GETTABLEKS                       R26 R0 K74 ["afterMenus"]
      353 CALL                             R23 3 1
      354 JUMP                             ; [+1]
      355 LOADNIL                          R23
      356 SETTABLEKS                       R23 R22 K68 ["AfterMenus"]
      358 JUMPIFNOT                        R10 ; [+2]
      359 LOADNIL                          R23
      360 JUMP                             ; [+16]
      361 GETUPVAL                         R23 0
      362 GETTABLEKS                       R23 R23 K8 ["createElement"]
      364 GETUPVAL                         R24 9
      365 GETTABLEKS                       R24 R24 K16 ["View"]
      367 DUPTABLE                         R25 K77 [{["tag"] = "fill size-0-full", ["LayoutOrder"], ["onAbsolutePositionChanged"]}]
      368 MOVE                             R26 R4
      369 CALL                             R26 0 1
      370 SETTABLEKS                       R26 R25 K13 ["LayoutOrder"]
      372 GETTABLEKS                       R26 R14 K78 ["onAnchorPositionChanged"]
      374 SETTABLEKS                       R26 R25 K76 ["onAbsolutePositionChanged"]
      376 CALL                             R23 2 1
      377 SETTABLEKS                       R23 R22 K69 ["RemainingSpaceTracker"]
      379 JUMPIFNOT                        R10 ; [+54]
      380 GETUPVAL                         R23 0
      381 GETTABLEKS                       R23 R23 K8 ["createElement"]
      383 GETUPVAL                         R24 0
      384 GETTABLEKS                       R24 R24 K9 ["Fragment"]
      386 NEWTABLE                         R25 0 0
      388 DUPTABLE                         R26 K82 [{"LeadingSpacer", "Center", "TrailingSpacer"}]
      389 GETUPVAL                         R27 0
      390 GETTABLEKS                       R27 R27 K8 ["createElement"]
      392 GETUPVAL                         R28 9
      393 GETTABLEKS                       R28 R28 K16 ["View"]
      395 DUPTABLE                         R29 K84 [{["tag"] = "grow size-200-full", ["LayoutOrder"]}]
      396 MOVE                             R30 R4
      397 CALL                             R30 0 1
      398 SETTABLEKS                       R30 R29 K13 ["LayoutOrder"]
      400 CALL                             R27 2 1
      401 SETTABLEKS                       R27 R26 K79 ["LeadingSpacer"]
      403 GETUPVAL                         R27 0
      404 GETTABLEKS                       R27 R27 K8 ["createElement"]
      406 GETUPVAL                         R28 9
      407 GETTABLEKS                       R28 R28 K16 ["View"]
      409 DUPTABLE                         R29 K19 [{["tag"] = "row align-y-center gap-xsmall size-0-full auto-x", ["LayoutOrder"]}]
      410 MOVE                             R30 R4
      411 CALL                             R30 0 1
      412 SETTABLEKS                       R30 R29 K13 ["LayoutOrder"]
      414 MOVE                             R30 R8
      415 CALL                             R27 3 1
      416 SETTABLEKS                       R27 R26 K80 ["Center"]
      418 GETUPVAL                         R27 0
      419 GETTABLEKS                       R27 R27 K8 ["createElement"]
      421 GETUPVAL                         R28 9
      422 GETTABLEKS                       R28 R28 K16 ["View"]
      424 DUPTABLE                         R29 K84 [{["tag"] = "grow size-200-full", ["LayoutOrder"]}]
      425 MOVE                             R30 R4
      426 CALL                             R30 0 1
      427 SETTABLEKS                       R30 R29 K13 ["LayoutOrder"]
      429 CALL                             R27 2 1
      430 SETTABLEKS                       R27 R26 K81 ["TrailingSpacer"]
      432 CALL                             R23 3 1
      433 JUMP                             ; [+1]
      434 LOADNIL                          R23
      435 SETTABLEKS                       R23 R22 K70 ["RemainingSpace"]
      437 GETUPVAL                         R24 8
      438 CALL                             R24 0 1
      439 JUMPIFNOT                        R24 ; [+19]
      440 GETTABLEKS                       R24 R0 K85 ["trailing"]
      442 JUMPIFEQKNIL                     R24 ; [+16]
      444 GETUPVAL                         R23 0
      445 GETTABLEKS                       R23 R23 K8 ["createElement"]
      447 GETUPVAL                         R24 9
      448 GETTABLEKS                       R24 R24 K16 ["View"]
      450 DUPTABLE                         R25 K19 [{["tag"] = "row align-y-center gap-xsmall size-0-full auto-x", ["LayoutOrder"]}]
      451 MOVE                             R26 R4
      452 CALL                             R26 0 1
      453 SETTABLEKS                       R26 R25 K13 ["LayoutOrder"]
      455 GETTABLEKS                       R26 R0 K85 ["trailing"]
      457 CALL                             R23 3 1
      458 JUMP                             ; [+1]
      459 LOADNIL                          R23
      460 SETTABLEKS                       R23 R22 K71 ["Trailing"]
      462 GETUPVAL                         R23 0
      463 GETTABLEKS                       R23 R23 K8 ["createElement"]
      465 GETUPVAL                         R24 0
      466 GETTABLEKS                       R24 R24 K9 ["Fragment"]
      468 NEWTABLE                         R25 0 0
      470 MOVE                             R26 R13
      471 CALL                             R23 3 1
      472 SETTABLEKS                       R23 R22 K72 ["ChildMenus"]
      474 CALL                             R19 3 1
      475 SETTABLEKS                       R19 R18 K60 ["Toolbar"]
      477 JUMPIFNOT                        R10 ; [+2]
      478 LOADNIL                          R19
      479 JUMP                             ; [+95]
      480 GETUPVAL                         R19 0
      481 GETTABLEKS                       R19 R19 K8 ["createElement"]
      483 GETUPVAL                         R20 9
      484 GETTABLEKS                       R20 R20 K16 ["View"]
      486 DUPTABLE                         R21 K88 [{["tag"] = "row align-x-center gap-xsmall size-0-full auto-x", ["Position"], ["ZIndex"], ["onAbsoluteSizeChanged"]}]
      487 GETTABLEKS                       R22 R14 K89 ["positionBinding"]
      489 SETTABLEKS                       R22 R21 K87 ["Position"]
      491 MOVE                             R22 R4
      492 CALL                             R22 0 1
      493 SETTABLEKS                       R22 R21 K54 ["ZIndex"]
      495 GETTABLEKS                       R22 R14 K90 ["onContentSizeChanged"]
      497 SETTABLEKS                       R22 R21 K53 ["onAbsoluteSizeChanged"]
      499 MOVE                             R22 R8
      500 JUMPIF                           R22 ; [+73]
      501 DUPTABLE                         R22 K99 [{["PreviewEnabledButton"], ["RigDropdown"], ["ResetRigButton"], ["PlayButton"], ["StepForwardButton"], ["PlaybackSpeedDropdown"], ["RigDropdown_DEPRECATED"] = False}]
      502 GETUPVAL                         R23 0
      503 GETTABLEKS                       R23 R23 K8 ["createElement"]
      505 GETUPVAL                         R24 15
      506 DUPTABLE                         R25 K14 [{"LayoutOrder"}]
      507 MOVE                             R26 R4
      508 CALL                             R26 0 1
      509 SETTABLEKS                       R26 R25 K13 ["LayoutOrder"]
      511 CALL                             R23 2 1
      512 SETTABLEKS                       R23 R22 K91 ["PreviewEnabledButton"]
      514 GETUPVAL                         R23 0
      515 GETTABLEKS                       R23 R23 K8 ["createElement"]
      517 GETUPVAL                         R24 16
      518 DUPTABLE                         R25 K14 [{"LayoutOrder"}]
      519 MOVE                             R26 R4
      520 CALL                             R26 0 1
      521 SETTABLEKS                       R26 R25 K13 ["LayoutOrder"]
      523 CALL                             R23 2 1
      524 SETTABLEKS                       R23 R22 K92 ["RigDropdown"]
      526 GETUPVAL                         R23 0
      527 GETTABLEKS                       R23 R23 K8 ["createElement"]
      529 GETUPVAL                         R24 17
      530 DUPTABLE                         R25 K14 [{"LayoutOrder"}]
      531 MOVE                             R26 R4
      532 CALL                             R26 0 1
      533 SETTABLEKS                       R26 R25 K13 ["LayoutOrder"]
      535 CALL                             R23 2 1
      536 SETTABLEKS                       R23 R22 K93 ["ResetRigButton"]
      538 GETUPVAL                         R23 0
      539 GETTABLEKS                       R23 R23 K8 ["createElement"]
      541 GETUPVAL                         R24 18
      542 DUPTABLE                         R25 K14 [{"LayoutOrder"}]
      543 MOVE                             R26 R4
      544 CALL                             R26 0 1
      545 SETTABLEKS                       R26 R25 K13 ["LayoutOrder"]
      547 CALL                             R23 2 1
      548 SETTABLEKS                       R23 R22 K94 ["PlayButton"]
      550 GETUPVAL                         R23 0
      551 GETTABLEKS                       R23 R23 K8 ["createElement"]
      553 GETUPVAL                         R24 19
      554 DUPTABLE                         R25 K14 [{"LayoutOrder"}]
      555 MOVE                             R26 R4
      556 CALL                             R26 0 1
      557 SETTABLEKS                       R26 R25 K13 ["LayoutOrder"]
      559 CALL                             R23 2 1
      560 SETTABLEKS                       R23 R22 K95 ["StepForwardButton"]
      562 GETUPVAL                         R23 0
      563 GETTABLEKS                       R23 R23 K8 ["createElement"]
      565 GETUPVAL                         R24 20
      566 DUPTABLE                         R25 K14 [{"LayoutOrder"}]
      567 MOVE                             R26 R4
      568 CALL                             R26 0 1
      569 SETTABLEKS                       R26 R25 K13 ["LayoutOrder"]
      571 CALL                             R23 2 1
      572 SETTABLEKS                       R23 R22 K96 ["PlaybackSpeedDropdown"]
      574 CALL                             R19 3 1
      575 SETTABLEKS                       R19 R18 K61 ["PlaybackToolbar"]
      577 CALL                             R15 3 -1
      578 RETURN                           R15 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Contexts"]
       11 GETTABLEKS                       R2 R2 K7 ["CreateGraphContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["Dash"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Flags"]
       25 GETTABLEKS                       R4 R4 K11 ["FFlagAnimGraphUI_ImprovedTranslations"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K8 ["Parent"]
       32 GETTABLEKS                       R5 R5 K12 ["Foundation"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K8 ["Parent"]
       39 GETTABLEKS                       R6 R6 K13 ["Framework"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K14 ["Components"]
       46 GETTABLEKS                       R7 R7 K15 ["NodeView"]
       48 GETTABLEKS                       R7 R7 K16 ["GraphDropdown"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K6 ["Contexts"]
       55 GETTABLEKS                       R8 R8 K17 ["MenuItemsContext"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K14 ["Components"]
       62 GETTABLEKS                       R9 R9 K18 ["Toolbar"]
       64 GETTABLEKS                       R9 R9 K19 ["PlayButton"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K14 ["Components"]
       71 GETTABLEKS                       R10 R10 K18 ["Toolbar"]
       73 GETTABLEKS                       R10 R10 K20 ["PlaybackSpeedDropdown"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K5 [require]
       78 GETTABLEKS                       R11 R0 K14 ["Components"]
       80 GETTABLEKS                       R11 R11 K18 ["Toolbar"]
       82 GETTABLEKS                       R11 R11 K21 ["PreviewEnabledButton"]
       84 CALL                             R10 1 1
       85 GETIMPORT                        R11 K5 [require]
       87 GETTABLEKS                       R12 R0 K8 ["Parent"]
       89 GETTABLEKS                       R12 R12 K22 ["React"]
       91 CALL                             R11 1 1
       92 GETIMPORT                        R12 K5 [require]
       94 GETTABLEKS                       R13 R0 K8 ["Parent"]
       96 GETTABLEKS                       R13 R13 K23 ["ReactUtils"]
       98 CALL                             R12 1 1
       99 GETIMPORT                        R13 K5 [require]
      101 GETTABLEKS                       R14 R0 K14 ["Components"]
      103 GETTABLEKS                       R14 R14 K18 ["Toolbar"]
      105 GETTABLEKS                       R14 R14 K24 ["ResetRigButton"]
      107 CALL                             R13 1 1
      108 GETIMPORT                        R14 K5 [require]
      110 GETTABLEKS                       R15 R0 K14 ["Components"]
      112 GETTABLEKS                       R15 R15 K18 ["Toolbar"]
      114 GETTABLEKS                       R15 R15 K25 ["RigDropdown"]
      116 CALL                             R14 1 1
      117 GETIMPORT                        R15 K5 [require]
      119 GETTABLEKS                       R16 R0 K14 ["Components"]
      121 GETTABLEKS                       R16 R16 K15 ["NodeView"]
      123 GETTABLEKS                       R16 R16 K26 ["SaveToRobloxButton"]
      125 CALL                             R15 1 1
      126 GETIMPORT                        R16 K5 [require]
      128 GETTABLEKS                       R17 R0 K14 ["Components"]
      130 GETTABLEKS                       R17 R17 K18 ["Toolbar"]
      132 GETTABLEKS                       R17 R17 K27 ["StepForwardButton"]
      134 CALL                             R16 1 1
      135 GETIMPORT                        R17 K5 [require]
      137 GETTABLEKS                       R18 R0 K10 ["Flags"]
      139 GETTABLEKS                       R18 R18 K28 ["getFFlagAnimGraphSaveToRobloxButtonEnabled"]
      141 CALL                             R17 1 1
      142 GETIMPORT                        R18 K5 [require]
      144 GETTABLEKS                       R19 R0 K10 ["Flags"]
      146 GETTABLEKS                       R19 R19 K29 ["getFFlagAnimGraphUITimestampFrames"]
      148 CALL                             R18 1 1
      149 GETIMPORT                        R19 K5 [require]
      151 GETTABLEKS                       R20 R0 K10 ["Flags"]
      153 GETTABLEKS                       R20 R20 K30 ["getFFlagAnimationEditorPluginUI"]
      155 CALL                             R19 1 1
      156 GETIMPORT                        R20 K5 [require]
      158 GETTABLEKS                       R21 R0 K31 ["Util"]
      160 GETTABLEKS                       R21 R21 K32 ["Logger"]
      162 CALL                             R20 1 1
      163 LOADK                            R22 K33 ["CompositorMenu"]
      164 NAMECALL                         R20 R20 K34 ["new"]
      166 CALL                             R20 2 1
      167 DUPCLOSURE                       R21 K35 [PROTO_4]
      168 CAPTURE                          VAL R11
      169 DUPCLOSURE                       R22 K36 [PROTO_11]
      170 CAPTURE                          VAL R11
      171 CAPTURE                          VAL R1
      172 CAPTURE                          VAL R7
      173 CAPTURE                          VAL R5
      174 CAPTURE                          VAL R12
      175 CAPTURE                          VAL R6
      176 CAPTURE                          VAL R17
      177 CAPTURE                          VAL R15
      178 CAPTURE                          VAL R19
      179 CAPTURE                          VAL R4
      180 CAPTURE                          VAL R18
      181 CAPTURE                          VAL R2
      182 CAPTURE                          VAL R3
      183 CAPTURE                          VAL R20
      184 CAPTURE                          VAL R21
      185 CAPTURE                          VAL R10
      186 CAPTURE                          VAL R14
      187 CAPTURE                          VAL R13
      188 CAPTURE                          VAL R8
      189 CAPTURE                          VAL R16
      190 CAPTURE                          VAL R9
      191 RETURN                           R22 1
