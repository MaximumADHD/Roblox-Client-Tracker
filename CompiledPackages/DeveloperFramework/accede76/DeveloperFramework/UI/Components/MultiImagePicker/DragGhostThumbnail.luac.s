PROTO_0:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseMovement]
        4 JUMPIFNOTEQ                      R2 R3 ; [+27]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["imageRef"]
        9 GETTABLEKS                       R2 R2 K5 ["current"]
       11 GETTABLEKS                       R3 R0 K6 ["AbsolutePosition"]
       13 GETIMPORT                        R4 K9 [UDim2.fromOffset]
       15 GETTABLEKS                       R6 R1 K10 ["Position"]
       17 GETTABLEKS                       R6 R6 K11 ["x"]
       19 GETTABLEKS                       R7 R3 K11 ["x"]
       21 SUB                              R5 R6 R7
       22 GETTABLEKS                       R7 R1 K10 ["Position"]
       24 GETTABLEKS                       R7 R7 K12 ["y"]
       26 GETTABLEKS                       R8 R3 K12 ["y"]
       28 SUB                              R6 R7 R8
       29 CALL                             R4 2 1
       30 SETTABLEKS                       R4 R2 K10 ["Position"]
       32 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["props"]
        3 GETTABLEKS                       R3 R1 K1 ["UserInputType"]
        5 GETIMPORT                        R4 K4 [Enum.UserInputType.MouseButton1]
        7 JUMPIFNOTEQ                      R3 R4 ; [+4]
        9 GETTABLEKS                       R3 R2 K5 ["StopDragging"]
       11 CALL                             R3 0 0
       12 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createRef"]
        3 CALL                             R1 0 1
        4 SETTABLEKS                       R1 R0 K1 ["imageRef"]
        6 NEWCLOSURE                       R1 P0
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R1 R0 K2 ["inputChanged"]
       10 NEWCLOSURE                       R1 P1
       11 CAPTURE                          VAL R0
       12 SETTABLEKS                       R1 R0 K3 ["inputEnded"]
       14 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Theme"]
        4 GETTABLEKS                       R3 R1 K2 ["Image"]
        6 GETTABLEKS                       R4 R1 K3 ["Enabled"]
        8 GETTABLEKS                       R5 R1 K4 ["ThumbnailSize"]
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K5 ["createElement"]
       13 LOADK                            R7 K6 ["Frame"]
       14 NEWTABLE                         R8 8 0
       16 LOADN                            R9 1
       17 SETTABLEKS                       R9 R8 K7 ["BackgroundTransparency"]
       19 GETIMPORT                        R9 K10 [UDim2.fromScale]
       21 LOADN                            R10 1
       22 LOADN                            R11 1
       23 CALL                             R9 2 1
       24 SETTABLEKS                       R9 R8 K11 ["Size"]
       26 LOADN                            R9 10
       27 SETTABLEKS                       R9 R8 K12 ["ZIndex"]
       29 GETUPVAL                         R9 0
       30 GETTABLEKS                       R9 R9 K13 ["Event"]
       32 GETTABLEKS                       R9 R9 K14 ["InputChanged"]
       34 GETTABLEKS                       R10 R0 K15 ["inputChanged"]
       36 SETTABLE                         R10 R8 R9
       37 GETUPVAL                         R9 0
       38 GETTABLEKS                       R9 R9 K13 ["Event"]
       40 GETTABLEKS                       R9 R9 K16 ["InputEnded"]
       42 GETTABLEKS                       R10 R0 K17 ["inputEnded"]
       44 SETTABLE                         R10 R8 R9
       45 DUPTABLE                         R9 K19 [{"Ghost"}]
       46 GETUPVAL                         R10 0
       47 GETTABLEKS                       R10 R10 K5 ["createElement"]
       49 LOADK                            R11 K20 ["ImageLabel"]
       50 NEWTABLE                         R12 16 0
       52 SETTABLEKS                       R4 R12 K21 ["Visible"]
       54 LOADK                            R13 K22 [0.85]
       55 SETTABLEKS                       R13 R12 K7 ["BackgroundTransparency"]
       57 GETTABLEKS                       R13 R2 K23 ["Colors"]
       59 GETTABLEKS                       R13 R13 K24 ["Blue"]
       61 SETTABLEKS                       R13 R12 K25 ["BackgroundColor3"]
       63 GETTABLEKS                       R13 R2 K23 ["Colors"]
       65 GETTABLEKS                       R13 R13 K24 ["Blue"]
       67 SETTABLEKS                       R13 R12 K26 ["BorderColor3"]
       69 LOADN                            R13 3
       70 SETTABLEKS                       R13 R12 K27 ["BorderSizePixel"]
       72 SETTABLEKS                       R5 R12 K11 ["Size"]
       74 GETIMPORT                        R13 K30 [Vector2.new]
       76 LOADK                            R14 K31 [0.5]
       77 LOADK                            R15 K31 [0.5]
       78 CALL                             R13 2 1
       79 SETTABLEKS                       R13 R12 K32 ["AnchorPoint"]
       81 MOVE                             R13 R3
       82 JUMPIF                           R13 ; [+2]
       83 GETTABLEKS                       R13 R2 K33 ["VideoPlaceholder"]
       85 SETTABLEKS                       R13 R12 K2 ["Image"]
       87 JUMPIFNOTEQKNIL                  R3 ; [+6]
       89 GETTABLEKS                       R13 R2 K34 ["Thumbnail"]
       91 GETTABLEKS                       R13 R13 K35 ["Background"]
       93 JUMPIF                           R13 ; [+1]
       94 LOADNIL                          R13
       95 SETTABLEKS                       R13 R12 K36 ["ImageColor3"]
       97 LOADK                            R13 K31 [0.5]
       98 SETTABLEKS                       R13 R12 K37 ["ImageTransparency"]
      100 GETIMPORT                        R13 K41 [Enum.ScaleType.Fit]
      102 SETTABLEKS                       R13 R12 K39 ["ScaleType"]
      104 LOADN                            R13 3
      105 SETTABLEKS                       R13 R12 K12 ["ZIndex"]
      107 GETUPVAL                         R13 0
      108 GETTABLEKS                       R13 R13 K42 ["Ref"]
      110 GETTABLEKS                       R14 R0 K43 ["imageRef"]
      112 SETTABLE                         R14 R12 R13
      113 CALL                             R10 2 1
      114 SETTABLEKS                       R10 R9 K18 ["Ghost"]
      116 CALL                             R6 3 -1
      117 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K4 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["Roact"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K8 ["PureComponent"]
       18 LOADK                            R4 K9 ["DragGhostThumbnail"]
       19 NAMECALL                         R2 R2 K10 ["extend"]
       21 CALL                             R2 2 1
       22 DUPCLOSURE                       R3 K11 [PROTO_2]
       23 CAPTURE                          VAL R1
       24 SETTABLEKS                       R3 R2 K12 ["init"]
       26 DUPCLOSURE                       R3 K13 [PROTO_3]
       27 CAPTURE                          VAL R1
       28 SETTABLEKS                       R3 R2 K14 ["render"]
       30 RETURN                           R2 1
