PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["SetPosition"]
        3 GETTABLEKS                       R2 R0 K1 ["X"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["FlagEnabled"]
        2 JUMPIFNOTEQKNIL                  R1 ; [+4]
        4 LOADB                            R1 1
        5 SETTABLEKS                       R1 R0 K0 ["FlagEnabled"]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          VAL R0
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K1 ["createElement"]
       12 GETUPVAL                         R3 1
       13 DUPTABLE                         R4 K9 [{["Orientation"] = "Vertical", ["Position"], ["Thickness"] = 1, ["Transparency"] = 1, ["ZIndex"]}]
       14 GETTABLEKS                       R5 R0 K4 ["Position"]
       16 SETTABLEKS                       R5 R4 K4 ["Position"]
       18 GETTABLEKS                       R5 R0 K8 ["ZIndex"]
       20 SETTABLEKS                       R5 R4 K8 ["ZIndex"]
       22 DUPTABLE                         R5 K12 [{"View", "LineDrag"}]
       23 GETUPVAL                         R6 0
       24 GETTABLEKS                       R6 R6 K1 ["createElement"]
       26 GETUPVAL                         R7 2
       27 DUPTABLE                         R8 K16 [{"AnchorPoint", "Position", "Size", "backgroundStyle"}]
       28 GETIMPORT                        R9 K19 [Vector2.new]
       30 LOADK                            R10 K20 [0.5]
       31 LOADN                            R11 1
       32 CALL                             R9 2 1
       33 SETTABLEKS                       R9 R8 K13 ["AnchorPoint"]
       35 GETIMPORT                        R9 K23 [UDim2.fromScale]
       37 LOADK                            R10 K20 [0.5]
       38 LOADN                            R11 1
       39 CALL                             R9 2 1
       40 SETTABLEKS                       R9 R8 K4 ["Position"]
       42 GETIMPORT                        R9 K24 [UDim2.new]
       44 LOADN                            R10 0
       45 GETTABLEKS                       R12 R0 K5 ["Thickness"]
       47 ORK                              R11 R12 K25 [2]
       48 LOADN                            R12 1
       49 GETTABLEKS                       R14 R0 K27 ["HeightAboveGraph"]
       51 ORK                              R13 R14 K26 [0]
       52 CALL                             R9 4 1
       53 SETTABLEKS                       R9 R8 K14 ["Size"]
       55 GETTABLEKS                       R9 R0 K28 ["ColorStyle"]
       57 SETTABLEKS                       R9 R8 K15 ["backgroundStyle"]
       59 DUPTABLE                         R9 K30 [{"Flag"}]
       60 GETTABLEKS                       R10 R0 K0 ["FlagEnabled"]
       62 JUMPIFNOT                        R10 ; [+84]
       63 GETUPVAL                         R10 0
       64 GETTABLEKS                       R10 R10 K1 ["createElement"]
       66 GETUPVAL                         R11 2
       67 DUPTABLE                         R12 K33 [{["AnchorPoint"], ["Position"], ["tag"] = "size-300-300"}]
       68 GETIMPORT                        R13 K19 [Vector2.new]
       70 LOADK                            R14 K20 [0.5]
       71 LOADK                            R15 K20 [0.5]
       72 CALL                             R13 2 1
       73 SETTABLEKS                       R13 R12 K13 ["AnchorPoint"]
       75 GETIMPORT                        R13 K23 [UDim2.fromScale]
       77 LOADK                            R14 K20 [0.5]
       78 LOADN                            R15 0
       79 CALL                             R13 2 1
       80 SETTABLEKS                       R13 R12 K4 ["Position"]
       82 DUPTABLE                         R13 K36 [{"Icon", "Drag"}]
       83 GETUPVAL                         R14 0
       84 GETTABLEKS                       R14 R14 K1 ["createElement"]
       86 GETUPVAL                         R15 3
       87 DUPTABLE                         R16 K41 [{"name", "variant", "AnchorPoint", "Position", "size", "style"}]
       88 GETUPVAL                         R17 4
       89 GETTABLEKS                       R17 R17 K42 ["Enums"]
       91 GETTABLEKS                       R17 R17 K43 ["IconName"]
       93 GETTABLEKS                       R17 R17 K44 ["DiamondSimplified"]
       95 SETTABLEKS                       R17 R16 K37 ["name"]
       97 GETUPVAL                         R17 4
       98 GETTABLEKS                       R17 R17 K42 ["Enums"]
      100 GETTABLEKS                       R17 R17 K45 ["IconVariant"]
      102 GETTABLEKS                       R17 R17 K46 ["Filled"]
      104 SETTABLEKS                       R17 R16 K38 ["variant"]
      106 GETIMPORT                        R17 K19 [Vector2.new]
      108 LOADK                            R18 K20 [0.5]
      109 LOADK                            R19 K20 [0.5]
      110 CALL                             R17 2 1
      111 SETTABLEKS                       R17 R16 K13 ["AnchorPoint"]
      113 GETIMPORT                        R17 K23 [UDim2.fromScale]
      115 LOADK                            R18 K20 [0.5]
      116 LOADK                            R19 K20 [0.5]
      117 CALL                             R17 2 1
      118 SETTABLEKS                       R17 R16 K4 ["Position"]
      120 GETUPVAL                         R17 4
      121 GETTABLEKS                       R17 R17 K42 ["Enums"]
      123 GETTABLEKS                       R17 R17 K47 ["IconSize"]
      125 GETTABLEKS                       R17 R17 K48 ["Small"]
      127 SETTABLEKS                       R17 R16 K39 ["size"]
      129 GETTABLEKS                       R17 R0 K28 ["ColorStyle"]
      131 SETTABLEKS                       R17 R16 K40 ["style"]
      133 CALL                             R14 2 1
      134 SETTABLEKS                       R14 R13 K34 ["Icon"]
      136 GETUPVAL                         R14 0
      137 GETTABLEKS                       R14 R14 K1 ["createElement"]
      139 GETUPVAL                         R15 5
      140 DUPTABLE                         R16 K50 [{"OnDragMoved"}]
      141 SETTABLEKS                       R1 R16 K49 ["OnDragMoved"]
      143 CALL                             R14 2 1
      144 SETTABLEKS                       R14 R13 K35 ["Drag"]
      146 CALL                             R10 3 1
      147 SETTABLEKS                       R10 R9 K29 ["Flag"]
      149 CALL                             R6 3 1
      150 SETTABLEKS                       R6 R5 K10 ["View"]
      152 GETUPVAL                         R6 0
      153 GETTABLEKS                       R6 R6 K1 ["createElement"]
      155 GETUPVAL                         R7 5
      156 DUPTABLE                         R8 K53 [{["Inflate"] = 3, ["OnDragMoved"]}]
      157 SETTABLEKS                       R1 R8 K49 ["OnDragMoved"]
      159 CALL                             R6 2 1
      160 SETTABLEKS                       R6 R5 K11 ["LineDrag"]
      162 CALL                             R2 3 -1
      163 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AudioPlayerEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["Icon"]
       23 GETTABLEKS                       R4 R2 K10 ["View"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K6 ["Packages"]
       29 GETTABLEKS                       R6 R6 K11 ["Graphing"]
       31 CALL                             R5 1 1
       32 GETTABLEKS                       R6 R5 K12 ["GridLine"]
       34 GETTABLEKS                       R7 R5 K13 ["InputDetector"]
       36 DUPCLOSURE                       R8 K14 [PROTO_1]
       37 CAPTURE                          VAL R1
       38 CAPTURE                          VAL R6
       39 CAPTURE                          VAL R4
       40 CAPTURE                          VAL R3
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R7
       43 RETURN                           R8 1
