PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["id"]
        2 GETUPVAL                         R3 0
        3 JUMPIFEQ                         R2 R3 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["find"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["items"]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          VAL R0
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["value"]
        5 JUMPIFEQ                         R0 R1 ; [+6]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["onValueChange"]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["find"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["items"]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          VAL R0
        8 CALL                             R1 2 1
        9 JUMPIFNOT                        R1 ; [+7]
       10 GETTABLEKS                       R2 R1 K2 ["renderSubmenu"]
       12 JUMPIFNOT                        R2 ; [+4]
       13 GETUPVAL                         R2 2
       14 MOVE                             R3 R0
       15 CALL                             R2 1 0
       16 RETURN                           R0 0
       17 GETUPVAL                         R2 3
       18 MOVE                             R3 R0
       19 CALL                             R2 1 0
       20 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 LOADB                            R1 1
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_7:
        0 DUPTABLE                         R1 K5 [{"id", "text", "isDisabled", "isChecked", "hasSubmenu"}]
        1 GETTABLEKS                       R2 R0 K0 ["id"]
        3 SETTABLEKS                       R2 R1 K0 ["id"]
        5 GETTABLEKS                       R2 R0 K1 ["text"]
        7 SETTABLEKS                       R2 R1 K1 ["text"]
        9 GETTABLEKS                       R2 R0 K2 ["isDisabled"]
       11 SETTABLEKS                       R2 R1 K2 ["isDisabled"]
       13 GETTABLEKS                       R3 R0 K0 ["id"]
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K6 ["value"]
       18 JUMPIFEQ                         R3 R4 ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 SETTABLEKS                       R2 R1 K3 ["isChecked"]
       24 GETTABLEKS                       R3 R0 K7 ["renderSubmenu"]
       26 JUMPIFNOTEQKNIL                  R3 ; [+2]
       28 LOADB                            R2 0 +1
       29 LOADB                            R2 1
       30 SETTABLEKS                       R2 R1 K4 ["hasSubmenu"]
       32 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["useState"]
        9 LOADB                            R3 0
       10 CALL                             R2 1 2
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K2 ["useState"]
       14 LOADNIL                          R5
       15 CALL                             R4 1 2
       16 NEWCLOSURE                       R6 P0
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          VAL R0
       19 GETUPVAL                         R7 3
       20 GETTABLEKS                       R7 R7 K3 ["useEventCallback"]
       22 NEWCLOSURE                       R8 P1
       23 CAPTURE                          VAL R3
       24 CAPTURE                          VAL R5
       25 CALL                             R7 1 1
       26 GETUPVAL                         R8 3
       27 GETTABLEKS                       R8 R8 K3 ["useEventCallback"]
       29 NEWCLOSURE                       R9 P2
       30 CAPTURE                          VAL R7
       31 CAPTURE                          VAL R0
       32 CALL                             R8 1 1
       33 GETUPVAL                         R9 3
       34 GETTABLEKS                       R9 R9 K3 ["useEventCallback"]
       36 NEWCLOSURE                       R10 P3
       37 CAPTURE                          VAL R5
       38 CALL                             R9 1 1
       39 GETUPVAL                         R10 3
       40 GETTABLEKS                       R10 R10 K3 ["useEventCallback"]
       42 NEWCLOSURE                       R11 P4
       43 CAPTURE                          UPVAL U2
       44 CAPTURE                          VAL R0
       45 CAPTURE                          VAL R5
       46 CAPTURE                          VAL R8
       47 CALL                             R10 1 1
       48 GETUPVAL                         R11 3
       49 GETTABLEKS                       R11 R11 K3 ["useEventCallback"]
       51 NEWCLOSURE                       R12 P5
       52 CAPTURE                          VAL R2
       53 CAPTURE                          VAL R7
       54 CAPTURE                          VAL R3
       55 CALL                             R11 1 1
       56 GETTABLEKS                       R13 R0 K4 ["value"]
       58 GETUPVAL                         R14 2
       59 GETTABLEKS                       R14 R14 K5 ["find"]
       61 GETTABLEKS                       R15 R0 K6 ["items"]
       63 NEWCLOSURE                       R16 P6
       64 CAPTURE                          VAL R13
       65 CALL                             R14 2 1
       66 MOVE                             R12 R14
       67 JUMPIFEQKNIL                     R4 ; [+10]
       69 GETUPVAL                         R13 2
       70 GETTABLEKS                       R13 R13 K5 ["find"]
       72 GETTABLEKS                       R14 R0 K6 ["items"]
       74 NEWCLOSURE                       R15 P6
       75 CAPTURE                          VAL R4
       76 CALL                             R13 2 1
       77 JUMP                             ; [+1]
       78 LOADNIL                          R13
       79 GETUPVAL                         R14 2
       80 GETTABLEKS                       R14 R14 K7 ["map"]
       82 GETTABLEKS                       R15 R0 K6 ["items"]
       84 NEWCLOSURE                       R16 P7
       85 CAPTURE                          VAL R0
       86 CALL                             R14 2 1
       87 LOADNIL                          R15
       88 JUMPIFNOT                        R13 ; [+15]
       89 GETTABLEKS                       R16 R13 K8 ["renderSubmenu"]
       91 JUMPIFNOT                        R16 ; [+12]
       92 GETTABLEKS                       R16 R13 K8 ["renderSubmenu"]
       94 DUPTABLE                         R17 K12 [{"back", "select", "close"}]
       95 SETTABLEKS                       R9 R17 K9 ["back"]
       97 SETTABLEKS                       R8 R17 K10 ["select"]
       99 SETTABLEKS                       R7 R17 K11 ["close"]
      101 CALL                             R16 1 1
      102 MOVE                             R15 R16
      103 JUMP                             ; [+24]
      104 GETUPVAL                         R16 1
      105 GETTABLEKS                       R16 R16 K13 ["createElement"]
      107 GETUPVAL                         R17 4
      108 DUPTABLE                         R18 K16 [{"items", "onActivated", "testId"}]
      109 SETTABLEKS                       R14 R18 K6 ["items"]
      111 SETTABLEKS                       R10 R18 K14 ["onActivated"]
      113 GETTABLEKS                       R20 R0 K15 ["testId"]
      115 JUMPIFNOT                        R20 ; [+7]
      116 LOADK                            R19 K17 ["%*--menu"]
      117 GETTABLEKS                       R21 R0 K15 ["testId"]
      119 NAMECALL                         R19 R19 K18 ["format"]
      121 CALL                             R19 2 1
      122 JUMP                             ; [+1]
      123 LOADNIL                          R19
      124 SETTABLEKS                       R19 R18 K15 ["testId"]
      126 CALL                             R16 2 1
      127 MOVE                             R15 R16
      128 GETUPVAL                         R16 1
      129 GETTABLEKS                       R16 R16 K13 ["createElement"]
      131 GETUPVAL                         R17 0
      132 GETTABLEKS                       R17 R17 K19 ["Popover"]
      134 GETTABLEKS                       R17 R17 K20 ["Root"]
      136 DUPTABLE                         R18 K22 [{"isOpen"}]
      137 SETTABLEKS                       R2 R18 K21 ["isOpen"]
      139 DUPTABLE                         R19 K25 [{"Anchor", "Content"}]
      140 GETUPVAL                         R20 1
      141 GETTABLEKS                       R20 R20 K13 ["createElement"]
      143 GETUPVAL                         R21 0
      144 GETTABLEKS                       R21 R21 K19 ["Popover"]
      146 GETTABLEKS                       R21 R21 K23 ["Anchor"]
      148 DUPTABLE                         R22 K27 [{"LayoutOrder"}]
      149 GETTABLEKS                       R23 R0 K26 ["LayoutOrder"]
      151 SETTABLEKS                       R23 R22 K26 ["LayoutOrder"]
      153 DUPTABLE                         R23 K29 [{"Chip"}]
      154 GETUPVAL                         R24 1
      155 GETTABLEKS                       R24 R24 K13 ["createElement"]
      157 GETUPVAL                         R25 0
      158 GETTABLEKS                       R25 R25 K28 ["Chip"]
      160 DUPTABLE                         R26 K35 [{"text", "trailing", "isChecked", "isDisabled", "size", "onActivated", "testId"}]
      161 GETTABLEKS                       R28 R0 K30 ["text"]
      163 JUMPIFEQKNIL                     R28 ; [+4]
      165 GETTABLEKS                       R27 R0 K30 ["text"]
      167 JUMP                             ; [+5]
      168 JUMPIFNOT                        R12 ; [+3]
      169 GETTABLEKS                       R27 R12 K30 ["text"]
      171 JUMP                             ; [+1]
      172 LOADK                            R27 K36 [""]
      173 SETTABLEKS                       R27 R26 K30 ["text"]
      175 GETUPVAL                         R27 0
      176 GETTABLEKS                       R27 R27 K37 ["Enums"]
      178 GETTABLEKS                       R27 R27 K38 ["IconName"]
      180 GETTABLEKS                       R27 R27 K39 ["ChevronSmallDown"]
      182 SETTABLEKS                       R27 R26 K31 ["trailing"]
      184 SETTABLEKS                       R2 R26 K32 ["isChecked"]
      186 GETTABLEKS                       R27 R0 K33 ["isDisabled"]
      188 SETTABLEKS                       R27 R26 K33 ["isDisabled"]
      190 GETUPVAL                         R27 0
      191 GETTABLEKS                       R27 R27 K37 ["Enums"]
      193 GETTABLEKS                       R27 R27 K40 ["ChipSize"]
      195 GETTABLEKS                       R27 R27 K41 ["Small"]
      197 SETTABLEKS                       R27 R26 K34 ["size"]
      199 SETTABLEKS                       R11 R26 K14 ["onActivated"]
      201 GETTABLEKS                       R27 R0 K15 ["testId"]
      203 SETTABLEKS                       R27 R26 K15 ["testId"]
      205 CALL                             R24 2 1
      206 SETTABLEKS                       R24 R23 K28 ["Chip"]
      208 CALL                             R20 3 1
      209 SETTABLEKS                       R20 R19 K23 ["Anchor"]
      211 GETUPVAL                         R20 1
      212 GETTABLEKS                       R20 R20 K13 ["createElement"]
      214 GETUPVAL                         R21 0
      215 GETTABLEKS                       R21 R21 K19 ["Popover"]
      217 GETTABLEKS                       R21 R21 K24 ["Content"]
      219 DUPTABLE                         R22 K49 [{["side"], ["align"], ["hasArrow"] = False, ["onPressedOutside"], ["backgroundStyle"], ["radius"]}]
      220 DUPTABLE                         R23 K52 [{"position", "offset"}]
      221 GETUPVAL                         R24 0
      222 GETTABLEKS                       R24 R24 K37 ["Enums"]
      224 GETTABLEKS                       R24 R24 K53 ["PopoverSide"]
      226 GETTABLEKS                       R24 R24 K54 ["Bottom"]
      228 SETTABLEKS                       R24 R23 K50 ["position"]
      230 GETTABLEKS                       R25 R1 K55 ["Stroke"]
      232 GETTABLEKS                       R25 R25 K56 ["Standard"]
      234 GETTABLEKS                       R26 R1 K57 ["Padding"]
      236 GETTABLEKS                       R26 R26 K41 ["Small"]
      238 ADD                              R24 R25 R26
      239 SETTABLEKS                       R24 R23 K51 ["offset"]
      241 SETTABLEKS                       R23 R22 K42 ["side"]
      243 GETUPVAL                         R23 0
      244 GETTABLEKS                       R23 R23 K37 ["Enums"]
      246 GETTABLEKS                       R23 R23 K58 ["PopoverAlign"]
      248 GETTABLEKS                       R23 R23 K59 ["Start"]
      250 SETTABLEKS                       R23 R22 K43 ["align"]
      252 SETTABLEKS                       R7 R22 K46 ["onPressedOutside"]
      254 GETTABLEKS                       R23 R1 K60 ["Color"]
      256 GETTABLEKS                       R23 R23 K61 ["Surface"]
      258 GETTABLEKS                       R23 R23 K62 ["Surface_200"]
      260 SETTABLEKS                       R23 R22 K47 ["backgroundStyle"]
      262 GETUPVAL                         R23 0
      263 GETTABLEKS                       R23 R23 K37 ["Enums"]
      265 GETTABLEKS                       R23 R23 K63 ["Radius"]
      267 GETTABLEKS                       R23 R23 K64 ["Medium"]
      269 SETTABLEKS                       R23 R22 K48 ["radius"]
      271 MOVE                             R23 R15
      272 CALL                             R20 3 1
      273 SETTABLEKS                       R20 R19 K24 ["Content"]
      275 CALL                             R16 3 -1
      276 RETURN                           R16 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Dash"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Foundation"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["React"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R1 K10 ["ReactUtils"]
       28 CALL                             R5 1 1
       29 GETIMPORT                        R6 K6 [require]
       31 GETIMPORT                        R7 K1 [script]
       33 GETTABLEKS                       R7 R7 K11 ["ChipDropdownMenu"]
       35 CALL                             R6 1 1
       36 DUPCLOSURE                       R7 K12 [PROTO_8]
       37 CAPTURE                          VAL R3
       38 CAPTURE                          VAL R4
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R5
       41 CAPTURE                          VAL R6
       42 GETTABLEKS                       R8 R4 K13 ["memo"]
       44 MOVE                             R9 R7
       45 CALL                             R8 1 -1
       46 RETURN                           R8 -1
