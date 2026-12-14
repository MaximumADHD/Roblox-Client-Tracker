PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setOverlayFocused"]
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setOverlayFocused"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["createNextOrder"]
       10 CALL                             R2 0 1
       11 GETTABLEKS                       R3 R0 K3 ["Visible"]
       13 JUMPIFNOTEQKB                    R3 FALSE ; [+3]
       15 LOADNIL                          R3
       16 RETURN                           R3 1
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R3 R3 K4 ["createElement"]
       20 GETUPVAL                         R4 3
       21 DUPTABLE                         R5 K7 [{"LayoutOrder", "children"}]
       22 GETTABLEKS                       R6 R0 K5 ["LayoutOrder"]
       24 SETTABLEKS                       R6 R5 K5 ["LayoutOrder"]
       26 DUPTABLE                         R6 K10 [{"TextContainer", "Dropdown"}]
       27 GETUPVAL                         R7 0
       28 GETTABLEKS                       R7 R7 K4 ["createElement"]
       30 GETUPVAL                         R8 4
       31 DUPTABLE                         R9 K12 [{"Size", "LayoutOrder"}]
       32 GETIMPORT                        R10 K15 [UDim2.new]
       34 LOADN                            R11 1
       35 LOADN                            R12 -155
       36 LOADN                            R13 1
       37 LOADN                            R14 0
       38 CALL                             R10 4 1
       39 SETTABLEKS                       R10 R9 K11 ["Size"]
       41 MOVE                             R10 R2
       42 CALL                             R10 0 1
       43 SETTABLEKS                       R10 R9 K5 ["LayoutOrder"]
       45 DUPTABLE                         R10 K18 [{"VisualizationModeEntryTitle", "ToolTip"}]
       46 GETUPVAL                         R11 0
       47 GETTABLEKS                       R11 R11 K4 ["createElement"]
       49 GETUPVAL                         R12 5
       50 DUPTABLE                         R13 K21 [{"Text", "MatchIndexes"}]
       51 GETTABLEKS                       R14 R0 K19 ["Text"]
       53 SETTABLEKS                       R14 R13 K19 ["Text"]
       55 GETTABLEKS                       R14 R0 K20 ["MatchIndexes"]
       57 SETTABLEKS                       R14 R13 K20 ["MatchIndexes"]
       59 CALL                             R11 2 1
       60 SETTABLEKS                       R11 R10 K16 ["VisualizationModeEntryTitle"]
       62 GETTABLEKS                       R12 R0 K22 ["ToolTipText"]
       64 JUMPIFNOT                        R12 ; [+16]
       65 GETUPVAL                         R11 0
       66 GETTABLEKS                       R11 R11 K4 ["createElement"]
       68 GETUPVAL                         R12 6
       69 DUPTABLE                         R13 K24 [{"Text", "Enabled"}]
       70 GETTABLEKS                       R14 R0 K22 ["ToolTipText"]
       72 SETTABLEKS                       R14 R13 K19 ["Text"]
       74 GETTABLEKS                       R15 R1 K25 ["overlayFocused"]
       76 NOT                              R14 R15
       77 SETTABLEKS                       R14 R13 K23 ["Enabled"]
       79 CALL                             R11 2 1
       80 JUMP                             ; [+1]
       81 LOADNIL                          R11
       82 SETTABLEKS                       R11 R10 K17 ["ToolTip"]
       84 CALL                             R7 3 1
       85 SETTABLEKS                       R7 R6 K8 ["TextContainer"]
       87 GETUPVAL                         R7 0
       88 GETTABLEKS                       R7 R7 K4 ["createElement"]
       90 LOADK                            R8 K26 ["Frame"]
       91 DUPTABLE                         R9 K30 [{["Name"], ["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
       92 GETTABLEKS                       R10 R0 K27 ["Name"]
       94 SETTABLEKS                       R10 R9 K27 ["Name"]
       96 GETIMPORT                        R10 K32 [UDim2.fromOffset]
       98 LOADN                            R11 145
       99 LOADN                            R12 26
      100 CALL                             R10 2 1
      101 SETTABLEKS                       R10 R9 K11 ["Size"]
      103 MOVE                             R10 R2
      104 CALL                             R10 0 1
      105 SETTABLEKS                       R10 R9 K5 ["LayoutOrder"]
      107 DUPTABLE                         R10 K34 [{"SelectInput"}]
      108 GETUPVAL                         R11 0
      109 GETTABLEKS                       R11 R11 K4 ["createElement"]
      111 GETUPVAL                         R12 7
      112 DUPTABLE                         R13 K42 [{"Items", "OnItemActivated", "OnMouseEnter", "OnMouseLeave", "TextTruncate", "Focus", "SelectedIndex", "Size"}]
      113 GETTABLEKS                       R14 R0 K35 ["Items"]
      115 SETTABLEKS                       R14 R13 K35 ["Items"]
      117 GETTABLEKS                       R14 R0 K36 ["OnItemActivated"]
      119 SETTABLEKS                       R14 R13 K36 ["OnItemActivated"]
      121 NEWCLOSURE                       R14 P0
      122 CAPTURE                          VAL R1
      123 SETTABLEKS                       R14 R13 K37 ["OnMouseEnter"]
      125 NEWCLOSURE                       R14 P1
      126 CAPTURE                          VAL R1
      127 SETTABLEKS                       R14 R13 K38 ["OnMouseLeave"]
      129 GETIMPORT                        R14 K45 [Enum.TextTruncate.AtEnd]
      131 SETTABLEKS                       R14 R13 K39 ["TextTruncate"]
      133 GETTABLEKS                       R14 R0 K40 ["Focus"]
      135 SETTABLEKS                       R14 R13 K40 ["Focus"]
      137 GETTABLEKS                       R14 R0 K41 ["SelectedIndex"]
      139 SETTABLEKS                       R14 R13 K41 ["SelectedIndex"]
      141 GETIMPORT                        R14 K32 [UDim2.fromOffset]
      143 LOADN                            R15 145
      144 LOADN                            R16 26
      145 CALL                             R14 2 1
      146 SETTABLEKS                       R14 R13 K11 ["Size"]
      148 CALL                             R11 2 1
      149 SETTABLEKS                       R11 R10 K33 ["SelectInput"]
      151 CALL                             R7 3 1
      152 SETTABLEKS                       R7 R6 K9 ["Dropdown"]
      154 SETTABLEKS                       R6 R5 K6 ["children"]
      156 CALL                             R3 2 -1
      157 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["VisualizationModes"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Components"]
       20 GETTABLEKS                       R3 R3 K10 ["HighlightTextLabel"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Contexts"]
       29 GETTABLEKS                       R4 R4 K12 ["OverlayMenuFocusedContext"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Packages"]
       36 GETTABLEKS                       R5 R5 K13 ["React"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K6 ["Packages"]
       43 GETTABLEKS                       R6 R6 K14 ["ReactUtils"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K8 ["Src"]
       50 GETTABLEKS                       R7 R7 K9 ["Components"]
       52 GETTABLEKS                       R7 R7 K15 ["VisualizationModeSubEntry"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K8 ["Src"]
       59 GETTABLEKS                       R8 R8 K16 ["Types"]
       61 CALL                             R7 1 1
       62 GETTABLEKS                       R8 R1 K17 ["UI"]
       64 GETTABLEKS                       R9 R8 K18 ["Pane"]
       66 GETTABLEKS                       R10 R8 K19 ["SelectInput"]
       68 GETTABLEKS                       R11 R8 K20 ["Tooltip"]
       70 DUPCLOSURE                       R12 K21 [PROTO_2]
       71 CAPTURE                          VAL R4
       72 CAPTURE                          VAL R3
       73 CAPTURE                          VAL R5
       74 CAPTURE                          VAL R6
       75 CAPTURE                          VAL R9
       76 CAPTURE                          VAL R2
       77 CAPTURE                          VAL R11
       78 CAPTURE                          VAL R10
       79 RETURN                           R12 1
