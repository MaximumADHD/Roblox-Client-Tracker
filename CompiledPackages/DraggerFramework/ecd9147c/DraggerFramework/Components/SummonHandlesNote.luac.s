PROTO_0:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R2 0 0
        3 NAMECALL                         R0 R0 K0 ["setState"]
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["DraggerContext"]
        4 GETTABLEKS                       R1 R1 K2 ["LocaleChangedSignal"]
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          VAL R0
        8 NAMECALL                         R1 R1 K3 ["Connect"]
       10 CALL                             R1 2 1
       11 SETTABLEKS                       R1 R0 K4 ["localeChangedConnection"]
       13 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 LOADK                            R2 K1 ["UIPadding"]
        4 DUPTABLE                         R3 K6 [{"PaddingBottom", "PaddingRight", "PaddingLeft", "PaddingTop"}]
        5 GETIMPORT                        R4 K9 [UDim.new]
        7 LOADN                            R5 0
        8 GETTABLEKS                       R6 R0 K10 ["Padding"]
       10 CALL                             R4 2 1
       11 SETTABLEKS                       R4 R3 K2 ["PaddingBottom"]
       13 GETIMPORT                        R4 K9 [UDim.new]
       15 LOADN                            R5 0
       16 GETTABLEKS                       R6 R0 K10 ["Padding"]
       18 CALL                             R4 2 1
       19 SETTABLEKS                       R4 R3 K3 ["PaddingRight"]
       21 GETIMPORT                        R4 K9 [UDim.new]
       23 LOADN                            R5 0
       24 GETTABLEKS                       R6 R0 K10 ["Padding"]
       26 CALL                             R4 2 1
       27 SETTABLEKS                       R4 R3 K4 ["PaddingLeft"]
       29 GETIMPORT                        R4 K9 [UDim.new]
       31 LOADN                            R5 0
       32 GETTABLEKS                       R6 R0 K10 ["Padding"]
       34 CALL                             R4 2 1
       35 SETTABLEKS                       R4 R3 K5 ["PaddingTop"]
       37 CALL                             R1 2 -1
       38 RETURN                           R1 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["InView"]
        4 JUMPIFNOT                        R2 ; [+1]
        5 RETURN                           R0 0
        6 GETTABLEKS                       R2 R1 K2 ["DraggerContext"]
        8 NAMECALL                         R2 R2 K3 ["getViewportSize"]
       10 CALL                             R2 1 1
       11 GETTABLEKS                       R3 R1 K2 ["DraggerContext"]
       13 GETIMPORT                        R5 K7 [Enum.StudioStyleGuideColor.Tooltip]
       15 NAMECALL                         R3 R3 K8 ["getThemeColor"]
       17 CALL                             R3 2 1
       18 GETTABLEKS                       R4 R1 K2 ["DraggerContext"]
       20 GETIMPORT                        R6 K10 [Enum.StudioStyleGuideColor.Border]
       22 NAMECALL                         R4 R4 K8 ["getThemeColor"]
       24 CALL                             R4 2 1
       25 GETTABLEKS                       R5 R1 K2 ["DraggerContext"]
       27 GETIMPORT                        R7 K12 [Enum.StudioStyleGuideColor.MainText]
       29 NAMECALL                         R5 R5 K8 ["getThemeColor"]
       31 CALL                             R5 2 1
       32 GETTABLEKS                       R6 R1 K2 ["DraggerContext"]
       34 GETIMPORT                        R8 K14 [Enum.StudioStyleGuideColor.DimmedText]
       36 NAMECALL                         R6 R6 K8 ["getThemeColor"]
       38 CALL                             R6 2 1
       39 GETUPVAL                         R7 0
       40 GETTABLEKS                       R7 R7 K15 ["createElement"]
       42 GETUPVAL                         R8 0
       43 GETTABLEKS                       R8 R8 K16 ["Portal"]
       45 DUPTABLE                         R9 K18 [{"target"}]
       46 GETTABLEKS                       R10 R1 K2 ["DraggerContext"]
       48 NAMECALL                         R10 R10 K19 ["getGuiParent"]
       50 CALL                             R10 1 1
       51 SETTABLEKS                       R10 R9 K17 ["target"]
       53 DUPTABLE                         R10 K21 [{"SummonHandlesNoteGui"}]
       54 GETUPVAL                         R11 0
       55 GETTABLEKS                       R11 R11 K15 ["createElement"]
       57 LOADK                            R12 K22 ["ScreenGui"]
       58 NEWTABLE                         R13 0 0
       60 DUPTABLE                         R14 K24 [{"Frame"}]
       61 GETUPVAL                         R15 0
       62 GETTABLEKS                       R15 R15 K15 ["createElement"]
       64 LOADK                            R16 K23 ["Frame"]
       65 DUPTABLE                         R17 K30 [{"AnchorPoint", "AutomaticSize", "BackgroundColor3", "BorderColor3", "Position"}]
       66 GETIMPORT                        R18 K33 [Vector2.new]
       68 LOADK                            R19 K34 [0.5]
       69 LOADN                            R20 0
       70 CALL                             R18 2 1
       71 SETTABLEKS                       R18 R17 K25 ["AnchorPoint"]
       73 GETIMPORT                        R18 K36 [Enum.AutomaticSize.XY]
       75 SETTABLEKS                       R18 R17 K26 ["AutomaticSize"]
       77 SETTABLEKS                       R3 R17 K27 ["BackgroundColor3"]
       79 SETTABLEKS                       R4 R17 K28 ["BorderColor3"]
       81 GETIMPORT                        R18 K39 [UDim2.fromOffset]
       83 GETTABLEKS                       R20 R2 K41 ["X"]
       85 DIVK                             R19 R20 K40 [2]
       86 LOADN                            R20 2
       87 CALL                             R18 2 1
       88 SETTABLEKS                       R18 R17 K29 ["Position"]
       90 DUPTABLE                         R18 K46 [{"Padding", "Layout", "Tab", "Text"}]
       91 GETUPVAL                         R19 0
       92 GETTABLEKS                       R19 R19 K15 ["createElement"]
       94 GETGLOBAL                        R20 K47 ["SimplePadding"]
       96 DUPTABLE                         R21 K49 [{["Padding"] = 3}]
       97 CALL                             R19 2 1
       98 SETTABLEKS                       R19 R18 K42 ["Padding"]
      100 GETUPVAL                         R19 0
      101 GETTABLEKS                       R19 R19 K15 ["createElement"]
      103 LOADK                            R20 K50 ["UIListLayout"]
      104 DUPTABLE                         R21 K53 [{"FillDirection", "SortOrder", "Padding"}]
      105 GETIMPORT                        R22 K55 [Enum.FillDirection.Horizontal]
      107 SETTABLEKS                       R22 R21 K51 ["FillDirection"]
      109 GETIMPORT                        R22 K57 [Enum.SortOrder.LayoutOrder]
      111 SETTABLEKS                       R22 R21 K52 ["SortOrder"]
      113 GETIMPORT                        R22 K59 [UDim.new]
      115 LOADN                            R23 0
      116 LOADN                            R24 3
      117 CALL                             R22 2 1
      118 SETTABLEKS                       R22 R21 K42 ["Padding"]
      120 CALL                             R19 2 1
      121 SETTABLEKS                       R19 R18 K43 ["Layout"]
      123 GETUPVAL                         R19 0
      124 GETTABLEKS                       R19 R19 K15 ["createElement"]
      126 LOADK                            R20 K60 ["TextLabel"]
      127 DUPTABLE                         R21 K63 [{["Text"], ["TextColor3"], ["BackgroundColor3"], ["AutomaticSize"], ["LayoutOrder"] = 1}]
      128 GETTABLEKS                       R22 R1 K2 ["DraggerContext"]
      130 LOADK                            R24 K64 ["SummonPivot"]
      131 LOADK                            R25 K65 ["TabText"]
      132 NAMECALL                         R22 R22 K66 ["getText"]
      134 CALL                             R22 3 1
      135 SETTABLEKS                       R22 R21 K45 ["Text"]
      137 SETTABLEKS                       R5 R21 K61 ["TextColor3"]
      139 SETTABLEKS                       R6 R21 K27 ["BackgroundColor3"]
      141 GETIMPORT                        R22 K36 [Enum.AutomaticSize.XY]
      143 SETTABLEKS                       R22 R21 K26 ["AutomaticSize"]
      145 DUPTABLE                         R22 K68 [{"Padding", "Corner"}]
      146 GETUPVAL                         R23 0
      147 GETTABLEKS                       R23 R23 K15 ["createElement"]
      149 GETGLOBAL                        R24 K47 ["SimplePadding"]
      151 DUPTABLE                         R25 K69 [{["Padding"] = 2}]
      152 CALL                             R23 2 1
      153 SETTABLEKS                       R23 R22 K42 ["Padding"]
      155 GETUPVAL                         R23 0
      156 GETTABLEKS                       R23 R23 K15 ["createElement"]
      158 LOADK                            R24 K70 ["UICorner"]
      159 DUPTABLE                         R25 K72 [{"CornerRadius"}]
      160 GETIMPORT                        R26 K59 [UDim.new]
      162 LOADN                            R27 0
      163 LOADN                            R28 4
      164 CALL                             R26 2 1
      165 SETTABLEKS                       R26 R25 K71 ["CornerRadius"]
      167 CALL                             R23 2 1
      168 SETTABLEKS                       R23 R22 K67 ["Corner"]
      170 CALL                             R19 3 1
      171 SETTABLEKS                       R19 R18 K44 ["Tab"]
      173 GETUPVAL                         R19 0
      174 GETTABLEKS                       R19 R19 K15 ["createElement"]
      176 LOADK                            R20 K60 ["TextLabel"]
      177 DUPTABLE                         R21 K74 [{["Text"], ["TextColor3"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2}]
      178 GETTABLEKS                       R22 R1 K2 ["DraggerContext"]
      180 LOADK                            R24 K64 ["SummonPivot"]
      181 LOADK                            R25 K75 ["SummonText"]
      182 NAMECALL                         R22 R22 K66 ["getText"]
      184 CALL                             R22 3 1
      185 SETTABLEKS                       R22 R21 K45 ["Text"]
      187 SETTABLEKS                       R5 R21 K61 ["TextColor3"]
      189 GETIMPORT                        R22 K36 [Enum.AutomaticSize.XY]
      191 SETTABLEKS                       R22 R21 K26 ["AutomaticSize"]
      193 DUPTABLE                         R22 K76 [{"Padding"}]
      194 GETUPVAL                         R23 0
      195 GETTABLEKS                       R23 R23 K15 ["createElement"]
      197 GETGLOBAL                        R24 K47 ["SimplePadding"]
      199 DUPTABLE                         R25 K69 [{["Padding"] = 2}]
      200 CALL                             R23 2 1
      201 SETTABLEKS                       R23 R22 K42 ["Padding"]
      203 CALL                             R19 3 1
      204 SETTABLEKS                       R19 R18 K45 ["Text"]
      206 CALL                             R15 3 1
      207 SETTABLEKS                       R15 R14 K23 ["Frame"]
      209 CALL                             R11 3 1
      210 SETTABLEKS                       R11 R10 K20 ["SummonHandlesNoteGui"]
      212 CALL                             R7 3 -1
      213 RETURN                           R7 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["localeChangedConnection"]
        2 NAMECALL                         R1 R1 K1 ["Disconnect"]
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K2 ["Parent"]
       11 GETTABLEKS                       R2 R2 K5 ["Roact"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K6 ["PureComponent"]
       16 LOADK                            R4 K7 ["SummonHandlesNote"]
       17 NAMECALL                         R2 R2 K8 ["extend"]
       19 CALL                             R2 2 1
       20 DUPCLOSURE                       R3 K9 [PROTO_1]
       21 SETTABLEKS                       R3 R2 K10 ["didMount"]
       23 DUPCLOSURE                       R3 K11 [PROTO_2]
       24 CAPTURE                          VAL R1
       25 SETGLOBAL                        R3 K12 ["SimplePadding"]
       27 DUPCLOSURE                       R3 K13 [PROTO_3]
       28 CAPTURE                          VAL R1
       29 SETTABLEKS                       R3 R2 K14 ["render"]
       31 DUPCLOSURE                       R3 K15 [PROTO_4]
       32 SETTABLEKS                       R3 R2 K16 ["willUnmount"]
       34 RETURN                           R2 1
