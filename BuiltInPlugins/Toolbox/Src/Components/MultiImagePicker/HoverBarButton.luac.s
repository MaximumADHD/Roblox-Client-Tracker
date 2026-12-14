PROTO_0:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETTABLEKS                       R3 R2 K1 ["Mouse"]
        5 LOADK                            R5 K2 ["PointingHand"]
        6 NAMECALL                         R3 R3 K3 ["__pushCursor"]
        8 CALL                             R3 2 0
        9 JUMP                             ; [+5]
       10 GETTABLEKS                       R3 R2 K1 ["Mouse"]
       12 NAMECALL                         R3 R3 K4 ["__resetCursor"]
       14 CALL                             R3 1 0
       15 DUPTABLE                         R5 K6 [{"Hovering"}]
       16 SETTABLEKS                       R1 R5 K5 ["Hovering"]
       18 NAMECALL                         R3 R0 K7 ["setState"]
       20 CALL                             R3 2 0
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 1
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["state"]
        2 GETTABLEKS                       R1 R1 K1 ["Hovering"]
        4 GETTABLEKS                       R2 R0 K2 ["props"]
        6 GETTABLEKS                       R3 R2 K3 ["Position"]
        8 JUMPIF                           R3 ; [+3]
        9 GETIMPORT                        R3 K6 [UDim2.new]
       11 CALL                             R3 0 1
       12 GETTABLEKS                       R4 R2 K7 ["AnchorPoint"]
       14 JUMPIF                           R4 ; [+3]
       15 GETIMPORT                        R4 K9 [Vector2.new]
       17 CALL                             R4 0 1
       18 GETTABLEKS                       R5 R2 K10 ["Image"]
       20 GETTABLEKS                       R6 R2 K11 ["Theme"]
       22 GETTABLEKS                       R7 R6 K12 ["HoverBarButton"]
       24 GETUPVAL                         R8 0
       25 GETTABLEKS                       R8 R8 K13 ["createElement"]
       27 LOADK                            R9 K14 ["ImageButton"]
       28 NEWTABLE                         R10 16 0
       30 LOADN                            R11 1
       31 SETTABLEKS                       R11 R10 K15 ["BackgroundTransparency"]
       33 JUMPIFNOT                        R1 ; [+2]
       34 LOADK                            R11 K16 [0.9]
       35 JUMP                             ; [+1]
       36 LOADN                            R11 1
       37 SETTABLEKS                       R11 R10 K17 ["ImageTransparency"]
       39 GETTABLEKS                       R11 R7 K18 ["RoundedBackgroundImage"]
       41 SETTABLEKS                       R11 R10 K10 ["Image"]
       43 GETIMPORT                        R11 K20 [UDim2.fromOffset]
       45 LOADN                            R12 28
       46 LOADN                            R13 28
       47 CALL                             R11 2 1
       48 SETTABLEKS                       R11 R10 K21 ["Size"]
       50 SETTABLEKS                       R3 R10 K3 ["Position"]
       52 SETTABLEKS                       R4 R10 K7 ["AnchorPoint"]
       54 GETIMPORT                        R11 K25 [Enum.ScaleType.Slice]
       56 SETTABLEKS                       R11 R10 K23 ["ScaleType"]
       58 GETTABLEKS                       R11 R7 K26 ["RoundedFrameSlice"]
       60 SETTABLEKS                       R11 R10 K27 ["SliceCenter"]
       62 GETUPVAL                         R11 0
       63 GETTABLEKS                       R11 R11 K28 ["Event"]
       65 GETTABLEKS                       R11 R11 K29 ["Activated"]
       67 GETTABLEKS                       R12 R2 K30 ["ButtonPressed"]
       69 SETTABLE                         R12 R10 R11
       70 GETUPVAL                         R11 0
       71 GETTABLEKS                       R11 R11 K28 ["Event"]
       73 GETTABLEKS                       R11 R11 K31 ["MouseEnter"]
       75 NEWCLOSURE                       R12 P0
       76 CAPTURE                          VAL R0
       77 SETTABLE                         R12 R10 R11
       78 GETUPVAL                         R11 0
       79 GETTABLEKS                       R11 R11 K28 ["Event"]
       81 GETTABLEKS                       R11 R11 K32 ["MouseLeave"]
       83 NEWCLOSURE                       R12 P1
       84 CAPTURE                          VAL R0
       85 SETTABLE                         R12 R10 R11
       86 DUPTABLE                         R11 K34 [{"Icon"}]
       87 GETUPVAL                         R12 0
       88 GETTABLEKS                       R12 R12 K13 ["createElement"]
       90 LOADK                            R13 K35 ["ImageLabel"]
       91 DUPTABLE                         R14 K37 [{["BackgroundTransparency"] = 1, ["Size"], ["Image"]}]
       92 GETIMPORT                        R15 K39 [UDim2.fromScale]
       94 LOADN                            R16 1
       95 LOADN                            R17 1
       96 CALL                             R15 2 1
       97 SETTABLEKS                       R15 R14 K21 ["Size"]
       99 SETTABLEKS                       R5 R14 K10 ["Image"]
      101 CALL                             R12 2 1
      102 SETTABLEKS                       R12 R11 K33 ["Icon"]
      104 CALL                             R8 3 -1
      105 RETURN                           R8 -1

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
       23 GETTABLEKS                       R6 R3 K11 ["PureComponent"]
       25 LOADK                            R8 K12 ["HoverBarButton"]
       26 NAMECALL                         R6 R6 K13 ["extend"]
       28 CALL                             R6 2 1
       29 DUPCLOSURE                       R7 K14 [PROTO_0]
       30 SETTABLEKS                       R7 R6 K15 ["init"]
       32 DUPCLOSURE                       R7 K16 [PROTO_1]
       33 SETTABLEKS                       R7 R6 K17 ["mouseHoverChanged"]
       35 DUPCLOSURE                       R7 K18 [PROTO_4]
       36 CAPTURE                          VAL R3
       37 SETTABLEKS                       R7 R6 K19 ["render"]
       39 MOVE                             R7 R5
       40 DUPTABLE                         R8 K21 [{"Mouse"}]
       41 GETTABLEKS                       R9 R4 K20 ["Mouse"]
       43 SETTABLEKS                       R9 R8 K20 ["Mouse"]
       45 CALL                             R7 1 1
       46 MOVE                             R8 R6
       47 CALL                             R7 1 1
       48 MOVE                             R6 R7
       49 RETURN                           R6 1
