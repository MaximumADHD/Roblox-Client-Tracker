PROTO_0:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["creators"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 DUPTABLE                         R8 K3 [{"id", "text"}]
        9 GETTABLEKS                       R9 R5 K1 ["id"]
       11 SETTABLEKS                       R9 R8 K1 ["id"]
       13 GETTABLEKS                       R9 R5 K2 ["text"]
       15 SETTABLEKS                       R9 R8 K2 ["text"]
       17 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       19 MOVE                             R7 R0
       20 GETIMPORT                        R6 K6 [table.insert]
       22 CALL                             R6 2 0
       23 FORGLOOP                         R1 2 ; [-16]
       25 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onCreatorChanged"]
        3 FASTCALL1                        TOSTRING R0 ; [+3]
        4 MOVE                             R3 R0
        5 GETIMPORT                        R2 K2 [tostring]
        7 CALL                             R2 1 1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useMemo"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R0
        9 NEWTABLE                         R4 0 1
       11 GETTABLEKS                       R5 R0 K2 ["creators"]
       13 SETLIST                          R4 R5 1 [1]
       15 CALL                             R2 2 1
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K3 ["useCallback"]
       19 NEWCLOSURE                       R4 P1
       20 CAPTURE                          VAL R0
       21 NEWTABLE                         R5 0 1
       23 GETTABLEKS                       R6 R0 K4 ["onCreatorChanged"]
       25 SETLIST                          R5 R6 1 [1]
       27 CALL                             R3 2 1
       28 GETUPVAL                         R4 1
       29 GETTABLEKS                       R4 R4 K5 ["createElement"]
       31 GETUPVAL                         R5 2
       32 DUPTABLE                         R6 K12 [{["tag"] = "col gap-small auto-y", ["Size"], ["AutomaticSize"], ["LayoutOrder"], ["GroupTransparency"]}]
       33 GETIMPORT                        R7 K15 [UDim2.fromScale]
       35 LOADN                            R8 1
       36 LOADN                            R9 0
       37 CALL                             R7 2 1
       38 SETTABLEKS                       R7 R6 K8 ["Size"]
       40 GETIMPORT                        R7 K18 [Enum.AutomaticSize.Y]
       42 SETTABLEKS                       R7 R6 K9 ["AutomaticSize"]
       44 GETTABLEKS                       R7 R0 K10 ["LayoutOrder"]
       46 SETTABLEKS                       R7 R6 K10 ["LayoutOrder"]
       48 GETTABLEKS                       R8 R0 K19 ["disabled"]
       50 JUMPIFNOT                        R8 ; [+2]
       51 LOADK                            R7 K20 [0.5]
       52 JUMP                             ; [+1]
       53 LOADN                            R7 0
       54 SETTABLEKS                       R7 R6 K11 ["GroupTransparency"]
       56 DUPTABLE                         R7 K23 [{"Title", "DropdownWrapper"}]
       57 GETUPVAL                         R8 1
       58 GETTABLEKS                       R8 R8 K5 ["createElement"]
       60 GETUPVAL                         R9 3
       61 DUPTABLE                         R10 K27 [{["Text"], ["tag"] = "auto-xy text-label-medium content-emphasis", ["LayoutOrder"] = 1}]
       62 LOADK                            R13 K28 ["LookComposerDialog"]
       63 LOADK                            R14 K29 ["Creator"]
       64 NAMECALL                         R11 R1 K30 ["getText"]
       66 CALL                             R11 3 1
       67 SETTABLEKS                       R11 R10 K24 ["Text"]
       69 CALL                             R8 2 1
       70 SETTABLEKS                       R8 R7 K21 ["Title"]
       72 GETUPVAL                         R8 1
       73 GETTABLEKS                       R8 R8 K5 ["createElement"]
       75 GETUPVAL                         R9 4
       76 DUPTABLE                         R10 K41 [{["label"] = "", ["value"], ["items"], ["onItemChanged"], ["isDisabled"], ["width"], ["size"] = "Small", ["LayoutOrder"] = 2}]
       77 GETTABLEKS                       R11 R0 K42 ["selectedCreatorId"]
       79 SETTABLEKS                       R11 R10 K33 ["value"]
       81 SETTABLEKS                       R2 R10 K34 ["items"]
       83 SETTABLEKS                       R3 R10 K35 ["onItemChanged"]
       85 GETTABLEKS                       R11 R0 K19 ["disabled"]
       87 SETTABLEKS                       R11 R10 K36 ["isDisabled"]
       89 GETIMPORT                        R11 K45 [UDim.new]
       91 LOADN                            R12 1
       92 LOADN                            R13 0
       93 CALL                             R11 2 1
       94 SETTABLEKS                       R11 R10 K37 ["width"]
       96 CALL                             R8 2 1
       97 SETTABLEKS                       R8 R7 K22 ["DropdownWrapper"]
       99 CALL                             R4 3 -1
      100 RETURN                           R4 -1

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
       23 GETTABLEKS                       R4 R2 K10 ["Dropdown"]
       25 GETTABLEKS                       R4 R4 K11 ["Root"]
       27 GETTABLEKS                       R5 R2 K12 ["Text"]
       29 GETIMPORT                        R6 K5 [require]
       31 GETTABLEKS                       R7 R0 K6 ["Packages"]
       33 GETTABLEKS                       R7 R7 K13 ["Framework"]
       35 CALL                             R6 1 1
       36 GETTABLEKS                       R7 R6 K14 ["ContextServices"]
       38 GETTABLEKS                       R7 R7 K15 ["Localization"]
       40 DUPCLOSURE                       R8 K16 [PROTO_2]
       41 CAPTURE                          VAL R7
       42 CAPTURE                          VAL R1
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R5
       45 CAPTURE                          VAL R4
       46 RETURN                           R8 1
