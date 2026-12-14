PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R4 R0 K1 ["AbsoluteSize"]
        3 GETTABLEKS                       R4 R4 K2 ["X"]
        5 DIVK                             R3 R4 K0 [2]
        6 FASTCALL1                        MATH_FLOOR R3 ; [+2]
        7 GETIMPORT                        R2 K5 [math.floor]
        9 CALL                             R2 1 1
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["Enums"]
        5 GETTABLEKS                       R3 R3 K1 ["ControlState"]
        7 GETTABLEKS                       R3 R3 K2 ["Hover"]
        9 JUMPIFEQ                         R0 R3 ; [+12]
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K0 ["Enums"]
       14 GETTABLEKS                       R3 R3 K1 ["ControlState"]
       16 GETTABLEKS                       R3 R3 K3 ["Pressed"]
       18 JUMPIFEQ                         R0 R3 ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 LOADN                            R2 0
        4 CALL                             R1 1 2
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K0 ["useState"]
        8 LOADB                            R4 0
        9 CALL                             R3 1 2
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K1 ["useRef"]
       13 LOADNIL                          R6
       14 CALL                             R5 1 1
       15 GETUPVAL                         R6 0
       16 GETTABLEKS                       R6 R6 K2 ["useCallback"]
       18 NEWCLOSURE                       R7 P0
       19 CAPTURE                          VAL R2
       20 NEWTABLE                         R8 0 0
       22 CALL                             R6 2 1
       23 GETUPVAL                         R7 0
       24 GETTABLEKS                       R7 R7 K2 ["useCallback"]
       26 NEWCLOSURE                       R8 P1
       27 CAPTURE                          VAL R4
       28 CAPTURE                          UPVAL U1
       29 NEWTABLE                         R9 0 0
       31 CALL                             R7 2 1
       32 DUPTABLE                         R8 K5 [{"Content", "HoverPreview"}]
       33 GETUPVAL                         R9 0
       34 GETTABLEKS                       R9 R9 K6 ["createElement"]
       36 GETUPVAL                         R10 0
       37 GETTABLEKS                       R10 R10 K7 ["Fragment"]
       39 LOADNIL                          R11
       40 GETTABLEKS                       R12 R0 K8 ["children"]
       42 CALL                             R9 3 1
       43 SETTABLEKS                       R9 R8 K3 ["Content"]
       45 GETTABLEKS                       R10 R0 K9 ["hoverPreview"]
       47 JUMPIFNOT                        R10 ; [+80]
       48 JUMPIFNOT                        R3 ; [+79]
       49 GETUPVAL                         R9 0
       50 GETTABLEKS                       R9 R9 K6 ["createElement"]
       52 GETUPVAL                         R10 1
       53 GETTABLEKS                       R10 R10 K10 ["Popover"]
       55 GETTABLEKS                       R10 R10 K11 ["Root"]
       57 DUPTABLE                         R11 K14 [{["isOpen"] = True}]
       58 DUPTABLE                         R12 K16 [{"Anchor", "Content"}]
       59 GETUPVAL                         R13 0
       60 GETTABLEKS                       R13 R13 K6 ["createElement"]
       62 GETUPVAL                         R14 1
       63 GETTABLEKS                       R14 R14 K10 ["Popover"]
       65 GETTABLEKS                       R14 R14 K15 ["Anchor"]
       67 DUPTABLE                         R15 K18 [{"anchorRef"}]
       68 SETTABLEKS                       R5 R15 K17 ["anchorRef"]
       70 CALL                             R13 2 1
       71 SETTABLEKS                       R13 R12 K15 ["Anchor"]
       73 GETUPVAL                         R13 0
       74 GETTABLEKS                       R13 R13 K6 ["createElement"]
       76 GETUPVAL                         R14 1
       77 GETTABLEKS                       R14 R14 K10 ["Popover"]
       79 GETTABLEKS                       R14 R14 K3 ["Content"]
       81 DUPTABLE                         R15 K23 [{["side"], ["hasArrow"] = False, ["selectionGroup"] = False}]
       82 DUPTABLE                         R16 K27 [{["position"], ["offset"] = 16}]
       83 GETUPVAL                         R17 1
       84 GETTABLEKS                       R17 R17 K28 ["Enums"]
       86 GETTABLEKS                       R17 R17 K29 ["PopoverSide"]
       88 GETTABLEKS                       R17 R17 K30 ["Top"]
       90 SETTABLEKS                       R17 R16 K24 ["position"]
       92 SETTABLEKS                       R16 R15 K19 ["side"]
       94 DUPTABLE                         R16 K32 [{"Preview"}]
       95 GETUPVAL                         R17 0
       96 GETTABLEKS                       R17 R17 K6 ["createElement"]
       98 GETUPVAL                         R18 1
       99 GETTABLEKS                       R18 R18 K33 ["View"]
      101 DUPTABLE                         R19 K38 [{["Size"], ["tag"] = "radius-medium clip bg-surface-200", ["testId"]}]
      102 GETUPVAL                         R20 2
      103 SETTABLEKS                       R20 R19 K34 ["Size"]
      105 GETTABLEKS                       R21 R0 K37 ["testId"]
      107 JUMPIFNOT                        R21 ; [+7]
      108 LOADK                            R20 K39 ["%*Hover"]
      109 GETTABLEKS                       R22 R0 K37 ["testId"]
      111 NAMECALL                         R20 R20 K40 ["format"]
      113 CALL                             R20 2 1
      114 JUMP                             ; [+1]
      115 LOADNIL                          R20
      116 SETTABLEKS                       R20 R19 K37 ["testId"]
      118 GETTABLEKS                       R20 R0 K9 ["hoverPreview"]
      120 CALL                             R17 3 1
      121 SETTABLEKS                       R17 R16 K31 ["Preview"]
      123 CALL                             R13 3 1
      124 SETTABLEKS                       R13 R12 K3 ["Content"]
      126 CALL                             R9 3 1
      127 JUMP                             ; [+1]
      128 LOADNIL                          R9
      129 SETTABLEKS                       R9 R8 K4 ["HoverPreview"]
      131 GETUPVAL                         R9 0
      132 GETTABLEKS                       R9 R9 K6 ["createElement"]
      134 GETUPVAL                         R10 1
      135 GETTABLEKS                       R10 R10 K33 ["View"]
      137 DUPTABLE                         R11 K45 [{["ref"], ["tag"] = "radius-medium clip bg-surface-200", ["Size"], ["onAbsoluteSizeChanged"], ["onStateChanged"], ["testId"], ["LayoutOrder"]}]
      138 SETTABLEKS                       R5 R11 K41 ["ref"]
      140 GETIMPORT                        R12 K48 [UDim2.new]
      142 LOADN                            R13 1
      143 LOADN                            R14 0
      144 LOADN                            R15 0
      145 MOVE                             R16 R1
      146 CALL                             R12 4 1
      147 SETTABLEKS                       R12 R11 K34 ["Size"]
      149 SETTABLEKS                       R6 R11 K42 ["onAbsoluteSizeChanged"]
      151 GETTABLEKS                       R13 R0 K9 ["hoverPreview"]
      153 JUMPIFNOT                        R13 ; [+2]
      154 MOVE                             R12 R7
      155 JUMP                             ; [+1]
      156 LOADNIL                          R12
      157 SETTABLEKS                       R12 R11 K43 ["onStateChanged"]
      159 GETTABLEKS                       R12 R0 K37 ["testId"]
      161 SETTABLEKS                       R12 R11 K37 ["testId"]
      163 GETTABLEKS                       R12 R0 K44 ["LayoutOrder"]
      165 SETTABLEKS                       R12 R11 K44 ["LayoutOrder"]
      167 MOVE                             R12 R8
      168 CALL                             R9 3 -1
      169 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K11 [UDim2.fromOffset]
       23 LOADN                            R4 360
       24 LOADN                            R5 180
       25 CALL                             R3 2 1
       26 DUPCLOSURE                       R4 K12 [PROTO_2]
       27 CAPTURE                          VAL R2
       28 CAPTURE                          VAL R1
       29 CAPTURE                          VAL R3
       30 RETURN                           R4 1
