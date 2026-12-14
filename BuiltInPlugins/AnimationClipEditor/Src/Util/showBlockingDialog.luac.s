PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+13]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["unmount"]
        5 GETUPVAL                         R1 0
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 2
        8 JUMPIFNOT                        R0 ; [+4]
        9 GETUPVAL                         R0 3
       10 GETUPVAL                         R1 4
       11 LOADNIL                          R2
       12 SETTABLE                         R2 R0 R1
       13 GETUPVAL                         R0 5
       14 CALL                             R0 0 0
       15 RETURN                           R0 0

PROTO_1:
        0 LOADNIL                          R0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          REF R0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K0 ["createElement"]
       11 GETUPVAL                         R3 5
       12 DUPTABLE                         R4 K7 [{"plugin", "OnButtonClicked", "OnClose", "TitleKey", "DialogUri", "design"}]
       13 GETUPVAL                         R5 6
       14 SETTABLEKS                       R5 R4 K1 ["plugin"]
       16 SETTABLEKS                       R1 R4 K2 ["OnButtonClicked"]
       18 SETTABLEKS                       R1 R4 K3 ["OnClose"]
       20 GETUPVAL                         R5 7
       21 SETTABLEKS                       R5 R4 K4 ["TitleKey"]
       23 GETUPVAL                         R5 8
       24 SETTABLEKS                       R5 R4 K5 ["DialogUri"]
       26 GETUPVAL                         R5 9
       27 SETTABLEKS                       R5 R4 K6 ["design"]
       29 GETUPVAL                         R5 10
       30 CALL                             R2 3 1
       31 GETUPVAL                         R3 0
       32 GETTABLEKS                       R3 R3 K8 ["mount"]
       34 MOVE                             R4 R2
       35 CALL                             R3 1 1
       36 MOVE                             R0 R3
       37 CLOSEUPVALS                      R0
       38 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R1 K1 [spawn]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          UPVAL U6
       11 CAPTURE                          UPVAL U7
       12 CAPTURE                          UPVAL U8
       13 CAPTURE                          UPVAL U9
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R5 0
        1 CALL                             R5 0 1
        2 JUMPIFNOT                        R5 ; [+4]
        3 JUMPIFNOTEQKNIL                  R3 ; [+2]
        5 LOADB                            R5 0 +1
        6 LOADB                            R5 1
        7 JUMPIFNOT                        R5 ; [+4]
        8 GETUPVAL                         R7 1
        9 GETTABLE                         R6 R7 R3
       10 JUMPIFNOT                        R6 ; [+1]
       11 RETURN                           R0 0
       12 JUMPIFNOT                        R5 ; [+14]
       13 GETUPVAL                         R6 2
       14 GETTABLEKS                       R6 R6 K0 ["join"]
       16 NAMECALL                         R7 R0 K1 ["GetUri"]
       18 CALL                             R7 1 1
       19 DUPTABLE                         R8 K5 [{["Category"] = "Widget", ["ItemId"]}]
       20 LOADK                            R10 K6 ["Dialog/"]
       21 MOVE                             R11 R3
       22 CONCAT                           R9 R10 R11
       23 SETTABLEKS                       R9 R8 K4 ["ItemId"]
       25 CALL                             R6 2 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R6
       28 JUMPIFNOT                        R5 ; [+3]
       29 GETUPVAL                         R7 1
       30 LOADB                            R8 1
       31 SETTABLE                         R8 R7 R3
       32 GETUPVAL                         R7 3
       33 GETTABLEKS                       R7 R7 K7 ["new"]
       35 NEWCLOSURE                       R8 P0
       36 CAPTURE                          UPVAL U4
       37 CAPTURE                          VAL R5
       38 CAPTURE                          UPVAL U1
       39 CAPTURE                          VAL R3
       40 CAPTURE                          UPVAL U5
       41 CAPTURE                          VAL R0
       42 CAPTURE                          VAL R1
       43 CAPTURE                          VAL R6
       44 CAPTURE                          VAL R4
       45 CAPTURE                          VAL R2
       46 CALL                             R7 1 1
       47 NAMECALL                         R8 R7 K8 ["await"]
       49 CALL                             R8 1 -1
       50 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Promise"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K6 ["Packages"]
       23 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       25 CALL                             R3 1 1
       26 GETTABLEKS                       R4 R3 K10 ["Util"]
       28 GETTABLEKS                       R4 R4 K11 ["StudioUri"]
       30 GETIMPORT                        R5 K5 [require]
       32 GETTABLEKS                       R6 R0 K12 ["Src"]
       34 GETTABLEKS                       R6 R6 K13 ["Flags"]
       36 GETTABLEKS                       R6 R6 K14 ["getFFlagAnimationClipEditorMigrateStyledDialog"]
       38 CALL                             R5 1 1
       39 GETIMPORT                        R6 K5 [require]
       41 GETTABLEKS                       R7 R0 K12 ["Src"]
       43 GETTABLEKS                       R7 R7 K15 ["Components"]
       45 GETTABLEKS                       R7 R7 K16 ["BlockingDialog"]
       47 GETTABLEKS                       R7 R7 K16 ["BlockingDialog"]
       49 CALL                             R6 1 1
       50 NEWTABLE                         R7 0 0
       52 DUPCLOSURE                       R8 K17 [PROTO_3]
       53 CAPTURE                          VAL R5
       54 CAPTURE                          VAL R7
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R6
       59 RETURN                           R8 1
