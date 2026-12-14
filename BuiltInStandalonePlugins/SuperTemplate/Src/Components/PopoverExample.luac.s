PROTO_0:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_0]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_3:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_3]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 FASTCALL1                        TOSTRING R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [tostring]
        5 CALL                             R2 1 1
        6 CALL                             R1 1 0
        7 GETUPVAL                         R1 1
        8 LOADB                            R2 0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useState"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 2
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["useState"]
        8 LOADB                            R3 0
        9 CALL                             R2 1 2
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K0 ["useState"]
       13 LOADNIL                          R5
       14 CALL                             R4 1 2
       15 GETUPVAL                         R6 0
       16 GETTABLEKS                       R6 R6 K1 ["useRef"]
       18 LOADNIL                          R7
       19 CALL                             R6 1 1
       20 GETUPVAL                         R7 0
       21 GETTABLEKS                       R7 R7 K2 ["useCallback"]
       23 NEWCLOSURE                       R8 P0
       24 CAPTURE                          VAL R1
       25 NEWTABLE                         R9 0 0
       27 CALL                             R7 2 1
       28 GETUPVAL                         R8 0
       29 GETTABLEKS                       R8 R8 K2 ["useCallback"]
       31 NEWCLOSURE                       R9 P1
       32 CAPTURE                          VAL R1
       33 NEWTABLE                         R10 0 0
       35 CALL                             R8 2 1
       36 GETUPVAL                         R9 0
       37 GETTABLEKS                       R9 R9 K2 ["useCallback"]
       39 NEWCLOSURE                       R10 P2
       40 CAPTURE                          VAL R3
       41 NEWTABLE                         R11 0 0
       43 CALL                             R9 2 1
       44 GETUPVAL                         R10 0
       45 GETTABLEKS                       R10 R10 K2 ["useCallback"]
       47 NEWCLOSURE                       R11 P3
       48 CAPTURE                          VAL R3
       49 NEWTABLE                         R12 0 0
       51 CALL                             R10 2 1
       52 GETUPVAL                         R11 0
       53 GETTABLEKS                       R11 R11 K2 ["useCallback"]
       55 NEWCLOSURE                       R12 P4
       56 CAPTURE                          VAL R5
       57 CAPTURE                          VAL R3
       58 NEWTABLE                         R13 0 0
       60 CALL                             R11 2 1
       61 GETUPVAL                         R12 0
       62 GETTABLEKS                       R12 R12 K3 ["createElement"]
       64 GETUPVAL                         R13 1
       65 DUPTABLE                         R14 K6 [{["tag"] = "col gap-medium auto-xy"}]
       66 DUPTABLE                         R15 K11 [{"PopoverButton", "Popover", "Menu", "Picked"}]
       67 GETUPVAL                         R16 0
       68 GETTABLEKS                       R16 R16 K3 ["createElement"]
       70 GETUPVAL                         R17 2
       71 DUPTABLE                         R18 K21 [{["text"] = "Toggle popover", ["onActivated"], ["variant"], ["LayoutOrder"] = 1, ["ref"], ["testId"] = "--popover-example-popover-button"}]
       72 SETTABLEKS                       R7 R18 K14 ["onActivated"]
       74 GETUPVAL                         R19 3
       75 GETTABLEKS                       R19 R19 K22 ["Standard"]
       77 SETTABLEKS                       R19 R18 K15 ["variant"]
       79 SETTABLEKS                       R6 R18 K18 ["ref"]
       81 CALL                             R16 2 1
       82 SETTABLEKS                       R16 R15 K7 ["PopoverButton"]
       84 GETUPVAL                         R16 0
       85 GETTABLEKS                       R16 R16 K3 ["createElement"]
       87 GETUPVAL                         R17 4
       88 GETTABLEKS                       R17 R17 K23 ["Root"]
       90 DUPTABLE                         R18 K26 [{["isOpen"], ["testId"] = "--popover-example-popover"}]
       91 SETTABLEKS                       R0 R18 K24 ["isOpen"]
       93 DUPTABLE                         R19 K29 [{"Anchor", "Content"}]
       94 GETUPVAL                         R20 0
       95 GETTABLEKS                       R20 R20 K3 ["createElement"]
       97 GETUPVAL                         R21 4
       98 GETTABLEKS                       R21 R21 K27 ["Anchor"]
      100 DUPTABLE                         R22 K31 [{"anchorRef"}]
      101 SETTABLEKS                       R6 R22 K30 ["anchorRef"]
      103 CALL                             R20 2 1
      104 SETTABLEKS                       R20 R19 K27 ["Anchor"]
      106 GETUPVAL                         R20 0
      107 GETTABLEKS                       R20 R20 K3 ["createElement"]
      109 GETUPVAL                         R21 4
      110 GETTABLEKS                       R21 R21 K28 ["Content"]
      112 DUPTABLE                         R22 K34 [{"side", "onPressedOutside"}]
      113 GETUPVAL                         R23 5
      114 GETTABLEKS                       R23 R23 K35 ["Right"]
      116 SETTABLEKS                       R23 R22 K32 ["side"]
      118 SETTABLEKS                       R8 R22 K33 ["onPressedOutside"]
      120 DUPTABLE                         R23 K37 [{"Text"}]
      121 GETUPVAL                         R24 0
      122 GETTABLEKS                       R24 R24 K3 ["createElement"]
      124 GETUPVAL                         R25 6
      125 DUPTABLE                         R26 K41 [{["Text"] = "This is a popover!", ["tag"] = "auto-xy padding-small", ["testId"] = "--popover-example-popover-content"}]
      126 CALL                             R24 2 1
      127 SETTABLEKS                       R24 R23 K36 ["Text"]
      129 CALL                             R20 3 1
      130 SETTABLEKS                       R20 R19 K28 ["Content"]
      132 CALL                             R16 3 1
      133 SETTABLEKS                       R16 R15 K8 ["Popover"]
      135 GETUPVAL                         R16 0
      136 GETTABLEKS                       R16 R16 K3 ["createElement"]
      138 GETUPVAL                         R17 7
      139 DUPTABLE                         R18 K45 [{["isOpen"], ["items"], ["onActivated"], ["onPressedOutside"], ["LayoutOrder"] = 2, ["testId"] = "--popover-example-menu"}]
      140 SETTABLEKS                       R2 R18 K24 ["isOpen"]
      142 GETUPVAL                         R19 8
      143 SETTABLEKS                       R19 R18 K42 ["items"]
      145 SETTABLEKS                       R11 R18 K14 ["onActivated"]
      147 SETTABLEKS                       R10 R18 K33 ["onPressedOutside"]
      149 DUPTABLE                         R19 K47 [{"Tooltip"}]
      150 GETUPVAL                         R20 0
      151 GETTABLEKS                       R20 R20 K3 ["createElement"]
      153 GETUPVAL                         R21 9
      154 DUPTABLE                         R22 K50 [{["title"] = "Pick an item", ["side"]}]
      155 GETUPVAL                         R23 5
      156 GETTABLEKS                       R23 R23 K51 ["Bottom"]
      158 SETTABLEKS                       R23 R22 K32 ["side"]
      160 DUPTABLE                         R23 K53 [{"Button"}]
      161 GETUPVAL                         R24 0
      162 GETTABLEKS                       R24 R24 K3 ["createElement"]
      164 GETUPVAL                         R25 2
      165 DUPTABLE                         R26 K56 [{["text"] = "Open menu", ["onActivated"], ["variant"], ["testId"] = "--popover-example-menu-button"}]
      166 SETTABLEKS                       R9 R26 K14 ["onActivated"]
      168 GETUPVAL                         R27 3
      169 GETTABLEKS                       R27 R27 K22 ["Standard"]
      171 SETTABLEKS                       R27 R26 K15 ["variant"]
      173 CALL                             R24 2 1
      174 SETTABLEKS                       R24 R23 K52 ["Button"]
      176 CALL                             R20 3 1
      177 SETTABLEKS                       R20 R19 K46 ["Tooltip"]
      179 CALL                             R16 3 1
      180 SETTABLEKS                       R16 R15 K9 ["Menu"]
      182 GETUPVAL                         R16 0
      183 GETTABLEKS                       R16 R16 K3 ["createElement"]
      185 GETUPVAL                         R17 6
      186 DUPTABLE                         R18 K60 [{["Text"], ["tag"] = "auto-xy content-default", ["LayoutOrder"] = 3, ["testId"] = "--popover-example-picked"}]
      187 JUMPIFNOT                        R4 ; [+6]
      188 LOADK                            R19 K61 ["Picked: %*"]
      189 MOVE                             R21 R4
      190 NAMECALL                         R19 R19 K62 ["format"]
      192 CALL                             R19 2 1
      193 JUMP                             ; [+1]
      194 LOADK                            R19 K63 ["Nothing picked yet"]
      195 SETTABLEKS                       R19 R18 K36 ["Text"]
      197 CALL                             R16 2 1
      198 SETTABLEKS                       R16 R15 K10 ["Picked"]
      200 CALL                             R12 3 -1
      201 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SuperTemplate"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETTABLEKS                       R4 R2 K10 ["Text"]
       25 GETTABLEKS                       R5 R2 K11 ["Button"]
       27 GETTABLEKS                       R6 R2 K12 ["Popover"]
       29 GETTABLEKS                       R7 R2 K13 ["Menu"]
       31 GETTABLEKS                       R8 R2 K14 ["Tooltip"]
       33 GETTABLEKS                       R9 R2 K15 ["Enums"]
       35 GETTABLEKS                       R9 R9 K16 ["ButtonVariant"]
       37 GETTABLEKS                       R10 R2 K15 ["Enums"]
       39 GETTABLEKS                       R10 R10 K17 ["PopoverSide"]
       41 NEWTABLE                         R11 0 2
       43 DUPTABLE                         R12 K22 [{["id"] = "first", ["text"] = "First item"}]
       44 DUPTABLE                         R13 K25 [{["id"] = "second", ["text"] = "Second item"}]
       45 SETLIST                          R11 R12 2 [1]
       47 DUPCLOSURE                       R12 K26 [PROTO_7]
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R3
       50 CAPTURE                          VAL R5
       51 CAPTURE                          VAL R9
       52 CAPTURE                          VAL R6
       53 CAPTURE                          VAL R10
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R7
       56 CAPTURE                          VAL R11
       57 CAPTURE                          VAL R8
       58 RETURN                           R12 1
