PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+9]
        2 JUMPIFNOT                        R0 ; [+2]
        3 LOADK                            R1 K0 ["Selected"]
        4 JUMP                             ; [+1]
        5 LOADK                            R1 K1 ["Deselected"]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["onRowStateChanged"]
        9 MOVE                             R3 R1
       10 CALL                             R2 1 0
       11 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R3 R0 K1 ["rowState"]
        6 JUMPIFEQKS                       R3 K2 ["Disabled"] ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 GETTABLEKS                       R4 R0 K1 ["rowState"]
       12 JUMPIFEQKS                       R4 K3 ["Selected"] ; [+2]
       14 LOADB                            R3 0 +1
       15 LOADB                            R3 1
       16 GETUPVAL                         R4 1
       17 GETTABLEKS                       R4 R4 K4 ["useCallback"]
       19 NEWCLOSURE                       R5 P0
       20 CAPTURE                          VAL R2
       21 CAPTURE                          VAL R0
       22 NEWTABLE                         R6 0 2
       24 MOVE                             R7 R2
       25 GETTABLEKS                       R8 R0 K5 ["onRowStateChanged"]
       27 SETLIST                          R6 R7 2 [1]
       29 CALL                             R4 2 1
       30 GETUPVAL                         R5 1
       31 GETTABLEKS                       R5 R5 K6 ["createElement"]
       33 GETUPVAL                         R6 2
       34 DUPTABLE                         R7 K13 [{["tag"] = "row align-y-top gap-medium padding-bottom-xlarge", ["Size"], ["AutomaticSize"], ["LayoutOrder"], ["GroupTransparency"]}]
       35 GETIMPORT                        R8 K16 [UDim2.fromScale]
       37 LOADN                            R9 1
       38 LOADN                            R10 0
       39 CALL                             R8 2 1
       40 SETTABLEKS                       R8 R7 K9 ["Size"]
       42 GETIMPORT                        R8 K19 [Enum.AutomaticSize.Y]
       44 SETTABLEKS                       R8 R7 K10 ["AutomaticSize"]
       46 GETTABLEKS                       R8 R0 K11 ["LayoutOrder"]
       48 SETTABLEKS                       R8 R7 K11 ["LayoutOrder"]
       50 JUMPIFNOT                        R2 ; [+2]
       51 LOADK                            R8 K20 [0.5]
       52 JUMP                             ; [+1]
       53 LOADN                            R8 0
       54 SETTABLEKS                       R8 R7 K12 ["GroupTransparency"]
       56 DUPTABLE                         R8 K24 [{"Thumbnail", "Details", "CheckboxContainer"}]
       57 GETUPVAL                         R9 1
       58 GETTABLEKS                       R9 R9 K6 ["createElement"]
       60 GETUPVAL                         R10 2
       61 DUPTABLE                         R11 K27 [{["tag"] = "stroke-default radius-medium", ["Size"], ["LayoutOrder"] = 1}]
       62 GETIMPORT                        R12 K29 [UDim2.fromOffset]
       64 LOADN                            R13 40
       65 LOADN                            R14 40
       66 CALL                             R12 2 1
       67 SETTABLEKS                       R12 R11 K9 ["Size"]
       69 DUPTABLE                         R12 K31 [{"ColorSwatch"}]
       70 GETTABLEKS                       R13 R0 K32 ["color"]
       72 JUMPIFNOT                        R13 ; [+33]
       73 GETUPVAL                         R13 1
       74 GETTABLEKS                       R13 R13 K6 ["createElement"]
       76 LOADK                            R14 K33 ["Frame"]
       77 DUPTABLE                         R15 K37 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
       78 GETIMPORT                        R16 K16 [UDim2.fromScale]
       80 LOADN                            R17 1
       81 LOADN                            R18 1
       82 CALL                             R16 2 1
       83 SETTABLEKS                       R16 R15 K9 ["Size"]
       85 GETTABLEKS                       R16 R0 K32 ["color"]
       87 SETTABLEKS                       R16 R15 K34 ["BackgroundColor3"]
       89 DUPTABLE                         R16 K39 [{"UICorner"}]
       90 GETUPVAL                         R17 1
       91 GETTABLEKS                       R17 R17 K6 ["createElement"]
       93 LOADK                            R18 K38 ["UICorner"]
       94 DUPTABLE                         R19 K41 [{"CornerRadius"}]
       95 GETIMPORT                        R20 K44 [UDim.new]
       97 LOADN                            R21 0
       98 LOADN                            R22 4
       99 CALL                             R20 2 1
      100 SETTABLEKS                       R20 R19 K40 ["CornerRadius"]
      102 CALL                             R17 2 1
      103 SETTABLEKS                       R17 R16 K38 ["UICorner"]
      105 CALL                             R13 3 1
      106 SETTABLEKS                       R13 R12 K30 ["ColorSwatch"]
      108 CALL                             R9 3 1
      109 SETTABLEKS                       R9 R8 K21 ["Thumbnail"]
      111 GETUPVAL                         R9 1
      112 GETTABLEKS                       R9 R9 K6 ["createElement"]
      114 GETUPVAL                         R10 2
      115 DUPTABLE                         R11 K47 [{["tag"] = "col grow auto-y", ["LayoutOrder"] = 2}]
      116 DUPTABLE                         R12 K49 [{"Label"}]
      117 GETUPVAL                         R13 1
      118 GETTABLEKS                       R13 R13 K6 ["createElement"]
      120 GETUPVAL                         R14 3
      121 DUPTABLE                         R15 K52 [{["Text"], ["tag"] = "auto-xy text-label-medium content-emphasis", ["LayoutOrder"] = 1}]
      122 LOADK                            R18 K53 ["LookComposerDialog"]
      123 LOADK                            R19 K54 ["SkinColor"]
      124 NAMECALL                         R16 R1 K55 ["getText"]
      126 CALL                             R16 3 1
      127 SETTABLEKS                       R16 R15 K50 ["Text"]
      129 CALL                             R13 2 1
      130 SETTABLEKS                       R13 R12 K48 ["Label"]
      132 CALL                             R9 3 1
      133 SETTABLEKS                       R9 R8 K22 ["Details"]
      135 GETUPVAL                         R9 1
      136 GETTABLEKS                       R9 R9 K6 ["createElement"]
      138 GETUPVAL                         R10 2
      139 DUPTABLE                         R11 K58 [{["tag"] = "auto-xy padding-left-medium", ["LayoutOrder"] = 3}]
      140 DUPTABLE                         R12 K60 [{"Checkbox"}]
      141 GETUPVAL                         R13 1
      142 GETTABLEKS                       R13 R13 K6 ["createElement"]
      144 GETUPVAL                         R14 4
      145 DUPTABLE                         R15 K68 [{["isChecked"], ["isDisabled"], ["label"] = "", ["onActivated"], ["size"] = "Small"}]
      146 SETTABLEKS                       R3 R15 K61 ["isChecked"]
      148 SETTABLEKS                       R2 R15 K62 ["isDisabled"]
      150 SETTABLEKS                       R4 R15 K65 ["onActivated"]
      152 CALL                             R13 2 1
      153 SETTABLEKS                       R13 R12 K59 ["Checkbox"]
      155 CALL                             R9 3 1
      156 SETTABLEKS                       R9 R8 K23 ["CheckboxContainer"]
      158 CALL                             R5 3 -1
      159 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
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
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETTABLEKS                       R4 R2 K10 ["Text"]
       25 GETTABLEKS                       R5 R2 K11 ["Checkbox"]
       27 GETIMPORT                        R6 K5 [require]
       29 GETTABLEKS                       R7 R0 K6 ["Packages"]
       31 GETTABLEKS                       R7 R7 K12 ["Framework"]
       33 CALL                             R6 1 1
       34 GETTABLEKS                       R7 R6 K13 ["ContextServices"]
       36 GETTABLEKS                       R7 R7 K14 ["Localization"]
       38 GETIMPORT                        R8 K5 [require]
       40 GETTABLEKS                       R9 R0 K15 ["Src"]
       42 GETTABLEKS                       R9 R9 K16 ["Types"]
       44 CALL                             R8 1 1
       45 DUPCLOSURE                       R9 K17 [PROTO_1]
       46 CAPTURE                          VAL R7
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R3
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R5
       51 RETURN                           R9 1
