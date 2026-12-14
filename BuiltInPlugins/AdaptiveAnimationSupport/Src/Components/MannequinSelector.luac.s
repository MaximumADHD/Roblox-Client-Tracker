PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["selectedJoint"]
        3 JUMPIFEQKNIL                     R0 ; [+15]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["armedRigLabel"]
        8 JUMPIFNOTEQKNIL                  R1 ; [+10]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K2 ["onMapJoint"]
       13 MOVE                             R2 R0
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K3 ["jointLabel"]
       17 CALL                             R1 2 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R1 0
       20 GETTABLEKS                       R1 R1 K4 ["onArmJoint"]
       22 GETUPVAL                         R2 0
       23 GETTABLEKS                       R2 R2 K3 ["jointLabel"]
       25 CALL                             R1 1 0
       26 RETURN                           R0 0

PROTO_1:
        0 JUMPIFNOTEQKS                    R0 K0 ["Hover"] ; [+18]
        2 GETUPVAL                         R1 0
        3 LOADB                            R2 1
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 1
        6 JUMPIFNOT                        R1 ; [+25]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K1 ["onDotHoverEnter"]
       10 JUMPIFNOT                        R1 ; [+21]
       11 GETUPVAL                         R1 2
       12 GETTABLEKS                       R1 R1 K1 ["onDotHoverEnter"]
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K2 ["Name"]
       17 CALL                             R1 1 0
       18 RETURN                           R0 0
       19 JUMPIFNOTEQKS                    R0 K3 ["Default"] ; [+12]
       21 GETUPVAL                         R1 0
       22 LOADB                            R2 0
       23 CALL                             R1 1 0
       24 GETUPVAL                         R1 2
       25 GETTABLEKS                       R1 R1 K4 ["onDotHoverLeave"]
       27 JUMPIFNOT                        R1 ; [+4]
       28 GETUPVAL                         R1 2
       29 GETTABLEKS                       R1 R1 K4 ["onDotHoverLeave"]
       31 CALL                             R1 0 0
       32 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETTABLEKS                       R2 R0 K0 ["mappedJoint"]
        4 LOADB                            R3 1
        5 GETTABLEKS                       R4 R0 K1 ["armedRigLabel"]
        7 GETTABLEKS                       R5 R0 K2 ["jointLabel"]
        9 JUMPIFEQ                         R4 R5 ; [+10]
       11 LOADB                            R3 0
       12 JUMPIFEQKNIL                     R2 ; [+7]
       14 GETTABLEKS                       R4 R0 K3 ["selectedJoint"]
       16 JUMPIFEQ                         R4 R2 ; [+2]
       18 LOADB                            R3 0 +1
       19 LOADB                            R3 1
       20 LOADB                            R4 0
       21 JUMPIFEQKNIL                     R2 ; [+14]
       23 LOADB                            R4 0
       24 GETTABLEKS                       R5 R0 K4 ["counterpartHoveredJointName"]
       26 JUMPIFEQKNIL                     R5 ; [+9]
       28 GETTABLEKS                       R5 R2 K5 ["Name"]
       30 GETTABLEKS                       R6 R0 K4 ["counterpartHoveredJointName"]
       32 JUMPIFEQ                         R5 R6 ; [+2]
       34 LOADB                            R4 0 +1
       35 LOADB                            R4 1
       36 GETUPVAL                         R5 1
       37 GETTABLEKS                       R5 R5 K6 ["useState"]
       39 LOADB                            R6 0
       40 CALL                             R5 1 2
       41 OR                               R7 R4 R5
       42 JUMPIFNOT                        R3 ; [+9]
       43 GETTABLEKS                       R8 R1 K7 ["Color"]
       45 GETTABLEKS                       R8 R8 K8 ["Extended"]
       47 GETTABLEKS                       R8 R8 K9 ["Blue"]
       49 GETTABLEKS                       R8 R8 K10 ["Blue_600"]
       51 JUMP                             ; [+40]
       52 JUMPIFNOT                        R7 ; [+20]
       53 JUMPIFEQKNIL                     R2 ; [+10]
       55 GETTABLEKS                       R8 R1 K7 ["Color"]
       57 GETTABLEKS                       R8 R8 K8 ["Extended"]
       59 GETTABLEKS                       R8 R8 K11 ["Orange"]
       61 GETTABLEKS                       R8 R8 K12 ["Orange_600"]
       63 JUMP                             ; [+28]
       64 GETTABLEKS                       R8 R1 K7 ["Color"]
       66 GETTABLEKS                       R8 R8 K8 ["Extended"]
       68 GETTABLEKS                       R8 R8 K13 ["Gray"]
       70 GETTABLEKS                       R8 R8 K14 ["Gray_500"]
       72 JUMP                             ; [+19]
       73 JUMPIFEQKNIL                     R2 ; [+10]
       75 GETTABLEKS                       R8 R1 K7 ["Color"]
       77 GETTABLEKS                       R8 R8 K8 ["Extended"]
       79 GETTABLEKS                       R8 R8 K11 ["Orange"]
       81 GETTABLEKS                       R8 R8 K15 ["Orange_800"]
       83 JUMP                             ; [+8]
       84 GETTABLEKS                       R8 R1 K7 ["Color"]
       86 GETTABLEKS                       R8 R8 K8 ["Extended"]
       88 GETTABLEKS                       R8 R8 K13 ["Gray"]
       90 GETTABLEKS                       R8 R8 K16 ["Gray_600"]
       92 GETIMPORT                        R9 K19 [table.clone]
       94 MOVE                             R10 R8
       95 CALL                             R9 1 1
       96 LOADK                            R10 K20 [0.3]
       97 SETTABLEKS                       R10 R9 K21 ["Transparency"]
       99 GETTABLEKS                       R11 R0 K22 ["optional"]
      101 JUMPIFNOT                        R11 ; [+16]
      102 JUMPIF                           R3 ; [+15]
      103 JUMPIF                           R7 ; [+14]
      104 GETUPVAL                         R11 2
      105 CALL                             R11 0 1
      106 JUMPIFNOT                        R11 ; [+2]
      107 JUMPIFNOTEQKNIL                  R2 ; [+10]
      109 GETTABLEKS                       R10 R1 K7 ["Color"]
      111 GETTABLEKS                       R10 R10 K8 ["Extended"]
      113 GETTABLEKS                       R10 R10 K13 ["Gray"]
      115 GETTABLEKS                       R10 R10 K14 ["Gray_500"]
      117 JUMP                             ; [+1]
      118 MOVE                             R10 R9
      119 GETUPVAL                         R11 1
      120 GETTABLEKS                       R11 R11 K23 ["useCallback"]
      122 NEWCLOSURE                       R12 P0
      123 CAPTURE                          VAL R0
      124 NEWTABLE                         R13 0 5
      126 GETTABLEKS                       R14 R0 K2 ["jointLabel"]
      128 GETTABLEKS                       R15 R0 K3 ["selectedJoint"]
      130 GETTABLEKS                       R16 R0 K1 ["armedRigLabel"]
      132 GETTABLEKS                       R17 R0 K24 ["onMapJoint"]
      134 GETTABLEKS                       R18 R0 K25 ["onArmJoint"]
      136 SETLIST                          R13 R14 5 [1]
      138 CALL                             R11 2 1
      139 GETUPVAL                         R12 1
      140 GETTABLEKS                       R12 R12 K26 ["createElement"]
      142 GETUPVAL                         R13 3
      143 GETTABLEKS                       R13 R13 K27 ["View"]
      145 DUPTABLE                         R14 K34 [{["tag"] = "anchor-center-center auto-xy", ["Position"], ["onActivated"], ["onStateChanged"], ["stateLayer"]}]
      146 GETIMPORT                        R15 K37 [UDim2.fromScale]
      148 GETTABLEKS                       R17 R0 K39 ["position"]
      150 GETTABLEKS                       R17 R17 K40 ["X"]
      152 DIVK                             R16 R17 K38 [189]
      153 GETTABLEKS                       R18 R0 K39 ["position"]
      155 GETTABLEKS                       R18 R18 K42 ["Y"]
      157 DIVK                             R17 R18 K41 [383]
      158 CALL                             R15 2 1
      159 SETTABLEKS                       R15 R14 K30 ["Position"]
      161 SETTABLEKS                       R11 R14 K31 ["onActivated"]
      163 GETUPVAL                         R15 1
      164 GETTABLEKS                       R15 R15 K23 ["useCallback"]
      166 NEWCLOSURE                       R16 P1
      167 CAPTURE                          VAL R6
      168 CAPTURE                          VAL R2
      169 CAPTURE                          VAL R0
      170 NEWTABLE                         R17 0 3
      172 MOVE                             R18 R2
      173 GETTABLEKS                       R19 R0 K43 ["onDotHoverEnter"]
      175 GETTABLEKS                       R20 R0 K44 ["onDotHoverLeave"]
      177 SETLIST                          R17 R18 3 [1]
      179 CALL                             R15 2 1
      180 SETTABLEKS                       R15 R14 K32 ["onStateChanged"]
      182 DUPTABLE                         R15 K46 [{"affordance"}]
      183 GETUPVAL                         R16 3
      184 GETTABLEKS                       R16 R16 K47 ["Enums"]
      186 GETTABLEKS                       R16 R16 K48 ["StateLayerAffordance"]
      188 GETTABLEKS                       R16 R16 K49 ["None"]
      190 SETTABLEKS                       R16 R15 K45 ["affordance"]
      192 SETTABLEKS                       R15 R14 K33 ["stateLayer"]
      194 DUPTABLE                         R15 K51 [{"Tooltip"}]
      195 GETUPVAL                         R16 1
      196 GETTABLEKS                       R16 R16 K26 ["createElement"]
      198 GETUPVAL                         R17 3
      199 GETTABLEKS                       R17 R17 K50 ["Tooltip"]
      201 DUPTABLE                         R18 K55 [{"title", "align", "side"}]
      202 GETTABLEKS                       R19 R0 K2 ["jointLabel"]
      204 GETTABLEKS                       R19 R19 K5 ["Name"]
      206 SETTABLEKS                       R19 R18 K52 ["title"]
      208 GETUPVAL                         R19 3
      209 GETTABLEKS                       R19 R19 K47 ["Enums"]
      211 GETTABLEKS                       R19 R19 K56 ["PopoverAlign"]
      213 GETTABLEKS                       R19 R19 K57 ["Center"]
      215 SETTABLEKS                       R19 R18 K53 ["align"]
      217 GETUPVAL                         R19 3
      218 GETTABLEKS                       R19 R19 K47 ["Enums"]
      220 GETTABLEKS                       R19 R19 K58 ["PopoverSide"]
      222 GETTABLEKS                       R19 R19 K59 ["Top"]
      224 SETTABLEKS                       R19 R18 K54 ["side"]
      226 GETUPVAL                         R19 1
      227 GETTABLEKS                       R19 R19 K26 ["createElement"]
      229 GETUPVAL                         R20 3
      230 GETTABLEKS                       R20 R20 K27 ["View"]
      232 DUPTABLE                         R21 K63 [{"Size", "backgroundStyle", "stroke"}]
      233 JUMPIFNOT                        R7 ; [+6]
      234 GETIMPORT                        R22 K65 [UDim2.fromOffset]
      236 LOADN                            R23 14
      237 LOADN                            R24 14
      238 CALL                             R22 2 1
      239 JUMP                             ; [+5]
      240 GETIMPORT                        R22 K65 [UDim2.fromOffset]
      242 LOADN                            R23 10
      243 LOADN                            R24 10
      244 CALL                             R22 2 1
      245 SETTABLEKS                       R22 R21 K60 ["Size"]
      247 SETTABLEKS                       R10 R21 K61 ["backgroundStyle"]
      249 DUPTABLE                         R22 K67 [{"Color", "Thickness"}]
      250 GETTABLEKS                       R23 R9 K68 ["Color3"]
      252 SETTABLEKS                       R23 R22 K7 ["Color"]
      254 JUMPIFNOT                        R7 ; [+2]
      255 LOADN                            R23 2
      256 JUMP                             ; [+1]
      257 LOADN                            R23 1
      258 SETTABLEKS                       R23 R22 K66 ["Thickness"]
      260 SETTABLEKS                       R22 R21 K62 ["stroke"]
      262 DUPTABLE                         R22 K70 [{"UICorner"}]
      263 GETUPVAL                         R23 1
      264 GETTABLEKS                       R23 R23 K26 ["createElement"]
      266 LOADK                            R24 K69 ["UICorner"]
      267 DUPTABLE                         R25 K72 [{"CornerRadius"}]
      268 GETIMPORT                        R26 K75 [UDim.new]
      270 LOADN                            R27 0
      271 LOADN                            R28 9999
      272 CALL                             R26 2 1
      273 SETTABLEKS                       R26 R25 K71 ["CornerRadius"]
      275 CALL                             R23 2 1
      276 SETTABLEKS                       R23 R22 K69 ["UICorner"]
      278 CALL                             R19 3 -1
      279 CALL                             R16 -1 1
      280 SETTABLEKS                       R16 R15 K50 ["Tooltip"]
      282 CALL                             R12 3 -1
      283 RETURN                           R12 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onNavigateToHand"]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 CALL                             R0 0 1
        7 JUMPIF                           R0 ; [+4]
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K1 ["isMapped"]
       11 JUMPIFNOT                        R0 ; [+7]
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K0 ["onNavigateToHand"]
       15 GETUPVAL                         R1 0
       16 GETTABLEKS                       R1 R1 K2 ["side"]
       18 CALL                             R0 1 0
       19 RETURN                           R0 0

