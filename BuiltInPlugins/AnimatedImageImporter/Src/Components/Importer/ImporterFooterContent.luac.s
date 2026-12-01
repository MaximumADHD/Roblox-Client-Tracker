PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["importerState"]
        3 GETTABLEKS                       R1 R1 K1 ["clips"]
        5 LENGTH                           R0 R1
        6 JUMPIFNOTEQKN                    R0 K2 [0] ; [+9]
        8 LOADN                            R0 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["importerState"]
       12 GETTABLEKS                       R2 R2 K3 ["sources"]
       14 LENGTH                           R1 R2
       15 RETURN                           R0 2
       16 LOADN                            R0 0
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K0 ["importerState"]
       20 GETTABLEKS                       R1 R1 K4 ["sourceIndexToClipNumbers"]
       22 LOADNIL                          R2
       23 LOADNIL                          R3
       24 FORGPREP                         R1
       25 ADDK                             R0 R0 K5 [1]
       26 FORGLOOP                         R1 1 ; [-2]
       28 GETUPVAL                         R2 0
       29 GETTABLEKS                       R2 R2 K0 ["importerState"]
       31 GETTABLEKS                       R2 R2 K1 ["clips"]
       33 LENGTH                           R1 R2
       34 MOVE                             R2 R0
       35 RETURN                           R1 2

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Contexts"]
        6 GETTABLEKS                       R2 R2 K2 ["Localization"]
        8 GETTABLEKS                       R2 R2 K3 ["Context"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K4 ["useMemo"]
       14 NEWCLOSURE                       R3 P0
       15 CAPTURE                          VAL R0
       16 NEWTABLE                         R4 0 1
       18 GETTABLEKS                       R5 R0 K5 ["importerState"]
       20 SETLIST                          R4 R5 1 [1]
       22 CALL                             R2 2 2
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K6 ["createNextOrder"]
       26 CALL                             R4 0 1
       27 GETUPVAL                         R5 0
       28 GETTABLEKS                       R5 R5 K7 ["createElement"]
       30 GETUPVAL                         R6 3
       31 GETTABLEKS                       R6 R6 K8 ["View"]
       33 DUPTABLE                         R7 K11 [{["tag"] = "size-full-400 row align-x-right align-y-middle gap-large anchor-center-right position-center-right margin-right-medium"}]
       34 DUPTABLE                         R8 K15 [{"ClipCount", "Divider", "FrameCount"}]
       35 GETUPVAL                         R9 0
       36 GETTABLEKS                       R9 R9 K7 ["createElement"]
       38 GETUPVAL                         R10 3
       39 GETTABLEKS                       R10 R10 K16 ["Text"]
       41 DUPTABLE                         R11 K19 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-xy text-caption-small"}]
       42 MOVE                             R12 R4
       43 CALL                             R12 0 1
       44 SETTABLEKS                       R12 R11 K17 ["LayoutOrder"]
       46 LOADK                            R14 K20 ["Shell"]
       47 JUMPIFNOTEQKN                    R2 K21 [1] ; [+3]
       49 LOADK                            R15 K22 ["ClipCountSingular"]
       50 JUMP                             ; [+1]
       51 LOADK                            R15 K23 ["ClipCountPlural"]
       52 DUPTABLE                         R16 K25 [{"count"}]
       53 SETTABLEKS                       R2 R16 K24 ["count"]
       55 NAMECALL                         R12 R1 K26 ["getText"]
       57 CALL                             R12 4 1
       58 SETTABLEKS                       R12 R11 K16 ["Text"]
       60 CALL                             R9 2 1
       61 SETTABLEKS                       R9 R8 K12 ["ClipCount"]
       63 GETUPVAL                         R9 0
       64 GETTABLEKS                       R9 R9 K7 ["createElement"]
       66 GETUPVAL                         R10 3
       67 GETTABLEKS                       R10 R10 K13 ["Divider"]
       69 DUPTABLE                         R11 K29 [{"orientation", "variant", "LayoutOrder"}]
       70 GETUPVAL                         R12 3
       71 GETTABLEKS                       R12 R12 K30 ["Enums"]
       73 GETTABLEKS                       R12 R12 K31 ["DividerOrientation"]
       75 GETTABLEKS                       R12 R12 K32 ["Vertical"]
       77 SETTABLEKS                       R12 R11 K27 ["orientation"]
       79 GETUPVAL                         R12 3
       80 GETTABLEKS                       R12 R12 K30 ["Enums"]
       82 GETTABLEKS                       R12 R12 K33 ["DividerVariant"]
       84 GETTABLEKS                       R12 R12 K34 ["Heavy"]
       86 SETTABLEKS                       R12 R11 K28 ["variant"]
       88 MOVE                             R12 R4
       89 CALL                             R12 0 1
       90 SETTABLEKS                       R12 R11 K17 ["LayoutOrder"]
       92 CALL                             R9 2 1
       93 SETTABLEKS                       R9 R8 K13 ["Divider"]
       95 GETUPVAL                         R9 0
       96 GETTABLEKS                       R9 R9 K7 ["createElement"]
       98 GETUPVAL                         R10 3
       99 GETTABLEKS                       R10 R10 K16 ["Text"]
      101 DUPTABLE                         R11 K19 [{["LayoutOrder"], ["Text"], ["tag"] = "auto-xy text-caption-small"}]
      102 MOVE                             R12 R4
      103 CALL                             R12 0 1
      104 SETTABLEKS                       R12 R11 K17 ["LayoutOrder"]
      106 LOADK                            R14 K20 ["Shell"]
      107 JUMPIFNOTEQKN                    R3 K21 [1] ; [+3]
      109 LOADK                            R15 K35 ["FrameCountSingular"]
      110 JUMP                             ; [+1]
      111 LOADK                            R15 K36 ["FrameCountPlural"]
      112 DUPTABLE                         R16 K25 [{"count"}]
      113 SETTABLEKS                       R3 R16 K24 ["count"]
      115 NAMECALL                         R12 R1 K26 ["getText"]
      117 CALL                             R12 4 1
      118 SETTABLEKS                       R12 R11 K16 ["Text"]
      120 CALL                             R9 2 1
      121 SETTABLEKS                       R9 R8 K14 ["FrameCount"]
      123 CALL                             R5 3 -1
      124 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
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
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Src"]
       39 GETTABLEKS                       R6 R6 K12 ["Types"]
       41 CALL                             R5 1 1
       42 DUPCLOSURE                       R6 K13 [PROTO_1]
       43 CAPTURE                          VAL R2
       44 CAPTURE                          VAL R4
       45 CAPTURE                          VAL R3
       46 CAPTURE                          VAL R1
       47 RETURN                           R6 1
