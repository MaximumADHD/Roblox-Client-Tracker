PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["unmount"]
        5 GETUPVAL                         R2 0
        6 CALL                             R1 1 0
        7 JUMPIFNOT                        R0 ; [+6]
        8 GETTABLEKS                       R1 R0 K1 ["OnClose"]
       10 JUMPIFNOT                        R1 ; [+3]
       11 GETTABLEKS                       R1 R0 K1 ["OnClose"]
       13 CALL                             R1 0 0
       14 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+7]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["unmount"]
        5 GETUPVAL                         R2 0
        6 CALL                             R1 1 0
        7 LOADNIL                          R1
        8 SETUPVAL                         R1 0
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R1 R1 K1 ["OnButtonPressed"]
       12 JUMPIFNOT                        R1 ; [+5]
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K1 ["OnButtonPressed"]
       16 MOVE                             R2 R0
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+5]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["unmount"]
        5 GETUPVAL                         R1 0
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+7]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["unmount"]
        5 GETUPVAL                         R2 0
        6 CALL                             R1 1 0
        7 LOADNIL                          R1
        8 SETUPVAL                         R1 0
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R1 R1 K1 ["OnButtonPressed"]
       12 JUMPIFNOT                        R1 ; [+5]
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K1 ["OnButtonPressed"]
       16 MOVE                             R2 R0
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_4:
        0 LOADNIL                          R8
        1 NEWCLOSURE                       R9 P0
        2 CAPTURE                          REF R8
        3 CAPTURE                          UPVAL U0
        4 NEWCLOSURE                       R10 P1
        5 CAPTURE                          REF R8
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          VAL R5
        8 GETUPVAL                         R12 1
        9 CALL                             R12 0 1
       10 JUMPIFNOT                        R12 ; [+18]
       11 JUMPIFNOT                        R6 ; [+17]
       12 GETUPVAL                         R11 2
       13 GETTABLEKS                       R11 R11 K0 ["join"]
       15 NAMECALL                         R12 R0 K1 ["get"]
       17 CALL                             R12 1 1
       18 NAMECALL                         R12 R12 K2 ["GetUri"]
       20 CALL                             R12 1 1
       21 DUPTABLE                         R13 K6 [{["Category"] = "Widget", ["ItemId"]}]
       22 LOADK                            R15 K7 ["Dialog/"]
       23 MOVE                             R16 R6
       24 CONCAT                           R14 R15 R16
       25 SETTABLEKS                       R14 R13 K5 ["ItemId"]
       27 CALL                             R11 2 1
       28 JUMP                             ; [+1]
       29 LOADNIL                          R11
       30 GETUPVAL                         R13 1
       31 CALL                             R13 0 1
       32 JUMPIFNOT                        R13 ; [+2]
       33 MOVE                             R12 R7
       34 JUMP                             ; [+1]
       35 LOADNIL                          R12
       36 GETUPVAL                         R13 3
       37 GETTABLEKS                       R13 R13 K8 ["provide"]
       39 NEWTABLE                         R14 4 1
       41 SETTABLEKS                       R3 R14 K9 ["Mouse"]
       43 SETTABLEKS                       R1 R14 K10 ["Localization"]
       45 GETUPVAL                         R15 4
       46 CALL                             R15 0 1
       47 SETLIST                          R14 R15 1 [1]
       49 SETTABLEKS                       R0 R14 K11 ["Plugin"]
       51 SETTABLEKS                       R12 R14 K12 ["Design"]
       53 NEWTABLE                         R15 0 1
       55 GETUPVAL                         R16 0
       56 GETTABLEKS                       R16 R16 K13 ["createElement"]
       58 MOVE                             R17 R4
       59 GETUPVAL                         R18 5
       60 GETTABLEKS                       R18 R18 K14 ["Dictionary"]
       62 GETTABLEKS                       R18 R18 K0 ["join"]
       64 MOVE                             R19 R5
       65 DUPTABLE                         R20 K18 [{"OnClose", "OnButtonPressed", "DialogUri"}]
       66 NEWCLOSURE                       R21 P2
       67 CAPTURE                          REF R8
       68 CAPTURE                          UPVAL U0
       69 SETTABLEKS                       R21 R20 K15 ["OnClose"]
       71 NEWCLOSURE                       R21 P3
       72 CAPTURE                          REF R8
       73 CAPTURE                          UPVAL U0
       74 CAPTURE                          VAL R5
       75 SETTABLEKS                       R21 R20 K16 ["OnButtonPressed"]
       77 SETTABLEKS                       R11 R20 K17 ["DialogUri"]
       79 CALL                             R18 2 -1
       80 CALL                             R16 -1 -1
       81 SETLIST                          R15 R16 -1 [1]
       83 CALL                             R13 2 1
       84 GETUPVAL                         R14 0
       85 GETTABLEKS                       R14 R14 K19 ["mount"]
       87 MOVE                             R15 R13
       88 CALL                             R14 1 1
       89 MOVE                             R8 R14
       90 CLOSEUPVALS                      R8
       91 RETURN                           R9 1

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
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["Util"]
       30 GETTABLEKS                       R4 R4 K11 ["StudioUri"]
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K12 ["Src"]
       36 GETTABLEKS                       R6 R6 K10 ["Util"]
       38 GETTABLEKS                       R6 R6 K13 ["Theme"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K6 ["Packages"]
       45 GETTABLEKS                       R7 R7 K14 ["Cryo"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K5 [require]
       50 GETTABLEKS                       R8 R0 K12 ["Src"]
       52 GETTABLEKS                       R8 R8 K15 ["Flags"]
       54 GETTABLEKS                       R8 R8 K16 ["getFFlagAnimationClipEditorMigrateStyledDialog"]
       56 CALL                             R7 1 1
       57 GETTABLEKS                       R8 R2 K17 ["ContextServices"]
       59 DUPCLOSURE                       R9 K18 [PROTO_4]
       60 CAPTURE                          VAL R1
       61 CAPTURE                          VAL R7
       62 CAPTURE                          VAL R4
       63 CAPTURE                          VAL R8
       64 CAPTURE                          VAL R5
       65 CAPTURE                          VAL R6
       66 RETURN                           R9 1