PROTO_4:
        0 JUMPIFNOTEQKS                    R0 K0 ["Hover"] ; [+5]
        2 GETUPVAL                         R1 0
        3 LOADB                            R2 1
        4 CALL                             R1 1 0
        5 RETURN                           R0 0
        6 JUMPIFNOTEQKS                    R0 K1 ["Default"] ; [+4]
        8 GETUPVAL                         R1 0
        9 LOADB                            R2 0
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["onNavigateToHand"]
        2 JUMPIF                           R1 ; [+2]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 GETUPVAL                         R1 0
        6 CALL                             R1 0 1
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K1 ["useState"]
       10 LOADB                            R3 0
       11 CALL                             R2 1 2
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R5 R0 K2 ["rigDescriptor"]
       15 GETTABLEKS                       R6 R0 K3 ["side"]
       17 CALL                             R4 2 1
       18 GETTABLEKS                       R6 R0 K4 ["isMapped"]
       20 JUMPIF                           R6 ; [+9]
       21 GETTABLEKS                       R5 R1 K5 ["Color"]
       23 GETTABLEKS                       R5 R5 K6 ["Extended"]
       25 GETTABLEKS                       R5 R5 K7 ["Gray"]
       27 GETTABLEKS                       R5 R5 K8 ["Gray_600"]
       29 JUMP                             ; [+18]
       30 JUMPIFNOT                        R2 ; [+9]
       31 GETTABLEKS                       R5 R1 K5 ["Color"]
       33 GETTABLEKS                       R5 R5 K6 ["Extended"]
       35 GETTABLEKS                       R5 R5 K9 ["Orange"]
       37 GETTABLEKS                       R5 R5 K10 ["Orange_600"]
       39 JUMP                             ; [+8]
       40 GETTABLEKS                       R5 R1 K5 ["Color"]
       42 GETTABLEKS                       R5 R5 K6 ["Extended"]
       44 GETTABLEKS                       R5 R5 K9 ["Orange"]
       46 GETTABLEKS                       R5 R5 K11 ["Orange_800"]
       48 GETIMPORT                        R6 K14 [table.clone]
       50 MOVE                             R7 R5
       51 CALL                             R6 1 1
       52 LOADK                            R7 K15 [0.3]
       53 SETTABLEKS                       R7 R6 K16 ["Transparency"]
       55 GETUPVAL                         R7 1
       56 GETTABLEKS                       R7 R7 K17 ["useCallback"]
       58 NEWCLOSURE                       R8 P0
       59 CAPTURE                          VAL R0
       60 CAPTURE                          UPVAL U3
       61 NEWTABLE                         R9 0 3
       63 GETTABLEKS                       R10 R0 K4 ["isMapped"]
       65 GETTABLEKS                       R11 R0 K3 ["side"]
       67 GETTABLEKS                       R12 R0 K0 ["onNavigateToHand"]
       69 SETLIST                          R9 R10 3 [1]
       71 CALL                             R7 2 1
       72 GETUPVAL                         R8 1
       73 GETTABLEKS                       R8 R8 K18 ["createElement"]
       75 GETUPVAL                         R9 4
       76 GETTABLEKS                       R9 R9 K19 ["View"]
       78 DUPTABLE                         R10 K26 [{["tag"] = "anchor-center-center auto-xy", ["Position"], ["onActivated"], ["onStateChanged"], ["stateLayer"]}]
       79 GETIMPORT                        R11 K29 [UDim2.fromScale]
       81 GETTABLEKS                       R13 R0 K31 ["position"]
       83 GETTABLEKS                       R13 R13 K32 ["X"]
       85 DIVK                             R12 R13 K30 [189]
       86 GETTABLEKS                       R14 R0 K31 ["position"]
       88 GETTABLEKS                       R14 R14 K34 ["Y"]
       90 DIVK                             R13 R14 K33 [383]
       91 CALL                             R11 2 1
       92 SETTABLEKS                       R11 R10 K22 ["Position"]
       94 SETTABLEKS                       R7 R10 K23 ["onActivated"]
       96 GETUPVAL                         R11 1
       97 GETTABLEKS                       R11 R11 K17 ["useCallback"]
       99 NEWCLOSURE                       R12 P1
      100 CAPTURE                          VAL R3
      101 NEWTABLE                         R13 0 0
      103 CALL                             R11 2 1
      104 SETTABLEKS                       R11 R10 K24 ["onStateChanged"]
      106 DUPTABLE                         R11 K36 [{"affordance"}]
      107 GETUPVAL                         R12 4
      108 GETTABLEKS                       R12 R12 K37 ["Enums"]
      110 GETTABLEKS                       R12 R12 K38 ["StateLayerAffordance"]
      112 GETTABLEKS                       R12 R12 K39 ["None"]
      114 SETTABLEKS                       R12 R11 K35 ["affordance"]
      116 SETTABLEKS                       R11 R10 K25 ["stateLayer"]
      118 DUPTABLE                         R11 K41 [{"Tooltip"}]
      119 GETUPVAL                         R12 1
      120 GETTABLEKS                       R12 R12 K18 ["createElement"]
      122 GETUPVAL                         R13 4
      123 GETTABLEKS                       R13 R13 K40 ["Tooltip"]
      125 DUPTABLE                         R14 K44 [{"title", "align", "side"}]
      126 GETTABLEKS                       R16 R0 K3 ["side"]
      128 JUMPIFNOTEQKS                    R16 K45 ["right"] ; [+3]
      130 LOADK                            R15 K46 ["Right Hand"]
      131 JUMP                             ; [+1]
      132 LOADK                            R15 K47 ["Left Hand"]
      133 SETTABLEKS                       R15 R14 K42 ["title"]
      135 GETUPVAL                         R15 4
      136 GETTABLEKS                       R15 R15 K37 ["Enums"]
      138 GETTABLEKS                       R15 R15 K48 ["PopoverAlign"]
      140 GETTABLEKS                       R15 R15 K49 ["Center"]
      142 SETTABLEKS                       R15 R14 K43 ["align"]
      144 GETUPVAL                         R15 4
      145 GETTABLEKS                       R15 R15 K37 ["Enums"]
      147 GETTABLEKS                       R15 R15 K50 ["PopoverSide"]
      149 GETTABLEKS                       R15 R15 K51 ["Top"]
      151 SETTABLEKS                       R15 R14 K3 ["side"]
      153 GETUPVAL                         R16 3
      154 CALL                             R16 0 1
      155 JUMPIFNOT                        R16 ; [+33]
      156 GETUPVAL                         R15 1
      157 GETTABLEKS                       R15 R15 K18 ["createElement"]
      159 LOADK                            R16 K52 ["ImageLabel"]
      160 DUPTABLE                         R17 K59 [{["Size"], ["Image"], ["ImageTransparency"], ["BackgroundTransparency"] = 1, ["ScaleType"]}]
      161 JUMPIFNOT                        R2 ; [+6]
      162 GETIMPORT                        R18 K61 [UDim2.fromOffset]
      164 LOADN                            R19 18
      165 LOADN                            R20 18
      166 CALL                             R18 2 1
      167 JUMP                             ; [+5]
      168 GETIMPORT                        R18 K61 [UDim2.fromOffset]
      170 LOADN                            R19 14
      171 LOADN                            R20 14
      172 CALL                             R18 2 1
      173 SETTABLEKS                       R18 R17 K53 ["Size"]
      175 SETTABLEKS                       R4 R17 K54 ["Image"]
      177 JUMPIFNOT                        R2 ; [+2]
      178 LOADN                            R18 0
      179 JUMP                             ; [+1]
      180 LOADK                            R18 K62 [0.2]
      181 SETTABLEKS                       R18 R17 K55 ["ImageTransparency"]
      183 GETIMPORT                        R18 K65 [Enum.ScaleType.Fit]
      185 SETTABLEKS                       R18 R17 K58 ["ScaleType"]
      187 CALL                             R15 2 1
      188 JUMP                             ; [+53]
      189 GETUPVAL                         R15 1
      190 GETTABLEKS                       R15 R15 K18 ["createElement"]
      192 GETUPVAL                         R16 4
      193 GETTABLEKS                       R16 R16 K19 ["View"]
      195 DUPTABLE                         R17 K68 [{"Size", "backgroundStyle", "stroke"}]
      196 JUMPIFNOT                        R2 ; [+6]
      197 GETIMPORT                        R18 K61 [UDim2.fromOffset]
      199 LOADN                            R19 14
      200 LOADN                            R20 14
      201 CALL                             R18 2 1
      202 JUMP                             ; [+5]
      203 GETIMPORT                        R18 K61 [UDim2.fromOffset]
      205 LOADN                            R19 10
      206 LOADN                            R20 10
      207 CALL                             R18 2 1
      208 SETTABLEKS                       R18 R17 K53 ["Size"]
      210 SETTABLEKS                       R5 R17 K66 ["backgroundStyle"]
      212 DUPTABLE                         R18 K70 [{"Color", "Thickness"}]
      213 GETTABLEKS                       R19 R6 K71 ["Color3"]
      215 SETTABLEKS                       R19 R18 K5 ["Color"]
      217 JUMPIFNOT                        R2 ; [+2]
      218 LOADN                            R19 2
      219 JUMP                             ; [+1]
      220 LOADN                            R19 1
      221 SETTABLEKS                       R19 R18 K69 ["Thickness"]
      223 SETTABLEKS                       R18 R17 K67 ["stroke"]
      225 DUPTABLE                         R18 K73 [{"UICorner"}]
      226 GETUPVAL                         R19 1
      227 GETTABLEKS                       R19 R19 K18 ["createElement"]
      229 LOADK                            R20 K72 ["UICorner"]
      230 DUPTABLE                         R21 K75 [{"CornerRadius"}]
      231 GETIMPORT                        R22 K78 [UDim.new]
      233 LOADN                            R23 0
      234 LOADN                            R24 9999
      235 CALL                             R22 2 1
      236 SETTABLEKS                       R22 R21 K74 ["CornerRadius"]
      238 CALL                             R19 2 1
      239 SETTABLEKS                       R19 R18 K72 ["UICorner"]
      241 CALL                             R15 3 1
      242 CALL                             R12 3 1
      243 SETTABLEKS                       R12 R11 K40 ["Tooltip"]
      245 CALL                             R8 3 -1
      246 RETURN                           R8 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onClear"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+3]
        2 NEWTABLE                         R0 0 0
        4 RETURN                           R0 1
        5 NEWTABLE                         R0 0 0
        7 GETUPVAL                         R1 0
        8 LOADNIL                          R2
        9 LOADNIL                          R3
       10 FORGPREP                         R1
       11 SETTABLE                         R4 R0 R5
       12 FORGLOOP                         R1 2 ; [-2]
       14 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 GETUPVAL                         R0 1
        5 DUPTABLE                         R1 K24 [{"HeadBase", "Neck", "RightClavicle", "RightShoulder", "RightElbow", "RightWrist", "RightHip", "RightKnee", "RightAnkle", "RightToeBase", "LeftClavicle", "LeftShoulder", "LeftElbow", "LeftWrist", "LeftHip", "LeftKnee", "LeftAnkle", "LeftToeBase", "Chest", "Root", "Waist", "Spine", "RightHandDot", "LeftHandDot"}]
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K25 ["createElement"]
        9 GETUPVAL                         R3 3
       10 DUPTABLE                         R4 K38 [{["jointLabel"], ["position"], ["optional"] = True, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
       11 GETIMPORT                        R5 K41 [Enum.RigLabel.HeadBase]
       13 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
       15 GETIMPORT                        R5 K44 [Vector2.new]
       17 LOADN                            R6 96
       18 LOADN                            R7 40
       19 CALL                             R5 2 1
       20 SETTABLEKS                       R5 R4 K27 ["position"]
       22 GETUPVAL                         R5 4
       23 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
       25 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
       27 GETIMPORT                        R6 K41 [Enum.RigLabel.HeadBase]
       29 GETTABLE                         R5 R0 R6
       30 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
       32 GETUPVAL                         R5 4
       33 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
       35 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
       37 GETUPVAL                         R5 4
       38 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
       40 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
       42 GETUPVAL                         R5 4
       43 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
       45 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
       47 GETUPVAL                         R5 4
       48 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
       50 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
       52 GETUPVAL                         R5 4
       53 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
       55 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
       57 GETUPVAL                         R5 4
       58 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
       60 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
       62 CALL                             R2 2 1
       63 SETTABLEKS                       R2 R1 K0 ["HeadBase"]
       65 GETUPVAL                         R2 2
       66 GETTABLEKS                       R2 R2 K25 ["createElement"]
       68 GETUPVAL                         R3 3
       69 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
       70 GETIMPORT                        R5 K47 [Enum.RigLabel.Neck]
       72 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
       74 GETIMPORT                        R5 K44 [Vector2.new]
       76 LOADN                            R6 96
       77 LOADN                            R7 68
       78 CALL                             R5 2 1
       79 SETTABLEKS                       R5 R4 K27 ["position"]
       81 GETUPVAL                         R5 4
       82 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
       84 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
       86 GETIMPORT                        R6 K47 [Enum.RigLabel.Neck]
       88 GETTABLE                         R5 R0 R6
       89 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
       91 GETUPVAL                         R5 4
       92 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
       94 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
       96 GETUPVAL                         R5 4
       97 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
       99 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      101 GETUPVAL                         R5 4
      102 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      104 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      106 GETUPVAL                         R5 4
      107 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      109 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      111 GETUPVAL                         R5 4
      112 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      114 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      116 GETUPVAL                         R5 4
      117 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      119 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      121 CALL                             R2 2 1
      122 SETTABLEKS                       R2 R1 K1 ["Neck"]
      124 GETUPVAL                         R2 2
      125 GETTABLEKS                       R2 R2 K25 ["createElement"]
      127 GETUPVAL                         R3 3
      128 DUPTABLE                         R4 K38 [{["jointLabel"], ["position"], ["optional"] = True, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      129 GETIMPORT                        R5 K48 [Enum.RigLabel.RightClavicle]
      131 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      133 GETIMPORT                        R5 K44 [Vector2.new]
      135 LOADN                            R6 82
      136 LOADN                            R7 80
      137 CALL                             R5 2 1
      138 SETTABLEKS                       R5 R4 K27 ["position"]
      140 GETUPVAL                         R5 4
      141 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      143 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      145 GETIMPORT                        R6 K48 [Enum.RigLabel.RightClavicle]
      147 GETTABLE                         R5 R0 R6
      148 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      150 GETUPVAL                         R5 4
      151 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      153 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      155 GETUPVAL                         R5 4
      156 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      158 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      160 GETUPVAL                         R5 4
      161 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      163 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      165 GETUPVAL                         R5 4
      166 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      168 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      170 GETUPVAL                         R5 4
      171 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      173 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      175 GETUPVAL                         R5 4
      176 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      178 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      180 CALL                             R2 2 1
      181 SETTABLEKS                       R2 R1 K2 ["RightClavicle"]
      183 GETUPVAL                         R2 2
      184 GETTABLEKS                       R2 R2 K25 ["createElement"]
      186 GETUPVAL                         R3 3
      187 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      188 GETIMPORT                        R5 K49 [Enum.RigLabel.RightShoulder]
      190 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      192 GETIMPORT                        R5 K44 [Vector2.new]
      194 LOADN                            R6 58
      195 LOADN                            R7 84
      196 CALL                             R5 2 1
      197 SETTABLEKS                       R5 R4 K27 ["position"]
      199 GETUPVAL                         R5 4
      200 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      202 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      204 GETIMPORT                        R6 K49 [Enum.RigLabel.RightShoulder]
      206 GETTABLE                         R5 R0 R6
      207 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      209 GETUPVAL                         R5 4
      210 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      212 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      214 GETUPVAL                         R5 4
      215 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      217 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      219 GETUPVAL                         R5 4
      220 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      222 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      224 GETUPVAL                         R5 4
      225 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      227 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      229 GETUPVAL                         R5 4
      230 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      232 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      234 GETUPVAL                         R5 4
      235 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      237 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      239 CALL                             R2 2 1
      240 SETTABLEKS                       R2 R1 K3 ["RightShoulder"]
      242 GETUPVAL                         R2 2
      243 GETTABLEKS                       R2 R2 K25 ["createElement"]
      245 GETUPVAL                         R3 3
      246 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      247 GETIMPORT                        R5 K50 [Enum.RigLabel.RightElbow]
      249 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      251 GETIMPORT                        R5 K44 [Vector2.new]
      253 LOADN                            R6 48
      254 LOADN                            R7 132
      255 CALL                             R5 2 1
      256 SETTABLEKS                       R5 R4 K27 ["position"]
      258 GETUPVAL                         R5 4
      259 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      261 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      263 GETIMPORT                        R6 K50 [Enum.RigLabel.RightElbow]
      265 GETTABLE                         R5 R0 R6
      266 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      268 GETUPVAL                         R5 4
      269 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      271 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      273 GETUPVAL                         R5 4
      274 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      276 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      278 GETUPVAL                         R5 4
      279 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      281 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      283 GETUPVAL                         R5 4
      284 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      286 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      288 GETUPVAL                         R5 4
      289 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      291 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      293 GETUPVAL                         R5 4
      294 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      296 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      298 CALL                             R2 2 1
      299 SETTABLEKS                       R2 R1 K4 ["RightElbow"]
      301 GETUPVAL                         R2 2
      302 GETTABLEKS                       R2 R2 K25 ["createElement"]
      304 GETUPVAL                         R3 3
      305 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      306 GETIMPORT                        R5 K51 [Enum.RigLabel.RightWrist]
      308 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      310 GETIMPORT                        R5 K44 [Vector2.new]
      312 LOADN                            R6 36
      313 LOADN                            R7 178
      314 CALL                             R5 2 1
      315 SETTABLEKS                       R5 R4 K27 ["position"]
      317 GETUPVAL                         R5 4
      318 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      320 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      322 GETIMPORT                        R6 K51 [Enum.RigLabel.RightWrist]
      324 GETTABLE                         R5 R0 R6
      325 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      327 GETUPVAL                         R5 4
      328 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      330 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      332 GETUPVAL                         R5 4
      333 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      335 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      337 GETUPVAL                         R5 4
      338 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      340 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      342 GETUPVAL                         R5 4
      343 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      345 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      347 GETUPVAL                         R5 4
      348 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      350 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      352 GETUPVAL                         R5 4
      353 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      355 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      357 CALL                             R2 2 1
      358 SETTABLEKS                       R2 R1 K5 ["RightWrist"]
      360 GETUPVAL                         R2 2
      361 GETTABLEKS                       R2 R2 K25 ["createElement"]
      363 GETUPVAL                         R3 3
      364 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      365 GETIMPORT                        R5 K52 [Enum.RigLabel.RightHip]
      367 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      369 GETIMPORT                        R5 K44 [Vector2.new]
      371 LOADN                            R6 74
      372 LOADN                            R7 181
      373 CALL                             R5 2 1
      374 SETTABLEKS                       R5 R4 K27 ["position"]
      376 GETUPVAL                         R5 4
      377 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      379 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      381 GETIMPORT                        R6 K52 [Enum.RigLabel.RightHip]
      383 GETTABLE                         R5 R0 R6
      384 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      386 GETUPVAL                         R5 4
      387 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      389 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      391 GETUPVAL                         R5 4
      392 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      394 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      396 GETUPVAL                         R5 4
      397 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      399 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      401 GETUPVAL                         R5 4
      402 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      404 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      406 GETUPVAL                         R5 4
      407 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      409 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      411 GETUPVAL                         R5 4
      412 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      414 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      416 CALL                             R2 2 1
      417 SETTABLEKS                       R2 R1 K6 ["RightHip"]
      419 GETUPVAL                         R2 2
      420 GETTABLEKS                       R2 R2 K25 ["createElement"]
      422 GETUPVAL                         R3 3
      423 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      424 GETIMPORT                        R5 K53 [Enum.RigLabel.RightKnee]
      426 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      428 GETIMPORT                        R5 K44 [Vector2.new]
      430 LOADN                            R6 68
      431 LOADN                            R7 255
      432 CALL                             R5 2 1
      433 SETTABLEKS                       R5 R4 K27 ["position"]
      435 GETUPVAL                         R5 4
      436 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      438 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      440 GETIMPORT                        R6 K53 [Enum.RigLabel.RightKnee]
      442 GETTABLE                         R5 R0 R6
      443 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      445 GETUPVAL                         R5 4
      446 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      448 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      450 GETUPVAL                         R5 4
      451 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      453 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      455 GETUPVAL                         R5 4
      456 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      458 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      460 GETUPVAL                         R5 4
      461 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      463 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      465 GETUPVAL                         R5 4
      466 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      468 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      470 GETUPVAL                         R5 4
      471 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      473 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      475 CALL                             R2 2 1
      476 SETTABLEKS                       R2 R1 K7 ["RightKnee"]
      478 GETUPVAL                         R2 2
      479 GETTABLEKS                       R2 R2 K25 ["createElement"]
      481 GETUPVAL                         R3 3
      482 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      483 GETIMPORT                        R5 K54 [Enum.RigLabel.RightAnkle]
      485 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      487 GETIMPORT                        R5 K44 [Vector2.new]
      489 LOADN                            R6 62
      490 LOADN                            R7 324
      491 CALL                             R5 2 1
      492 SETTABLEKS                       R5 R4 K27 ["position"]
      494 GETUPVAL                         R5 4
      495 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      497 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      499 GETIMPORT                        R6 K54 [Enum.RigLabel.RightAnkle]
      501 GETTABLE                         R5 R0 R6
      502 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      504 GETUPVAL                         R5 4
      505 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      507 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      509 GETUPVAL                         R5 4
      510 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      512 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      514 GETUPVAL                         R5 4
      515 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      517 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      519 GETUPVAL                         R5 4
      520 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      522 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      524 GETUPVAL                         R5 4
      525 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      527 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      529 GETUPVAL                         R5 4
      530 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      532 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      534 CALL                             R2 2 1
      535 SETTABLEKS                       R2 R1 K8 ["RightAnkle"]
      537 GETUPVAL                         R2 2
      538 GETTABLEKS                       R2 R2 K25 ["createElement"]
      540 GETUPVAL                         R3 3
      541 DUPTABLE                         R4 K38 [{["jointLabel"], ["position"], ["optional"] = True, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      542 GETIMPORT                        R5 K55 [Enum.RigLabel.RightToeBase]
      544 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      546 GETIMPORT                        R5 K44 [Vector2.new]
      548 LOADN                            R6 55
      549 LOADN                            R7 341
      550 CALL                             R5 2 1
      551 SETTABLEKS                       R5 R4 K27 ["position"]
      553 GETUPVAL                         R5 4
      554 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      556 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      558 GETIMPORT                        R6 K55 [Enum.RigLabel.RightToeBase]
      560 GETTABLE                         R5 R0 R6
      561 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      563 GETUPVAL                         R5 4
      564 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      566 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      568 GETUPVAL                         R5 4
      569 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      571 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      573 GETUPVAL                         R5 4
      574 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      576 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      578 GETUPVAL                         R5 4
      579 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      581 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      583 GETUPVAL                         R5 4
      584 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      586 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      588 GETUPVAL                         R5 4
      589 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      591 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      593 CALL                             R2 2 1
      594 SETTABLEKS                       R2 R1 K9 ["RightToeBase"]
      596 GETUPVAL                         R2 2
      597 GETTABLEKS                       R2 R2 K25 ["createElement"]
      599 GETUPVAL                         R3 3
      600 DUPTABLE                         R4 K38 [{["jointLabel"], ["position"], ["optional"] = True, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      601 GETIMPORT                        R5 K56 [Enum.RigLabel.LeftClavicle]
      603 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      605 GETIMPORT                        R5 K44 [Vector2.new]
      607 LOADN                            R6 110
      608 LOADN                            R7 80
      609 CALL                             R5 2 1
      610 SETTABLEKS                       R5 R4 K27 ["position"]
      612 GETUPVAL                         R5 4
      613 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      615 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      617 GETIMPORT                        R6 K56 [Enum.RigLabel.LeftClavicle]
      619 GETTABLE                         R5 R0 R6
      620 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      622 GETUPVAL                         R5 4
      623 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      625 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      627 GETUPVAL                         R5 4
      628 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      630 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      632 GETUPVAL                         R5 4
      633 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      635 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      637 GETUPVAL                         R5 4
      638 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      640 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      642 GETUPVAL                         R5 4
      643 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      645 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      647 GETUPVAL                         R5 4
      648 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      650 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      652 CALL                             R2 2 1
      653 SETTABLEKS                       R2 R1 K10 ["LeftClavicle"]
      655 GETUPVAL                         R2 2
      656 GETTABLEKS                       R2 R2 K25 ["createElement"]
      658 GETUPVAL                         R3 3
      659 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      660 GETIMPORT                        R5 K57 [Enum.RigLabel.LeftShoulder]
      662 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      664 GETIMPORT                        R5 K44 [Vector2.new]
      666 LOADN                            R6 133
      667 LOADN                            R7 84
      668 CALL                             R5 2 1
      669 SETTABLEKS                       R5 R4 K27 ["position"]
      671 GETUPVAL                         R5 4
      672 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      674 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      676 GETIMPORT                        R6 K57 [Enum.RigLabel.LeftShoulder]
      678 GETTABLE                         R5 R0 R6
      679 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      681 GETUPVAL                         R5 4
      682 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      684 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      686 GETUPVAL                         R5 4
      687 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      689 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      691 GETUPVAL                         R5 4
      692 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      694 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      696 GETUPVAL                         R5 4
      697 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      699 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      701 GETUPVAL                         R5 4
      702 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      704 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      706 GETUPVAL                         R5 4
      707 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      709 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      711 CALL                             R2 2 1
      712 SETTABLEKS                       R2 R1 K11 ["LeftShoulder"]
      714 GETUPVAL                         R2 2
      715 GETTABLEKS                       R2 R2 K25 ["createElement"]
      717 GETUPVAL                         R3 3
      718 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      719 GETIMPORT                        R5 K58 [Enum.RigLabel.LeftElbow]
      721 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      723 GETIMPORT                        R5 K44 [Vector2.new]
      725 LOADN                            R6 144
      726 LOADN                            R7 132
      727 CALL                             R5 2 1
      728 SETTABLEKS                       R5 R4 K27 ["position"]
      730 GETUPVAL                         R5 4
      731 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      733 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      735 GETIMPORT                        R6 K58 [Enum.RigLabel.LeftElbow]
      737 GETTABLE                         R5 R0 R6
      738 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      740 GETUPVAL                         R5 4
      741 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      743 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      745 GETUPVAL                         R5 4
      746 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      748 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      750 GETUPVAL                         R5 4
      751 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      753 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      755 GETUPVAL                         R5 4
      756 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      758 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      760 GETUPVAL                         R5 4
      761 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      763 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      765 GETUPVAL                         R5 4
      766 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      768 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      770 CALL                             R2 2 1
      771 SETTABLEKS                       R2 R1 K12 ["LeftElbow"]
      773 GETUPVAL                         R2 2
      774 GETTABLEKS                       R2 R2 K25 ["createElement"]
      776 GETUPVAL                         R3 3
      777 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      778 GETIMPORT                        R5 K59 [Enum.RigLabel.LeftWrist]
      780 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      782 GETIMPORT                        R5 K44 [Vector2.new]
      784 LOADN                            R6 154
      785 LOADN                            R7 177
      786 CALL                             R5 2 1
      787 SETTABLEKS                       R5 R4 K27 ["position"]
      789 GETUPVAL                         R5 4
      790 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      792 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      794 GETIMPORT                        R6 K59 [Enum.RigLabel.LeftWrist]
      796 GETTABLE                         R5 R0 R6
      797 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      799 GETUPVAL                         R5 4
      800 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      802 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      804 GETUPVAL                         R5 4
      805 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      807 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      809 GETUPVAL                         R5 4
      810 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      812 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      814 GETUPVAL                         R5 4
      815 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      817 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      819 GETUPVAL                         R5 4
      820 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      822 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      824 GETUPVAL                         R5 4
      825 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      827 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      829 CALL                             R2 2 1
      830 SETTABLEKS                       R2 R1 K13 ["LeftWrist"]
      832 GETUPVAL                         R2 2
      833 GETTABLEKS                       R2 R2 K25 ["createElement"]
      835 GETUPVAL                         R3 3
      836 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      837 GETIMPORT                        R5 K60 [Enum.RigLabel.LeftHip]
      839 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      841 GETIMPORT                        R5 K44 [Vector2.new]
      843 LOADN                            R6 116
      844 LOADN                            R7 181
      845 CALL                             R5 2 1
      846 SETTABLEKS                       R5 R4 K27 ["position"]
      848 GETUPVAL                         R5 4
      849 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      851 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      853 GETIMPORT                        R6 K60 [Enum.RigLabel.LeftHip]
      855 GETTABLE                         R5 R0 R6
      856 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      858 GETUPVAL                         R5 4
      859 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      861 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      863 GETUPVAL                         R5 4
      864 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      866 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      868 GETUPVAL                         R5 4
      869 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      871 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      873 GETUPVAL                         R5 4
      874 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      876 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      878 GETUPVAL                         R5 4
      879 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      881 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      883 GETUPVAL                         R5 4
      884 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      886 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      888 CALL                             R2 2 1
      889 SETTABLEKS                       R2 R1 K14 ["LeftHip"]
      891 GETUPVAL                         R2 2
      892 GETTABLEKS                       R2 R2 K25 ["createElement"]
      894 GETUPVAL                         R3 3
      895 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      896 GETIMPORT                        R5 K61 [Enum.RigLabel.LeftKnee]
      898 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      900 GETIMPORT                        R5 K44 [Vector2.new]
      902 LOADN                            R6 122
      903 LOADN                            R7 255
      904 CALL                             R5 2 1
      905 SETTABLEKS                       R5 R4 K27 ["position"]
      907 GETUPVAL                         R5 4
      908 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      910 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      912 GETIMPORT                        R6 K61 [Enum.RigLabel.LeftKnee]
      914 GETTABLE                         R5 R0 R6
      915 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      917 GETUPVAL                         R5 4
      918 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      920 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      922 GETUPVAL                         R5 4
      923 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      925 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      927 GETUPVAL                         R5 4
      928 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      930 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      932 GETUPVAL                         R5 4
      933 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      935 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      937 GETUPVAL                         R5 4
      938 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      940 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
      942 GETUPVAL                         R5 4
      943 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
      945 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
      947 CALL                             R2 2 1
      948 SETTABLEKS                       R2 R1 K15 ["LeftKnee"]
      950 GETUPVAL                         R2 2
      951 GETTABLEKS                       R2 R2 K25 ["createElement"]
      953 GETUPVAL                         R3 3
      954 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
      955 GETIMPORT                        R5 K62 [Enum.RigLabel.LeftAnkle]
      957 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
      959 GETIMPORT                        R5 K44 [Vector2.new]
      961 LOADN                            R6 128
      962 LOADN                            R7 324
      963 CALL                             R5 2 1
      964 SETTABLEKS                       R5 R4 K27 ["position"]
      966 GETUPVAL                         R5 4
      967 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
      969 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
      971 GETIMPORT                        R6 K62 [Enum.RigLabel.LeftAnkle]
      973 GETTABLE                         R5 R0 R6
      974 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
      976 GETUPVAL                         R5 4
      977 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
      979 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
      981 GETUPVAL                         R5 4
      982 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
      984 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
      986 GETUPVAL                         R5 4
      987 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
      989 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
      991 GETUPVAL                         R5 4
      992 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
      994 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
      996 GETUPVAL                         R5 4
      997 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
      999 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
     1001 GETUPVAL                         R5 4
     1002 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
     1004 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
     1006 CALL                             R2 2 1
     1007 SETTABLEKS                       R2 R1 K16 ["LeftAnkle"]
     1009 GETUPVAL                         R2 2
     1010 GETTABLEKS                       R2 R2 K25 ["createElement"]
     1012 GETUPVAL                         R3 3
     1013 DUPTABLE                         R4 K38 [{["jointLabel"], ["position"], ["optional"] = True, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
     1014 GETIMPORT                        R5 K63 [Enum.RigLabel.LeftToeBase]
     1016 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
     1018 GETIMPORT                        R5 K44 [Vector2.new]
     1020 LOADN                            R6 134
     1021 LOADN                            R7 341
     1022 CALL                             R5 2 1
     1023 SETTABLEKS                       R5 R4 K27 ["position"]
     1025 GETUPVAL                         R5 4
     1026 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
     1028 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
     1030 GETIMPORT                        R6 K63 [Enum.RigLabel.LeftToeBase]
     1032 GETTABLE                         R5 R0 R6
     1033 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
     1035 GETUPVAL                         R5 4
     1036 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
     1038 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
     1040 GETUPVAL                         R5 4
     1041 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
     1043 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
     1045 GETUPVAL                         R5 4
     1046 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
     1048 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
     1050 GETUPVAL                         R5 4
     1051 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
     1053 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
     1055 GETUPVAL                         R5 4
     1056 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
     1058 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
     1060 GETUPVAL                         R5 4
     1061 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
     1063 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
     1065 CALL                             R2 2 1
     1066 SETTABLEKS                       R2 R1 K17 ["LeftToeBase"]
     1068 GETUPVAL                         R2 2
     1069 GETTABLEKS                       R2 R2 K25 ["createElement"]
     1071 GETUPVAL                         R3 3
     1072 DUPTABLE                         R4 K38 [{["jointLabel"], ["position"], ["optional"] = True, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
     1073 GETIMPORT                        R5 K64 [Enum.RigLabel.Chest]
     1075 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
     1077 GETIMPORT                        R5 K44 [Vector2.new]
     1079 LOADN                            R6 96
     1080 LOADN                            R7 98
     1081 CALL                             R5 2 1
     1082 SETTABLEKS                       R5 R4 K27 ["position"]
     1084 GETUPVAL                         R5 4
     1085 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
     1087 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
     1089 GETIMPORT                        R6 K64 [Enum.RigLabel.Chest]
     1091 GETTABLE                         R5 R0 R6
     1092 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
     1094 GETUPVAL                         R5 4
     1095 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
     1097 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
     1099 GETUPVAL                         R5 4
     1100 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
     1102 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
     1104 GETUPVAL                         R5 4
     1105 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
     1107 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
     1109 GETUPVAL                         R5 4
     1110 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
     1112 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
     1114 GETUPVAL                         R5 4
     1115 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
     1117 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
     1119 GETUPVAL                         R5 4
     1120 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
     1122 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
     1124 CALL                             R2 2 1
     1125 SETTABLEKS                       R2 R1 K18 ["Chest"]
     1127 GETUPVAL                         R2 2
     1128 GETTABLEKS                       R2 R2 K25 ["createElement"]
     1130 GETUPVAL                         R3 3
     1131 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
     1132 GETIMPORT                        R5 K65 [Enum.RigLabel.Root]
     1134 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
     1136 GETIMPORT                        R5 K44 [Vector2.new]
     1138 LOADN                            R6 96
     1139 LOADN                            R7 180
     1140 CALL                             R5 2 1
     1141 SETTABLEKS                       R5 R4 K27 ["position"]
     1143 GETUPVAL                         R5 4
     1144 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
     1146 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
     1148 GETIMPORT                        R6 K65 [Enum.RigLabel.Root]
     1150 GETTABLE                         R5 R0 R6
     1151 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
     1153 GETUPVAL                         R5 4
     1154 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
     1156 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
     1158 GETUPVAL                         R5 4
     1159 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
     1161 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
     1163 GETUPVAL                         R5 4
     1164 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
     1166 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
     1168 GETUPVAL                         R5 4
     1169 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
     1171 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
     1173 GETUPVAL                         R5 4
     1174 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
     1176 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
     1178 GETUPVAL                         R5 4
     1179 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
     1181 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
     1183 CALL                             R2 2 1
     1184 SETTABLEKS                       R2 R1 K19 ["Root"]
     1186 GETUPVAL                         R2 2
     1187 GETTABLEKS                       R2 R2 K25 ["createElement"]
     1189 GETUPVAL                         R3 3
     1190 DUPTABLE                         R4 K46 [{["jointLabel"], ["position"], ["optional"] = False, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
     1191 GETIMPORT                        R5 K66 [Enum.RigLabel.Waist]
     1193 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
     1195 GETIMPORT                        R5 K44 [Vector2.new]
     1197 LOADN                            R6 96
     1198 LOADN                            R7 144
     1199 CALL                             R5 2 1
     1200 SETTABLEKS                       R5 R4 K27 ["position"]
     1202 GETUPVAL                         R5 4
     1203 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
     1205 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
     1207 GETIMPORT                        R6 K66 [Enum.RigLabel.Waist]
     1209 GETTABLE                         R5 R0 R6
     1210 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
     1212 GETUPVAL                         R5 4
     1213 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
     1215 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
     1217 GETUPVAL                         R5 4
     1218 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
     1220 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
     1222 GETUPVAL                         R5 4
     1223 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
     1225 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
     1227 GETUPVAL                         R5 4
     1228 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
     1230 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
     1232 GETUPVAL                         R5 4
     1233 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
     1235 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
     1237 GETUPVAL                         R5 4
     1238 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
     1240 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
     1242 CALL                             R2 2 1
     1243 SETTABLEKS                       R2 R1 K20 ["Waist"]
     1245 GETUPVAL                         R2 2
     1246 GETTABLEKS                       R2 R2 K25 ["createElement"]
     1248 GETUPVAL                         R3 3
     1249 DUPTABLE                         R4 K38 [{["jointLabel"], ["position"], ["optional"] = True, ["selectedJoint"], ["mappedJoint"], ["armedRigLabel"], ["onArmJoint"], ["onMapJoint"], ["counterpartHoveredJointName"], ["onDotHoverEnter"], ["onDotHoverLeave"]}]
     1250 GETIMPORT                        R5 K67 [Enum.RigLabel.Spine]
     1252 SETTABLEKS                       R5 R4 K26 ["jointLabel"]
     1254 GETIMPORT                        R5 K44 [Vector2.new]
     1256 LOADN                            R6 96
     1257 LOADN                            R7 121
     1258 CALL                             R5 2 1
     1259 SETTABLEKS                       R5 R4 K27 ["position"]
     1261 GETUPVAL                         R5 4
     1262 GETTABLEKS                       R5 R5 K30 ["selectedJoint"]
     1264 SETTABLEKS                       R5 R4 K30 ["selectedJoint"]
     1266 GETIMPORT                        R6 K67 [Enum.RigLabel.Spine]
     1268 GETTABLE                         R5 R0 R6
     1269 SETTABLEKS                       R5 R4 K31 ["mappedJoint"]
     1271 GETUPVAL                         R5 4
     1272 GETTABLEKS                       R5 R5 K32 ["armedRigLabel"]
     1274 SETTABLEKS                       R5 R4 K32 ["armedRigLabel"]
     1276 GETUPVAL                         R5 4
     1277 GETTABLEKS                       R5 R5 K33 ["onArmJoint"]
     1279 SETTABLEKS                       R5 R4 K33 ["onArmJoint"]
     1281 GETUPVAL                         R5 4
     1282 GETTABLEKS                       R5 R5 K34 ["onMapJoint"]
     1284 SETTABLEKS                       R5 R4 K34 ["onMapJoint"]
     1286 GETUPVAL                         R5 4
     1287 GETTABLEKS                       R5 R5 K35 ["counterpartHoveredJointName"]
     1289 SETTABLEKS                       R5 R4 K35 ["counterpartHoveredJointName"]
     1291 GETUPVAL                         R5 4
     1292 GETTABLEKS                       R5 R5 K36 ["onDotHoverEnter"]
     1294 SETTABLEKS                       R5 R4 K36 ["onDotHoverEnter"]
     1296 GETUPVAL                         R5 4
     1297 GETTABLEKS                       R5 R5 K37 ["onDotHoverLeave"]
     1299 SETTABLEKS                       R5 R4 K37 ["onDotHoverLeave"]
     1301 CALL                             R2 2 1
     1302 SETTABLEKS                       R2 R1 K21 ["Spine"]
     1304 GETUPVAL                         R2 2
     1305 GETTABLEKS                       R2 R2 K25 ["createElement"]
     1307 GETUPVAL                         R3 5
     1308 DUPTABLE                         R4 K73 [{["position"], ["side"] = "right", ["isMapped"], ["onNavigateToHand"], ["rigDescriptor"]}]
     1309 GETIMPORT                        R5 K44 [Vector2.new]
     1311 LOADN                            R6 19
     1312 LOADN                            R7 198
     1313 CALL                             R5 2 1
     1314 SETTABLEKS                       R5 R4 K27 ["position"]
     1316 GETIMPORT                        R7 K51 [Enum.RigLabel.RightWrist]
     1318 GETTABLE                         R6 R0 R7
     1319 JUMPIFNOTEQKNIL                  R6 ; [+2]
     1321 LOADB                            R5 0 +1
     1322 LOADB                            R5 1
     1323 SETTABLEKS                       R5 R4 K70 ["isMapped"]
     1325 GETUPVAL                         R5 4
     1326 GETTABLEKS                       R5 R5 K71 ["onNavigateToHand"]
     1328 SETTABLEKS                       R5 R4 K71 ["onNavigateToHand"]
     1330 GETUPVAL                         R6 6
     1331 CALL                             R6 0 1
     1332 JUMPIFNOT                        R6 ; [+4]
     1333 GETUPVAL                         R5 4
     1334 GETTABLEKS                       R5 R5 K72 ["rigDescriptor"]
     1336 JUMP                             ; [+1]
     1337 LOADNIL                          R5
     1338 SETTABLEKS                       R5 R4 K72 ["rigDescriptor"]
     1340 CALL                             R2 2 1
     1341 SETTABLEKS                       R2 R1 K22 ["RightHandDot"]
     1343 GETUPVAL                         R2 2
     1344 GETTABLEKS                       R2 R2 K25 ["createElement"]
     1346 GETUPVAL                         R3 5
     1347 DUPTABLE                         R4 K75 [{["position"], ["side"] = "left", ["isMapped"], ["onNavigateToHand"], ["rigDescriptor"]}]
     1348 GETIMPORT                        R5 K44 [Vector2.new]
     1350 LOADN                            R6 171
     1351 LOADN                            R7 197
     1352 CALL                             R5 2 1
     1353 SETTABLEKS                       R5 R4 K27 ["position"]
     1355 GETIMPORT                        R7 K59 [Enum.RigLabel.LeftWrist]
     1357 GETTABLE                         R6 R0 R7
     1358 JUMPIFNOTEQKNIL                  R6 ; [+2]
     1360 LOADB                            R5 0 +1
     1361 LOADB                            R5 1
     1362 SETTABLEKS                       R5 R4 K70 ["isMapped"]
     1364 GETUPVAL                         R5 4
     1365 GETTABLEKS                       R5 R5 K71 ["onNavigateToHand"]
     1367 SETTABLEKS                       R5 R4 K71 ["onNavigateToHand"]
     1369 GETUPVAL                         R6 6
     1370 CALL                             R6 0 1
     1371 JUMPIFNOT                        R6 ; [+4]
     1372 GETUPVAL                         R5 4
     1373 GETTABLEKS                       R5 R5 K72 ["rigDescriptor"]
     1375 JUMP                             ; [+1]
     1376 LOADNIL                          R5
     1377 SETTABLEKS                       R5 R4 K72 ["rigDescriptor"]
     1379 CALL                             R2 2 1
     1380 SETTABLEKS                       R2 R1 K23 ["LeftHandDot"]
     1382 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["DOCS_URL"]
        4 NAMECALL                         R0 R0 K1 ["OpenBrowserWindow"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useCallback"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 NEWTABLE                         R3 0 1
        7 GETTABLEKS                       R4 R0 K1 ["onClear"]
        9 SETLIST                          R3 R4 1 [1]
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 1
       13 CALL                             R2 0 1
       14 JUMPIFNOTEQKS                    R2 K2 ["Dark"] ; [+5]
       16 GETUPVAL                         R3 2
       17 GETTABLEKS                       R3 R3 K3 ["EMPTY_IMAGE_DARK"]
       19 JUMP                             ; [+3]
       20 GETUPVAL                         R3 2
       21 GETTABLEKS                       R3 R3 K4 ["EMPTY_IMAGE_LIGHT"]
       23 LOADB                            R4 0
       24 GETTABLEKS                       R5 R0 K5 ["rigDescriptor"]
       26 JUMPIFEQKNIL                     R5 ; [+7]
       28 GETTABLEKS                       R5 R0 K6 ["model"]
       30 JUMPIFNOTEQKNIL                  R5 ; [+2]
       32 LOADB                            R4 0 +1
       33 LOADB                            R4 1
       34 MOVE                             R5 R4
       35 JUMPIFNOT                        R5 ; [+2]
       36 GETTABLEKS                       R5 R0 K7 ["showMannequinImage"]
       38 GETUPVAL                         R6 3
       39 GETTABLEKS                       R7 R0 K5 ["rigDescriptor"]
       41 CALL                             R6 1 1
       42 GETTABLEKS                       R6 R6 K8 ["labelMap"]
       44 GETUPVAL                         R7 0
       45 GETTABLEKS                       R7 R7 K9 ["useMemo"]
       47 NEWCLOSURE                       R8 P1
       48 CAPTURE                          VAL R6
       49 NEWTABLE                         R9 0 1
       51 MOVE                             R10 R6
       52 SETLIST                          R9 R10 1 [1]
       54 CALL                             R7 2 1
       55 GETUPVAL                         R8 0
       56 GETTABLEKS                       R8 R8 K9 ["useMemo"]
       58 NEWCLOSURE                       R9 P2
       59 CAPTURE                          VAL R5
       60 CAPTURE                          VAL R7
       61 CAPTURE                          UPVAL U0
       62 CAPTURE                          UPVAL U4
       63 CAPTURE                          VAL R0
       64 CAPTURE                          UPVAL U5
       65 CAPTURE                          UPVAL U6
       66 NEWTABLE                         R10 0 11
       68 MOVE                             R11 R5
       69 MOVE                             R12 R7
       70 GETTABLEKS                       R13 R0 K5 ["rigDescriptor"]
       72 GETTABLEKS                       R14 R0 K10 ["armedRigLabel"]
       74 GETTABLEKS                       R15 R0 K11 ["selectedJoint"]
       76 GETTABLEKS                       R16 R0 K12 ["counterpartHoveredJointName"]
       78 GETTABLEKS                       R17 R0 K13 ["onArmJoint"]
       80 GETTABLEKS                       R18 R0 K14 ["onMapJoint"]
       82 GETTABLEKS                       R19 R0 K15 ["onDotHoverEnter"]
       84 GETTABLEKS                       R20 R0 K16 ["onDotHoverLeave"]
       86 GETTABLEKS                       R21 R0 K17 ["onNavigateToHand"]
       88 SETLIST                          R10 R11 11 [1]
       90 CALL                             R8 2 1
       91 LOADNIL                          R9
       92 JUMPIF                           R4 ; [+388]
       93 LOADNIL                          R10
       94 LOADNIL                          R11
       95 LOADNIL                          R12
       96 GETTABLEKS                       R13 R0 K18 ["detectedHrd"]
       98 JUMPIFNOT                        R13 ; [+19]
       99 GETTABLEKS                       R13 R0 K19 ["localization"]
      101 LOADK                            R15 K20 ["Mannequin"]
      102 LOADK                            R16 K21 ["HrdDetected"]
      103 NAMECALL                         R13 R13 K22 ["getText"]
      105 CALL                             R13 3 1
      106 MOVE                             R10 R13
      107 GETTABLEKS                       R13 R0 K19 ["localization"]
      109 LOADK                            R15 K20 ["Mannequin"]
      110 LOADK                            R16 K23 ["SelectHrd"]
      111 NAMECALL                         R13 R13 K22 ["getText"]
      113 CALL                             R13 3 1
      114 MOVE                             R11 R13
      115 GETTABLEKS                       R12 R0 K24 ["onSelectHrd"]
      117 JUMP                             ; [+32]
      118 GETTABLEKS                       R13 R0 K25 ["hasModel"]
      120 JUMPIFNOT                        R13 ; [+19]
      121 GETTABLEKS                       R13 R0 K19 ["localization"]
      123 LOADK                            R15 K20 ["Mannequin"]
      124 LOADK                            R16 K26 ["NoHrd"]
      125 NAMECALL                         R13 R13 K22 ["getText"]
      127 CALL                             R13 3 1
      128 MOVE                             R10 R13
      129 GETTABLEKS                       R13 R0 K19 ["localization"]
      131 LOADK                            R15 K20 ["Mannequin"]
      132 LOADK                            R16 K27 ["CreateHrd"]
      133 NAMECALL                         R13 R13 K22 ["getText"]
      135 CALL                             R13 3 1
      136 MOVE                             R11 R13
      137 GETTABLEKS                       R12 R0 K28 ["onCreateHrd"]
      139 JUMP                             ; [+10]
      140 GETTABLEKS                       R13 R0 K19 ["localization"]
      142 LOADK                            R15 K20 ["Mannequin"]
      143 LOADK                            R16 K29 ["SelectHRDPlaceholder"]
      144 NAMECALL                         R13 R13 K22 ["getText"]
      146 CALL                             R13 3 1
      147 MOVE                             R10 R13
      148 LOADNIL                          R11
      149 LOADNIL                          R12
      150 GETUPVAL                         R13 0
      151 GETTABLEKS                       R13 R13 K30 ["createElement"]
      153 GETUPVAL                         R14 7
      154 GETTABLEKS                       R14 R14 K31 ["View"]
      156 DUPTABLE                         R15 K35 [{["tag"] = "col align-x-center align-y-center gap-small", ["Size"]}]
      157 GETIMPORT                        R16 K38 [UDim2.fromScale]
      159 LOADN                            R17 1
      160 LOADN                            R18 1
      161 CALL                             R16 2 1
      162 SETTABLEKS                       R16 R15 K34 ["Size"]
      164 DUPTABLE                         R16 K45 [{"Padding", "Title", "Placeholder", "Backdrop", "Documentation", "Button"}]
      165 GETUPVAL                         R17 0
      166 GETTABLEKS                       R17 R17 K30 ["createElement"]
      168 LOADK                            R18 K46 ["UIPadding"]
      169 DUPTABLE                         R19 K49 [{"PaddingLeft", "PaddingRight"}]
      170 GETIMPORT                        R20 K52 [UDim.new]
      172 LOADN                            R21 0
      173 LOADN                            R22 12
      174 CALL                             R20 2 1
      175 SETTABLEKS                       R20 R19 K47 ["PaddingLeft"]
      177 GETIMPORT                        R20 K52 [UDim.new]
      179 LOADN                            R21 0
      180 LOADN                            R22 12
      181 CALL                             R20 2 1
      182 SETTABLEKS                       R20 R19 K48 ["PaddingRight"]
      184 CALL                             R17 2 1
      185 SETTABLEKS                       R17 R16 K39 ["Padding"]
      187 GETUPVAL                         R18 8
      188 CALL                             R18 0 1
      189 JUMPIFNOT                        R18 ; [+29]
      190 GETUPVAL                         R17 0
      191 GETTABLEKS                       R17 R17 K30 ["createElement"]
      193 GETUPVAL                         R18 7
      194 GETTABLEKS                       R18 R18 K53 ["Text"]
      196 DUPTABLE                         R19 K58 [{["LayoutOrder"] = 1, ["tag"] = "text-heading-small", ["Size"], ["AutomaticSize"], ["Text"]}]
      197 GETIMPORT                        R20 K38 [UDim2.fromScale]
      199 LOADN                            R21 1
      200 LOADN                            R22 0
      201 CALL                             R20 2 1
      202 SETTABLEKS                       R20 R19 K34 ["Size"]
      204 GETIMPORT                        R20 K61 [Enum.AutomaticSize.Y]
      206 SETTABLEKS                       R20 R19 K57 ["AutomaticSize"]
      208 GETTABLEKS                       R20 R0 K19 ["localization"]
      210 LOADK                            R22 K20 ["Mannequin"]
      211 LOADK                            R23 K40 ["Title"]
      212 NAMECALL                         R20 R20 K22 ["getText"]
      214 CALL                             R20 3 1
      215 SETTABLEKS                       R20 R19 K53 ["Text"]
      217 CALL                             R17 2 1
      218 JUMP                             ; [+1]
      219 LOADNIL                          R17
      220 SETTABLEKS                       R17 R16 K40 ["Title"]
      222 GETUPVAL                         R17 0
      223 GETTABLEKS                       R17 R17 K30 ["createElement"]
      225 GETUPVAL                         R18 7
      226 GETTABLEKS                       R18 R18 K53 ["Text"]
      228 DUPTABLE                         R19 K63 [{["LayoutOrder"] = 2, ["tag"], ["Size"], ["AutomaticSize"], ["Text"]}]
      229 GETUPVAL                         R21 8
      230 CALL                             R21 0 1
      231 JUMPIFNOT                        R21 ; [+2]
      232 LOADK                            R20 K64 ["text-body-small"]
      233 JUMP                             ; [+1]
      234 LOADK                            R20 K65 ["text-caption-small"]
      235 SETTABLEKS                       R20 R19 K32 ["tag"]
      237 GETIMPORT                        R20 K38 [UDim2.fromScale]
      239 LOADN                            R21 1
      240 LOADN                            R22 0
      241 CALL                             R20 2 1
      242 SETTABLEKS                       R20 R19 K34 ["Size"]
      244 GETIMPORT                        R20 K61 [Enum.AutomaticSize.Y]
      246 SETTABLEKS                       R20 R19 K57 ["AutomaticSize"]
      248 SETTABLEKS                       R10 R19 K53 ["Text"]
      250 CALL                             R17 2 1
      251 SETTABLEKS                       R17 R16 K41 ["Placeholder"]
      253 GETUPVAL                         R18 8
      254 CALL                             R18 0 1
      255 JUMPIFNOT                        R18 ; [+39]
      256 GETUPVAL                         R17 0
      257 GETTABLEKS                       R17 R17 K30 ["createElement"]
      259 GETUPVAL                         R18 7
      260 GETTABLEKS                       R18 R18 K66 ["Image"]
      262 DUPTABLE                         R19 K70 [{"Image", "Position", "aspectRatio", "AnchorPoint", "Size"}]
      263 SETTABLEKS                       R3 R19 K66 ["Image"]
      265 GETIMPORT                        R20 K38 [UDim2.fromScale]
      267 LOADK                            R21 K71 [0.5]
      268 LOADK                            R22 K72 [0.3]
      269 CALL                             R20 2 1
      270 SETTABLEKS                       R20 R19 K67 ["Position"]
      272 DUPTABLE                         R20 K75 [{["AspectRatio"] = 1, ["DominantAxis"]}]
      273 GETIMPORT                        R21 K77 [Enum.DominantAxis.Width]
      275 SETTABLEKS                       R21 R20 K74 ["DominantAxis"]
      277 SETTABLEKS                       R20 R19 K68 ["aspectRatio"]
      279 GETIMPORT                        R20 K79 [Vector2.new]
      281 LOADK                            R21 K71 [0.5]
      282 LOADK                            R22 K71 [0.5]
      283 CALL                             R20 2 1
      284 SETTABLEKS                       R20 R19 K69 ["AnchorPoint"]
      286 GETIMPORT                        R20 K38 [UDim2.fromScale]
      288 LOADK                            R21 K71 [0.5]
      289 LOADK                            R22 K71 [0.5]
      290 CALL                             R20 2 1
      291 SETTABLEKS                       R20 R19 K34 ["Size"]
      293 CALL                             R17 2 1
      294 JUMP                             ; [+1]
      295 LOADNIL                          R17
      296 SETTABLEKS                       R17 R16 K42 ["Backdrop"]
      298 GETUPVAL                         R18 8
      299 CALL                             R18 0 1
      300 JUMPIFNOT                        R18 ; [+42]
      301 JUMPIF                           R12 ; [+41]
      302 GETUPVAL                         R17 0
      303 GETTABLEKS                       R17 R17 K30 ["createElement"]
      305 GETUPVAL                         R18 7
      306 GETTABLEKS                       R18 R18 K44 ["Button"]
      308 DUPTABLE                         R19 K85 [{["LayoutOrder"] = 3, ["text"], ["variant"], ["size"], ["onActivated"]}]
      309 GETTABLEKS                       R20 R0 K19 ["localization"]
      311 LOADK                            R22 K20 ["Mannequin"]
      312 LOADK                            R23 K43 ["Documentation"]
      313 NAMECALL                         R20 R20 K22 ["getText"]
      315 CALL                             R20 3 1
      316 SETTABLEKS                       R20 R19 K81 ["text"]
      318 GETUPVAL                         R20 7
      319 GETTABLEKS                       R20 R20 K86 ["Enums"]
      321 GETTABLEKS                       R20 R20 K87 ["ButtonVariant"]
      323 GETTABLEKS                       R20 R20 K88 ["Link"]
      325 SETTABLEKS                       R20 R19 K82 ["variant"]
      327 GETUPVAL                         R20 7
      328 GETTABLEKS                       R20 R20 K86 ["Enums"]
      330 GETTABLEKS                       R20 R20 K89 ["InputSize"]
      332 GETTABLEKS                       R20 R20 K90 ["Small"]
      334 SETTABLEKS                       R20 R19 K83 ["size"]
      336 DUPCLOSURE                       R20 K91 [PROTO_9]
      337 CAPTURE                          UPVAL U9
      338 CAPTURE                          UPVAL U2
      339 SETTABLEKS                       R20 R19 K84 ["onActivated"]
      341 CALL                             R17 2 1
      342 JUMP                             ; [+1]
      343 LOADNIL                          R17
      344 SETTABLEKS                       R17 R16 K43 ["Documentation"]
      346 JUMPIFNOT                        R12 ; [+128]
      347 GETUPVAL                         R18 10
      348 CALL                             R18 0 1
      349 JUMPIFNOT                        R18 ; [+38]
      350 GETUPVAL                         R17 0
      351 GETTABLEKS                       R17 R17 K30 ["createElement"]
      353 GETUPVAL                         R18 7
      354 GETTABLEKS                       R18 R18 K44 ["Button"]
      356 DUPTABLE                         R19 K94 [{["LayoutOrder"] = 4, ["text"], ["variant"], ["size"], ["width"], ["onActivated"]}]
      357 SETTABLEKS                       R11 R19 K81 ["text"]
      359 GETUPVAL                         R20 7
      360 GETTABLEKS                       R20 R20 K86 ["Enums"]
      362 GETTABLEKS                       R20 R20 K87 ["ButtonVariant"]
      364 GETTABLEKS                       R20 R20 K95 ["Emphasis"]
      366 SETTABLEKS                       R20 R19 K82 ["variant"]
      368 GETUPVAL                         R20 7
      369 GETTABLEKS                       R20 R20 K86 ["Enums"]
      371 GETTABLEKS                       R20 R20 K89 ["InputSize"]
      373 GETTABLEKS                       R20 R20 K90 ["Small"]
      375 SETTABLEKS                       R20 R19 K83 ["size"]
      377 GETIMPORT                        R20 K52 [UDim.new]
      379 LOADN                            R21 0
      380 LOADN                            R22 160
      381 CALL                             R20 2 1
      382 SETTABLEKS                       R20 R19 K93 ["width"]
      384 SETTABLEKS                       R12 R19 K84 ["onActivated"]
      386 CALL                             R17 2 1
      387 JUMP                             ; [+86]
      388 GETUPVAL                         R17 0
      389 GETTABLEKS                       R17 R17 K30 ["createElement"]
      391 GETUPVAL                         R18 7
      392 GETTABLEKS                       R18 R18 K31 ["View"]
      394 DUPTABLE                         R19 K98 [{["LayoutOrder"] = 4, ["tag"] = "auto-xy bg-surface-200", ["onActivated"], ["stateLayer"]}]
      395 SETTABLEKS                       R12 R19 K84 ["onActivated"]
      397 DUPTABLE                         R20 K100 [{"affordance"}]
      398 GETUPVAL                         R21 7
      399 GETTABLEKS                       R21 R21 K86 ["Enums"]
      401 GETTABLEKS                       R21 R21 K101 ["StateLayerAffordance"]
      403 GETTABLEKS                       R21 R21 K102 ["Background"]
      405 SETTABLEKS                       R21 R20 K99 ["affordance"]
      407 SETTABLEKS                       R20 R19 K97 ["stateLayer"]
      409 DUPTABLE                         R20 K104 [{"Corner", "Padding", "Text"}]
      410 GETUPVAL                         R21 0
      411 GETTABLEKS                       R21 R21 K30 ["createElement"]
      413 LOADK                            R22 K105 ["UICorner"]
      414 DUPTABLE                         R23 K107 [{"CornerRadius"}]
      415 GETIMPORT                        R24 K52 [UDim.new]
      417 LOADN                            R25 0
      418 LOADN                            R26 4
      419 CALL                             R24 2 1
      420 SETTABLEKS                       R24 R23 K106 ["CornerRadius"]
      422 CALL                             R21 2 1
      423 SETTABLEKS                       R21 R20 K103 ["Corner"]
      425 GETUPVAL                         R21 0
      426 GETTABLEKS                       R21 R21 K30 ["createElement"]
      428 LOADK                            R22 K46 ["UIPadding"]
      429 DUPTABLE                         R23 K110 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
      430 GETIMPORT                        R24 K52 [UDim.new]
      432 LOADN                            R25 0
      433 LOADN                            R26 12
      434 CALL                             R24 2 1
      435 SETTABLEKS                       R24 R23 K47 ["PaddingLeft"]
      437 GETIMPORT                        R24 K52 [UDim.new]
      439 LOADN                            R25 0
      440 LOADN                            R26 12
      441 CALL                             R24 2 1
      442 SETTABLEKS                       R24 R23 K48 ["PaddingRight"]
      444 GETIMPORT                        R24 K52 [UDim.new]
      446 LOADN                            R25 0
      447 LOADN                            R26 5
      448 CALL                             R24 2 1
      449 SETTABLEKS                       R24 R23 K108 ["PaddingTop"]
      451 GETIMPORT                        R24 K52 [UDim.new]
      453 LOADN                            R25 0
      454 LOADN                            R26 5
      455 CALL                             R24 2 1
      456 SETTABLEKS                       R24 R23 K109 ["PaddingBottom"]
      458 CALL                             R21 2 1
      459 SETTABLEKS                       R21 R20 K39 ["Padding"]
      461 GETUPVAL                         R21 0
      462 GETTABLEKS                       R21 R21 K30 ["createElement"]
      464 GETUPVAL                         R22 7
      465 GETTABLEKS                       R22 R22 K53 ["Text"]
      467 DUPTABLE                         R23 K112 [{["tag"] = "auto-xy text-caption-small", ["Text"]}]
      468 SETTABLEKS                       R11 R23 K53 ["Text"]
      470 CALL                             R21 2 1
      471 SETTABLEKS                       R21 R20 K53 ["Text"]
      473 CALL                             R17 3 1
      474 JUMPIF                           R17 ; [+1]
      475 LOADNIL                          R17
      476 SETTABLEKS                       R17 R16 K44 ["Button"]
      478 CALL                             R13 3 1
      479 MOVE                             R9 R13
      480 JUMP                             ; [+72]
      481 JUMPIFNOT                        R5 ; [+70]
      482 GETUPVAL                         R10 0
      483 GETTABLEKS                       R10 R10 K30 ["createElement"]
      485 GETUPVAL                         R11 7
      486 GETTABLEKS                       R11 R11 K66 ["Image"]
      488 DUPTABLE                         R12 K113 [{"Image", "aspectRatio", "Position", "AnchorPoint", "Size", "onActivated", "stateLayer"}]
      489 GETUPVAL                         R13 2
      490 GETTABLEKS                       R13 R13 K114 ["MANNEQUIN"]
      492 SETTABLEKS                       R13 R12 K66 ["Image"]
      494 DUPTABLE                         R13 K116 [{["AspectRatio"] = 0.4934725848563969, ["DominantAxis"]}]
      495 GETIMPORT                        R14 K118 [Enum.DominantAxis.Height]
      497 SETTABLEKS                       R14 R13 K74 ["DominantAxis"]
      499 SETTABLEKS                       R13 R12 K68 ["aspectRatio"]
      501 GETIMPORT                        R13 K38 [UDim2.fromScale]
      503 LOADK                            R14 K71 [0.5]
      504 LOADK                            R15 K71 [0.5]
      505 CALL                             R13 2 1
      506 SETTABLEKS                       R13 R12 K67 ["Position"]
      508 GETIMPORT                        R13 K79 [Vector2.new]
      510 LOADK                            R14 K71 [0.5]
      511 LOADK                            R15 K71 [0.5]
      512 CALL                             R13 2 1
      513 SETTABLEKS                       R13 R12 K69 ["AnchorPoint"]
      515 GETIMPORT                        R13 K38 [UDim2.fromScale]
      517 LOADN                            R14 1
      518 LOADN                            R15 1
      519 CALL                             R13 2 1
      520 SETTABLEKS                       R13 R12 K34 ["Size"]
      522 SETTABLEKS                       R1 R12 K84 ["onActivated"]
      524 DUPTABLE                         R13 K100 [{"affordance"}]
      525 GETUPVAL                         R14 7
      526 GETTABLEKS                       R14 R14 K86 ["Enums"]
      528 GETTABLEKS                       R14 R14 K101 ["StateLayerAffordance"]
      530 GETTABLEKS                       R14 R14 K119 ["None"]
      532 SETTABLEKS                       R14 R13 K99 ["affordance"]
      534 SETTABLEKS                       R13 R12 K97 ["stateLayer"]
      536 NEWTABLE                         R13 1 0
      538 GETUPVAL                         R14 0
      539 GETTABLEKS                       R14 R14 K30 ["createElement"]
      541 GETUPVAL                         R15 7
      542 GETTABLEKS                       R15 R15 K31 ["View"]
      544 DUPTABLE                         R16 K121 [{["tag"] = "size-full"}]
      545 MOVE                             R17 R8
      546 CALL                             R14 3 1
      547 SETTABLEKS                       R14 R13 K122 ["Dots"]
      549 CALL                             R10 3 1
      550 MOVE                             R9 R10
      551 JUMP                             ; [+1]
      552 LOADNIL                          R9
      553 GETUPVAL                         R10 0
      554 GETTABLEKS                       R10 R10 K30 ["createElement"]
      556 GETUPVAL                         R11 11
      557 DUPTABLE                         R12 K127 [{"title", "bodyVisible", "onClose", "content"}]
      558 GETTABLEKS                       R13 R0 K19 ["localization"]
      560 LOADK                            R15 K20 ["Mannequin"]
      561 LOADK                            R16 K40 ["Title"]
      562 NAMECALL                         R13 R13 K22 ["getText"]
      564 CALL                             R13 3 1
      565 SETTABLEKS                       R13 R12 K123 ["title"]
      567 JUMPIFNOT                        R4 ; [+2]
      568 MOVE                             R13 R5
      569 JUMP                             ; [+1]
      570 LOADB                            R13 1
      571 SETTABLEKS                       R13 R12 K124 ["bodyVisible"]
      573 GETTABLEKS                       R13 R0 K125 ["onClose"]
      575 SETTABLEKS                       R13 R12 K125 ["onClose"]
      577 DUPTABLE                         R13 K129 [{"Inner"}]
      578 SETTABLEKS                       R9 R13 K128 ["Inner"]
      580 SETTABLEKS                       R13 R12 K126 ["content"]
      582 CALL                             R10 2 -1
      583 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AdaptiveAnimationSupport"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Resources"]
       13 GETTABLEKS                       R2 R2 K8 ["Constants"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["Foundation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Components"]
       29 GETTABLEKS                       R4 R4 K12 ["MannequinPanel"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K9 ["Packages"]
       36 GETTABLEKS                       R5 R5 K13 ["React"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K9 ["Packages"]
       43 GETTABLEKS                       R6 R6 K14 ["StudioFoundation"]
       45 CALL                             R5 1 1
       46 GETTABLEKS                       R6 R2 K15 ["Hooks"]
       48 GETTABLEKS                       R6 R6 K16 ["useTokens"]
       50 GETTABLEKS                       R7 R5 K15 ["Hooks"]
       52 GETTABLEKS                       R7 R7 K17 ["useThemeName"]
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K6 ["Src"]
       58 GETTABLEKS                       R9 R9 K18 ["Types"]
       60 CALL                             R8 1 1
       61 GETIMPORT                        R9 K5 [require]
       63 GETTABLEKS                       R10 R0 K6 ["Src"]
       65 GETTABLEKS                       R10 R10 K11 ["Components"]
       67 GETTABLEKS                       R10 R10 K15 ["Hooks"]
       69 GETTABLEKS                       R10 R10 K19 ["useMappedInstances"]
       71 CALL                             R9 1 1
       72 GETIMPORT                        R10 K5 [require]
       74 GETTABLEKS                       R11 R0 K6 ["Src"]
       76 GETTABLEKS                       R11 R11 K11 ["Components"]
       78 GETTABLEKS                       R11 R11 K15 ["Hooks"]
       80 GETTABLEKS                       R11 R11 K20 ["useHandIcon"]
       82 CALL                             R10 1 1
       83 GETIMPORT                        R11 K5 [require]
       85 GETTABLEKS                       R12 R0 K6 ["Src"]
       87 GETTABLEKS                       R12 R12 K21 ["Flags"]
       89 GETTABLEKS                       R12 R12 K22 ["getFFlagAdaptiveAnimationHandRigQoL"]
       91 CALL                             R11 1 1
       92 GETIMPORT                        R12 K5 [require]
       94 GETTABLEKS                       R13 R0 K6 ["Src"]
       96 GETTABLEKS                       R13 R13 K21 ["Flags"]
       98 GETTABLEKS                       R13 R13 K23 ["getFFlagAdaptiveAnimationLargerCreateButton"]
      100 CALL                             R12 1 1
      101 GETIMPORT                        R13 K5 [require]
      103 GETTABLEKS                       R14 R0 K6 ["Src"]
      105 GETTABLEKS                       R14 R14 K21 ["Flags"]
      107 GETTABLEKS                       R14 R14 K24 ["getFFlagAdaptiveAnimationEmptyStateRefactor"]
      109 CALL                             R13 1 1
      110 GETIMPORT                        R14 K26 [game]
      112 LOADK                            R16 K27 ["BrowserService"]
      113 NAMECALL                         R14 R14 K28 ["GetService"]
      115 CALL                             R14 2 1
      116 DUPCLOSURE                       R15 K29 [PROTO_2]
      117 CAPTURE                          VAL R6
      118 CAPTURE                          VAL R4
      119 CAPTURE                          VAL R11
      120 CAPTURE                          VAL R2
      121 DUPCLOSURE                       R16 K30 [PROTO_5]
      122 CAPTURE                          VAL R6
      123 CAPTURE                          VAL R4
      124 CAPTURE                          VAL R10
      125 CAPTURE                          VAL R11
      126 CAPTURE                          VAL R2
      127 DUPCLOSURE                       R17 K31 [PROTO_10]
      128 CAPTURE                          VAL R4
      129 CAPTURE                          VAL R7
      130 CAPTURE                          VAL R1
      131 CAPTURE                          VAL R9
      132 CAPTURE                          VAL R15
      133 CAPTURE                          VAL R16
      134 CAPTURE                          VAL R11
      135 CAPTURE                          VAL R2
      136 CAPTURE                          VAL R13
      137 CAPTURE                          VAL R14
      138 CAPTURE                          VAL R12
      139 CAPTURE                          VAL R3
      140 RETURN                           R17 1
