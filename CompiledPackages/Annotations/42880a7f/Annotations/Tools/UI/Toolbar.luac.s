PROTO_0:
        0 GETIMPORT                        R2 K2 [table.find]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K3 ["availableTools"]
        5 MOVE                             R4 R0
        6 CALL                             R2 2 1
        7 JUMPIFNOTEQKNIL                  R2 ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["Hooks"]
        7 GETTABLEKS                       R2 R2 K2 ["useTokens"]
        9 CALL                             R2 0 1
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          VAL R0
       12 GETUPVAL                         R4 2
       13 GETUPVAL                         R5 1
       14 GETTABLEKS                       R5 R5 K3 ["View"]
       16 DUPTABLE                         R6 K13 [{["Position"], ["ref"], ["Visible"], ["ZIndex"] = 4, ["testId"] = "AnnotationsToolbar", ["tag"] = "row align-y-center gap-xsmall anchor-bottom-center auto-xy padding-x-small padding-y-xsmall radius-large bg-surface-100"}]
       17 GETIMPORT                        R7 K16 [UDim2.new]
       19 LOADK                            R8 K17 [0.5]
       20 LOADN                            R9 0
       21 LOADN                            R10 1
       22 GETTABLEKS                       R12 R2 K18 ["Gap"]
       24 GETTABLEKS                       R12 R12 K19 ["Medium"]
       26 MINUS                            R11 R12
       27 CALL                             R7 4 1
       28 SETTABLEKS                       R7 R6 K4 ["Position"]
       30 GETTABLEKS                       R7 R0 K20 ["toolbarRef"]
       32 SETTABLEKS                       R7 R6 K5 ["ref"]
       34 GETTABLEKS                       R8 R0 K21 ["isVisible"]
       36 JUMPIFNOTEQKB                    R8 FALSE ; [+2]
       38 LOADB                            R7 0 +1
       39 LOADB                            R7 1
       40 SETTABLEKS                       R7 R6 K6 ["Visible"]
       42 DUPTABLE                         R7 K27 [{"Select", "Comment", "Draw", "Separator", "Notes"}]
       43 GETIMPORT                        R10 K30 [table.find]
       45 GETTABLEKS                       R11 R0 K31 ["availableTools"]
       47 LOADK                            R12 K32 ["select"]
       48 CALL                             R10 2 1
       49 JUMPIFNOTEQKNIL                  R10 ; [+2]
       51 LOADB                            R9 0 +1
       52 LOADB                            R9 1
       53 JUMPIFNOT                        R9 ; [+17]
       54 GETUPVAL                         R8 2
       55 GETUPVAL                         R9 3
       56 DUPTABLE                         R10 K36 [{"activeTool", "onToolChanged", "layoutOrder"}]
       57 GETTABLEKS                       R11 R0 K33 ["activeTool"]
       59 SETTABLEKS                       R11 R10 K33 ["activeTool"]
       61 GETTABLEKS                       R11 R0 K34 ["onToolChanged"]
       63 SETTABLEKS                       R11 R10 K34 ["onToolChanged"]
       65 MOVE                             R11 R1
       66 CALL                             R11 0 1
       67 SETTABLEKS                       R11 R10 K35 ["layoutOrder"]
       69 CALL                             R8 2 1
       70 JUMP                             ; [+1]
       71 LOADNIL                          R8
       72 SETTABLEKS                       R8 R7 K22 ["Select"]
       74 GETIMPORT                        R10 K30 [table.find]
       76 GETTABLEKS                       R11 R0 K31 ["availableTools"]
       78 LOADK                            R12 K37 ["comment"]
       79 CALL                             R10 2 1
       80 JUMPIFNOTEQKNIL                  R10 ; [+2]
       82 LOADB                            R9 0 +1
       83 LOADB                            R9 1
       84 JUMPIFNOT                        R9 ; [+17]
       85 GETUPVAL                         R8 2
       86 GETUPVAL                         R9 4
       87 DUPTABLE                         R10 K36 [{"activeTool", "onToolChanged", "layoutOrder"}]
       88 GETTABLEKS                       R11 R0 K33 ["activeTool"]
       90 SETTABLEKS                       R11 R10 K33 ["activeTool"]
       92 GETTABLEKS                       R11 R0 K34 ["onToolChanged"]
       94 SETTABLEKS                       R11 R10 K34 ["onToolChanged"]
       96 MOVE                             R11 R1
       97 CALL                             R11 0 1
       98 SETTABLEKS                       R11 R10 K35 ["layoutOrder"]
      100 CALL                             R8 2 1
      101 JUMP                             ; [+1]
      102 LOADNIL                          R8
      103 SETTABLEKS                       R8 R7 K23 ["Comment"]
      105 GETIMPORT                        R10 K30 [table.find]
      107 GETTABLEKS                       R11 R0 K31 ["availableTools"]
      109 LOADK                            R12 K38 ["draw"]
      110 CALL                             R10 2 1
      111 JUMPIFNOTEQKNIL                  R10 ; [+2]
      113 LOADB                            R9 0 +1
      114 LOADB                            R9 1
      115 JUMPIFNOT                        R9 ; [+17]
      116 GETUPVAL                         R8 2
      117 GETUPVAL                         R9 5
      118 DUPTABLE                         R10 K36 [{"activeTool", "onToolChanged", "layoutOrder"}]
      119 GETTABLEKS                       R11 R0 K33 ["activeTool"]
      121 SETTABLEKS                       R11 R10 K33 ["activeTool"]
      123 GETTABLEKS                       R11 R0 K34 ["onToolChanged"]
      125 SETTABLEKS                       R11 R10 K34 ["onToolChanged"]
      127 MOVE                             R11 R1
      128 CALL                             R11 0 1
      129 SETTABLEKS                       R11 R10 K35 ["layoutOrder"]
      131 CALL                             R8 2 1
      132 JUMP                             ; [+1]
      133 LOADNIL                          R8
      134 SETTABLEKS                       R8 R7 K24 ["Draw"]
      136 GETUPVAL                         R8 2
      137 GETUPVAL                         R9 1
      138 GETTABLEKS                       R9 R9 K3 ["View"]
      140 DUPTABLE                         R10 K41 [{["tag"] = "size-0-600 auto-x", ["LayoutOrder"]}]
      141 MOVE                             R11 R1
      142 CALL                             R11 0 1
      143 SETTABLEKS                       R11 R10 K40 ["LayoutOrder"]
      145 DUPTABLE                         R11 K43 [{"Divider"}]
      146 GETUPVAL                         R12 2
      147 GETUPVAL                         R13 1
      148 GETTABLEKS                       R13 R13 K42 ["Divider"]
      150 DUPTABLE                         R14 K45 [{"orientation"}]
      151 GETUPVAL                         R15 1
      152 GETTABLEKS                       R15 R15 K46 ["Enums"]
      154 GETTABLEKS                       R15 R15 K47 ["Orientation"]
      156 GETTABLEKS                       R15 R15 K48 ["Vertical"]
      158 SETTABLEKS                       R15 R14 K44 ["orientation"]
      160 CALL                             R12 2 1
      161 SETTABLEKS                       R12 R11 K42 ["Divider"]
      163 CALL                             R8 3 1
      164 SETTABLEKS                       R8 R7 K25 ["Separator"]
      166 GETUPVAL                         R8 2
      167 GETUPVAL                         R9 1
      168 GETTABLEKS                       R9 R9 K3 ["View"]
      170 DUPTABLE                         R10 K50 [{["tag"] = "auto-xy", ["LayoutOrder"]}]
      171 MOVE                             R11 R1
      172 CALL                             R11 0 1
      173 SETTABLEKS                       R11 R10 K40 ["LayoutOrder"]
      175 DUPTABLE                         R11 K52 [{"Button"}]
      176 GETTABLEKS                       R12 R0 K53 ["notesButton"]
      178 SETTABLEKS                       R12 R11 K51 ["Button"]
      180 CALL                             R8 3 1
      181 SETTABLEKS                       R8 R7 K26 ["Notes"]
      183 CALL                             R4 3 -1
      184 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["React"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["ReactUtils"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R0 K10 ["Tools"]
       28 GETTABLEKS                       R6 R6 K11 ["Comment"]
       30 GETTABLEKS                       R6 R6 K12 ["UI"]
       32 GETTABLEKS                       R6 R6 K13 ["CommentTool"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K6 [require]
       37 GETTABLEKS                       R7 R0 K10 ["Tools"]
       39 GETTABLEKS                       R7 R7 K14 ["Selection"]
       41 GETTABLEKS                       R7 R7 K12 ["UI"]
       43 GETTABLEKS                       R7 R7 K15 ["SelectTool"]
       45 CALL                             R6 1 1
       46 GETIMPORT                        R7 K6 [require]
       48 GETTABLEKS                       R8 R0 K10 ["Tools"]
       50 GETTABLEKS                       R8 R8 K16 ["Draw"]
       52 GETTABLEKS                       R8 R8 K12 ["UI"]
       54 GETTABLEKS                       R8 R8 K17 ["DrawTool"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K6 [require]
       59 GETTABLEKS                       R9 R0 K10 ["Tools"]
       61 GETTABLEKS                       R9 R9 K18 ["Types"]
       63 CALL                             R8 1 1
       64 GETTABLEKS                       R9 R3 K19 ["createElement"]
       66 DUPCLOSURE                       R10 K20 [PROTO_1]
       67 CAPTURE                          VAL R4
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R9
       70 CAPTURE                          VAL R6
       71 CAPTURE                          VAL R5
       72 CAPTURE                          VAL R7
       73 RETURN                           R10 1
