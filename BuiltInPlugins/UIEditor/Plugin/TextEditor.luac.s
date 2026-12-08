PROTO_0:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+2]
        2 LOADB                            R2 0
        3 RETURN                           R2 1
        4 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        6 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton1]
        8 JUMPIFNOTEQ                      R2 R3 ; [+18]
       10 GETTABLEKS                       R2 R1 K4 ["UserInputState"]
       12 GETIMPORT                        R3 K6 [Enum.UserInputState.Begin]
       14 JUMPIFNOTEQ                      R2 R3 ; [+12]
       16 GETIMPORT                        R2 K9 [Vector2.new]
       18 GETTABLEKS                       R3 R1 K10 ["Position"]
       20 GETTABLEKS                       R3 R3 K11 ["x"]
       22 GETTABLEKS                       R4 R1 K10 ["Position"]
       24 GETTABLEKS                       R4 R4 K12 ["y"]
       26 CALL                             R2 2 1
       27 RETURN                           R0 0

PROTO_1:
        0 LOADNIL                          R1
        1 SETUPVAL                         R1 0
        2 GETUPVAL                         R1 1
        3 JUMPIFNOT                        R1 ; [+18]
        4 GETUPVAL                         R1 1
        5 NAMECALL                         R1 R1 K0 ["Destroy"]
        7 CALL                             R1 1 0
        8 LOADNIL                          R1
        9 SETUPVAL                         R1 1
       10 GETUPVAL                         R1 2
       11 NAMECALL                         R1 R1 K0 ["Destroy"]
       13 CALL                             R1 1 0
       14 LOADNIL                          R1
       15 SETUPVAL                         R1 2
       16 GETUPVAL                         R1 3
       17 NAMECALL                         R1 R1 K1 ["disconnect"]
       19 CALL                             R1 1 0
       20 LOADNIL                          R1
       21 SETUPVAL                         R1 3
       22 GETUPVAL                         R1 4
       23 LOADK                            R3 K2 ["Text Changed"]
       24 NAMECALL                         R1 R1 K3 ["SetWaypoint"]
       26 CALL                             R1 2 0
       27 GETUPVAL                         R1 5
       28 NAMECALL                         R1 R1 K4 ["onTextEditorEnded"]
       30 CALL                             R1 1 0
       31 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOTEQKNIL                  R2 ; [+2]
        3 LOADB                            R1 0 +1
        4 LOADB                            R1 1
        5 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+8]
        2 GETUPVAL                         R2 0
        3 GETUPVAL                         R3 1
        4 LOADK                            R5 K0 ["Text"]
        5 NAMECALL                         R3 R3 K1 ["GetStyled"]
        7 CALL                             R3 2 1
        8 SETTABLEKS                       R3 R2 K0 ["Text"]
       10 GETUPVAL                         R2 2
       11 NAMECALL                         R2 R2 K2 ["finishEditingInstance"]
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_5:
        0 SETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["AbsolutePosition"]
        3 GETTABLEKS                       R3 R1 K1 ["AbsoluteSize"]
        5 LOADK                            R6 K2 ["Text"]
        6 NAMECALL                         R4 R1 K3 ["GetStyled"]
        8 CALL                             R4 2 1
        9 SETUPVAL                         R4 1
       10 LOADK                            R4 K4 [""]
       11 SETTABLEKS                       R4 R1 K2 ["Text"]
       13 GETUPVAL                         R4 2
       14 JUMPIF                           R4 ; [+123]
       15 GETIMPORT                        R4 K7 [Instance.new]
       17 LOADK                            R5 K8 ["ScreenGui"]
       18 GETUPVAL                         R6 3
       19 LOADK                            R8 K9 ["TextEditor"]
       20 NAMECALL                         R6 R6 K10 ["findOrCreateFolder"]
       22 CALL                             R6 2 -1
       23 CALL                             R4 -1 1
       24 SETUPVAL                         R4 2
       25 GETIMPORT                        R4 K7 [Instance.new]
       27 LOADK                            R5 K11 ["TextBox"]
       28 CALL                             R4 1 1
       29 SETUPVAL                         R4 4
       30 GETUPVAL                         R4 4
       31 GETIMPORT                        R5 K14 [UDim2.fromOffset]
       33 GETTABLEKS                       R6 R2 K15 ["X"]
       35 GETTABLEKS                       R7 R2 K16 ["Y"]
       37 CALL                             R5 2 1
       38 SETTABLEKS                       R5 R4 K17 ["Position"]
       40 GETUPVAL                         R4 4
       41 GETIMPORT                        R5 K14 [UDim2.fromOffset]
       43 GETTABLEKS                       R6 R3 K15 ["X"]
       45 GETTABLEKS                       R7 R3 K16 ["Y"]
       47 CALL                             R5 2 1
       48 SETTABLEKS                       R5 R4 K18 ["Size"]
       50 GETUPVAL                         R4 4
       51 LOADN                            R5 1
       52 SETTABLEKS                       R5 R4 K19 ["BackgroundTransparency"]
       54 GETUPVAL                         R4 4
       55 LOADN                            R5 0
       56 SETTABLEKS                       R5 R4 K20 ["BorderSizePixel"]
       58 GETUPVAL                         R4 4
       59 GETUPVAL                         R5 0
       60 LOADK                            R7 K21 ["Font"]
       61 NAMECALL                         R5 R5 K3 ["GetStyled"]
       63 CALL                             R5 2 1
       64 SETTABLEKS                       R5 R4 K21 ["Font"]
       66 GETUPVAL                         R4 4
       67 GETUPVAL                         R5 0
       68 LOADK                            R7 K22 ["TextColor3"]
       69 NAMECALL                         R5 R5 K3 ["GetStyled"]
       71 CALL                             R5 2 1
       72 SETTABLEKS                       R5 R4 K22 ["TextColor3"]
       74 GETUPVAL                         R4 4
       75 GETUPVAL                         R5 1
       76 SETTABLEKS                       R5 R4 K2 ["Text"]
       78 GETUPVAL                         R4 4
       79 GETUPVAL                         R5 0
       80 LOADK                            R7 K23 ["TextSize"]
       81 NAMECALL                         R5 R5 K3 ["GetStyled"]
       83 CALL                             R5 2 1
       84 SETTABLEKS                       R5 R4 K23 ["TextSize"]
       86 GETUPVAL                         R4 4
       87 GETUPVAL                         R5 0
       88 LOADK                            R7 K24 ["TextScaled"]
       89 NAMECALL                         R5 R5 K3 ["GetStyled"]
       91 CALL                             R5 2 1
       92 SETTABLEKS                       R5 R4 K24 ["TextScaled"]
       94 GETUPVAL                         R4 4
       95 GETUPVAL                         R5 0
       96 LOADK                            R7 K25 ["TextWrapped"]
       97 NAMECALL                         R5 R5 K3 ["GetStyled"]
       99 CALL                             R5 2 1
      100 SETTABLEKS                       R5 R4 K25 ["TextWrapped"]
      102 GETUPVAL                         R4 4
      103 GETUPVAL                         R5 0
      104 LOADK                            R7 K26 ["TextXAlignment"]
      105 NAMECALL                         R5 R5 K3 ["GetStyled"]
      107 CALL                             R5 2 1
      108 SETTABLEKS                       R5 R4 K26 ["TextXAlignment"]
      110 GETUPVAL                         R4 4
      111 GETUPVAL                         R5 0
      112 LOADK                            R7 K27 ["TextYAlignment"]
      113 NAMECALL                         R5 R5 K3 ["GetStyled"]
      115 CALL                             R5 2 1
      116 SETTABLEKS                       R5 R4 K27 ["TextYAlignment"]
      118 GETUPVAL                         R4 4
      119 GETUPVAL                         R5 2
      120 SETTABLEKS                       R5 R4 K28 ["Parent"]
      122 GETUPVAL                         R4 4
      123 GETTABLEKS                       R4 R4 K29 ["FocusLost"]
      125 GETUPVAL                         R6 6
      126 NAMECALL                         R4 R4 K30 ["connect"]
      128 CALL                             R4 2 1
      129 SETUPVAL                         R4 5
      130 GETUPVAL                         R4 4
      131 LOADB                            R5 0
      132 SETTABLEKS                       R5 R4 K31 ["ClearTextOnFocus"]
      134 GETUPVAL                         R4 4
      135 NAMECALL                         R4 R4 K32 ["CaptureFocus"]
      137 CALL                             R4 1 0
      138 GETUPVAL                         R4 7
      139 NAMECALL                         R4 R4 K33 ["onTextEditorBegan"]
      141 CALL                             R4 1 0
      142 RETURN                           R0 0

