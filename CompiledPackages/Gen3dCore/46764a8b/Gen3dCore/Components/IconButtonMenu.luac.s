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
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_4:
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
       18 CALL                             R2 0 0
       19 GETUPVAL                         R2 1
       20 GETTABLEKS                       R2 R2 K3 ["onItemActivated"]
       22 MOVE                             R3 R0
       23 CALL                             R2 1 0
       24 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 LOADB                            R1 1
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_6:
        0 DUPTABLE                         R1 K4 [{"id", "text", "isDisabled", "hasSubmenu"}]
        1 GETTABLEKS                       R2 R0 K0 ["id"]
        3 SETTABLEKS                       R2 R1 K0 ["id"]
        5 GETTABLEKS                       R2 R0 K1 ["text"]
        7 SETTABLEKS                       R2 R1 K1 ["text"]
        9 GETTABLEKS                       R2 R0 K2 ["isDisabled"]
       11 SETTABLEKS                       R2 R1 K2 ["isDisabled"]
       13 GETTABLEKS                       R3 R0 K5 ["renderSubmenu"]
       15 JUMPIFNOTEQKNIL                  R3 ; [+2]
       17 LOADB                            R2 0 +1
       18 LOADB                            R2 1
       19 SETTABLEKS                       R2 R1 K3 ["hasSubmenu"]
       21 RETURN                           R1 1

