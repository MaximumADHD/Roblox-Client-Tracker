PROTO_0:
        0 LOADNIL                          R1
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["mock"]
        5 CALL                             R2 0 1
        6 MOVE                             R1 R2
        7 JUMP                             ; [+5]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K1 ["new"]
       11 CALL                             R2 0 1
       12 MOVE                             R1 R2
       13 GETUPVAL                         R4 1
       14 NAMECALL                         R2 R1 K2 ["extend"]
       16 CALL                             R2 2 -1
       17 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Framework"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K7 ["Style"]
       18 GETTABLEKS                       R3 R2 K8 ["Themes"]
       20 GETTABLEKS                       R3 R3 K9 ["StudioTheme"]
       22 DUPTABLE                         R4 K12 [{"MainGui", "WindspeedDisplay"}]
       23 DUPTABLE                         R5 K17 [{["BackgroundPane"], ["ViewportFrame"], ["CameraFOV"] = 70}]
       24 DUPTABLE                         R6 K26 [{["ZIndex"] = 0, ["Position"], ["Size"], ["Style"] = "CornerBox", ["BackgroundColor"], ["Transparency"] = 0.65}]
       25 GETIMPORT                        R7 K29 [UDim2.fromOffset]
       27 LOADN                            R8 -50
       28 LOADN                            R9 40
       29 CALL                             R7 2 1
       30 SETTABLEKS                       R7 R6 K20 ["Position"]
       32 GETIMPORT                        R7 K29 [UDim2.fromOffset]
       34 LOADN                            R8 210
       35 LOADN                            R9 120
       36 CALL                             R7 2 1
       37 SETTABLEKS                       R7 R6 K21 ["Size"]
       39 GETIMPORT                        R7 K32 [Color3.new]
       41 LOADK                            R8 K33 [0.4]
       42 LOADK                            R9 K33 [0.4]
       43 LOADK                            R10 K33 [0.4]
       44 CALL                             R7 3 1
       45 SETTABLEKS                       R7 R6 K23 ["BackgroundColor"]
       47 SETTABLEKS                       R6 R5 K13 ["BackgroundPane"]
       49 DUPTABLE                         R6 K34 [{"Size", "Position"}]
       50 GETIMPORT                        R7 K29 [UDim2.fromOffset]
       52 LOADN                            R8 180
       53 LOADN                            R9 160
       54 CALL                             R7 2 1
       55 SETTABLEKS                       R7 R6 K21 ["Size"]
       57 GETIMPORT                        R7 K29 [UDim2.fromOffset]
       59 LOADN                            R8 55
       60 LOADN                            R9 15
       61 CALL                             R7 2 1
       62 SETTABLEKS                       R7 R6 K20 ["Position"]
       64 SETTABLEKS                       R6 R5 K14 ["ViewportFrame"]
       66 SETTABLEKS                       R5 R4 K10 ["MainGui"]
       68 DUPTABLE                         R5 K52 [{["Size"], ["Position"], ["ArrowDown"] = "rbxasset://textures/WindControl/ArrowDown.png", ["ArrowUp"] = "rbxasset://textures/WindControl/ArrowUp.png", ["TextLabel"], ["Slider"], ["ButtonTextSize"] = 16, ["ButtonSize"], ["ButtonTransparency"] = 0.7, ["MinusButtonPosition"], ["BigMinusButtonPosition"], ["PlusButtonPosition"], ["BigPlusButtonPosition"], ["activeLabelColor"], ["inactiveLabelColor"]}]
       69 GETIMPORT                        R6 K29 [UDim2.fromOffset]
       71 LOADN                            R7 85
       72 LOADN                            R8 60
       73 CALL                             R6 2 1
       74 SETTABLEKS                       R6 R5 K21 ["Size"]
       76 GETIMPORT                        R6 K54 [UDim2.fromScale]
       78 LOADK                            R7 K55 [-0.2]
       79 LOADK                            R8 K56 [0.5]
       80 CALL                             R6 2 1
       81 SETTABLEKS                       R6 R5 K20 ["Position"]
       83 DUPTABLE                         R6 K57 [{"Size", "Position", "Style"}]
       84 GETIMPORT                        R7 K54 [UDim2.fromScale]
       86 LOADN                            R8 1
       87 LOADK                            R9 K56 [0.5]
       88 CALL                             R7 2 1
       89 SETTABLEKS                       R7 R6 K21 ["Size"]
       91 GETIMPORT                        R7 K54 [UDim2.fromScale]
       93 LOADN                            R8 0
       94 LOADK                            R9 K56 [0.5]
       95 CALL                             R7 2 1
       96 SETTABLEKS                       R7 R6 K20 ["Position"]
       98 DUPTABLE                         R7 K64 [{["Font"], ["TextSize"] = 26, ["TextColor"], ["TextXAlignment"], ["TextYAlignment"]}]
       99 GETIMPORT                        R8 K67 [Enum.Font.SourceSansSemibold]
      101 SETTABLEKS                       R8 R7 K58 ["Font"]
      103 GETIMPORT                        R8 K32 [Color3.new]
      105 LOADN                            R9 1
      106 LOADN                            R10 1
      107 LOADN                            R11 1
      108 CALL                             R8 3 1
      109 SETTABLEKS                       R8 R7 K61 ["TextColor"]
      111 GETIMPORT                        R8 K69 [Enum.TextXAlignment.Left]
      113 SETTABLEKS                       R8 R7 K62 ["TextXAlignment"]
      115 GETIMPORT                        R8 K71 [Enum.TextYAlignment.Top]
      117 SETTABLEKS                       R8 R7 K63 ["TextYAlignment"]
      119 SETTABLEKS                       R7 R6 K7 ["Style"]
      121 SETTABLEKS                       R6 R5 K39 ["TextLabel"]
      123 DUPTABLE                         R6 K34 [{"Size", "Position"}]
      124 GETIMPORT                        R7 K29 [UDim2.fromOffset]
      126 LOADN                            R8 195
      127 LOADN                            R9 15
      128 CALL                             R7 2 1
      129 SETTABLEKS                       R7 R6 K21 ["Size"]
      131 GETIMPORT                        R7 K54 [UDim2.fromScale]
      133 LOADN                            R8 0
      134 LOADN                            R9 1
      135 CALL                             R7 2 1
      136 SETTABLEKS                       R7 R6 K20 ["Position"]
      138 SETTABLEKS                       R6 R5 K40 ["Slider"]
      140 GETIMPORT                        R6 K54 [UDim2.fromScale]
      142 LOADN                            R7 1
      143 LOADK                            R8 K72 [0.33]
      144 CALL                             R6 2 1
      145 SETTABLEKS                       R6 R5 K43 ["ButtonSize"]
      147 GETIMPORT                        R6 K73 [UDim2.new]
      149 LOADK                            R7 K74 [0.25]
      150 LOADN                            R8 0
      151 LOADN                            R9 1
      152 LOADN                            R10 -20
      153 CALL                             R6 4 1
      154 SETTABLEKS                       R6 R5 K46 ["MinusButtonPosition"]
      156 GETIMPORT                        R6 K73 [UDim2.new]
      158 LOADK                            R7 K75 [0.05]
      159 LOADN                            R8 0
      160 LOADN                            R9 1
      161 LOADN                            R10 -20
      162 CALL                             R6 4 1
      163 SETTABLEKS                       R6 R5 K47 ["BigMinusButtonPosition"]
      165 GETIMPORT                        R6 K54 [UDim2.fromScale]
      167 LOADK                            R7 K74 [0.25]
      168 LOADN                            R8 0
      169 CALL                             R6 2 1
      170 SETTABLEKS                       R6 R5 K48 ["PlusButtonPosition"]
      172 GETIMPORT                        R6 K54 [UDim2.fromScale]
      174 LOADK                            R7 K75 [0.05]
      175 LOADN                            R8 0
      176 CALL                             R6 2 1
      177 SETTABLEKS                       R6 R5 K49 ["BigPlusButtonPosition"]
      179 GETIMPORT                        R6 K32 [Color3.new]
      181 LOADN                            R7 1
      182 LOADN                            R8 1
      183 LOADN                            R9 1
      184 CALL                             R6 3 1
      185 SETTABLEKS                       R6 R5 K50 ["activeLabelColor"]
      187 GETIMPORT                        R6 K32 [Color3.new]
      189 LOADK                            R7 K76 [0.8]
      190 LOADK                            R8 K76 [0.8]
      191 LOADK                            R9 K76 [0.8]
      192 CALL                             R6 3 1
      193 SETTABLEKS                       R6 R5 K51 ["inactiveLabelColor"]
      195 SETTABLEKS                       R5 R4 K11 ["WindspeedDisplay"]
      197 DUPCLOSURE                       R5 K77 [PROTO_0]
      198 CAPTURE                          VAL R3
      199 CAPTURE                          VAL R4
      200 RETURN                           R5 1
