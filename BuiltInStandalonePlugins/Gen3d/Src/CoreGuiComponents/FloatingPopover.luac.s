PROTO_0:
        0 JUMPIFNOT                        R1 ; [+1]
        1 RETURN                           R0 0
        2 GETTABLEKS                       R2 R0 K0 ["KeyCode"]
        4 GETIMPORT                        R3 K3 [Enum.KeyCode.Escape]
        6 JUMPIFNOTEQ                      R2 R3 ; [+4]
        8 GETUPVAL                         R2 0
        9 CALL                             R2 0 0
       10 RETURN                           R0 0
       11 GETUPVAL                         R2 1
       12 JUMPIFNOT                        R2 ; [+36]
       13 GETTABLEKS                       R2 R0 K4 ["UserInputType"]
       15 GETIMPORT                        R3 K6 [Enum.UserInputType.MouseButton1]
       17 JUMPIFNOTEQ                      R2 R3 ; [+31]
       19 GETUPVAL                         R2 2
       20 GETTABLEKS                       R2 R2 K7 ["current"]
       22 JUMPIFNOT                        R2 ; [+26]
       23 GETUPVAL                         R3 3
       24 GETTABLEKS                       R3 R3 K8 ["isClickAway"]
       26 GETIMPORT                        R4 K11 [Vector2.new]
       28 GETTABLEKS                       R5 R0 K12 ["Position"]
       30 GETTABLEKS                       R5 R5 K13 ["X"]
       32 GETTABLEKS                       R6 R0 K12 ["Position"]
       34 GETTABLEKS                       R6 R6 K14 ["Y"]
       36 CALL                             R4 2 1
       37 GETTABLEKS                       R5 R2 K15 ["AbsolutePosition"]
       39 GETTABLEKS                       R6 R2 K16 ["AbsoluteSize"]
       41 GETUPVAL                         R7 4
       42 GETUPVAL                         R8 1
       43 CALL                             R8 0 -1
       44 CALL                             R7 -1 -1
       45 CALL                             R3 -1 1
       46 JUMPIFNOT                        R3 ; [+2]
       47 GETUPVAL                         R3 0
       48 CALL                             R3 0 0
       49 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["onClose"]
        2 GETTABLEKS                       R2 R0 K1 ["getTargets"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["useRef"]
        7 LOADNIL                          R4
        8 CALL                             R3 1 1
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K3 ["useEventConnection"]
       12 GETUPVAL                         R5 2
       13 GETTABLEKS                       R5 R5 K4 ["InputBegan"]
       15 NEWCLOSURE                       R6 P0
       16 CAPTURE                          VAL R1
       17 CAPTURE                          VAL R2
       18 CAPTURE                          VAL R3
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          UPVAL U4
       21 NEWTABLE                         R7 0 2
       23 MOVE                             R8 R1
       24 MOVE                             R9 R2
       25 SETLIST                          R7 R8 2 [1]
       27 CALL                             R4 3 0
       28 GETUPVAL                         R4 0
       29 GETTABLEKS                       R4 R4 K5 ["createElement"]
       31 LOADK                            R5 K6 ["Frame"]
       32 DUPTABLE                         R6 K16 [{["ref"], ["Active"] = True, ["BackgroundTransparency"] = 1, ["AnchorPoint"], ["Position"], ["Size"], ["AutomaticSize"]}]
       33 SETTABLEKS                       R3 R6 K7 ["ref"]
       35 GETIMPORT                        R7 K19 [Vector2.new]
       37 LOADK                            R8 K20 [0.5]
       38 LOADN                            R9 1
       39 CALL                             R7 2 1
       40 SETTABLEKS                       R7 R6 K12 ["AnchorPoint"]
       42 GETIMPORT                        R7 K23 [UDim2.fromScale]
       44 LOADK                            R8 K20 [0.5]
       45 LOADN                            R9 1
       46 CALL                             R7 2 1
       47 SETTABLEKS                       R7 R6 K13 ["Position"]
       49 GETIMPORT                        R7 K25 [UDim2.fromOffset]
       51 GETTABLEKS                       R8 R0 K26 ["width"]
       53 LOADN                            R9 0
       54 CALL                             R7 2 1
       55 SETTABLEKS                       R7 R6 K14 ["Size"]
       57 GETIMPORT                        R7 K29 [Enum.AutomaticSize.Y]
       59 SETTABLEKS                       R7 R6 K15 ["AutomaticSize"]
       61 DUPTABLE                         R7 K31 [{"Content"}]
       62 GETUPVAL                         R8 0
       63 GETTABLEKS                       R8 R8 K5 ["createElement"]
       65 GETUPVAL                         R9 5
       66 GETTABLEKS                       R9 R9 K32 ["View"]
       68 DUPTABLE                         R10 K35 [{["tag"] = "size-full-0 auto-y padding-bottom-xxlarge"}]
       69 GETTABLEKS                       R11 R0 K36 ["children"]
       71 CALL                             R8 3 1
       72 SETTABLEKS                       R8 R7 K30 ["Content"]
       74 CALL                             R4 3 -1
       75 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["UserInputService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["React"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["ReactUtils"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K14 ["Src"]
       38 GETTABLEKS                       R6 R6 K15 ["CoreGuiComponents"]
       40 GETTABLEKS                       R6 R6 K16 ["BoxPopoverUtils"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETTABLEKS                       R7 R1 K14 ["Src"]
       47 GETTABLEKS                       R7 R7 K17 ["Util"]
       49 GETTABLEKS                       R7 R7 K18 ["projectScreenBounds"]
       51 CALL                             R6 1 1
       52 DUPCLOSURE                       R7 K19 [PROTO_1]
       53 CAPTURE                          VAL R3
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R0
       56 CAPTURE                          VAL R5
       57 CAPTURE                          VAL R6
       58 CAPTURE                          VAL R2
       59 RETURN                           R7 1