PROTO_7:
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
       30 CAPTURE                          VAL R5
       31 CALL                             R8 1 1
       32 GETUPVAL                         R9 3
       33 GETTABLEKS                       R9 R9 K3 ["useEventCallback"]
       35 NEWCLOSURE                       R10 P3
       36 CAPTURE                          UPVAL U2
       37 CAPTURE                          VAL R0
       38 CAPTURE                          VAL R5
       39 CAPTURE                          VAL R7
       40 CALL                             R9 1 1
       41 GETUPVAL                         R10 3
       42 GETTABLEKS                       R10 R10 K3 ["useEventCallback"]
       44 NEWCLOSURE                       R11 P4
       45 CAPTURE                          VAL R2
       46 CAPTURE                          VAL R7
       47 CAPTURE                          VAL R3
       48 CALL                             R10 1 1
       49 JUMPIFEQKNIL                     R4 ; [+10]
       51 GETUPVAL                         R11 2
       52 GETTABLEKS                       R11 R11 K4 ["find"]
       54 GETTABLEKS                       R12 R0 K5 ["items"]
       56 NEWCLOSURE                       R13 P5
       57 CAPTURE                          VAL R4
       58 CALL                             R11 2 1
       59 JUMP                             ; [+1]
       60 LOADNIL                          R11
       61 GETUPVAL                         R12 2
       62 GETTABLEKS                       R12 R12 K6 ["map"]
       64 GETTABLEKS                       R13 R0 K5 ["items"]
       66 DUPCLOSURE                       R14 K7 [PROTO_6]
       67 CALL                             R12 2 1
       68 LOADNIL                          R13
       69 JUMPIFNOT                        R11 ; [+13]
       70 GETTABLEKS                       R14 R11 K8 ["renderSubmenu"]
       72 JUMPIFNOT                        R14 ; [+10]
       73 GETTABLEKS                       R14 R11 K8 ["renderSubmenu"]
       75 DUPTABLE                         R15 K11 [{"back", "close"}]
       76 SETTABLEKS                       R8 R15 K9 ["back"]
       78 SETTABLEKS                       R7 R15 K10 ["close"]
       80 CALL                             R14 1 1
       81 MOVE                             R13 R14
       82 JUMP                             ; [+24]
       83 GETUPVAL                         R14 1
       84 GETTABLEKS                       R14 R14 K12 ["createElement"]
       86 GETUPVAL                         R15 4
       87 DUPTABLE                         R16 K15 [{"items", "onActivated", "testId"}]
       88 SETTABLEKS                       R12 R16 K5 ["items"]
       90 SETTABLEKS                       R9 R16 K13 ["onActivated"]
       92 GETTABLEKS                       R18 R0 K14 ["testId"]
       94 JUMPIFNOT                        R18 ; [+7]
       95 LOADK                            R17 K16 ["%*--menu"]
       96 GETTABLEKS                       R19 R0 K14 ["testId"]
       98 NAMECALL                         R17 R17 K17 ["format"]
      100 CALL                             R17 2 1
      101 JUMP                             ; [+1]
      102 LOADNIL                          R17
      103 SETTABLEKS                       R17 R16 K14 ["testId"]
      105 CALL                             R14 2 1
      106 MOVE                             R13 R14
      107 GETUPVAL                         R14 1
      108 GETTABLEKS                       R14 R14 K12 ["createElement"]
      110 GETUPVAL                         R15 0
      111 GETTABLEKS                       R15 R15 K18 ["Popover"]
      113 GETTABLEKS                       R15 R15 K19 ["Root"]
      115 DUPTABLE                         R16 K21 [{"isOpen"}]
      116 SETTABLEKS                       R2 R16 K20 ["isOpen"]
      118 DUPTABLE                         R17 K24 [{"Anchor", "Content"}]
      119 GETUPVAL                         R18 1
      120 GETTABLEKS                       R18 R18 K12 ["createElement"]
      122 GETUPVAL                         R19 0
      123 GETTABLEKS                       R19 R19 K18 ["Popover"]
      125 GETTABLEKS                       R19 R19 K22 ["Anchor"]
      127 DUPTABLE                         R20 K26 [{"LayoutOrder"}]
      128 GETTABLEKS                       R21 R0 K25 ["LayoutOrder"]
      130 SETTABLEKS                       R21 R20 K25 ["LayoutOrder"]
      132 DUPTABLE                         R21 K28 [{"Button"}]
      133 GETUPVAL                         R22 1
      134 GETTABLEKS                       R22 R22 K12 ["createElement"]
      136 GETUPVAL                         R23 0
      137 GETTABLEKS                       R23 R23 K29 ["IconButton"]
      139 DUPTABLE                         R24 K34 [{"icon", "onActivated", "isDisabled", "size", "variant", "testId"}]
      140 DUPTABLE                         R25 K36 [{"name"}]
      141 GETTABLEKS                       R26 R0 K30 ["icon"]
      143 SETTABLEKS                       R26 R25 K35 ["name"]
      145 SETTABLEKS                       R25 R24 K30 ["icon"]
      147 SETTABLEKS                       R10 R24 K13 ["onActivated"]
      149 GETTABLEKS                       R25 R0 K31 ["isDisabled"]
      151 SETTABLEKS                       R25 R24 K31 ["isDisabled"]
      153 GETUPVAL                         R25 0
      154 GETTABLEKS                       R25 R25 K37 ["Enums"]
      156 GETTABLEKS                       R25 R25 K38 ["InputSize"]
      158 GETTABLEKS                       R25 R25 K39 ["XSmall"]
      160 SETTABLEKS                       R25 R24 K32 ["size"]
      162 GETUPVAL                         R25 0
      163 GETTABLEKS                       R25 R25 K37 ["Enums"]
      165 GETTABLEKS                       R25 R25 K40 ["ButtonVariant"]
      167 GETTABLEKS                       R25 R25 K41 ["Utility"]
      169 SETTABLEKS                       R25 R24 K33 ["variant"]
      171 GETTABLEKS                       R25 R0 K14 ["testId"]
      173 SETTABLEKS                       R25 R24 K14 ["testId"]
      175 CALL                             R22 2 1
      176 SETTABLEKS                       R22 R21 K27 ["Button"]
      178 CALL                             R18 3 1
      179 SETTABLEKS                       R18 R17 K22 ["Anchor"]
      181 GETUPVAL                         R18 1
      182 GETTABLEKS                       R18 R18 K12 ["createElement"]
      184 GETUPVAL                         R19 0
      185 GETTABLEKS                       R19 R19 K18 ["Popover"]
      187 GETTABLEKS                       R19 R19 K23 ["Content"]
      189 DUPTABLE                         R20 K49 [{["side"], ["align"], ["hasArrow"] = False, ["onPressedOutside"], ["backgroundStyle"], ["radius"]}]
      190 DUPTABLE                         R21 K52 [{"position", "offset"}]
      191 GETUPVAL                         R22 0
      192 GETTABLEKS                       R22 R22 K37 ["Enums"]
      194 GETTABLEKS                       R22 R22 K53 ["PopoverSide"]
      196 GETTABLEKS                       R22 R22 K54 ["Bottom"]
      198 SETTABLEKS                       R22 R21 K50 ["position"]
      200 GETTABLEKS                       R23 R1 K55 ["Stroke"]
      202 GETTABLEKS                       R23 R23 K56 ["Standard"]
      204 GETTABLEKS                       R24 R1 K57 ["Padding"]
      206 GETTABLEKS                       R24 R24 K58 ["Small"]
      208 ADD                              R22 R23 R24
      209 SETTABLEKS                       R22 R21 K51 ["offset"]
      211 SETTABLEKS                       R21 R20 K42 ["side"]
      213 GETUPVAL                         R21 0
      214 GETTABLEKS                       R21 R21 K37 ["Enums"]
      216 GETTABLEKS                       R21 R21 K59 ["PopoverAlign"]
      218 GETTABLEKS                       R21 R21 K60 ["Start"]
      220 SETTABLEKS                       R21 R20 K43 ["align"]
      222 SETTABLEKS                       R7 R20 K46 ["onPressedOutside"]
      224 GETTABLEKS                       R21 R1 K61 ["Color"]
      226 GETTABLEKS                       R21 R21 K62 ["Surface"]
      228 GETTABLEKS                       R21 R21 K63 ["Surface_200"]
      230 SETTABLEKS                       R21 R20 K47 ["backgroundStyle"]
      232 GETUPVAL                         R21 0
      233 GETTABLEKS                       R21 R21 K37 ["Enums"]
      235 GETTABLEKS                       R21 R21 K64 ["Radius"]
      237 GETTABLEKS                       R21 R21 K65 ["Medium"]
      239 SETTABLEKS                       R21 R20 K48 ["radius"]
      241 MOVE                             R21 R13
      242 CALL                             R18 3 1
      243 SETTABLEKS                       R18 R17 K23 ["Content"]
      245 CALL                             R14 3 -1
      246 RETURN                           R14 -1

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
       31 GETTABLEKS                       R7 R0 K11 ["Components"]
       33 GETTABLEKS                       R7 R7 K12 ["ChipDropdown"]
       35 GETTABLEKS                       R7 R7 K13 ["ChipDropdownMenu"]
       37 CALL                             R6 1 1
       38 DUPCLOSURE                       R7 K14 [PROTO_7]
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R4
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R5
       43 CAPTURE                          VAL R6
       44 GETTABLEKS                       R8 R4 K15 ["memo"]
       46 MOVE                             R9 R7
       47 CALL                             R8 1 -1
       48 RETURN                           R8 -1
