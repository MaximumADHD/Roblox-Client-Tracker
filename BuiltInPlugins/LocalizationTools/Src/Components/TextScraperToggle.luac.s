PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Link"]
        4 NAMECALL                         R0 R0 K1 ["OpenBrowserWindow"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["LayoutOrder"]
        6 GETTABLEKS                       R4 R1 K3 ["LabelText"]
        8 GETTABLEKS                       R5 R1 K4 ["LinkText"]
       10 GETTABLEKS                       R7 R1 K5 ["Active"]
       12 JUMPIFNOT                        R7 ; [+3]
       13 GETTABLEKS                       R6 R1 K6 ["OnButtonClick"]
       15 JUMPIF                           R6 ; [+1]
       16 DUPCLOSURE                       R6 K7 [PROTO_1]
       17 GETTABLEKS                       R7 R1 K8 ["Enabled"]
       19 GETUPVAL                         R8 0
       20 GETTABLEKS                       R8 R8 K9 ["createElement"]
       22 LOADK                            R9 K10 ["Frame"]
       23 DUPTABLE                         R10 K14 [{["BackgroundTransparency"] = 1, ["LayoutOrder"], ["Size"]}]
       24 SETTABLEKS                       R3 R10 K2 ["LayoutOrder"]
       26 GETIMPORT                        R11 K17 [UDim2.fromOffset]
       28 LOADN                            R12 0
       29 GETTABLEKS                       R13 R2 K18 ["Height"]
       31 CALL                             R11 2 1
       32 SETTABLEKS                       R11 R10 K13 ["Size"]
       34 DUPTABLE                         R11 K22 [{"Layout", "Label", "LinkTextFrame"}]
       35 GETUPVAL                         R12 0
       36 GETTABLEKS                       R12 R12 K9 ["createElement"]
       38 LOADK                            R13 K23 ["UIListLayout"]
       39 DUPTABLE                         R14 K26 [{"SortOrder", "FillDirection"}]
       40 GETIMPORT                        R15 K28 [Enum.SortOrder.LayoutOrder]
       42 SETTABLEKS                       R15 R14 K24 ["SortOrder"]
       44 GETIMPORT                        R15 K30 [Enum.FillDirection.Vertical]
       46 SETTABLEKS                       R15 R14 K25 ["FillDirection"]
       48 CALL                             R12 2 1
       49 SETTABLEKS                       R12 R11 K19 ["Layout"]
       51 GETUPVAL                         R12 0
       52 GETTABLEKS                       R12 R12 K9 ["createElement"]
       54 GETUPVAL                         R13 1
       55 DUPTABLE                         R14 K35 [{["LayoutOrder"] = 1, ["Size"], ["Text"], ["TextXAlignment"], ["TextWrapped"] = True}]
       56 GETIMPORT                        R15 K37 [UDim2.new]
       58 LOADN                            R16 0
       59 GETTABLEKS                       R17 R2 K38 ["LabelWidth"]
       61 LOADN                            R18 1
       62 LOADN                            R19 0
       63 CALL                             R15 4 1
       64 SETTABLEKS                       R15 R14 K13 ["Size"]
       66 SETTABLEKS                       R4 R14 K31 ["Text"]
       68 GETIMPORT                        R15 K40 [Enum.TextXAlignment.Left]
       70 SETTABLEKS                       R15 R14 K32 ["TextXAlignment"]
       72 CALL                             R12 2 1
       73 SETTABLEKS                       R12 R11 K20 ["Label"]
       75 GETUPVAL                         R12 0
       76 GETTABLEKS                       R12 R12 K9 ["createElement"]
       78 LOADK                            R13 K10 ["Frame"]
       79 DUPTABLE                         R14 K42 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 3, ["Size"]}]
       80 GETIMPORT                        R15 K37 [UDim2.new]
       82 LOADN                            R16 1
       83 LOADN                            R17 0
       84 LOADN                            R18 0
       85 GETTABLEKS                       R19 R2 K43 ["LinkTextHeight"]
       87 CALL                             R15 4 1
       88 SETTABLEKS                       R15 R14 K13 ["Size"]
       90 DUPTABLE                         R15 K44 [{"LinkText"}]
       91 GETUPVAL                         R16 0
       92 GETTABLEKS                       R16 R16 K9 ["createElement"]
       94 GETUPVAL                         R17 2
       95 DUPTABLE                         R18 K48 [{"AnchorPoint", "Position", "OnClick", "Text"}]
       96 GETIMPORT                        R19 K50 [Vector2.new]
       98 LOADN                            R20 0
       99 LOADK                            R21 K51 [0.5]
      100 CALL                             R19 2 1
      101 SETTABLEKS                       R19 R18 K45 ["AnchorPoint"]
      103 GETIMPORT                        R19 K17 [UDim2.fromOffset]
      105 LOADN                            R20 0
      106 LOADN                            R21 10
      107 CALL                             R19 2 1
      108 SETTABLEKS                       R19 R18 K46 ["Position"]
      110 NEWCLOSURE                       R19 P1
      111 CAPTURE                          UPVAL U3
      112 CAPTURE                          VAL R1
      113 SETTABLEKS                       R19 R18 K47 ["OnClick"]
      115 SETTABLEKS                       R5 R18 K31 ["Text"]
      117 CALL                             R16 2 1
      118 SETTABLEKS                       R16 R15 K4 ["LinkText"]
      120 CALL                             R12 3 1
      121 SETTABLEKS                       R12 R11 K21 ["LinkTextFrame"]
      123 CALL                             R8 3 1
      124 GETUPVAL                         R9 0
      125 GETTABLEKS                       R9 R9 K9 ["createElement"]
      127 LOADK                            R10 K10 ["Frame"]
      128 DUPTABLE                         R11 K14 [{["BackgroundTransparency"] = 1, ["LayoutOrder"], ["Size"]}]
      129 SETTABLEKS                       R3 R11 K2 ["LayoutOrder"]
      131 GETIMPORT                        R12 K17 [UDim2.fromOffset]
      133 LOADN                            R13 0
      134 GETTABLEKS                       R14 R2 K18 ["Height"]
      136 CALL                             R12 2 1
      137 SETTABLEKS                       R12 R11 K13 ["Size"]
      139 DUPTABLE                         R12 K54 [{"Layout", "TextContainer", "ButtonContainer"}]
      140 GETUPVAL                         R13 0
      141 GETTABLEKS                       R13 R13 K9 ["createElement"]
      143 LOADK                            R14 K23 ["UIListLayout"]
      144 DUPTABLE                         R15 K26 [{"SortOrder", "FillDirection"}]
      145 GETIMPORT                        R16 K28 [Enum.SortOrder.LayoutOrder]
      147 SETTABLEKS                       R16 R15 K24 ["SortOrder"]
      149 GETIMPORT                        R16 K56 [Enum.FillDirection.Horizontal]
      151 SETTABLEKS                       R16 R15 K25 ["FillDirection"]
      153 CALL                             R13 2 1
      154 SETTABLEKS                       R13 R12 K19 ["Layout"]
      156 SETTABLEKS                       R8 R12 K52 ["TextContainer"]
      158 GETUPVAL                         R13 0
      159 GETTABLEKS                       R13 R13 K9 ["createElement"]
      161 LOADK                            R14 K10 ["Frame"]
      162 DUPTABLE                         R15 K58 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2, ["Size"]}]
      163 GETIMPORT                        R16 K37 [UDim2.new]
      165 LOADN                            R17 0
      166 GETTABLEKS                       R18 R2 K59 ["ButtonWidth"]
      168 LOADN                            R19 1
      169 LOADN                            R20 0
      170 CALL                             R16 4 1
      171 SETTABLEKS                       R16 R15 K13 ["Size"]
      173 DUPTABLE                         R16 K61 [{"Button"}]
      174 GETUPVAL                         R17 0
      175 GETTABLEKS                       R17 R17 K9 ["createElement"]
      177 GETUPVAL                         R18 4
      178 DUPTABLE                         R19 K63 [{"Selected", "OnClick", "Position", "Size"}]
      179 SETTABLEKS                       R7 R19 K62 ["Selected"]
      181 SETTABLEKS                       R6 R19 K47 ["OnClick"]
      183 GETIMPORT                        R20 K37 [UDim2.new]
      185 LOADN                            R21 0
      186 LOADN                            R22 275
      187 LOADK                            R23 K64 [0.2]
      188 LOADN                            R24 0
      189 CALL                             R20 4 1
      190 SETTABLEKS                       R20 R19 K46 ["Position"]
      192 GETIMPORT                        R20 K37 [UDim2.new]
      194 LOADN                            R21 1
      195 LOADN                            R22 0
      196 LOADN                            R23 0
      197 GETTABLEKS                       R24 R2 K65 ["ButtonHeight"]
      199 CALL                             R20 4 1
      200 SETTABLEKS                       R20 R19 K13 ["Size"]
      202 NEWTABLE                         R20 0 1
      204 GETUPVAL                         R21 0
      205 GETTABLEKS                       R21 R21 K9 ["createElement"]
      207 GETUPVAL                         R22 5
      208 DUPTABLE                         R23 K68 [{["Cursor"] = "PointingHand"}]
      209 CALL                             R21 2 -1
      210 SETLIST                          R20 R21 -1 [1]
      212 CALL                             R17 3 1
      213 SETTABLEKS                       R17 R16 K60 ["Button"]
      215 CALL                             R13 3 1
      216 SETTABLEKS                       R13 R12 K53 ["ButtonContainer"]
      218 CALL                             R9 3 -1
      219 RETURN                           R9 -1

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
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K9 [game]
       25 LOADK                            R5 K10 ["GuiService"]
       26 NAMECALL                         R3 R3 K11 ["GetService"]
       28 CALL                             R3 2 1
       29 GETTABLEKS                       R4 R2 K12 ["ContextServices"]
       31 GETTABLEKS                       R5 R4 K13 ["withContext"]
       33 GETTABLEKS                       R6 R2 K14 ["UI"]
       35 GETTABLEKS                       R7 R6 K15 ["HoverArea"]
       37 GETTABLEKS                       R8 R6 K16 ["TextLabel"]
       39 GETTABLEKS                       R9 R6 K17 ["ToggleButton"]
       41 GETTABLEKS                       R10 R6 K18 ["LinkText"]
       43 GETTABLEKS                       R11 R1 K19 ["PureComponent"]
       45 LOADK                            R13 K20 ["TextScraperToggle"]
       46 NAMECALL                         R11 R11 K21 ["extend"]
       48 CALL                             R11 2 1
       49 DUPCLOSURE                       R12 K22 [PROTO_0]
       50 SETTABLEKS                       R12 R11 K23 ["init"]
       52 DUPCLOSURE                       R12 K24 [PROTO_3]
       53 CAPTURE                          VAL R1
       54 CAPTURE                          VAL R8
       55 CAPTURE                          VAL R10
       56 CAPTURE                          VAL R3
       57 CAPTURE                          VAL R9
       58 CAPTURE                          VAL R7
       59 SETTABLEKS                       R12 R11 K25 ["render"]
       61 MOVE                             R12 R5
       62 DUPTABLE                         R13 K27 [{"Stylizer"}]
       63 GETTABLEKS                       R14 R4 K26 ["Stylizer"]
       65 SETTABLEKS                       R14 R13 K26 ["Stylizer"]
       67 CALL                             R12 1 1
       68 MOVE                             R13 R11
       69 CALL                             R12 1 1
       70 MOVE                             R11 R12
       71 RETURN                           R11 1
