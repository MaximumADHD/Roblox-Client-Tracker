PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["Hover"]
        5 JUMPIFEQ                         R0 R3 ; [+8]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K1 ["Pressed"]
       10 JUMPIFEQ                         R0 R3 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 LOADB                            R2 0
        4 CALL                             R1 1 2
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K1 ["useEventCallback"]
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R2
       10 CAPTURE                          UPVAL U2
       11 CALL                             R3 1 1
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K2 ["createElement"]
       15 GETUPVAL                         R5 3
       16 DUPTABLE                         R6 K7 [{["tag"] = "auto-xy radius-medium clip", ["onStateChanged"], ["LayoutOrder"]}]
       17 GETTABLEKS                       R8 R0 K8 ["onRemove"]
       19 JUMPIFEQKNIL                     R8 ; [+3]
       21 MOVE                             R7 R3
       22 JUMP                             ; [+1]
       23 LOADNIL                          R7
       24 SETTABLEKS                       R7 R6 K5 ["onStateChanged"]
       26 GETTABLEKS                       R7 R0 K6 ["LayoutOrder"]
       28 SETTABLEKS                       R7 R6 K6 ["LayoutOrder"]
       30 DUPTABLE                         R7 K11 [{"Image", "Remove"}]
       31 GETUPVAL                         R8 0
       32 GETTABLEKS                       R8 R8 K2 ["createElement"]
       34 GETUPVAL                         R9 4
       35 DUPTABLE                         R10 K16 [{["tag"] = "radius-medium", ["Size"], ["ScaleType"], ["ImageContent"]}]
       36 GETIMPORT                        R11 K19 [UDim2.fromOffset]
       38 LOADN                            R12 48
       39 LOADN                            R13 48
       40 CALL                             R11 2 1
       41 SETTABLEKS                       R11 R10 K13 ["Size"]
       43 GETIMPORT                        R11 K22 [Enum.ScaleType.Crop]
       45 SETTABLEKS                       R11 R10 K14 ["ScaleType"]
       47 GETTABLEKS                       R11 R0 K23 ["image"]
       49 SETTABLEKS                       R11 R10 K15 ["ImageContent"]
       51 CALL                             R8 2 1
       52 SETTABLEKS                       R8 R7 K9 ["Image"]
       54 GETTABLEKS                       R9 R0 K8 ["onRemove"]
       56 JUMPIFEQKNIL                     R9 ; [+48]
       58 JUMPIFNOT                        R1 ; [+46]
       59 GETUPVAL                         R8 0
       60 GETTABLEKS                       R8 R8 K2 ["createElement"]
       62 GETUPVAL                         R9 3
       63 DUPTABLE                         R10 K32 [{["tag"] = "auto-xy padding-xxsmall radius-small bg-over-media-0", ["onActivated"], ["AnchorPoint"], ["Position"], ["ZIndex"] = 2, ["testId"] = "avatar-chat-remove-reference-image"}]
       64 GETTABLEKS                       R11 R0 K8 ["onRemove"]
       66 SETTABLEKS                       R11 R10 K25 ["onActivated"]
       68 GETIMPORT                        R11 K35 [Vector2.new]
       70 LOADN                            R12 1
       71 LOADN                            R13 0
       72 CALL                             R11 2 1
       73 SETTABLEKS                       R11 R10 K26 ["AnchorPoint"]
       75 GETIMPORT                        R11 K36 [UDim2.new]
       77 LOADN                            R12 1
       78 LOADN                            R13 -2
       79 LOADN                            R14 0
       80 LOADN                            R15 2
       81 CALL                             R11 4 1
       82 SETTABLEKS                       R11 R10 K27 ["Position"]
       84 DUPTABLE                         R11 K38 [{"Icon"}]
       85 GETUPVAL                         R12 0
       86 GETTABLEKS                       R12 R12 K2 ["createElement"]
       88 GETUPVAL                         R13 5
       89 DUPTABLE                         R14 K41 [{"name", "size"}]
       90 GETUPVAL                         R15 6
       91 GETTABLEKS                       R15 R15 K42 ["X"]
       93 SETTABLEKS                       R15 R14 K39 ["name"]
       95 GETUPVAL                         R15 7
       96 GETTABLEKS                       R15 R15 K43 ["XSmall"]
       98 SETTABLEKS                       R15 R14 K40 ["size"]
      100 CALL                             R12 2 1
      101 SETTABLEKS                       R12 R11 K37 ["Icon"]
      103 CALL                             R8 3 1
      104 JUMP                             ; [+1]
      105 LOADNIL                          R8
      106 SETTABLEKS                       R8 R7 K10 ["Remove"]
      108 CALL                             R4 3 -1
      109 RETURN                           R4 -1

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
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["Enums"]
       30 GETTABLEKS                       R4 R4 K11 ["ControlState"]
       32 GETTABLEKS                       R5 R3 K10 ["Enums"]
       34 GETTABLEKS                       R5 R5 K12 ["IconName"]
       36 GETTABLEKS                       R6 R3 K10 ["Enums"]
       38 GETTABLEKS                       R6 R6 K13 ["IconSize"]
       40 GETTABLEKS                       R7 R3 K14 ["Icon"]
       42 GETTABLEKS                       R8 R3 K15 ["Image"]
       44 GETTABLEKS                       R9 R3 K16 ["View"]
       46 DUPCLOSURE                       R10 K17 [PROTO_1]
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R2
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R9
       51 CAPTURE                          VAL R8
       52 CAPTURE                          VAL R7
       53 CAPTURE                          VAL R5
       54 CAPTURE                          VAL R6
       55 RETURN                           R10 1
