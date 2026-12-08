PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["draggingTargetObservable"]
        9 GETTABLEKS                       R3 R3 K0 ["get"]
       11 CALL                             R3 0 1
       12 GETUPVAL                         R4 3
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 1
       15 MOVE                             R2 R0
       16 GETUPVAL                         R3 2
       17 GETTABLEKS                       R3 R3 K1 ["draggingTargetObservable"]
       19 GETTABLEKS                       R3 R3 K0 ["get"]
       21 CALL                             R3 0 1
       22 GETUPVAL                         R4 4
       23 CALL                             R1 3 0
       24 GETUPVAL                         R1 1
       25 MOVE                             R2 R0
       26 GETUPVAL                         R3 2
       27 GETTABLEKS                       R3 R3 K1 ["draggingTargetObservable"]
       29 GETTABLEKS                       R3 R3 K0 ["get"]
       31 CALL                             R3 0 1
       32 GETUPVAL                         R4 5
       33 CALL                             R1 3 0
       34 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputState"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputState.Begin]
        4 JUMPIFNOTEQ                      R2 R3 ; [+7]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["inputBegan"]
        9 MOVE                             R3 R0
       10 MOVE                             R4 R1
       11 CALL                             R2 2 0
       12 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["visibleNodeObservable"]
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R1
        4 GETTABLEKS                       R4 R0 K1 ["session"]
        6 GETTABLEKS                       R5 R0 K2 ["scrollingFrameRef"]
        8 GETTABLEKS                       R6 R0 K3 ["textLabelRef"]
       10 GETTABLEKS                       R7 R0 K4 ["startEdgeScrolling"]
       12 GETTABLEKS                       R8 R0 K5 ["startBoxSelect"]
       14 CALL                             R2 6 1
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K6 ["useRef"]
       18 LOADNIL                          R4
       19 CALL                             R3 1 1
       20 GETUPVAL                         R4 1
       21 GETTABLEKS                       R4 R4 K6 ["useRef"]
       23 LOADNIL                          R5
       24 CALL                             R4 1 1
       25 GETUPVAL                         R5 1
       26 GETTABLEKS                       R5 R5 K6 ["useRef"]
       28 LOADNIL                          R6
       29 CALL                             R5 1 1
       30 GETUPVAL                         R6 2
       31 MOVE                             R7 R3
       32 CALL                             R6 1 1
       33 GETUPVAL                         R7 2
       34 MOVE                             R8 R4
       35 CALL                             R7 1 1
       36 GETUPVAL                         R8 2
       37 MOVE                             R9 R5
       38 CALL                             R8 1 1
       39 GETUPVAL                         R9 1
       40 GETTABLEKS                       R9 R9 K7 ["useCallback"]
       42 NEWCLOSURE                       R10 P0
       43 CAPTURE                          VAL R1
       44 CAPTURE                          UPVAL U3
       45 CAPTURE                          VAL R0
       46 CAPTURE                          VAL R6
       47 CAPTURE                          VAL R7
       48 CAPTURE                          VAL R8
       49 NEWTABLE                         R11 0 4
       51 MOVE                             R12 R1
       52 GETTABLEKS                       R13 R0 K8 ["draggingTargetObservable"]
       54 MOVE                             R14 R6
       55 MOVE                             R15 R8
       56 SETLIST                          R11 R12 4 [1]
       58 CALL                             R9 2 1
       59 GETUPVAL                         R10 4
       60 GETTABLEKS                       R10 R10 K9 ["useEffect"]
       62 MOVE                             R11 R1
       63 MOVE                             R12 R9
       64 NEWTABLE                         R13 0 1
       66 MOVE                             R14 R9
       67 SETLIST                          R13 R14 1 [1]
       69 CALL                             R10 3 0
       70 GETUPVAL                         R10 4
       71 GETTABLEKS                       R10 R10 K9 ["useEffect"]
       73 GETTABLEKS                       R11 R0 K8 ["draggingTargetObservable"]
       75 MOVE                             R12 R9
       76 NEWTABLE                         R13 0 1
       78 MOVE                             R14 R9
       79 SETLIST                          R13 R14 1 [1]
       81 CALL                             R10 3 0
       82 GETUPVAL                         R10 1
       83 GETTABLEKS                       R10 R10 K7 ["useCallback"]
       85 NEWCLOSURE                       R11 P1
       86 CAPTURE                          VAL R2
       87 NEWTABLE                         R12 0 1
       89 GETTABLEKS                       R13 R2 K10 ["inputBegan"]
       91 SETLIST                          R12 R13 1 [1]
       93 CALL                             R10 2 1
       94 GETUPVAL                         R11 5
       95 CALL                             R11 0 1
       96 GETUPVAL                         R12 6
       97 LOADK                            R13 K11 ["TextButton"]
       98 NEWTABLE                         R14 8 0
      100 LOADN                            R15 1
      101 SETTABLEKS                       R15 R14 K12 ["BackgroundTransparency"]
      103 LOADB                            R15 1
      104 SETTABLEKS                       R15 R14 K13 ["ClipsDescendants"]
      106 GETIMPORT                        R15 K16 [UDim2.new]
      108 LOADN                            R16 1
      109 LOADN                            R17 0
      110 LOADN                            R18 0
      111 GETUPVAL                         R19 7
      112 GETTABLEKS                       R19 R19 K17 ["explorerRowHeight"]
      114 CALL                             R15 4 1
      115 SETTABLEKS                       R15 R14 K18 ["Size"]
      117 LOADK                            R15 K19 [""]
      118 SETTABLEKS                       R15 R14 K20 ["Text"]
      120 GETUPVAL                         R15 1
      121 GETTABLEKS                       R15 R15 K21 ["Event"]
      123 GETTABLEKS                       R15 R15 K22 ["InputBegan"]
      125 GETTABLEKS                       R16 R2 K10 ["inputBegan"]
      127 SETTABLE                         R16 R14 R15
      128 GETUPVAL                         R15 1
      129 GETTABLEKS                       R15 R15 K21 ["Event"]
      131 GETTABLEKS                       R15 R15 K23 ["InputChanged"]
      133 SETTABLE                         R10 R14 R15
      134 GETUPVAL                         R15 1
      135 GETTABLEKS                       R15 R15 K24 ["Tag"]
      137 LOADK                            R16 K25 ["Explorer-UnderlaysRow"]
      138 SETTABLE                         R16 R14 R15
      139 DUPTABLE                         R15 K29 [{"Background", "BackgroundOverlay", "Border"}]
      140 GETUPVAL                         R16 6
      141 LOADK                            R17 K30 ["Frame"]
      142 NEWTABLE                         R18 4 0
      144 MOVE                             R19 R11
      145 CALL                             R19 0 1
      146 SETTABLEKS                       R19 R18 K31 ["ZIndex"]
      148 SETTABLEKS                       R3 R18 K32 ["ref"]
      150 GETUPVAL                         R19 1
      151 GETTABLEKS                       R19 R19 K24 ["Tag"]
      153 LOADK                            R20 K33 ["Explorer-UnderlaysRow-Background Explorer-UnderlaysRow-Corners"]
      154 SETTABLE                         R20 R18 R19
      155 CALL                             R16 2 1
      156 SETTABLEKS                       R16 R15 K26 ["Background"]
      158 GETUPVAL                         R16 6
      159 LOADK                            R17 K30 ["Frame"]
      160 NEWTABLE                         R18 4 0
      162 MOVE                             R19 R11
      163 CALL                             R19 0 1
      164 SETTABLEKS                       R19 R18 K31 ["ZIndex"]
      166 SETTABLEKS                       R4 R18 K32 ["ref"]
      168 GETUPVAL                         R19 1
      169 GETTABLEKS                       R19 R19 K24 ["Tag"]
      171 LOADK                            R20 K34 ["Explorer-UnderlaysRow-BackgroundOverlay Explorer-UnderlaysRow-Corners"]
      172 SETTABLE                         R20 R18 R19
      173 CALL                             R16 2 1
      174 SETTABLEKS                       R16 R15 K27 ["BackgroundOverlay"]
      176 GETUPVAL                         R16 6
      177 LOADK                            R17 K30 ["Frame"]
      178 NEWTABLE                         R18 4 0
      180 MOVE                             R19 R11
      181 CALL                             R19 0 1
      182 SETTABLEKS                       R19 R18 K31 ["ZIndex"]
      184 SETTABLEKS                       R5 R18 K32 ["ref"]
      186 GETUPVAL                         R19 1
      187 GETTABLEKS                       R19 R19 K24 ["Tag"]
      189 LOADK                            R20 K35 ["Explorer-UnderlaysRow-Border"]
      190 SETTABLE                         R20 R18 R19
      191 CALL                             R16 2 1
      192 SETTABLEKS                       R16 R15 K28 ["Border"]
      194 CALL                             R12 3 -1
      195 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Explorer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["Constants"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Util"]
       18 GETTABLEKS                       R3 R3 K8 ["Observable"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Parent"]
       25 GETTABLEKS                       R4 R4 K10 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["RpcTypes"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K6 ["Util"]
       37 GETTABLEKS                       R6 R6 K12 ["createNextOrder"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K5 [require]
       42 GETTABLEKS                       R7 R0 K6 ["Util"]
       44 GETTABLEKS                       R7 R7 K13 ["setVisibleExplorerNodeTags"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K5 [require]
       49 GETTABLEKS                       R8 R0 K14 ["Hooks"]
       51 GETTABLEKS                       R8 R8 K15 ["useBoxSelect"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K14 ["Hooks"]
       58 GETTABLEKS                       R9 R9 K16 ["useDragAndDrop"]
       60 CALL                             R8 1 1
       61 GETIMPORT                        R9 K5 [require]
       63 GETTABLEKS                       R10 R0 K17 ["Components"]
       65 GETTABLEKS                       R10 R10 K18 ["Underlays"]
       67 GETTABLEKS                       R10 R10 K19 ["useExplorerNodeClicking"]
       69 CALL                             R9 1 1
       70 GETIMPORT                        R10 K5 [require]
       72 GETTABLEKS                       R11 R0 K14 ["Hooks"]
       74 GETTABLEKS                       R11 R11 K20 ["useImperativeTagger"]
       76 CALL                             R10 1 1
       77 GETIMPORT                        R11 K5 [require]
       79 GETTABLEKS                       R12 R0 K14 ["Hooks"]
       81 GETTABLEKS                       R12 R12 K21 ["useVisibleExplorerNodeRange"]
       83 CALL                             R11 1 1
       84 GETTABLEKS                       R12 R3 K22 ["createElement"]
       86 DUPCLOSURE                       R13 K23 [PROTO_2]
       87 CAPTURE                          VAL R9
       88 CAPTURE                          VAL R3
       89 CAPTURE                          VAL R10
       90 CAPTURE                          VAL R6
       91 CAPTURE                          VAL R2
       92 CAPTURE                          VAL R5
       93 CAPTURE                          VAL R12
       94 CAPTURE                          VAL R1
       95 RETURN                           R13 1
