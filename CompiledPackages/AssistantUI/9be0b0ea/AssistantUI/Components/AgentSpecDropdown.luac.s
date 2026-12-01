PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isReady"]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 GETUPVAL                         R1 2
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 2
        9 JUMPIFEQKS                       R0 K1 [""] ; [+4]
       11 GETUPVAL                         R0 3
       12 LOADB                            R1 1
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 NEWTABLE                         R0 0 2
        2 DUPTABLE                         R1 K5 [{[1] = "default", ["text"] = "Default spec", ["isChecked"]}]
        3 GETUPVAL                         R3 0
        4 NOT                              R2 R3
        5 SETTABLEKS                       R2 R1 K4 ["isChecked"]
        7 DUPTABLE                         R2 K8 [{[1] = "custom", ["text"] = "Custom spec", ["isChecked"]}]
        8 GETUPVAL                         R3 0
        9 SETTABLEKS                       R3 R2 K4 ["isChecked"]
       11 SETLIST                          R0 R1 2 [1]
       13 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 0
        2 CALL                             R1 1 0
        3 JUMPIFNOTEQKS                    R0 K0 ["default"] ; [+11]
        5 GETUPVAL                         R1 1
        6 LOADB                            R2 0
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 2
        9 LOADK                            R2 K1 [""]
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 3
       12 LOADK                            R2 K1 [""]
       13 CALL                             R1 1 0
       14 RETURN                           R0 0
       15 GETUPVAL                         R1 1
       16 LOADB                            R2 1
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_4:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_4]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFEQ                         R0 R1 ; [+4]
        4 GETUPVAL                         R0 2
        5 GETUPVAL                         R1 0
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETTABLEKS                       R1 R1 K0 ["agentSpecVersion"]
        4 GETTABLEKS                       R3 R1 K2 ["value"]
        6 ORK                              R2 R3 K1 [""]
        7 GETTABLEKS                       R3 R1 K3 ["set"]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K4 ["useState"]
       12 LOADB                            R5 0
       13 CALL                             R4 1 2
       14 GETUPVAL                         R6 2
       15 MOVE                             R7 R5
       16 CALL                             R6 1 0
       17 GETUPVAL                         R6 1
       18 GETTABLEKS                       R6 R6 K4 ["useState"]
       20 JUMPIFNOTEQKS                    R2 K1 [""] ; [+2]
       22 LOADB                            R7 0 +1
       23 LOADB                            R7 1
       24 CALL                             R6 1 2
       25 GETUPVAL                         R8 1
       26 GETTABLEKS                       R8 R8 K4 ["useState"]
       28 MOVE                             R9 R2
       29 CALL                             R8 1 2
       30 GETUPVAL                         R10 1
       31 GETTABLEKS                       R10 R10 K5 ["useEffect"]
       33 NEWCLOSURE                       R11 P0
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R9
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R7
       38 NEWTABLE                         R12 0 2
       40 GETTABLEKS                       R13 R1 K6 ["isReady"]
       42 MOVE                             R14 R2
       43 SETLIST                          R12 R13 2 [1]
       45 CALL                             R10 2 0
       46 GETUPVAL                         R10 1
       47 GETTABLEKS                       R10 R10 K7 ["useCallback"]
       49 NEWCLOSURE                       R11 P1
       50 CAPTURE                          VAL R5
       51 NEWTABLE                         R12 0 0
       53 CALL                             R10 2 1
       54 GETUPVAL                         R11 1
       55 GETTABLEKS                       R11 R11 K8 ["useMemo"]
       57 NEWCLOSURE                       R12 P2
       58 CAPTURE                          VAL R6
       59 NEWTABLE                         R13 0 1
       61 MOVE                             R14 R6
       62 SETLIST                          R13 R14 1 [1]
       64 CALL                             R11 2 1
       65 GETUPVAL                         R12 1
       66 GETTABLEKS                       R12 R12 K7 ["useCallback"]
       68 NEWCLOSURE                       R13 P3
       69 CAPTURE                          VAL R5
       70 CAPTURE                          VAL R7
       71 CAPTURE                          VAL R9
       72 CAPTURE                          VAL R3
       73 NEWTABLE                         R14 0 1
       75 MOVE                             R15 R3
       76 SETLIST                          R14 R15 1 [1]
       78 CALL                             R12 2 1
       79 GETUPVAL                         R13 1
       80 GETTABLEKS                       R13 R13 K7 ["useCallback"]
       82 NEWCLOSURE                       R14 P4
       83 CAPTURE                          VAL R5
       84 NEWTABLE                         R15 0 0
       86 CALL                             R13 2 1
       87 GETUPVAL                         R14 1
       88 GETTABLEKS                       R14 R14 K7 ["useCallback"]
       90 NEWCLOSURE                       R15 P5
       91 CAPTURE                          VAL R9
       92 NEWTABLE                         R16 0 0
       94 CALL                             R14 2 1
       95 GETUPVAL                         R15 1
       96 GETTABLEKS                       R15 R15 K7 ["useCallback"]
       98 NEWCLOSURE                       R16 P6
       99 CAPTURE                          VAL R8
      100 CAPTURE                          VAL R2
      101 CAPTURE                          VAL R3
      102 NEWTABLE                         R17 0 3
      104 MOVE                             R18 R8
      105 MOVE                             R19 R2
      106 MOVE                             R20 R3
      107 SETLIST                          R17 R18 3 [1]
      109 CALL                             R15 2 1
      110 JUMPIFNOT                        R6 ; [+4]
      111 JUMPIFEQKS                       R2 K1 [""] ; [+3]
      113 LOADK                            R16 K9 ["Custom spec"]
      114 JUMP                             ; [+1]
      115 LOADK                            R16 K10 ["Default spec"]
      116 GETUPVAL                         R17 3
      117 GETUPVAL                         R18 4
      118 DUPTABLE                         R19 K14 [{["tag"] = "row align-y-center gap-xsmall auto-xy", ["LayoutOrder"]}]
      119 GETTABLEKS                       R20 R0 K13 ["LayoutOrder"]
      121 SETTABLEKS                       R20 R19 K13 ["LayoutOrder"]
      123 DUPTABLE                         R20 K17 [{"Dropdown", "VersionInput"}]
      124 GETUPVAL                         R21 3
      125 GETUPVAL                         R22 5
      126 DUPTABLE                         R23 K28 [{["isOpen"], ["items"], ["size"], ["width"], ["side"], ["align"], ["onPressedOutside"], ["onActivated"], ["LayoutOrder"] = 1, ["testId"]}]
      127 SETTABLEKS                       R4 R23 K18 ["isOpen"]
      129 SETTABLEKS                       R11 R23 K19 ["items"]
      131 GETUPVAL                         R24 6
      132 GETTABLEKS                       R24 R24 K29 ["Enums"]
      134 GETTABLEKS                       R24 R24 K30 ["InputSize"]
      136 GETTABLEKS                       R24 R24 K31 ["XSmall"]
      138 SETTABLEKS                       R24 R23 K20 ["size"]
      140 GETIMPORT                        R24 K34 [UDim.new]
      142 LOADN                            R25 0
      143 LOADN                            R26 120
      144 CALL                             R24 2 1
      145 SETTABLEKS                       R24 R23 K21 ["width"]
      147 GETUPVAL                         R24 6
      148 GETTABLEKS                       R24 R24 K29 ["Enums"]
      150 GETTABLEKS                       R24 R24 K35 ["PopoverSide"]
      152 GETTABLEKS                       R24 R24 K36 ["Bottom"]
      154 SETTABLEKS                       R24 R23 K22 ["side"]
      156 GETUPVAL                         R24 6
      157 GETTABLEKS                       R24 R24 K29 ["Enums"]
      159 GETTABLEKS                       R24 R24 K37 ["PopoverAlign"]
      161 GETTABLEKS                       R24 R24 K38 ["Start"]
      163 SETTABLEKS                       R24 R23 K23 ["align"]
      165 SETTABLEKS                       R10 R23 K24 ["onPressedOutside"]
      167 SETTABLEKS                       R12 R23 K25 ["onActivated"]
      169 GETUPVAL                         R24 7
      170 GETTABLEKS                       R24 R24 K39 ["InputArea"]
      172 GETTABLEKS                       R24 R24 K40 ["AgentSpecDropdownMenu"]
      174 SETTABLEKS                       R24 R23 K27 ["testId"]
      176 DUPTABLE                         R24 K42 [{"AgentSpecDropdownAnchor"}]
      177 GETUPVAL                         R25 3
      178 GETUPVAL                         R26 8
      179 DUPTABLE                         R27 K47 [{"trailing", "text", "size", "variant", "isChecked", "testId", "onActivated"}]
      180 GETUPVAL                         R28 6
      181 GETTABLEKS                       R28 R28 K29 ["Enums"]
      183 GETTABLEKS                       R28 R28 K48 ["IconName"]
      185 GETTABLEKS                       R28 R28 K49 ["ChevronSmallDown"]
      187 SETTABLEKS                       R28 R27 K43 ["trailing"]
      189 SETTABLEKS                       R16 R27 K44 ["text"]
      191 GETUPVAL                         R28 6
      192 GETTABLEKS                       R28 R28 K29 ["Enums"]
      194 GETTABLEKS                       R28 R28 K50 ["ChipSize"]
      196 GETTABLEKS                       R28 R28 K51 ["Small"]
      198 SETTABLEKS                       R28 R27 K20 ["size"]
      200 GETUPVAL                         R28 6
      201 GETTABLEKS                       R28 R28 K29 ["Enums"]
      203 GETTABLEKS                       R28 R28 K52 ["ChipVariant"]
      205 GETTABLEKS                       R28 R28 K53 ["Standard"]
      207 SETTABLEKS                       R28 R27 K45 ["variant"]
      209 SETTABLEKS                       R4 R27 K46 ["isChecked"]
      211 GETUPVAL                         R28 7
      212 GETTABLEKS                       R28 R28 K39 ["InputArea"]
      214 GETTABLEKS                       R28 R28 K54 ["AgentSpecDropdown"]
      216 SETTABLEKS                       R28 R27 K27 ["testId"]
      218 SETTABLEKS                       R13 R27 K25 ["onActivated"]
      220 CALL                             R25 2 1
      221 SETTABLEKS                       R25 R24 K41 ["AgentSpecDropdownAnchor"]
      223 CALL                             R21 3 1
      224 SETTABLEKS                       R21 R20 K15 ["Dropdown"]
      226 MOVE                             R21 R6
      227 JUMPIFNOT                        R21 ; [+35]
      228 GETUPVAL                         R21 3
      229 GETUPVAL                         R22 9
      230 DUPTABLE                         R23 K62 [{["label"] = "", ["size"], ["width"], ["text"], ["placeholder"] = "Spec version", ["onChanged"], ["onFocusLost"], ["onReturnPressed"], ["LayoutOrder"] = 2, ["testId"]}]
      231 GETUPVAL                         R24 6
      232 GETTABLEKS                       R24 R24 K29 ["Enums"]
      234 GETTABLEKS                       R24 R24 K30 ["InputSize"]
      236 GETTABLEKS                       R24 R24 K31 ["XSmall"]
      238 SETTABLEKS                       R24 R23 K20 ["size"]
      240 GETIMPORT                        R24 K34 [UDim.new]
      242 LOADN                            R25 0
      243 LOADN                            R26 110
      244 CALL                             R24 2 1
      245 SETTABLEKS                       R24 R23 K21 ["width"]
      247 SETTABLEKS                       R8 R23 K44 ["text"]
      249 SETTABLEKS                       R14 R23 K58 ["onChanged"]
      251 SETTABLEKS                       R15 R23 K59 ["onFocusLost"]
      253 SETTABLEKS                       R15 R23 K60 ["onReturnPressed"]
      255 GETUPVAL                         R24 7
      256 GETTABLEKS                       R24 R24 K39 ["InputArea"]
      258 GETTABLEKS                       R24 R24 K63 ["AgentSpecVersionInput"]
      260 SETTABLEKS                       R24 R23 K27 ["testId"]
      262 CALL                             R21 2 1
      263 SETTABLEKS                       R21 R20 K16 ["VersionInput"]
      265 CALL                             R17 3 -1
      266 RETURN                           R17 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Util"]
       25 GETTABLEKS                       R4 R4 K10 ["TestIds"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["Hooks"]
       32 GETTABLEKS                       R5 R5 K12 ["useCloseOnWidgetHidden"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Hooks"]
       39 GETTABLEKS                       R6 R6 K13 ["usePersistedSettings"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R6 R1 K14 ["Chip"]
       44 GETTABLEKS                       R7 R1 K15 ["Menu"]
       46 GETTABLEKS                       R8 R1 K16 ["TextInput"]
       48 GETTABLEKS                       R9 R1 K17 ["View"]
       50 GETTABLEKS                       R10 R2 K18 ["createElement"]
       52 DUPCLOSURE                       R11 K19 [PROTO_8]
       53 CAPTURE                          VAL R5
       54 CAPTURE                          VAL R2
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R10
       57 CAPTURE                          VAL R9
       58 CAPTURE                          VAL R7
       59 CAPTURE                          VAL R1
       60 CAPTURE                          VAL R3
       61 CAPTURE                          VAL R6
       62 CAPTURE                          VAL R8
       63 GETTABLEKS                       R12 R2 K20 ["memo"]
       65 MOVE                             R13 R11
       66 CALL                             R12 1 -1
       67 RETURN                           R12 -1