PROTO_6:
        0 SETUPVAL                         R1 0
        1 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["CoreGuiManager"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K7 [game]
       12 LOADK                            R3 K8 ["ChangeHistoryService"]
       13 NAMECALL                         R1 R1 K9 ["GetService"]
       15 CALL                             R1 2 1
       16 LOADNIL                          R2
       17 LOADNIL                          R3
       18 LOADNIL                          R4
       19 LOADNIL                          R5
       20 LOADK                            R6 K10 [""]
       21 LOADNIL                          R7
       22 NEWTABLE                         R8 8 0
       24 NEWCLOSURE                       R9 P0
       25 CAPTURE                          REF R3
       26 SETTABLEKS                       R9 R8 K11 ["updateInstance"]
       28 NEWCLOSURE                       R9 P1
       29 CAPTURE                          REF R3
       30 CAPTURE                          REF R4
       31 CAPTURE                          REF R5
       32 CAPTURE                          REF R7
       33 CAPTURE                          VAL R1
       34 CAPTURE                          REF R2
       35 SETTABLEKS                       R9 R8 K12 ["finishEditingInstance"]
       37 NEWCLOSURE                       R9 P2
       38 CAPTURE                          REF R3
       39 SETTABLEKS                       R9 R8 K13 ["isCurrentlyEditing"]
       41 NEWCLOSURE                       R9 P3
       42 CAPTURE                          REF R3
       43 SETTABLEKS                       R9 R8 K14 ["getCurrentInstance"]
       45 NEWCLOSURE                       R9 P4
       46 CAPTURE                          REF R3
       47 CAPTURE                          REF R5
       48 CAPTURE                          VAL R8
       49 NEWCLOSURE                       R10 P5
       50 CAPTURE                          REF R3
       51 CAPTURE                          REF R6
       52 CAPTURE                          REF R4
       53 CAPTURE                          VAL R0
       54 CAPTURE                          REF R5
       55 CAPTURE                          REF R7
       56 CAPTURE                          VAL R9
       57 CAPTURE                          REF R2
       58 SETTABLEKS                       R10 R8 K15 ["startEditingInstance"]
       60 NEWCLOSURE                       R10 P6
       61 CAPTURE                          REF R2
       62 SETTABLEKS                       R10 R8 K16 ["setActionMediator"]
       64 CLOSEUPVALS                      R2
       65 RETURN                           R8 1
