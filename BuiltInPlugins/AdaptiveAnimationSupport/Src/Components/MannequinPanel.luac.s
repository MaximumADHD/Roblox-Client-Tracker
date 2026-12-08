PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["bodyVisible"]
        3 JUMPIFEQKNIL                     R0 ; [+6]
        5 GETUPVAL                         R0 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["bodyVisible"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["useState"]
        5 GETTABLEKS                       R4 R0 K1 ["bodyVisible"]
        7 JUMPIFEQKNIL                     R4 ; [+4]
        9 GETTABLEKS                       R3 R0 K1 ["bodyVisible"]
       11 JUMP                             ; [+1]
       12 LOADB                            R3 1
       13 CALL                             R2 1 2
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K2 ["useEffect"]
       17 NEWCLOSURE                       R5 P0
       18 CAPTURE                          VAL R0
       19 CAPTURE                          VAL R3
       20 NEWTABLE                         R6 0 1
       22 GETTABLEKS                       R7 R0 K1 ["bodyVisible"]
       24 SETLIST                          R6 R7 1 [1]
       26 CALL                             R4 2 0
       27 GETTABLEKS                       R5 R0 K3 ["breadcrumb"]
       29 JUMPIFEQKNIL                     R5 ; [+3]
       31 LOADN                            R4 48
       32 JUMP                             ; [+1]
       33 LOADN                            R4 24
       34 GETUPVAL                         R5 1
       35 GETTABLEKS                       R5 R5 K4 ["createElement"]
       37 GETUPVAL                         R6 2
       38 GETTABLEKS                       R6 R6 K5 ["View"]
       40 DUPTABLE                         R7 K12 [{["tag"] = "anchor-top-right", ["Position"], ["Size"], ["ClipsDescendants"] = True}]
       41 GETIMPORT                        R8 K15 [UDim2.new]
       43 LOADN                            R9 1
       44 LOADN                            R10 -16
       45 LOADN                            R11 0
       46 LOADN                            R12 18
       47 CALL                             R8 4 1
       48 SETTABLEKS                       R8 R7 K8 ["Position"]
       50 JUMPIFNOT                        R2 ; [+6]
       51 GETIMPORT                        R8 K17 [UDim2.fromOffset]
       53 LOADN                            R9 270
       54 LOADN                            R10 420
       55 CALL                             R8 2 1
       56 JUMP                             ; [+5]
       57 GETIMPORT                        R8 K17 [UDim2.fromOffset]
       59 LOADN                            R9 270
       60 LOADN                            R10 24
       61 CALL                             R8 2 1
       62 SETTABLEKS                       R8 R7 K9 ["Size"]
       64 DUPTABLE                         R8 K21 [{"Header", "Breadcrumb", "Content"}]
       65 GETUPVAL                         R9 1
       66 GETTABLEKS                       R9 R9 K4 ["createElement"]
       68 GETUPVAL                         R10 2
       69 GETTABLEKS                       R10 R10 K5 ["View"]
       71 DUPTABLE                         R11 K23 [{["tag"] = "bg-surface-300", ["Position"], ["Size"]}]
       72 GETIMPORT                        R12 K15 [UDim2.new]
       74 LOADN                            R13 0
       75 LOADN                            R14 0
       76 LOADN                            R15 0
       77 LOADN                            R16 0
       78 CALL                             R12 4 1
       79 SETTABLEKS                       R12 R11 K8 ["Position"]
       81 GETIMPORT                        R12 K15 [UDim2.new]
       83 LOADN                            R13 1
       84 LOADN                            R14 0
       85 LOADN                            R15 0
       86 LOADN                            R16 24
       87 CALL                             R12 4 1
       88 SETTABLEKS                       R12 R11 K9 ["Size"]
       90 DUPTABLE                         R12 K26 [{"Title", "CloseButton"}]
       91 GETUPVAL                         R13 1
       92 GETTABLEKS                       R13 R13 K4 ["createElement"]
       94 GETUPVAL                         R14 2
       95 GETTABLEKS                       R14 R14 K5 ["View"]
       97 DUPTABLE                         R15 K28 [{["Position"], ["Size"], ["tag"] = "col align-y-center"}]
       98 GETIMPORT                        R16 K17 [UDim2.fromOffset]
      100 LOADN                            R17 8
      101 LOADN                            R18 0
      102 CALL                             R16 2 1
      103 SETTABLEKS                       R16 R15 K8 ["Position"]
      105 GETIMPORT                        R16 K15 [UDim2.new]
      107 LOADN                            R17 1
      108 LOADN                            R18 -32
      109 LOADN                            R19 1
      110 LOADN                            R20 0
      111 CALL                             R16 4 1
      112 SETTABLEKS                       R16 R15 K9 ["Size"]
      114 DUPTABLE                         R16 K30 [{"TitleText"}]
      115 GETUPVAL                         R17 1
      116 GETTABLEKS                       R17 R17 K4 ["createElement"]
      118 GETUPVAL                         R18 2
      119 GETTABLEKS                       R18 R18 K31 ["Text"]
      121 DUPTABLE                         R19 K33 [{["tag"] = "auto-xy text-caption-small", ["Text"]}]
      122 GETTABLEKS                       R20 R0 K34 ["title"]
      124 SETTABLEKS                       R20 R19 K31 ["Text"]
      126 CALL                             R17 2 1
      127 SETTABLEKS                       R17 R16 K29 ["TitleText"]
      129 CALL                             R13 3 1
      130 SETTABLEKS                       R13 R12 K24 ["Title"]
      132 GETUPVAL                         R13 1
      133 GETTABLEKS                       R13 R13 K4 ["createElement"]
      135 GETUPVAL                         R14 2
      136 GETTABLEKS                       R14 R14 K5 ["View"]
      138 DUPTABLE                         R15 K38 [{["Position"], ["Size"], ["tag"] = "col align-x-center align-y-center", ["onActivated"], ["stateLayer"]}]
      139 GETIMPORT                        R16 K15 [UDim2.new]
      141 LOADN                            R17 1
      142 LOADN                            R18 -24
      143 LOADN                            R19 0
      144 LOADN                            R20 0
      145 CALL                             R16 4 1
      146 SETTABLEKS                       R16 R15 K8 ["Position"]
      148 GETIMPORT                        R16 K15 [UDim2.new]
      150 LOADN                            R17 0
      151 LOADN                            R18 24
      152 LOADN                            R19 1
      153 LOADN                            R20 0
      154 CALL                             R16 4 1
      155 SETTABLEKS                       R16 R15 K9 ["Size"]
      157 GETTABLEKS                       R16 R0 K39 ["onClose"]
      159 SETTABLEKS                       R16 R15 K36 ["onActivated"]
      161 DUPTABLE                         R16 K41 [{"affordance"}]
      162 GETUPVAL                         R17 2
      163 GETTABLEKS                       R17 R17 K42 ["Enums"]
      165 GETTABLEKS                       R17 R17 K43 ["StateLayerAffordance"]
      167 GETTABLEKS                       R17 R17 K44 ["Background"]
      169 SETTABLEKS                       R17 R16 K40 ["affordance"]
      171 SETTABLEKS                       R16 R15 K37 ["stateLayer"]
      173 DUPTABLE                         R16 K46 [{"Icon"}]
      174 GETUPVAL                         R17 1
      175 GETTABLEKS                       R17 R17 K4 ["createElement"]
      177 GETUPVAL                         R18 2
      178 GETTABLEKS                       R18 R18 K45 ["Icon"]
      180 DUPTABLE                         R19 K49 [{"name", "size"}]
      181 GETUPVAL                         R20 2
      182 GETTABLEKS                       R20 R20 K42 ["Enums"]
      184 GETTABLEKS                       R20 R20 K50 ["IconName"]
      186 GETTABLEKS                       R20 R20 K51 ["XSmall"]
      188 SETTABLEKS                       R20 R19 K47 ["name"]
      190 GETUPVAL                         R20 2
      191 GETTABLEKS                       R20 R20 K42 ["Enums"]
      193 GETTABLEKS                       R20 R20 K52 ["IconSize"]
      195 GETTABLEKS                       R20 R20 K53 ["Medium"]
      197 SETTABLEKS                       R20 R19 K48 ["size"]
      199 CALL                             R17 2 1
      200 SETTABLEKS                       R17 R16 K45 ["Icon"]
      202 CALL                             R13 3 1
      203 SETTABLEKS                       R13 R12 K25 ["CloseButton"]
      205 CALL                             R9 3 1
      206 SETTABLEKS                       R9 R8 K18 ["Header"]
      208 JUMPIFNOT                        R2 ; [+44]
      209 GETTABLEKS                       R10 R0 K3 ["breadcrumb"]
      211 JUMPIFEQKNIL                     R10 ; [+41]
      213 GETUPVAL                         R9 1
      214 GETTABLEKS                       R9 R9 K4 ["createElement"]
      216 GETUPVAL                         R10 2
      217 GETTABLEKS                       R10 R10 K5 ["View"]
      219 DUPTABLE                         R11 K55 [{"backgroundStyle", "Position", "Size"}]
      220 DUPTABLE                         R12 K59 [{["Color3"], ["Transparency"] = 0.25}]
      221 GETTABLEKS                       R13 R1 K60 ["Color"]
      223 GETTABLEKS                       R13 R13 K61 ["Surface"]
      225 GETTABLEKS                       R13 R13 K62 ["Surface_300"]
      227 GETTABLEKS                       R13 R13 K56 ["Color3"]
      229 SETTABLEKS                       R13 R12 K56 ["Color3"]
      231 SETTABLEKS                       R12 R11 K54 ["backgroundStyle"]
      233 GETIMPORT                        R12 K17 [UDim2.fromOffset]
      235 LOADN                            R13 0
      236 LOADN                            R14 24
      237 CALL                             R12 2 1
      238 SETTABLEKS                       R12 R11 K8 ["Position"]
      240 GETIMPORT                        R12 K15 [UDim2.new]
      242 LOADN                            R13 1
      243 LOADN                            R14 0
      244 LOADN                            R15 0
      245 LOADN                            R16 24
      246 CALL                             R12 4 1
      247 SETTABLEKS                       R12 R11 K9 ["Size"]
      249 GETTABLEKS                       R12 R0 K3 ["breadcrumb"]
      251 CALL                             R9 3 1
      252 JUMP                             ; [+1]
      253 LOADNIL                          R9
      254 SETTABLEKS                       R9 R8 K19 ["Breadcrumb"]
      256 JUMPIFNOT                        R2 ; [+40]
      257 GETUPVAL                         R9 1
      258 GETTABLEKS                       R9 R9 K4 ["createElement"]
      260 GETUPVAL                         R10 2
      261 GETTABLEKS                       R10 R10 K5 ["View"]
      263 DUPTABLE                         R11 K55 [{"backgroundStyle", "Position", "Size"}]
      264 DUPTABLE                         R12 K64 [{["Color3"], ["Transparency"] = 0.5}]
      265 GETTABLEKS                       R13 R1 K60 ["Color"]
      267 GETTABLEKS                       R13 R13 K61 ["Surface"]
      269 GETTABLEKS                       R13 R13 K62 ["Surface_300"]
      271 GETTABLEKS                       R13 R13 K56 ["Color3"]
      273 SETTABLEKS                       R13 R12 K56 ["Color3"]
      275 SETTABLEKS                       R12 R11 K54 ["backgroundStyle"]
      277 GETIMPORT                        R12 K17 [UDim2.fromOffset]
      279 LOADN                            R13 0
      280 MOVE                             R14 R4
      281 CALL                             R12 2 1
      282 SETTABLEKS                       R12 R11 K8 ["Position"]
      284 GETIMPORT                        R12 K15 [UDim2.new]
      286 LOADN                            R13 1
      287 LOADN                            R14 0
      288 LOADN                            R15 1
      289 MINUS                            R16 R4
      290 CALL                             R12 4 1
      291 SETTABLEKS                       R12 R11 K9 ["Size"]
      293 GETTABLEKS                       R12 R0 K65 ["content"]
      295 CALL                             R9 3 1
      296 JUMP                             ; [+1]
      297 LOADNIL                          R9
      298 SETTABLEKS                       R9 R8 K20 ["Content"]
      300 CALL                             R5 3 -1
      301 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AdaptiveAnimationSupport"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R1 K9 ["Hooks"]
       23 GETTABLEKS                       R3 R3 K10 ["useTokens"]
       25 DUPCLOSURE                       R4 K11 [PROTO_1]
       26 CAPTURE                          VAL R3
       27 CAPTURE                          VAL R2
       28 CAPTURE                          VAL R1
       29 RETURN                           R4 1
