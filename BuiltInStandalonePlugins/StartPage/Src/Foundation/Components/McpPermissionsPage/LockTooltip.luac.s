PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 LOADN                            R3 280
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 2
        6 GETUPVAL                         R4 3
        7 DUPTABLE                         R5 K4 [{[1] = "col auto-xy", ["padding"], ["sizeConstraint"]}]
        8 DUPTABLE                         R6 K9 [{"top", "bottom", "left", "right"}]
        9 GETIMPORT                        R7 K12 [UDim.new]
       11 LOADN                            R8 0
       12 GETTABLEKS                       R9 R1 K13 ["Size"]
       14 GETTABLEKS                       R9 R9 K14 ["Size_150"]
       16 CALL                             R7 2 1
       17 SETTABLEKS                       R7 R6 K5 ["top"]
       19 GETIMPORT                        R7 K12 [UDim.new]
       21 LOADN                            R8 0
       22 GETTABLEKS                       R9 R1 K13 ["Size"]
       24 GETTABLEKS                       R9 R9 K15 ["Size_200"]
       26 CALL                             R7 2 1
       27 SETTABLEKS                       R7 R6 K6 ["bottom"]
       29 GETIMPORT                        R7 K12 [UDim.new]
       31 LOADN                            R8 0
       32 GETTABLEKS                       R9 R1 K13 ["Size"]
       34 GETTABLEKS                       R9 R9 K15 ["Size_200"]
       36 CALL                             R7 2 1
       37 SETTABLEKS                       R7 R6 K7 ["left"]
       39 GETIMPORT                        R7 K12 [UDim.new]
       41 LOADN                            R8 0
       42 GETTABLEKS                       R9 R1 K13 ["Size"]
       44 GETTABLEKS                       R9 R9 K15 ["Size_200"]
       46 CALL                             R7 2 1
       47 SETTABLEKS                       R7 R6 K8 ["right"]
       49 SETTABLEKS                       R6 R5 K2 ["padding"]
       51 DUPTABLE                         R6 K17 [{"MaxSize"}]
       52 GETIMPORT                        R7 K19 [Vector2.new]
       54 MOVE                             R8 R2
       55 LOADK                            R9 K20 [Infinity]
       56 CALL                             R7 2 1
       57 SETTABLEKS                       R7 R6 K16 ["MaxSize"]
       59 SETTABLEKS                       R6 R5 K3 ["sizeConstraint"]
       61 DUPTABLE                         R6 K22 [{"Text"}]
       62 GETUPVAL                         R7 2
       63 GETUPVAL                         R8 4
       64 DUPTABLE                         R9 K27 [{[1] = "auto-xy text-body-small text-wrap text-align-x-left content-inverse-emphasis", ["Text"], ["TextWrapped"] = True, ["sizeConstraint"], ["testId"]}]
       65 GETTABLEKS                       R10 R0 K28 ["text"]
       67 SETTABLEKS                       R10 R9 K21 ["Text"]
       69 DUPTABLE                         R10 K17 [{"MaxSize"}]
       70 GETIMPORT                        R11 K19 [Vector2.new]
       72 LOADN                            R14 2
       73 GETTABLEKS                       R15 R1 K13 ["Size"]
       75 GETTABLEKS                       R15 R15 K15 ["Size_200"]
       77 MUL                              R13 R14 R15
       78 SUB                              R12 R2 R13
       79 LOADK                            R13 K20 [Infinity]
       80 CALL                             R11 2 1
       81 SETTABLEKS                       R11 R10 K16 ["MaxSize"]
       83 SETTABLEKS                       R10 R9 K3 ["sizeConstraint"]
       85 LOADK                            R10 K29 ["%*--text"]
       86 GETUPVAL                         R12 5
       87 GETTABLEKS                       R12 R12 K30 ["LockTooltip"]
       89 NAMECALL                         R10 R10 K31 ["format"]
       91 CALL                             R10 2 1
       92 SETTABLEKS                       R10 R9 K26 ["testId"]
       94 CALL                             R7 2 1
       95 SETTABLEKS                       R7 R6 K21 ["Text"]
       97 CALL                             R3 3 -1
       98 RETURN                           R3 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["GuiState"]
        4 GETIMPORT                        R3 K3 [Enum.GuiState.Hover]
        6 JUMPIFEQ                         R2 R3 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIF                           R0 ; [+2]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 LOADK                            R3 K1 ["GuiState"]
        7 NAMECALL                         R1 R0 K2 ["GetPropertyChangedSignal"]
        9 CALL                             R1 2 1
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R0
       13 NAMECALL                         R1 R1 K3 ["Connect"]
       15 CALL                             R1 2 1
       16 NEWCLOSURE                       R2 P1
       17 CAPTURE                          VAL R1
       18 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 2
        6 CALL                             R2 0 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K1 ["useState"]
       10 LOADB                            R4 0
       11 CALL                             R3 1 2
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K2 ["useRef"]
       15 LOADNIL                          R6
       16 CALL                             R5 1 1
       17 GETUPVAL                         R6 0
       18 GETTABLEKS                       R6 R6 K3 ["useEffect"]
       20 NEWCLOSURE                       R7 P0
       21 CAPTURE                          VAL R5
       22 CAPTURE                          VAL R4
       23 NEWTABLE                         R8 0 0
       25 CALL                             R6 2 0
       26 MOVE                             R6 R3
       27 JUMPIFNOT                        R6 ; [+4]
       28 JUMPIFNOTEQKS                    R1 K4 [""] ; [+2]
       30 LOADB                            R6 0 +1
       31 LOADB                            R6 1
       32 GETUPVAL                         R7 3
       33 GETUPVAL                         R8 4
       34 GETTABLEKS                       R8 R8 K5 ["Root"]
       36 DUPTABLE                         R9 K8 [{"isOpen", "testId"}]
       37 SETTABLEKS                       R6 R9 K6 ["isOpen"]
       39 GETUPVAL                         R10 5
       40 GETTABLEKS                       R10 R10 K9 ["LockTooltip"]
       42 SETTABLEKS                       R10 R9 K7 ["testId"]
       44 DUPTABLE                         R10 K12 [{"Anchor", "Content"}]
       45 GETUPVAL                         R11 3
       46 GETUPVAL                         R12 4
       47 GETTABLEKS                       R12 R12 K10 ["Anchor"]
       49 DUPTABLE                         R13 K16 [{["ref"], ["LayoutOrder"] = 2}]
       50 SETTABLEKS                       R5 R13 K13 ["ref"]
       52 GETTABLEKS                       R14 R0 K17 ["children"]
       54 CALL                             R11 3 1
       55 SETTABLEKS                       R11 R10 K10 ["Anchor"]
       57 JUMPIFNOT                        R6 ; [+48]
       58 GETUPVAL                         R11 3
       59 GETUPVAL                         R12 4
       60 GETTABLEKS                       R12 R12 K11 ["Content"]
       62 DUPTABLE                         R13 K26 [{["hasArrow"] = True, ["align"], ["side"], ["radius"], ["backgroundStyle"], ["selectionGroup"] = False}]
       63 GETUPVAL                         R14 6
       64 GETTABLEKS                       R14 R14 K27 ["Center"]
       66 SETTABLEKS                       R14 R13 K20 ["align"]
       68 DUPTABLE                         R14 K30 [{"position", "offset"}]
       69 GETUPVAL                         R15 7
       70 GETTABLEKS                       R15 R15 K31 ["Left"]
       72 SETTABLEKS                       R15 R14 K28 ["position"]
       74 GETTABLEKS                       R15 R2 K32 ["Size"]
       76 GETTABLEKS                       R15 R15 K33 ["Size_200"]
       78 SETTABLEKS                       R15 R14 K29 ["offset"]
       80 SETTABLEKS                       R14 R13 K21 ["side"]
       82 GETUPVAL                         R14 8
       83 GETTABLEKS                       R14 R14 K34 ["Small"]
       85 SETTABLEKS                       R14 R13 K22 ["radius"]
       87 GETTABLEKS                       R14 R2 K35 ["Inverse"]
       89 GETTABLEKS                       R14 R14 K36 ["Surface"]
       91 GETTABLEKS                       R14 R14 K37 ["Surface_0"]
       93 SETTABLEKS                       R14 R13 K23 ["backgroundStyle"]
       95 DUPTABLE                         R14 K39 [{"Bubble"}]
       96 GETUPVAL                         R15 3
       97 GETUPVAL                         R16 9
       98 DUPTABLE                         R17 K41 [{"text"}]
       99 SETTABLEKS                       R1 R17 K40 ["text"]
      101 CALL                             R15 2 1
      102 SETTABLEKS                       R15 R14 K38 ["Bubble"]
      104 CALL                             R11 3 1
      105 JUMP                             ; [+1]
      106 LOADNIL                          R11
      107 SETTABLEKS                       R11 R10 K11 ["Content"]
      109 CALL                             R7 3 -1
      110 RETURN                           R7 -1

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
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["Foundation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETIMPORT                        R4 K1 [script]
       27 GETTABLEKS                       R4 R4 K11 ["Parent"]
       29 GETTABLEKS                       R4 R4 K12 ["TestIds"]
       31 CALL                             R3 1 1
       32 GETTABLEKS                       R4 R2 K13 ["Popover"]
       34 GETTABLEKS                       R5 R2 K14 ["Text"]
       36 GETTABLEKS                       R6 R2 K15 ["View"]
       38 GETTABLEKS                       R7 R2 K16 ["Hooks"]
       40 GETTABLEKS                       R7 R7 K17 ["useScaledValue"]
       42 GETTABLEKS                       R8 R2 K16 ["Hooks"]
       44 GETTABLEKS                       R8 R8 K18 ["useTokens"]
       46 GETTABLEKS                       R9 R2 K19 ["Enums"]
       48 GETTABLEKS                       R9 R9 K20 ["PopoverAlign"]
       50 GETTABLEKS                       R10 R2 K19 ["Enums"]
       52 GETTABLEKS                       R10 R10 K21 ["PopoverSide"]
       54 GETTABLEKS                       R11 R2 K19 ["Enums"]
       56 GETTABLEKS                       R11 R11 K22 ["Radius"]
       58 GETTABLEKS                       R12 R1 K23 ["createElement"]
       60 GETTABLEKS                       R13 R1 K24 ["createContext"]
       62 LOADK                            R14 K25 [""]
       63 CALL                             R13 1 1
       64 DUPCLOSURE                       R14 K26 [PROTO_0]
       65 CAPTURE                          VAL R8
       66 CAPTURE                          VAL R7
       67 CAPTURE                          VAL R12
       68 CAPTURE                          VAL R6
       69 CAPTURE                          VAL R5
       70 CAPTURE                          VAL R3
       71 DUPCLOSURE                       R15 K27 [PROTO_4]
       72 CAPTURE                          VAL R1
       73 CAPTURE                          VAL R13
       74 CAPTURE                          VAL R8
       75 CAPTURE                          VAL R12
       76 CAPTURE                          VAL R4
       77 CAPTURE                          VAL R3
       78 CAPTURE                          VAL R9
       79 CAPTURE                          VAL R10
       80 CAPTURE                          VAL R11
       81 CAPTURE                          VAL R14
       82 DUPTABLE                         R16 K33 [{["LockNote"], ["LockTooltip"], ["Bubble"], ["MAX_WIDTH"] = 280}]
       83 SETTABLEKS                       R13 R16 K28 ["LockNote"]
       85 SETTABLEKS                       R15 R16 K29 ["LockTooltip"]
       87 SETTABLEKS                       R14 R16 K30 ["Bubble"]
       89 RETURN                           R16 1
