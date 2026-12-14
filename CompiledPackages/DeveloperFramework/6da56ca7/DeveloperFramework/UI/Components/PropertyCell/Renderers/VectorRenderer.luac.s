PROTO_0:
        0 FASTCALL1                        TONUMBER R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [tonumber]
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 JUMPIFNOT                        R2 ; [+5]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["GetChildren"]
       10 JUMPIFNOT                        R2 ; [+1]
       11 MOVE                             R1 R0
       12 GETUPVAL                         R3 2
       13 GETUPVAL                         R4 3
       14 GETTABLE                         R2 R3 R4
       15 JUMPIFEQ                         R2 R1 ; [+15]
       17 GETUPVAL                         R2 4
       18 GETUPVAL                         R3 2
       19 CALL                             R2 1 1
       20 GETUPVAL                         R3 3
       21 SETTABLE                         R1 R2 R3
       22 GETUPVAL                         R3 5
       23 GETTABLEKS                       R3 R3 K3 ["OnChanged"]
       25 GETUPVAL                         R4 1
       26 GETTABLEKS                       R4 R4 K4 ["GetValue"]
       28 MOVE                             R5 R2
       29 CALL                             R4 1 -1
       30 CALL                             R3 -1 0
       31 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["Schema"]
        2 NEWTABLE                         R2 0 0
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["new"]
        7 CALL                             R3 0 1
        8 GETTABLEKS                       R4 R1 K2 ["GetComponents"]
       10 GETTABLEKS                       R5 R0 K3 ["Value"]
       12 CALL                             R4 1 1
       13 GETTABLEKS                       R5 R1 K4 ["Layout"]
       15 JUMPIF                           R5 ; [+2]
       16 GETIMPORT                        R5 K8 [Enum.FillDirection.Horizontal]
       18 GETTABLEKS                       R6 R0 K9 ["HasError"]
       20 LOADNIL                          R7
       21 GETTABLEKS                       R10 R1 K10 ["Components"]
       23 LENGTH                           R9 R10
       24 JUMPIFEQKN                       R9 K11 [1] ; [+2]
       26 LOADB                            R8 0 +1
       27 LOADB                            R8 1
       28 LOADN                            R9 0
       29 GETTABLEKS                       R10 R1 K10 ["Components"]
       31 LOADNIL                          R11
       32 LOADNIL                          R12
       33 FORGPREP                         R10
       34 JUMPIFEQKS                       R14 K12 [""] ; [+23]
       36 GETUPVAL                         R15 1
       37 MOVE                             R17 R14
       38 LOADN                            R18 14
       39 GETIMPORT                        R19 K15 [Enum.Font.SourceSans]
       41 GETIMPORT                        R20 K17 [Vector2.new]
       43 LOADN                            R21 1
       44 LOADN                            R22 1
       45 CALL                             R20 2 -1
       46 NAMECALL                         R15 R15 K18 ["GetTextSize"]
       48 CALL                             R15 -1 1
       49 GETTABLEKS                       R18 R15 K19 ["X"]
       51 FASTCALL2                        MATH_MAX R9 R18 ; [+4]
       53 MOVE                             R17 R9
       54 GETIMPORT                        R16 K22 [math.max]
       56 CALL                             R16 2 1
       57 MOVE                             R9 R16
       58 FORGLOOP                         R10 2 ; [-25]
       60 JUMPIFNOT                        R8 ; [+7]
       61 GETIMPORT                        R10 K25 [UDim2.fromScale]
       63 LOADN                            R11 1
       64 LOADN                            R12 1
       65 CALL                             R10 2 1
       66 MOVE                             R7 R10
       67 JUMP                             ; [+20]
       68 GETIMPORT                        R10 K27 [Enum.FillDirection.Vertical]
       70 JUMPIFNOTEQ                      R5 R10 ; [+11]
       72 GETIMPORT                        R10 K28 [UDim2.new]
       74 LOADN                            R11 1
       75 MINUS                            R13 R9
       76 SUBK                             R12 R13 K29 [5]
       77 LOADN                            R13 0
       78 LOADN                            R14 24
       79 CALL                             R10 4 1
       80 MOVE                             R7 R10
       81 JUMP                             ; [+6]
       82 GETIMPORT                        R10 K31 [UDim2.fromOffset]
       84 LOADN                            R11 54
       85 LOADN                            R12 24
       86 CALL                             R10 2 1
       87 MOVE                             R7 R10
       88 GETIMPORT                        R10 K33 [ipairs]
       90 GETTABLEKS                       R11 R1 K10 ["Components"]
       92 CALL                             R10 1 3
       93 FORGPREP_INEXT                   R10
       94 LOADNIL                          R15
       95 JUMPIFEQKS                       R14 K12 [""] ; [+39]
       97 GETUPVAL                         R16 2
       98 GETTABLEKS                       R16 R16 K34 ["createElement"]
      100 GETUPVAL                         R17 3
      101 DUPTABLE                         R18 K41 [{["AutomaticSize"], ["LayoutOrder"], ["Size"], ["Style"] = "Label", ["Text"]}]
      102 GETIMPORT                        R20 K27 [Enum.FillDirection.Vertical]
      104 JUMPIFNOTEQ                      R5 R20 ; [+4]
      106 GETIMPORT                        R19 K43 [Enum.AutomaticSize.Y]
      108 JUMP                             ; [+2]
      109 GETIMPORT                        R19 K45 [Enum.AutomaticSize.XY]
      111 SETTABLEKS                       R19 R18 K35 ["AutomaticSize"]
      113 NAMECALL                         R19 R3 K46 ["getNextOrder"]
      115 CALL                             R19 1 1
      116 SETTABLEKS                       R19 R18 K36 ["LayoutOrder"]
      118 GETIMPORT                        R20 K27 [Enum.FillDirection.Vertical]
      120 JUMPIFNOTEQ                      R5 R20 ; [+7]
      122 GETIMPORT                        R19 K31 [UDim2.fromOffset]
      124 MOVE                             R20 R9
      125 LOADN                            R21 0
      126 CALL                             R19 2 1
      127 JUMP                             ; [+1]
      128 LOADNIL                          R19
      129 SETTABLEKS                       R19 R18 K37 ["Size"]
      131 SETTABLEKS                       R14 R18 K40 ["Text"]
      133 CALL                             R16 2 1
      134 MOVE                             R15 R16
      135 LOADNIL                          R16
      136 JUMPIFNOT                        R8 ; [+5]
      137 GETTABLEKS                       R17 R1 K47 ["GetChildren"]
      139 JUMPIFNOT                        R17 ; [+2]
      140 GETTABLE                         R16 R4 R13
      141 JUMP                             ; [+16]
      142 GETTABLE                         R18 R4 R13
      143 FASTCALL1                        TYPEOF R18 ; [+2]
      144 GETIMPORT                        R17 K49 [typeof]
      146 CALL                             R17 1 1
      147 JUMPIFEQKS                       R17 K50 ["number"] ; [+3]
      149 GETTABLE                         R16 R4 R13
      150 JUMP                             ; [+7]
      151 GETUPVAL                         R17 4
      152 GETTABLE                         R18 R4 R13
      153 GETTABLEKS                       R20 R1 K52 ["Precision"]
      155 ORK                              R19 R20 K51 [2]
      156 CALL                             R17 2 1
      157 MOVE                             R16 R17
      158 GETUPVAL                         R17 2
      159 GETTABLEKS                       R17 R17 K34 ["createElement"]
      161 GETUPVAL                         R18 5
      162 GETUPVAL                         R19 6
      163 DUPTABLE                         R20 K55 [{"Disabled", "LayoutOrder", "OnFocusLost", "Size", "Text"}]
      164 GETTABLEKS                       R21 R0 K53 ["Disabled"]
      166 SETTABLEKS                       R21 R20 K53 ["Disabled"]
      168 NAMECALL                         R21 R3 K46 ["getNextOrder"]
      170 CALL                             R21 1 1
      171 SETTABLEKS                       R21 R20 K36 ["LayoutOrder"]
      173 NEWCLOSURE                       R21 P0
      174 CAPTURE                          VAL R8
      175 CAPTURE                          VAL R1
      176 CAPTURE                          VAL R4
      177 CAPTURE                          VAL R13
      178 CAPTURE                          UPVAL U7
      179 CAPTURE                          VAL R0
      180 SETTABLEKS                       R21 R20 K54 ["OnFocusLost"]
      182 SETTABLEKS                       R7 R20 K37 ["Size"]
      184 SETTABLEKS                       R16 R20 K40 ["Text"]
      186 GETUPVAL                         R22 8
      187 JUMPIFNOT                        R22 ; [+12]
      188 NEWTABLE                         R21 1 0
      190 GETUPVAL                         R22 9
      191 GETTABLEKS                       R22 R22 K56 ["Tag"]
      193 JUMPIFNOT                        R6 ; [+3]
      194 GETTABLEKS                       R23 R1 K57 ["ErrorStyle"]
      196 JUMP                             ; [+1]
      197 LOADNIL                          R23
      198 SETTABLE                         R23 R21 R22
      199 JUMP                             ; [+11]
      200 DUPTABLE                         R21 K59 [{"StyleModifier"}]
      201 GETTABLEKS                       R23 R0 K9 ["HasError"]
      203 JUMPIFNOT                        R23 ; [+4]
      204 GETUPVAL                         R22 10
      205 GETTABLEKS                       R22 R22 K60 ["Error"]
      207 JUMP                             ; [+1]
      208 LOADNIL                          R22
      209 SETTABLEKS                       R22 R21 K58 ["StyleModifier"]
      211 CALL                             R19 2 -1
      212 CALL                             R17 -1 1
      213 GETIMPORT                        R18 K27 [Enum.FillDirection.Vertical]
      215 JUMPIFNOTEQ                      R5 R18 ; [+39]
      217 MOVE                             R19 R13
      218 LOADK                            R20 K61 [" combined"]
      219 CONCAT                           R18 R19 R20
      220 GETUPVAL                         R19 2
      221 GETTABLEKS                       R19 R19 K34 ["createElement"]
      223 GETUPVAL                         R20 11
      224 DUPTABLE                         R21 K63 [{["AutomaticSize"], ["LayoutOrder"], ["Layout"], ["Size"], ["Spacing"] = 5}]
      225 GETIMPORT                        R22 K64 [Enum.AutomaticSize.X]
      227 SETTABLEKS                       R22 R21 K35 ["AutomaticSize"]
      229 NAMECALL                         R22 R3 K46 ["getNextOrder"]
      231 CALL                             R22 1 1
      232 SETTABLEKS                       R22 R21 K36 ["LayoutOrder"]
      234 GETIMPORT                        R22 K8 [Enum.FillDirection.Horizontal]
      236 SETTABLEKS                       R22 R21 K4 ["Layout"]
      238 GETIMPORT                        R22 K28 [UDim2.new]
      240 LOADN                            R23 1
      241 LOADN                            R24 0
      242 LOADN                            R25 0
      243 LOADN                            R26 24
      244 CALL                             R22 4 1
      245 SETTABLEKS                       R22 R21 K37 ["Size"]
      247 DUPTABLE                         R22 K66 [{"Label", "Input"}]
      248 SETTABLEKS                       R15 R22 K39 ["Label"]
      250 SETTABLEKS                       R17 R22 K65 ["Input"]
      252 CALL                             R19 3 1
      253 SETTABLE                         R19 R2 R18
      254 JUMP                             ; [+8]
      255 MOVE                             R19 R13
      256 LOADK                            R20 K67 [" label"]
      257 CONCAT                           R18 R19 R20
      258 SETTABLE                         R15 R2 R18
      259 MOVE                             R19 R13
      260 LOADK                            R20 K68 [" input"]
      261 CONCAT                           R18 R19 R20
      262 SETTABLE                         R17 R2 R18
      263 FORGLOOP                         R10 2 [inext] ; [-170]
      265 GETUPVAL                         R10 2
      266 GETTABLEKS                       R10 R10 K34 ["createElement"]
      268 GETUPVAL                         R11 11
      269 DUPTABLE                         R12 K70 [{["HorizontalAlignment"], ["Layout"], ["Spacing"] = 5}]
      270 GETIMPORT                        R13 K72 [Enum.HorizontalAlignment.Left]
      272 SETTABLEKS                       R13 R12 K69 ["HorizontalAlignment"]
      274 SETTABLEKS                       R5 R12 K4 ["Layout"]
      276 MOVE                             R13 R2
      277 CALL                             R10 3 -1
      278 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["TextService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["UI"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETTABLEKS                       R1 R1 K8 ["Parent"]
       15 GETIMPORT                        R2 K10 [require]
       17 GETTABLEKS                       R3 R1 K8 ["Parent"]
       19 GETTABLEKS                       R3 R3 K11 ["Roact"]
       21 CALL                             R2 1 1
       22 GETTABLEKS                       R3 R1 K12 ["Util"]
       24 GETIMPORT                        R4 K10 [require]
       26 GETTABLEKS                       R5 R3 K13 ["LayoutOrderIterator"]
       28 CALL                             R4 1 1
       29 GETIMPORT                        R5 K10 [require]
       31 GETTABLEKS                       R6 R3 K14 ["numberToString"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K10 [require]
       36 GETTABLEKS                       R7 R1 K8 ["Parent"]
       38 GETTABLEKS                       R7 R7 K15 ["Dash"]
       40 CALL                             R6 1 1
       41 GETTABLEKS                       R7 R6 K16 ["copy"]
       43 GETTABLEKS                       R8 R6 K17 ["join"]
       45 GETTABLEKS                       R10 R1 K8 ["Parent"]
       47 LOADK                            R12 K18 ["React"]
       48 NAMECALL                         R10 R10 K19 ["FindFirstChild"]
       50 CALL                             R10 2 1
       51 JUMPIFNOT                        R10 ; [+8]
       52 GETIMPORT                        R9 K10 [require]
       54 GETTABLEKS                       R10 R1 K8 ["Parent"]
       56 GETTABLEKS                       R10 R10 K18 ["React"]
       58 CALL                             R9 1 1
       59 JUMP                             ; [+1]
       60 LOADNIL                          R9
       61 GETIMPORT                        R10 K10 [require]
       63 GETTABLEKS                       R11 R1 K20 ["Styling"]
       65 GETTABLEKS                       R11 R11 K21 ["supportsStyleSheets"]
       67 CALL                             R10 1 1
       68 GETTABLEKS                       R11 R1 K6 ["UI"]
       70 GETTABLEKS                       R11 R11 K22 ["Components"]
       72 GETIMPORT                        R12 K10 [require]
       74 GETTABLEKS                       R13 R11 K23 ["Pane"]
       76 CALL                             R12 1 1
       77 GETIMPORT                        R13 K10 [require]
       79 GETTABLEKS                       R14 R1 K6 ["UI"]
       81 GETTABLEKS                       R14 R14 K22 ["Components"]
       83 GETTABLEKS                       R14 R14 K24 ["TextInput"]
       85 CALL                             R13 1 1
       86 GETIMPORT                        R14 K10 [require]
       88 GETTABLEKS                       R15 R11 K25 ["TextLabel"]
       90 CALL                             R14 1 1
       91 GETIMPORT                        R15 K10 [require]
       93 GETTABLEKS                       R16 R1 K12 ["Util"]
       95 GETTABLEKS                       R16 R16 K26 ["StyleModifier"]
       97 CALL                             R15 1 1
       98 GETIMPORT                        R16 K10 [require]
      100 GETIMPORT                        R17 K5 [script]
      102 GETTABLEKS                       R17 R17 K8 ["Parent"]
      104 GETTABLEKS                       R17 R17 K8 ["Parent"]
      106 GETTABLEKS                       R17 R17 K27 ["Types"]
      108 CALL                             R16 1 1
      109 DUPCLOSURE                       R17 K28 [PROTO_1]
      110 CAPTURE                          VAL R4
      111 CAPTURE                          VAL R0
      112 CAPTURE                          VAL R2
      113 CAPTURE                          VAL R14
      114 CAPTURE                          VAL R5
      115 CAPTURE                          VAL R13
      116 CAPTURE                          VAL R8
      117 CAPTURE                          VAL R7
      118 CAPTURE                          VAL R10
      119 CAPTURE                          VAL R9
      120 CAPTURE                          VAL R15
      121 CAPTURE                          VAL R12
      122 RETURN                           R17 1
