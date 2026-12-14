PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["Tooltip"]
       10 DUPTABLE                         R4 K9 [{["title"], ["side"], ["align"], ["hasArrow"] = False, ["LayoutOrder"]}]
       11 GETTABLEKS                       R6 R0 K10 ["isResolved"]
       13 JUMPIFNOT                        R6 ; [+2]
       14 LOADK                            R5 K11 ["Reopen note"]
       15 JUMP                             ; [+1]
       16 LOADK                            R5 K12 ["Mark resolved"]
       17 SETTABLEKS                       R5 R4 K3 ["title"]
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K13 ["Enums"]
       22 GETTABLEKS                       R5 R5 K14 ["PopoverSide"]
       24 GETTABLEKS                       R5 R5 K15 ["Bottom"]
       26 SETTABLEKS                       R5 R4 K4 ["side"]
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K13 ["Enums"]
       31 GETTABLEKS                       R5 R5 K16 ["PopoverAlign"]
       33 GETTABLEKS                       R5 R5 K17 ["Center"]
       35 SETTABLEKS                       R5 R4 K5 ["align"]
       37 GETTABLEKS                       R5 R0 K8 ["LayoutOrder"]
       39 SETTABLEKS                       R5 R4 K8 ["LayoutOrder"]
       41 DUPTABLE                         R5 K19 [{"Button"}]
       42 GETUPVAL                         R6 1
       43 GETUPVAL                         R7 0
       44 GETTABLEKS                       R7 R7 K20 ["View"]
       46 DUPTABLE                         R8 K25 [{["tag"] = "size-800 radius-medium", ["onActivated"], ["testId"]}]
       47 GETTABLEKS                       R9 R0 K23 ["onActivated"]
       49 SETTABLEKS                       R9 R8 K23 ["onActivated"]
       51 GETTABLEKS                       R9 R0 K24 ["testId"]
       53 SETTABLEKS                       R9 R8 K24 ["testId"]
       55 DUPTABLE                         R9 K27 [{"Icon"}]
       56 GETUPVAL                         R10 1
       57 GETUPVAL                         R11 0
       58 GETTABLEKS                       R11 R11 K26 ["Icon"]
       60 DUPTABLE                         R12 K33 [{"name", "size", "style", "AnchorPoint", "Position"}]
       61 GETUPVAL                         R13 0
       62 GETTABLEKS                       R13 R13 K13 ["Enums"]
       64 GETTABLEKS                       R13 R13 K34 ["IconName"]
       66 GETTABLEKS                       R13 R13 K35 ["CircleCheck"]
       68 SETTABLEKS                       R13 R12 K28 ["name"]
       70 GETUPVAL                         R13 0
       71 GETTABLEKS                       R13 R13 K13 ["Enums"]
       73 GETTABLEKS                       R13 R13 K36 ["IconSize"]
       75 GETTABLEKS                       R13 R13 K37 ["Medium"]
       77 SETTABLEKS                       R13 R12 K29 ["size"]
       79 GETTABLEKS                       R14 R0 K10 ["isResolved"]
       81 JUMPIFNOT                        R14 ; [+7]
       82 GETTABLEKS                       R13 R1 K38 ["Color"]
       84 GETTABLEKS                       R13 R13 K39 ["System"]
       86 GETTABLEKS                       R13 R13 K40 ["Success"]
       88 JUMP                             ; [+6]
       89 GETTABLEKS                       R13 R1 K38 ["Color"]
       91 GETTABLEKS                       R13 R13 K41 ["Content"]
       93 GETTABLEKS                       R13 R13 K42 ["Muted"]
       95 SETTABLEKS                       R13 R12 K30 ["style"]
       97 GETIMPORT                        R13 K45 [Vector2.new]
       99 LOADK                            R14 K46 [0.5]
      100 LOADK                            R15 K46 [0.5]
      101 CALL                             R13 2 1
      102 SETTABLEKS                       R13 R12 K31 ["AnchorPoint"]
      104 GETIMPORT                        R13 K49 [UDim2.fromScale]
      106 LOADK                            R14 K46 [0.5]
      107 LOADK                            R15 K46 [0.5]
      108 CALL                             R13 2 1
      109 SETTABLEKS                       R13 R12 K32 ["Position"]
      111 CALL                             R10 2 1
      112 SETTABLEKS                       R10 R9 K26 ["Icon"]
      114 CALL                             R6 3 1
      115 SETTABLEKS                       R6 R5 K18 ["Button"]
      117 CALL                             R2 3 -1
      118 RETURN                           R2 -1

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
       24 CAPTURE                          VAL R1
       25 CAPTURE                          VAL R3
       26 RETURN                           R4 1
