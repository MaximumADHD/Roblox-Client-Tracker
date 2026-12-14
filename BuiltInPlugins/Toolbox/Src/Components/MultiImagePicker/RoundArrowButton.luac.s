PROTO_0:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R4 K1 [{"Hovering"}]
        1 SETTABLEKS                       R1 R4 K0 ["Hovering"]
        3 NAMECALL                         R2 R0 K2 ["setState"]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["OnClick"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 1
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Theme"]
        4 GETTABLEKS                       R3 R2 K2 ["RoundArrowButton"]
        6 GETTABLEKS                       R4 R1 K3 ["Visible"]
        8 GETTABLEKS                       R6 R1 K5 ["Flipped"]
       10 ORK                              R5 R6 K4 [False]
       11 GETTABLEKS                       R6 R1 K6 ["Position"]
       13 JUMPIF                           R6 ; [+3]
       14 GETIMPORT                        R6 K9 [UDim2.new]
       16 CALL                             R6 0 1
       17 GETTABLEKS                       R7 R1 K10 ["AnchorPoint"]
       19 JUMPIF                           R7 ; [+3]
       20 GETIMPORT                        R7 K12 [Vector2.new]
       22 CALL                             R7 0 1
       23 GETTABLEKS                       R8 R1 K13 ["Disabled"]
       25 GETTABLEKS                       R9 R0 K14 ["state"]
       27 GETTABLEKS                       R9 R9 K15 ["Hovering"]
       29 JUMPIFNOT                        R8 ; [+2]
       30 LOADK                            R10 K16 ["Forbidden"]
       31 JUMP                             ; [+1]
       32 LOADK                            R10 K17 ["PointingHand"]
       33 GETTABLEKS                       R11 R1 K18 ["Mouse"]
       35 GETUPVAL                         R12 0
       36 GETTABLEKS                       R12 R12 K19 ["createElement"]
       38 LOADK                            R13 K20 ["ImageButton"]
       39 NEWTABLE                         R14 16 0
       41 SETTABLEKS                       R4 R14 K3 ["Visible"]
       43 SETTABLEKS                       R6 R14 K6 ["Position"]
       45 SETTABLEKS                       R7 R14 K10 ["AnchorPoint"]
       47 GETTABLEKS                       R15 R3 K21 ["ButtonSize"]
       49 SETTABLEKS                       R15 R14 K22 ["Size"]
       51 LOADN                            R15 1
       52 SETTABLEKS                       R15 R14 K23 ["BackgroundTransparency"]
       54 JUMPIFNOT                        R9 ; [+3]
       55 JUMPIF                           R8 ; [+2]
       56 LOADN                            R15 0
       57 JUMP                             ; [+1]
       58 LOADK                            R15 K24 [0.3]
       59 SETTABLEKS                       R15 R14 K25 ["ImageTransparency"]
       61 GETTABLEKS                       R15 R3 K26 ["ButtonImage"]
       63 SETTABLEKS                       R15 R14 K27 ["Image"]
       65 JUMPIFNOT                        R5 ; [+2]
       66 LOADN                            R15 180
       67 JUMP                             ; [+1]
       68 LOADN                            R15 0
       69 SETTABLEKS                       R15 R14 K28 ["Rotation"]
       71 GETUPVAL                         R15 0
       72 GETTABLEKS                       R15 R15 K29 ["Event"]
       74 GETTABLEKS                       R15 R15 K30 ["Activated"]
       76 NEWCLOSURE                       R16 P0
       77 CAPTURE                          VAL R8
       78 CAPTURE                          VAL R1
       79 SETTABLE                         R16 R14 R15
       80 DUPTABLE                         R15 K32 [{"Hover"}]
       81 GETUPVAL                         R16 0
       82 GETTABLEKS                       R16 R16 K19 ["createElement"]
       84 GETUPVAL                         R17 1
       85 DUPTABLE                         R18 K36 [{"Cursor", "Mouse", "MouseEnter", "MouseLeave"}]
       86 LOADK                            R20 K37 ["rbxasset://SystemCursors/"]
       87 MOVE                             R21 R10
       88 CONCAT                           R19 R20 R21
       89 SETTABLEKS                       R19 R18 K33 ["Cursor"]
       91 SETTABLEKS                       R11 R18 K18 ["Mouse"]
       93 NEWCLOSURE                       R19 P1
       94 CAPTURE                          VAL R0
       95 SETTABLEKS                       R19 R18 K34 ["MouseEnter"]
       97 NEWCLOSURE                       R19 P2
       98 CAPTURE                          VAL R0
       99 SETTABLEKS                       R19 R18 K35 ["MouseLeave"]
      101 CALL                             R16 2 1
      102 SETTABLEKS                       R16 R15 K31 ["Hover"]
      104 CALL                             R12 3 -1
      105 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Framework"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Roact"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R2 K9 ["ContextServices"]
       21 GETTABLEKS                       R5 R4 K10 ["withContext"]
       23 GETTABLEKS                       R6 R2 K11 ["UI"]
       25 GETTABLEKS                       R6 R6 K12 ["HoverArea"]
       27 GETTABLEKS                       R7 R3 K13 ["PureComponent"]
       29 LOADK                            R9 K14 ["RoundArrowButton"]
       30 NAMECALL                         R7 R7 K15 ["extend"]
       32 CALL                             R7 2 1
       33 DUPCLOSURE                       R8 K16 [PROTO_0]
       34 SETTABLEKS                       R8 R7 K17 ["init"]
       36 DUPCLOSURE                       R8 K18 [PROTO_1]
       37 SETTABLEKS                       R8 R7 K19 ["mouseHoverChanged"]
       39 DUPCLOSURE                       R8 K20 [PROTO_5]
       40 CAPTURE                          VAL R3
       41 CAPTURE                          VAL R6
       42 SETTABLEKS                       R8 R7 K21 ["render"]
       44 MOVE                             R8 R5
       45 DUPTABLE                         R9 K23 [{"Mouse"}]
       46 GETTABLEKS                       R10 R4 K22 ["Mouse"]
       48 SETTABLEKS                       R10 R9 K22 ["Mouse"]
       50 CALL                             R8 1 1
       51 MOVE                             R9 R7
       52 CALL                             R8 1 1
       53 MOVE                             R7 R8
       54 RETURN                           R7 1
