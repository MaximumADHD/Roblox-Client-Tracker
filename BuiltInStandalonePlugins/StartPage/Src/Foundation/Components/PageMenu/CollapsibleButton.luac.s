PROTO_0:
        0 GETUPVAL                         R3 0
        1 NOT                              R2 R3
        2 FASTCALL1                        ASSERT R2 ; [+2]
        3 GETIMPORT                        R1 K1 [assert]
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 1
        7 LOADK                            R2 K2 ["PointingHand"]
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K3 ["createElement"]
       12 GETUPVAL                         R3 3
       13 DUPTABLE                         R4 K10 [{["LayoutOrder"], ["onActivated"], ["onStateChanged"], ["tag"] = "row align-y-center gap-medium auto-xy padding-medium radius-medium", ["testId"]}]
       14 GETTABLEKS                       R5 R0 K4 ["LayoutOrder"]
       16 SETTABLEKS                       R5 R4 K4 ["LayoutOrder"]
       18 GETTABLEKS                       R5 R0 K5 ["onActivated"]
       20 SETTABLEKS                       R5 R4 K5 ["onActivated"]
       22 SETTABLEKS                       R1 R4 K6 ["onStateChanged"]
       24 GETTABLEKS                       R6 R0 K11 ["isActive"]
       26 JUMPIFNOT                        R6 ; [+2]
       27 LOADK                            R5 K12 ["--start-page-CollapsibleButton-active"]
       28 JUMP                             ; [+1]
       29 LOADK                            R5 K13 ["--start-page-CollapsibleButton"]
       30 SETTABLEKS                       R5 R4 K9 ["testId"]
       32 DUPTABLE                         R5 K16 [{"Image", "Text"}]
       33 GETUPVAL                         R6 2
       34 GETTABLEKS                       R6 R6 K3 ["createElement"]
       36 GETUPVAL                         R7 4
       37 DUPTABLE                         R8 K18 [{["LayoutOrder"] = 1, ["tag"], ["Image"]}]
       38 GETUPVAL                         R9 5
       39 GETTABLEKS                       R11 R0 K11 ["isActive"]
       41 JUMPIFNOT                        R11 ; [+2]
       42 LOADK                            R10 K19 ["content-emphasis"]
       43 JUMP                             ; [+1]
       44 LOADK                            R10 K20 ["content-default"]
       45 LOADK                            R11 K21 ["size-600"]
       46 CALL                             R9 2 1
       47 SETTABLEKS                       R9 R8 K7 ["tag"]
       49 GETTABLEKS                       R9 R0 K22 ["icon"]
       51 SETTABLEKS                       R9 R8 K14 ["Image"]
       53 CALL                             R6 2 1
       54 SETTABLEKS                       R6 R5 K14 ["Image"]
       56 GETTABLEKS                       R7 R0 K23 ["isCollapsed"]
       58 JUMPIFNOT                        R7 ; [+2]
       59 LOADNIL                          R6
       60 JUMP                             ; [+21]
       61 GETUPVAL                         R6 2
       62 GETTABLEKS                       R6 R6 K3 ["createElement"]
       64 GETUPVAL                         R7 6
       65 DUPTABLE                         R8 K25 [{["LayoutOrder"] = 2, ["Text"], ["tag"]}]
       66 GETTABLEKS                       R9 R0 K26 ["text"]
       68 SETTABLEKS                       R9 R8 K15 ["Text"]
       70 GETUPVAL                         R9 5
       71 LOADK                            R10 K27 ["text-align-x-left auto-xy text-title-medium"]
       72 GETTABLEKS                       R12 R0 K11 ["isActive"]
       74 JUMPIFNOT                        R12 ; [+2]
       75 LOADK                            R11 K19 ["content-emphasis"]
       76 JUMP                             ; [+1]
       77 LOADK                            R11 K20 ["content-default"]
       78 CALL                             R9 2 1
       79 SETTABLEKS                       R9 R8 K7 ["tag"]
       81 CALL                             R6 2 1
       82 SETTABLEKS                       R6 R5 K15 ["Text"]
       84 CALL                             R2 3 1
       85 GETTABLEKS                       R3 R0 K23 ["isCollapsed"]
       87 JUMPIFNOT                        R3 ; [+21]
       88 GETUPVAL                         R3 2
       89 GETTABLEKS                       R3 R3 K3 ["createElement"]
       91 GETUPVAL                         R4 7
       92 DUPTABLE                         R5 K30 [{"title", "align", "LayoutOrder"}]
       93 GETTABLEKS                       R6 R0 K26 ["text"]
       95 SETTABLEKS                       R6 R5 K28 ["title"]
       97 GETUPVAL                         R6 8
       98 GETTABLEKS                       R6 R6 K31 ["Center"]
      100 SETTABLEKS                       R6 R5 K29 ["align"]
      102 GETTABLEKS                       R6 R0 K4 ["LayoutOrder"]
      104 SETTABLEKS                       R6 R5 K4 ["LayoutOrder"]
      106 MOVE                             R6 R2
      107 CALL                             R3 3 -1
      108 RETURN                           R3 -1
      109 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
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
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["Foundation"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K12 ["View"]
       32 GETTABLEKS                       R5 R3 K13 ["Text"]
       34 GETTABLEKS                       R6 R3 K14 ["Image"]
       36 GETTABLEKS                       R7 R3 K15 ["Tooltip"]
       38 GETTABLEKS                       R8 R3 K16 ["Enums"]
       40 GETTABLEKS                       R8 R8 K17 ["PopoverAlign"]
       42 GETIMPORT                        R9 K5 [require]
       44 GETTABLEKS                       R10 R0 K9 ["Src"]
       46 GETTABLEKS                       R10 R10 K18 ["Hooks"]
       48 GETTABLEKS                       R10 R10 K19 ["useOnStateChangedCursor"]
       50 CALL                             R9 1 1
       51 GETIMPORT                        R10 K5 [require]
       53 GETTABLEKS                       R11 R0 K9 ["Src"]
       55 GETTABLEKS                       R11 R11 K20 ["SharedFlags"]
       57 GETTABLEKS                       R11 R11 K21 ["getFFlagLuaStartPageNavigationRail"]
       59 CALL                             R10 1 1
       60 CALL                             R10 0 1
       61 GETTABLEKS                       R11 R2 K22 ["Styling"]
       63 GETTABLEKS                       R11 R11 K23 ["joinTags"]
       65 DUPCLOSURE                       R12 K24 [PROTO_0]
       66 CAPTURE                          VAL R10
       67 CAPTURE                          VAL R9
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R4
       70 CAPTURE                          VAL R6
       71 CAPTURE                          VAL R11
       72 CAPTURE                          VAL R5
       73 CAPTURE                          VAL R7
       74 CAPTURE                          VAL R8
       75 RETURN                           R12 1
