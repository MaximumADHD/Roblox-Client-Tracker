PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["View"]
        4 DUPTABLE                         R2 K6 [{["tag"] = "size-full radius-circle", ["ClipsDescendants"] = True, ["backgroundStyle"]}]
        5 DUPTABLE                         R3 K10 [{["Color3"], ["Transparency"] = 0}]
        6 GETIMPORT                        R4 K12 [Color3.fromRGB]
        8 LOADN                            R5 103
        9 LOADN                            R6 151
       10 LOADN                            R7 244
       11 CALL                             R4 3 1
       12 SETTABLEKS                       R4 R3 K7 ["Color3"]
       14 SETTABLEKS                       R3 R2 K5 ["backgroundStyle"]
       16 DUPTABLE                         R3 K15 [{"Shirt", "Head"}]
       17 GETUPVAL                         R4 0
       18 GETUPVAL                         R5 1
       19 GETTABLEKS                       R5 R5 K0 ["View"]
       21 DUPTABLE                         R6 K20 [{["tag"] = "anchor-bottom-center", ["Position"], ["Size"], ["cornerRadius"], ["backgroundStyle"]}]
       22 GETIMPORT                        R7 K23 [UDim2.fromScale]
       24 LOADK                            R8 K24 [0.5]
       25 LOADK                            R9 K25 [1.1]
       26 CALL                             R7 2 1
       27 SETTABLEKS                       R7 R6 K17 ["Position"]
       29 GETIMPORT                        R7 K23 [UDim2.fromScale]
       31 LOADK                            R8 K26 [0.65]
       32 LOADK                            R9 K27 [0.4]
       33 CALL                             R7 2 1
       34 SETTABLEKS                       R7 R6 K18 ["Size"]
       36 GETIMPORT                        R7 K30 [UDim.new]
       38 LOADK                            R8 K24 [0.5]
       39 LOADN                            R9 0
       40 CALL                             R7 2 1
       41 SETTABLEKS                       R7 R6 K19 ["cornerRadius"]
       43 DUPTABLE                         R7 K10 [{["Color3"], ["Transparency"] = 0}]
       44 GETIMPORT                        R8 K12 [Color3.fromRGB]
       46 LOADN                            R9 71
       47 LOADN                            R10 139
       48 LOADN                            R11 94
       49 CALL                             R8 3 1
       50 SETTABLEKS                       R8 R7 K7 ["Color3"]
       52 SETTABLEKS                       R7 R6 K5 ["backgroundStyle"]
       54 CALL                             R4 2 1
       55 SETTABLEKS                       R4 R3 K13 ["Shirt"]
       57 GETUPVAL                         R4 0
       58 GETUPVAL                         R5 1
       59 GETTABLEKS                       R5 R5 K0 ["View"]
       61 DUPTABLE                         R6 K34 [{["tag"] = "anchor-center-center", ["Position"], ["Size"], ["cornerRadius"], ["backgroundStyle"], ["ZIndex"] = 2}]
       62 GETIMPORT                        R7 K23 [UDim2.fromScale]
       64 LOADK                            R8 K24 [0.5]
       65 LOADK                            R9 K35 [0.48]
       66 CALL                             R7 2 1
       67 SETTABLEKS                       R7 R6 K17 ["Position"]
       69 GETIMPORT                        R7 K23 [UDim2.fromScale]
       71 LOADK                            R8 K26 [0.65]
       72 LOADK                            R9 K26 [0.65]
       73 CALL                             R7 2 1
       74 SETTABLEKS                       R7 R6 K18 ["Size"]
       76 GETIMPORT                        R7 K30 [UDim.new]
       78 LOADK                            R8 K36 [0.25]
       79 LOADN                            R9 0
       80 CALL                             R7 2 1
       81 SETTABLEKS                       R7 R6 K19 ["cornerRadius"]
       83 DUPTABLE                         R7 K10 [{["Color3"], ["Transparency"] = 0}]
       84 GETIMPORT                        R8 K12 [Color3.fromRGB]
       86 LOADN                            R9 250
       87 LOADN                            R10 215
       88 LOADN                            R11 99
       89 CALL                             R8 3 1
       90 SETTABLEKS                       R8 R7 K7 ["Color3"]
       92 SETTABLEKS                       R7 R6 K5 ["backgroundStyle"]
       94 DUPTABLE                         R7 K39 [{"LeftEye", "RightEye"}]
       95 GETUPVAL                         R8 0
       96 GETUPVAL                         R9 1
       97 GETTABLEKS                       R9 R9 K0 ["View"]
       99 DUPTABLE                         R10 K41 [{["tag"] = "anchor-center-center radius-circle", ["Position"], ["Size"], ["backgroundStyle"]}]
      100 GETIMPORT                        R11 K23 [UDim2.fromScale]
      102 LOADK                            R12 K42 [0.33]
      103 LOADK                            R13 K43 [0.42]
      104 CALL                             R11 2 1
      105 SETTABLEKS                       R11 R10 K17 ["Position"]
      107 GETIMPORT                        R11 K23 [UDim2.fromScale]
      109 LOADK                            R12 K44 [0.13]
      110 LOADK                            R13 K44 [0.13]
      111 CALL                             R11 2 1
      112 SETTABLEKS                       R11 R10 K18 ["Size"]
      114 DUPTABLE                         R11 K10 [{["Color3"], ["Transparency"] = 0}]
      115 GETIMPORT                        R12 K12 [Color3.fromRGB]
      117 LOADN                            R13 38
      118 LOADN                            R14 43
      119 LOADN                            R15 50
      120 CALL                             R12 3 1
      121 SETTABLEKS                       R12 R11 K7 ["Color3"]
      123 SETTABLEKS                       R11 R10 K5 ["backgroundStyle"]
      125 CALL                             R8 2 1
      126 SETTABLEKS                       R8 R7 K37 ["LeftEye"]
      128 GETUPVAL                         R8 0
      129 GETUPVAL                         R9 1
      130 GETTABLEKS                       R9 R9 K0 ["View"]
      132 DUPTABLE                         R10 K41 [{["tag"] = "anchor-center-center radius-circle", ["Position"], ["Size"], ["backgroundStyle"]}]
      133 GETIMPORT                        R11 K23 [UDim2.fromScale]
      135 LOADK                            R12 K45 [0.67]
      136 LOADK                            R13 K43 [0.42]
      137 CALL                             R11 2 1
      138 SETTABLEKS                       R11 R10 K17 ["Position"]
      140 GETIMPORT                        R11 K23 [UDim2.fromScale]
      142 LOADK                            R12 K44 [0.13]
      143 LOADK                            R13 K44 [0.13]
      144 CALL                             R11 2 1
      145 SETTABLEKS                       R11 R10 K18 ["Size"]
      147 DUPTABLE                         R11 K10 [{["Color3"], ["Transparency"] = 0}]
      148 GETIMPORT                        R12 K12 [Color3.fromRGB]
      150 LOADN                            R13 38
      151 LOADN                            R14 43
      152 LOADN                            R15 50
      153 CALL                             R12 3 1
      154 SETTABLEKS                       R12 R11 K7 ["Color3"]
      156 SETTABLEKS                       R11 R10 K5 ["backgroundStyle"]
      158 CALL                             R8 2 1
      159 SETTABLEKS                       R8 R7 K38 ["RightEye"]
      161 CALL                             R4 3 1
      162 SETTABLEKS                       R4 R3 K14 ["Head"]
      164 CALL                             R0 3 -1
      165 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["createElement"]
       23 DUPCLOSURE                       R4 K10 [PROTO_0]
       24 CAPTURE                          VAL R3
       25 CAPTURE                          VAL R1
       26 RETURN                           R4 1
