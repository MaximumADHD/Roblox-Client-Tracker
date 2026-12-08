PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useContext"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Context"]
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["useContext"]
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K1 ["Context"]
       13 CALL                             R1 1 1
       14 GETUPVAL                         R2 3
       15 GETTABLEKS                       R2 R2 K2 ["createNextOrder"]
       17 CALL                             R2 0 1
       18 GETUPVAL                         R4 4
       19 CALL                             R4 0 1
       20 JUMPIFNOT                        R4 ; [+7]
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K3 ["useBinding"]
       24 GETTABLEKS                       R4 R1 K4 ["searchString"]
       26 CALL                             R3 1 1
       27 JUMP                             ; [+2]
       28 GETTABLEKS                       R3 R1 K4 ["searchString"]
       30 GETUPVAL                         R4 0
       31 GETTABLEKS                       R4 R4 K5 ["createElement"]
       33 GETUPVAL                         R5 5
       34 DUPTABLE                         R6 K10 [{["tag"] = "col align-y-top size-full-full bg-surface-200", ["testId"] = "root"}]
       35 DUPTABLE                         R7 K13 [{"SearchContainer", "InputTree"}]
       36 GETUPVAL                         R8 0
       37 GETTABLEKS                       R8 R8 K5 ["createElement"]
       39 GETUPVAL                         R9 5
       40 DUPTABLE                         R10 K16 [{["LayoutOrder"], ["tag"] = "size-full-0 auto-y padding-small"}]
       41 MOVE                             R11 R2
       42 CALL                             R11 0 1
       43 SETTABLEKS                       R11 R10 K14 ["LayoutOrder"]
       45 DUPTABLE                         R11 K18 [{"SearchBar"}]
       46 GETUPVAL                         R12 0
       47 GETTABLEKS                       R12 R12 K5 ["createElement"]
       49 GETUPVAL                         R13 6
       50 DUPTABLE                         R14 K24 [{["text"], ["onChanged"], ["placeholder"], ["width"], ["testId"] = "search-bar"}]
       51 SETTABLEKS                       R3 R14 K19 ["text"]
       53 GETTABLEKS                       R15 R1 K25 ["setSearchString"]
       55 SETTABLEKS                       R15 R14 K20 ["onChanged"]
       57 LOADK                            R17 K26 ["Header"]
       58 LOADK                            R18 K27 ["Search"]
       59 NAMECALL                         R15 R0 K28 ["getText"]
       61 CALL                             R15 3 1
       62 SETTABLEKS                       R15 R14 K21 ["placeholder"]
       64 GETIMPORT                        R15 K31 [UDim.new]
       66 LOADN                            R16 1
       67 LOADN                            R17 0
       68 CALL                             R15 2 1
       69 SETTABLEKS                       R15 R14 K22 ["width"]
       71 CALL                             R12 2 1
       72 SETTABLEKS                       R12 R11 K17 ["SearchBar"]
       74 CALL                             R8 3 1
       75 SETTABLEKS                       R8 R7 K11 ["SearchContainer"]
       77 GETUPVAL                         R8 0
       78 GETTABLEKS                       R8 R8 K5 ["createElement"]
       80 GETUPVAL                         R9 7
       81 DUPTABLE                         R10 K32 [{"LayoutOrder"}]
       82 MOVE                             R11 R2
       83 CALL                             R11 0 1
       84 SETTABLEKS                       R11 R10 K14 ["LayoutOrder"]
       86 CALL                             R8 2 1
       87 SETTABLEKS                       R8 R7 K12 ["InputTree"]
       89 CALL                             R4 3 -1
       90 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["InputActionManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R4 K11 ["Contexts"]
       37 GETTABLEKS                       R5 R5 K12 ["Localization"]
       39 GETTABLEKS                       R6 R3 K13 ["View"]
       41 GETTABLEKS                       R7 R3 K14 ["SearchInput"]
       43 GETTABLEKS                       R8 R0 K15 ["Src"]
       45 GETTABLEKS                       R8 R8 K16 ["Components"]
       47 GETIMPORT                        R9 K5 [require]
       49 GETTABLEKS                       R10 R8 K17 ["Tree"]
       51 CALL                             R9 1 1
       52 GETTABLEKS                       R10 R0 K15 ["Src"]
       54 GETTABLEKS                       R10 R10 K11 ["Contexts"]
       56 GETIMPORT                        R11 K5 [require]
       58 GETTABLEKS                       R12 R10 K18 ["FilterConfiguration"]
       60 CALL                             R11 1 1
       61 GETTABLEKS                       R12 R0 K15 ["Src"]
       63 GETTABLEKS                       R12 R12 K19 ["Flags"]
       65 GETIMPORT                        R13 K5 [require]
       67 GETTABLEKS                       R14 R12 K20 ["getFFlagIAMSearchLag"]
       69 CALL                             R13 1 1
       70 DUPCLOSURE                       R14 K21 [PROTO_0]
       71 CAPTURE                          VAL R1
       72 CAPTURE                          VAL R5
       73 CAPTURE                          VAL R11
       74 CAPTURE                          VAL R2
       75 CAPTURE                          VAL R13
       76 CAPTURE                          VAL R6
       77 CAPTURE                          VAL R7
       78 CAPTURE                          VAL R9
       79 RETURN                           R14 1
