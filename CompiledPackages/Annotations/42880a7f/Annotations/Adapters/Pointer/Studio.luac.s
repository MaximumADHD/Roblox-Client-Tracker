PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["toViewport"]
        3 GETIMPORT                        R1 K3 [Vector2.new]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K4 ["X"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K5 ["Y"]
       11 CALL                             R1 2 -1
       12 CALL                             R0 -1 -1
       13 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onPress"]
        3 GETUPVAL                         R1 1
        4 CALL                             R1 0 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onMove"]
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["onMove"]
        7 GETUPVAL                         R1 1
        8 CALL                             R1 0 -1
        9 CALL                             R0 -1 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onRelease"]
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["onRelease"]
        7 GETUPVAL                         R1 1
        8 CALL                             R1 0 -1
        9 CALL                             R0 -1 0
       10 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 GETIMPORT                        R0 K3 [table.clear]
       11 GETUPVAL                         R1 0
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 GETIMPORT                        R0 K3 [table.clear]
       11 GETUPVAL                         R1 0
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 1
       14 GETTABLEKS                       R0 R0 K4 ["onDeactivated"]
       16 CALL                             R0 0 0
       17 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["isOverGuiObjects"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["toGui"]
        6 MOVE                             R4 R0
        7 CALL                             R3 1 1
        8 MOVE                             R4 R1
        9 CALL                             R2 2 -1
       10 RETURN                           R2 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isOverActiveCoreGui"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["toGui"]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 -1
        8 CALL                             R1 -1 -1
        9 RETURN                           R1 -1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 NAMECALL                         R6 R5 K0 ["Disconnect"]
        6 CALL                             R6 1 0
        7 FORGLOOP                         R1 2 ; [-4]
        9 GETIMPORT                        R1 K3 [table.clear]
       11 GETUPVAL                         R2 0
       12 CALL                             R1 1 0
       13 GETUPVAL                         R1 1
       14 GETTABLEKS                       R1 R1 K4 ["release"]
       16 MOVE                             R2 R0
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_9:
        0 NAMECALL                         R3 R0 K0 ["GetMouse"]
        2 CALL                             R3 1 1
        3 NEWCLOSURE                       R4 P0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R3
        6 NEWTABLE                         R5 0 3
        8 GETTABLEKS                       R6 R3 K1 ["Button1Down"]
       10 NEWCLOSURE                       R8 P1
       11 CAPTURE                          VAL R2
       12 CAPTURE                          VAL R4
       13 NAMECALL                         R6 R6 K2 ["Connect"]
       15 CALL                             R6 2 1
       16 GETTABLEKS                       R7 R3 K3 ["Move"]
       18 NEWCLOSURE                       R9 P2
       19 CAPTURE                          VAL R2
       20 CAPTURE                          VAL R4
       21 NAMECALL                         R7 R7 K2 ["Connect"]
       23 CALL                             R7 2 1
       24 GETTABLEKS                       R8 R3 K4 ["Button1Up"]
       26 NEWCLOSURE                       R10 P3
       27 CAPTURE                          VAL R2
       28 CAPTURE                          VAL R4
       29 NAMECALL                         R8 R8 K2 ["Connect"]
       31 CALL                             R8 2 -1
       32 SETLIST                          R5 R6 -1 [1]
       34 NEWCLOSURE                       R6 P4
       35 CAPTURE                          VAL R5
       36 GETUPVAL                         R7 1
       37 GETTABLEKS                       R7 R7 K5 ["acquire"]
       39 MOVE                             R8 R0
       40 MOVE                             R9 R1
       41 NEWCLOSURE                       R10 P5
       42 CAPTURE                          VAL R5
       43 CAPTURE                          VAL R2
       44 CALL                             R7 3 1
       45 DUPTABLE                         R8 K11 [{"getViewportPosition", "ownsInput", "isOverGuiObjects", "isOverActiveCoreGui", "release"}]
       46 SETTABLEKS                       R4 R8 K6 ["getViewportPosition"]
       48 GETTABLEKS                       R9 R7 K7 ["ownsInput"]
       50 SETTABLEKS                       R9 R8 K7 ["ownsInput"]
       52 DUPCLOSURE                       R9 K12 [PROTO_6]
       53 CAPTURE                          UPVAL U2
       54 CAPTURE                          UPVAL U0
       55 SETTABLEKS                       R9 R8 K8 ["isOverGuiObjects"]
       57 DUPCLOSURE                       R9 K13 [PROTO_7]
       58 CAPTURE                          UPVAL U2
       59 CAPTURE                          UPVAL U0
       60 SETTABLEKS                       R9 R8 K9 ["isOverActiveCoreGui"]
       62 NEWCLOSURE                       R9 P8
       63 CAPTURE                          VAL R5
       64 CAPTURE                          VAL R7
       65 SETTABLEKS                       R9 R8 K10 ["release"]
       67 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Tools"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Adapters"]
       18 GETTABLEKS                       R3 R3 K9 ["Pointer"]
       20 GETTABLEKS                       R3 R3 K10 ["PluginActivation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["Viewport"]
       27 GETTABLEKS                       R4 R4 K12 ["GuiInset"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K11 ["Viewport"]
       34 GETTABLEKS                       R5 R5 K13 ["HitTest"]
       36 CALL                             R4 1 1
       37 DUPCLOSURE                       R5 K14 [PROTO_9]
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R4
       41 DUPTABLE                         R6 K16 [{"acquire"}]
       42 SETTABLEKS                       R5 R6 K15 ["acquire"]
       44 RETURN                           R6 1
