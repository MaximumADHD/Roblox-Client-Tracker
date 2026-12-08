PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ToggleCollidesWith"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["OnColHovered"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["Name"]
        7 LOADB                            R5 1
        8 CALL                             R2 3 0
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K2 ["OnRowHovered"]
       12 MOVE                             R3 R0
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K1 ["Name"]
       16 LOADB                            R5 1
       17 CALL                             R2 3 0
       18 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["OnColHovered"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["Name"]
        7 LOADB                            R5 0
        8 CALL                             R2 3 0
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K2 ["OnRowHovered"]
       12 MOVE                             R3 R0
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K1 ["Name"]
       16 LOADB                            R5 0
       17 CALL                             R2 3 0
       18 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["Style"]
        2 GETTABLEKS                       R2 R0 K0 ["Style"]
        4 GETTABLEKS                       R2 R2 K1 ["CollisionCheckbox"]
        6 GETTABLEKS                       R3 R0 K2 ["Group"]
        8 GETTABLEKS                       R4 R0 K3 ["OtherGroup"]
       10 GETTABLEKS                       R5 R3 K4 ["GetCollidesWith"]
       12 MOVE                             R6 R4
       13 CALL                             R5 1 1
       14 GETTABLEKS                       R8 R0 K6 ["RowIndex"]
       16 MODK                             R7 R8 K5 [2]
       17 JUMPIFNOTEQKN                    R7 K7 [1] ; [+4]
       19 GETTABLEKS                       R6 R2 K8 ["BackgroundOdd"]
       21 JUMP                             ; [+2]
       22 GETTABLEKS                       R6 R2 K9 ["BackgroundEven"]
       24 GETTABLEKS                       R7 R3 K10 ["Selected"]
       26 JUMPIFNOT                        R7 ; [+3]
       27 GETTABLEKS                       R6 R1 K11 ["TableEntrySelected"]
       29 JUMP                             ; [+8]
       30 GETTABLEKS                       R7 R0 K12 ["RowHovered"]
       32 GETTABLEKS                       R8 R3 K13 ["Name"]
       34 JUMPIFNOTEQ                      R7 R8 ; [+3]
       36 GETTABLEKS                       R6 R1 K14 ["TableEntryHover"]
       38 LOADNIL                          R7
       39 GETTABLEKS                       R8 R0 K15 ["ShouldShowCheckbox"]
       41 JUMPIFNOT                        R8 ; [+93]
       42 DUPTABLE                         R8 K18 [{"Padding", "Button"}]
       43 GETUPVAL                         R9 0
       44 GETTABLEKS                       R9 R9 K19 ["createElement"]
       46 LOADK                            R10 K20 ["UIPadding"]
       47 DUPTABLE                         R11 K25 [{"PaddingBottom", "PaddingTop", "PaddingLeft", "PaddingRight"}]
       48 GETIMPORT                        R12 K28 [UDim.new]
       50 LOADN                            R13 0
       51 LOADN                            R14 8
       52 CALL                             R12 2 1
       53 SETTABLEKS                       R12 R11 K21 ["PaddingBottom"]
       55 GETIMPORT                        R12 K28 [UDim.new]
       57 LOADN                            R13 0
       58 LOADN                            R14 8
       59 CALL                             R12 2 1
       60 SETTABLEKS                       R12 R11 K22 ["PaddingTop"]
       62 GETIMPORT                        R12 K28 [UDim.new]
       64 LOADN                            R13 0
       65 LOADN                            R14 8
       66 CALL                             R12 2 1
       67 SETTABLEKS                       R12 R11 K23 ["PaddingLeft"]
       69 GETIMPORT                        R12 K28 [UDim.new]
       71 LOADN                            R13 0
       72 LOADN                            R14 8
       73 CALL                             R12 2 1
       74 SETTABLEKS                       R12 R11 K24 ["PaddingRight"]
       76 CALL                             R9 2 1
       77 SETTABLEKS                       R9 R8 K16 ["Padding"]
       79 GETUPVAL                         R9 0
       80 GETTABLEKS                       R9 R9 K19 ["createElement"]
       82 LOADK                            R10 K29 ["ImageButton"]
       83 NEWTABLE                         R11 8 0
       85 JUMPIFNOT                        R5 ; [+3]
       86 GETTABLEKS                       R12 R2 K30 ["CheckboxCheckedImage"]
       88 JUMP                             ; [+2]
       89 GETTABLEKS                       R12 R2 K31 ["CheckboxUncheckedImage"]
       91 SETTABLEKS                       R12 R11 K32 ["Image"]
       93 GETIMPORT                        R12 K35 [UDim2.fromScale]
       95 LOADN                            R13 1
       96 LOADN                            R14 1
       97 CALL                             R12 2 1
       98 SETTABLEKS                       R12 R11 K36 ["Size"]
      100 GETIMPORT                        R12 K40 [Enum.SizeConstraint.RelativeYY]
      102 SETTABLEKS                       R12 R11 K38 ["SizeConstraint"]
      104 GETIMPORT                        R12 K42 [Vector2.new]
      106 LOADK                            R13 K43 [0.5]
      107 LOADK                            R14 K43 [0.5]
      108 CALL                             R12 2 1
      109 SETTABLEKS                       R12 R11 K44 ["AnchorPoint"]
      111 GETIMPORT                        R12 K35 [UDim2.fromScale]
      113 LOADK                            R13 K43 [0.5]
      114 LOADK                            R14 K43 [0.5]
      115 CALL                             R12 2 1
      116 SETTABLEKS                       R12 R11 K45 ["Position"]
      118 LOADN                            R12 1
      119 SETTABLEKS                       R12 R11 K46 ["BackgroundTransparency"]
      121 GETUPVAL                         R12 0
      122 GETTABLEKS                       R12 R12 K47 ["Event"]
      124 GETTABLEKS                       R12 R12 K48 ["Activated"]
      126 NEWCLOSURE                       R13 P0
      127 CAPTURE                          VAL R3
      128 CAPTURE                          VAL R4
      129 SETTABLE                         R13 R11 R12
      130 CALL                             R9 2 1
      131 SETTABLEKS                       R9 R8 K17 ["Button"]
      133 MOVE                             R7 R8
      134 JUMP                             ; [+37]
      135 DUPTABLE                         R8 K50 [{"Dash"}]
      136 GETUPVAL                         R9 0
      137 GETTABLEKS                       R9 R9 K19 ["createElement"]
      139 LOADK                            R10 K51 ["Frame"]
      140 DUPTABLE                         R11 K55 [{["Size"], ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["AnchorPoint"], ["Position"]}]
      141 GETIMPORT                        R12 K56 [UDim2.new]
      143 LOADK                            R13 K57 [0.25]
      144 LOADN                            R14 0
      145 LOADN                            R15 0
      146 LOADN                            R16 2
      147 CALL                             R12 4 1
      148 SETTABLEKS                       R12 R11 K36 ["Size"]
      150 GETTABLEKS                       R12 R2 K58 ["NoCheckboxPanelColor"]
      152 SETTABLEKS                       R12 R11 K54 ["BackgroundColor3"]
      154 GETIMPORT                        R12 K42 [Vector2.new]
      156 LOADK                            R13 K43 [0.5]
      157 LOADK                            R14 K43 [0.5]
      158 CALL                             R12 2 1
      159 SETTABLEKS                       R12 R11 K44 ["AnchorPoint"]
      161 GETIMPORT                        R12 K35 [UDim2.fromScale]
      163 LOADK                            R13 K43 [0.5]
      164 LOADK                            R14 K43 [0.5]
      165 CALL                             R12 2 1
      166 SETTABLEKS                       R12 R11 K45 ["Position"]
      168 CALL                             R9 2 1
      169 SETTABLEKS                       R9 R8 K49 ["Dash"]
      171 MOVE                             R7 R8
      172 GETUPVAL                         R8 0
      173 GETTABLEKS                       R8 R8 K19 ["createElement"]
      175 LOADK                            R9 K51 ["Frame"]
      176 NEWTABLE                         R10 8 0
      178 GETTABLEKS                       R11 R0 K59 ["LayoutOrder"]
      180 SETTABLEKS                       R11 R10 K59 ["LayoutOrder"]
      182 GETUPVAL                         R11 1
      183 GETTABLEKS                       R11 R11 K60 ["GridCellSize"]
      185 SETTABLEKS                       R11 R10 K36 ["Size"]
      187 LOADN                            R11 1
      188 SETTABLEKS                       R11 R10 K52 ["BorderSizePixel"]
      190 GETTABLEKS                       R11 R2 K61 ["Border"]
      192 SETTABLEKS                       R11 R10 K62 ["BorderColor3"]
      194 SETTABLEKS                       R6 R10 K54 ["BackgroundColor3"]
      196 GETUPVAL                         R11 0
      197 GETTABLEKS                       R11 R11 K47 ["Event"]
      199 GETTABLEKS                       R11 R11 K63 ["MouseEnter"]
      201 NEWCLOSURE                       R12 P1
      202 CAPTURE                          VAL R0
      203 CAPTURE                          VAL R4
      204 CAPTURE                          VAL R3
      205 SETTABLE                         R12 R10 R11
      206 GETUPVAL                         R11 0
      207 GETTABLEKS                       R11 R11 K47 ["Event"]
      209 GETTABLEKS                       R11 R11 K64 ["MouseLeave"]
      211 NEWCLOSURE                       R12 P2
      212 CAPTURE                          VAL R0
      213 CAPTURE                          VAL R4
      214 CAPTURE                          VAL R3
      215 SETTABLE                         R12 R10 R11
      216 MOVE                             R11 R7
      217 CALL                             R8 3 -1
      218 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETIMPORT                        R3 K1 [script]
       20 GETTABLEKS                       R3 R3 K2 ["Parent"]
       22 GETTABLEKS                       R3 R3 K2 ["Parent"]
       24 GETTABLEKS                       R3 R3 K7 ["Constants"]
       26 CALL                             R2 1 1
       27 DUPCLOSURE                       R3 K8 [PROTO_3]
       28 CAPTURE                          VAL R1
       29 CAPTURE                          VAL R2
       30 SETGLOBAL                        R3 K9 ["CollisonCheckbox"]
       32 GETGLOBAL                        R3 K9 ["CollisonCheckbox"]
       34 RETURN                           R3 1
