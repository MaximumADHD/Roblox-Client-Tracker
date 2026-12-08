PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["PromptSelectorWithPreview"]
        2 NAMECALL                         R1 R1 K1 ["use"]
        4 CALL                             R1 2 1
        5 GETTABLEKS                       R3 R1 K3 ["ToolbarHeight"]
        7 SUBK                             R2 R3 K2 [4]
        8 SUBK                             R3 R2 K4 [10]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K5 ["useState"]
       12 LOADB                            R5 0
       13 CALL                             R4 1 2
       14 GETUPVAL                         R6 2
       15 GETTABLEKS                       R6 R6 K6 ["join"]
       17 MOVE                             R7 R0
       18 NEWTABLE                         R8 8 0
       20 GETIMPORT                        R9 K9 [UDim2.fromScale]
       22 LOADN                            R10 1
       23 LOADN                            R11 1
       24 CALL                             R9 2 1
       25 SETTABLEKS                       R9 R8 K10 ["Size"]
       27 LOADN                            R9 1
       28 SETTABLEKS                       R9 R8 K11 ["BackgroundTransparency"]
       30 LOADN                            R9 0
       31 SETTABLEKS                       R9 R8 K12 ["BorderSizePixel"]
       33 GETUPVAL                         R9 1
       34 GETTABLEKS                       R9 R9 K13 ["Event"]
       36 GETTABLEKS                       R9 R9 K14 ["MouseEnter"]
       38 NEWCLOSURE                       R10 P0
       39 CAPTURE                          VAL R5
       40 SETTABLE                         R10 R8 R9
       41 GETUPVAL                         R9 1
       42 GETTABLEKS                       R9 R9 K13 ["Event"]
       44 GETTABLEKS                       R9 R9 K15 ["MouseLeave"]
       46 NEWCLOSURE                       R10 P1
       47 CAPTURE                          VAL R5
       48 SETTABLE                         R10 R8 R9
       49 LOADK                            R9 K16 [""]
       50 SETTABLEKS                       R9 R8 K17 ["Image"]
       52 GETUPVAL                         R9 2
       53 GETTABLEKS                       R9 R9 K18 ["None"]
       55 SETTABLEKS                       R9 R8 K19 ["Icon"]
       57 GETUPVAL                         R9 2
       58 GETTABLEKS                       R9 R9 K18 ["None"]
       60 SETTABLEKS                       R9 R8 K20 ["Stylizer"]
       62 CALL                             R6 2 1
       63 GETUPVAL                         R7 1
       64 GETTABLEKS                       R7 R7 K21 ["createElement"]
       66 LOADK                            R8 K22 ["ImageButton"]
       67 MOVE                             R9 R6
       68 DUPTABLE                         R10 K24 [{"Background"}]
       69 GETUPVAL                         R11 1
       70 GETTABLEKS                       R11 R11 K21 ["createElement"]
       72 LOADK                            R12 K25 ["Frame"]
       73 DUPTABLE                         R13 K30 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundTransparency"], ["BorderSizePixel"] = 1, ["BackgroundColor3"]}]
       74 GETIMPORT                        R14 K33 [Vector2.new]
       76 LOADK                            R15 K34 [0.5]
       77 LOADK                            R16 K34 [0.5]
       78 CALL                             R14 2 1
       79 SETTABLEKS                       R14 R13 K26 ["AnchorPoint"]
       81 GETIMPORT                        R14 K9 [UDim2.fromScale]
       83 LOADK                            R15 K34 [0.5]
       84 LOADK                            R16 K34 [0.5]
       85 CALL                             R14 2 1
       86 SETTABLEKS                       R14 R13 K27 ["Position"]
       88 GETIMPORT                        R14 K9 [UDim2.fromScale]
       90 LOADN                            R15 1
       91 LOADN                            R16 1
       92 CALL                             R14 2 1
       93 SETTABLEKS                       R14 R13 K10 ["Size"]
       95 JUMPIFNOT                        R4 ; [+2]
       96 LOADN                            R14 0
       97 JUMP                             ; [+1]
       98 LOADN                            R14 1
       99 SETTABLEKS                       R14 R13 K11 ["BackgroundTransparency"]
      101 GETTABLEKS                       R14 R1 K35 ["ToolbarButtonBackgroundColor"]
      103 SETTABLEKS                       R14 R13 K29 ["BackgroundColor3"]
      105 DUPTABLE                         R14 K36 [{"Icon"}]
      106 GETUPVAL                         R15 1
      107 GETTABLEKS                       R15 R15 K21 ["createElement"]
      109 LOADK                            R16 K37 ["ImageLabel"]
      110 DUPTABLE                         R17 K39 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 1, ["Image"], ["ImageColor3"]}]
      111 GETIMPORT                        R18 K33 [Vector2.new]
      113 LOADK                            R19 K34 [0.5]
      114 LOADK                            R20 K34 [0.5]
      115 CALL                             R18 2 1
      116 SETTABLEKS                       R18 R17 K26 ["AnchorPoint"]
      118 GETIMPORT                        R18 K9 [UDim2.fromScale]
      120 LOADK                            R19 K34 [0.5]
      121 LOADK                            R20 K34 [0.5]
      122 CALL                             R18 2 1
      123 SETTABLEKS                       R18 R17 K27 ["Position"]
      125 GETIMPORT                        R18 K41 [UDim2.fromOffset]
      127 MOVE                             R19 R3
      128 MOVE                             R20 R3
      129 CALL                             R18 2 1
      130 SETTABLEKS                       R18 R17 K10 ["Size"]
      132 GETTABLEKS                       R18 R0 K19 ["Icon"]
      134 SETTABLEKS                       R18 R17 K17 ["Image"]
      136 JUMPIFNOT                        R4 ; [+3]
      137 GETTABLEKS                       R18 R1 K42 ["ButtonIconHoveredColor"]
      139 JUMPIF                           R18 ; [+2]
      140 GETTABLEKS                       R18 R1 K43 ["ButtonIconColor"]
      142 SETTABLEKS                       R18 R17 K38 ["ImageColor3"]
      144 CALL                             R15 2 1
      145 SETTABLEKS                       R15 R14 K19 ["Icon"]
      147 CALL                             R11 3 1
      148 SETTABLEKS                       R11 R10 K23 ["Background"]
      150 CALL                             R7 3 -1
      151 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TextureGenerator"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["Style"]
       23 GETTABLEKS                       R3 R3 K10 ["Stylizer"]
       25 GETTABLEKS                       R4 R2 K11 ["Dash"]
       27 DUPCLOSURE                       R5 K12 [PROTO_2]
       28 CAPTURE                          VAL R3
       29 CAPTURE                          VAL R1
       30 CAPTURE                          VAL R4
       31 SETGLOBAL                        R5 K13 ["PreviewToolbarButton"]
       33 GETGLOBAL                        R5 K13 ["PreviewToolbarButton"]
       35 RETURN                           R5 1
