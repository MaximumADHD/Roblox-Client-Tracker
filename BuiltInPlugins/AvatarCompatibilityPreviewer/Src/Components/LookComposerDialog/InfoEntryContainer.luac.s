PROTO_0:
        0 LOADN                            R0 0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["dialogItems"]
        4 LOADNIL                          R2
        5 LOADNIL                          R3
        6 FORGPREP                         R1
        7 GETTABLEKS                       R6 R5 K1 ["itemRowType"]
        9 JUMPIFNOTEQKS                    R6 K2 ["Asset"] ; [+9]
       11 GETTABLEKS                       R6 R5 K3 ["rowState"]
       13 JUMPIFNOTEQKS                    R6 K4 ["Selected"] ; [+5]
       15 GETTABLEKS                       R6 R5 K5 ["price"]
       17 ADD                              R0 R0 R6
       18 JUMP                             ; [+11]
       19 GETTABLEKS                       R6 R5 K1 ["itemRowType"]
       21 JUMPIFNOTEQKS                    R6 K6 ["Bundle"] ; [+8]
       23 GETTABLEKS                       R6 R5 K3 ["rowState"]
       25 JUMPIFNOTEQKS                    R6 K4 ["Selected"] ; [+4]
       27 GETTABLEKS                       R6 R5 K5 ["price"]
       29 ADD                              R0 R0 R6
       30 FORGLOOP                         R1 2 ; [-24]
       32 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useMemo"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 NEWTABLE                         R3 0 1
        7 GETTABLEKS                       R4 R0 K1 ["dialogItems"]
        9 SETLIST                          R3 R4 1 [1]
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K2 ["new"]
       15 CALL                             R2 0 1
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K3 ["createElement"]
       19 GETUPVAL                         R4 2
       20 DUPTABLE                         R5 K9 [{["tag"] = "row align-y-top gap-large", ["Size"], ["AutomaticSize"], ["LayoutOrder"]}]
       21 GETIMPORT                        R6 K12 [UDim2.fromScale]
       23 LOADK                            R7 K13 [0.5]
       24 LOADN                            R8 0
       25 CALL                             R6 2 1
       26 SETTABLEKS                       R6 R5 K6 ["Size"]
       28 GETIMPORT                        R6 K16 [Enum.AutomaticSize.Y]
       30 SETTABLEKS                       R6 R5 K7 ["AutomaticSize"]
       32 GETTABLEKS                       R6 R0 K8 ["LayoutOrder"]
       34 SETTABLEKS                       R6 R5 K8 ["LayoutOrder"]
       36 DUPTABLE                         R6 K19 [{"Preview", "InfoColumn"}]
       37 GETUPVAL                         R7 0
       38 GETTABLEKS                       R7 R7 K3 ["createElement"]
       40 GETUPVAL                         R8 2
       41 DUPTABLE                         R9 K20 [{"LayoutOrder", "AutomaticSize"}]
       42 NAMECALL                         R10 R2 K21 ["getNextOrder"]
       44 CALL                             R10 1 1
       45 SETTABLEKS                       R10 R9 K8 ["LayoutOrder"]
       47 GETIMPORT                        R10 K23 [Enum.AutomaticSize.XY]
       49 SETTABLEKS                       R10 R9 K7 ["AutomaticSize"]
       51 DUPTABLE                         R10 K25 [{"Thumbnail"}]
       52 GETTABLEKS                       R11 R0 K26 ["lookPreview"]
       54 SETTABLEKS                       R11 R10 K24 ["Thumbnail"]
       56 CALL                             R7 3 1
       57 SETTABLEKS                       R7 R6 K17 ["Preview"]
       59 GETUPVAL                         R7 0
       60 GETTABLEKS                       R7 R7 K3 ["createElement"]
       62 GETUPVAL                         R8 2
       63 DUPTABLE                         R9 K28 [{["tag"] = "col grow gap-large auto-y", ["LayoutOrder"]}]
       64 NAMECALL                         R10 R2 K21 ["getNextOrder"]
       66 CALL                             R10 1 1
       67 SETTABLEKS                       R10 R9 K8 ["LayoutOrder"]
       69 DUPTABLE                         R10 K32 [{"CreatorDropdown", "SkinColor", "TotalPrice"}]
       70 GETUPVAL                         R11 0
       71 GETTABLEKS                       R11 R11 K3 ["createElement"]
       73 GETUPVAL                         R12 3
       74 DUPTABLE                         R13 K37 [{"LayoutOrder", "selectedCreatorId", "creators", "onCreatorChanged", "disabled"}]
       75 NAMECALL                         R14 R2 K21 ["getNextOrder"]
       77 CALL                             R14 1 1
       78 SETTABLEKS                       R14 R13 K8 ["LayoutOrder"]
       80 GETTABLEKS                       R14 R0 K33 ["selectedCreatorId"]
       82 SETTABLEKS                       R14 R13 K33 ["selectedCreatorId"]
       84 GETTABLEKS                       R14 R0 K34 ["creators"]
       86 SETTABLEKS                       R14 R13 K34 ["creators"]
       88 GETTABLEKS                       R14 R0 K35 ["onCreatorChanged"]
       90 SETTABLEKS                       R14 R13 K35 ["onCreatorChanged"]
       92 GETUPVAL                         R15 4
       93 CALL                             R15 0 1
       94 JUMPIFNOT                        R15 ; [+2]
       95 LOADB                            R14 0
       96 JUMP                             ; [+2]
       97 GETTABLEKS                       R14 R0 K38 ["isAvatarLook"]
       99 SETTABLEKS                       R14 R13 K36 ["disabled"]
      101 CALL                             R11 2 1
      102 SETTABLEKS                       R11 R10 K29 ["CreatorDropdown"]
      104 GETTABLEKS                       R12 R0 K38 ["isAvatarLook"]
      106 JUMPIF                           R12 ; [+26]
      107 GETTABLEKS                       R12 R0 K39 ["skinColor"]
      109 JUMPIFNOT                        R12 ; [+23]
      110 GETTABLEKS                       R12 R0 K40 ["onSkinColorChanged"]
      112 JUMPIFNOT                        R12 ; [+20]
      113 GETUPVAL                         R11 0
      114 GETTABLEKS                       R11 R11 K3 ["createElement"]
      116 GETUPVAL                         R12 5
      117 DUPTABLE                         R13 K43 [{"LayoutOrder", "selectedColor", "onColorChanged"}]
      118 NAMECALL                         R14 R2 K21 ["getNextOrder"]
      120 CALL                             R14 1 1
      121 SETTABLEKS                       R14 R13 K8 ["LayoutOrder"]
      123 GETTABLEKS                       R14 R0 K39 ["skinColor"]
      125 SETTABLEKS                       R14 R13 K41 ["selectedColor"]
      127 GETTABLEKS                       R14 R0 K40 ["onSkinColorChanged"]
      129 SETTABLEKS                       R14 R13 K42 ["onColorChanged"]
      131 CALL                             R11 2 1
      132 JUMP                             ; [+1]
      133 LOADNIL                          R11
      134 SETTABLEKS                       R11 R10 K30 ["SkinColor"]
      136 GETUPVAL                         R11 0
      137 GETTABLEKS                       R11 R11 K3 ["createElement"]
      139 GETUPVAL                         R12 6
      140 DUPTABLE                         R13 K45 [{"LayoutOrder", "price"}]
      141 NAMECALL                         R14 R2 K21 ["getNextOrder"]
      143 CALL                             R14 1 1
      144 SETTABLEKS                       R14 R13 K8 ["LayoutOrder"]
      146 SETTABLEKS                       R1 R13 K44 ["price"]
      148 CALL                             R11 2 1
      149 SETTABLEKS                       R11 R10 K31 ["TotalPrice"]
      151 CALL                             R7 3 1
      152 SETTABLEKS                       R7 R6 K18 ["InfoColumn"]
      154 CALL                             R3 3 -1
      155 RETURN                           R3 -1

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
       23 GETIMPORT                        R4 K5 [require]
       25 GETIMPORT                        R5 K1 [script]
       27 GETTABLEKS                       R5 R5 K10 ["Parent"]
       29 GETTABLEKS                       R5 R5 K11 ["CreatorSelectionDropdown"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K5 [require]
       34 GETIMPORT                        R6 K1 [script]
       36 GETTABLEKS                       R6 R6 K10 ["Parent"]
       38 GETTABLEKS                       R6 R6 K12 ["TotalPrice"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETIMPORT                        R7 K1 [script]
       45 GETTABLEKS                       R7 R7 K10 ["Parent"]
       47 GETTABLEKS                       R7 R7 K13 ["SkinColorPicker"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R0 K6 ["Packages"]
       54 GETTABLEKS                       R8 R8 K14 ["Framework"]
       56 CALL                             R7 1 1
       57 GETTABLEKS                       R8 R7 K15 ["Util"]
       59 GETTABLEKS                       R8 R8 K16 ["LayoutOrderIterator"]
       61 GETIMPORT                        R9 K5 [require]
       63 GETTABLEKS                       R10 R0 K17 ["Src"]
       65 GETTABLEKS                       R10 R10 K18 ["Flags"]
       67 GETTABLEKS                       R10 R10 K19 ["getFFlagAvatarPreviewerAvatarLooksEnabled"]
       69 CALL                             R9 1 1
       70 GETIMPORT                        R10 K5 [require]
       72 GETTABLEKS                       R11 R0 K17 ["Src"]
       74 GETTABLEKS                       R11 R11 K20 ["Types"]
       76 CALL                             R10 1 1
       77 DUPCLOSURE                       R11 K21 [PROTO_1]
       78 CAPTURE                          VAL R1
       79 CAPTURE                          VAL R8
       80 CAPTURE                          VAL R3
       81 CAPTURE                          VAL R4
       82 CAPTURE                          VAL R9
       83 CAPTURE                          VAL R6
       84 CAPTURE                          VAL R5
       85 RETURN                           R11 1
