PROTO_0:
        0 LOADK                            R1 K0 ["%* drawing %*"]
        1 LENGTH                           R3 R0
        2 LENGTH                           R5 R0
        3 JUMPIFNOTEQKN                    R5 K1 [1] ; [+3]
        5 LOADK                            R4 K2 ["stroke"]
        6 JUMP                             ; [+1]
        7 LOADK                            R4 K3 ["strokes"]
        8 NAMECALL                         R1 R1 K4 ["format"]
       10 CALL                             R1 3 1
       11 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 RETURN                           R0 0

PROTO_2:
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["current"]
        4 JUMPIFEQKNIL                     R1 ; [+7]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["current"]
        9 GETTABLEKS                       R0 R0 K1 ["ownsInput"]
       11 CALL                             R0 0 1
       12 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+10]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 GETTABLEKS                       R0 R0 K1 ["release"]
        9 CALL                             R0 0 0
       10 GETUPVAL                         R0 0
       11 LOADNIL                          R1
       12 SETTABLEKS                       R1 R0 K0 ["current"]
       14 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clear"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 LOADB                            R1 0
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 2
        8 CALL                             R0 0 0
        9 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 LOADK                            R1 K0 ["pen"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isDrawing"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+7]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K1 ["undo"]
        8 CALL                             R0 0 0
        9 GETUPVAL                         R0 1
       10 LOADB                            R1 0
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getStrokeCount"]
        3 CALL                             R0 0 1
        4 JUMPIFNOTEQKN                    R0 K1 [0] ; [+3]
        6 GETUPVAL                         R0 1
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_8:
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["current"]
        4 JUMPIFEQKNIL                     R1 ; [+7]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["current"]
        9 GETTABLEKS                       R0 R0 K1 ["validate"]
       11 CALL                             R0 0 1
       12 RETURN                           R0 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CurrentCamera"]
        3 JUMPIF                           R1 ; [+3]
        4 LOADNIL                          R2
        5 LOADNIL                          R3
        6 RETURN                           R2 2
        7 GETTABLEKS                       R2 R1 K1 ["ViewportSize"]
        9 GETTABLEKS                       R3 R2 K2 ["X"]
       11 LOADN                            R4 0
       12 JUMPIFLE                         R3 R4 ; [+28]
       14 GETTABLEKS                       R3 R2 K3 ["Y"]
       16 LOADN                            R4 0
       17 JUMPIFLE                         R3 R4 ; [+23]
       19 GETTABLEKS                       R3 R0 K2 ["X"]
       21 LOADN                            R4 0
       22 JUMPIFLT                         R3 R4 ; [+18]
       24 GETTABLEKS                       R3 R0 K3 ["Y"]
       26 LOADN                            R4 0
       27 JUMPIFLT                         R3 R4 ; [+13]
       29 GETTABLEKS                       R3 R0 K2 ["X"]
       31 GETTABLEKS                       R4 R2 K2 ["X"]
       33 JUMPIFLE                         R4 R3 ; [+7]
       35 GETTABLEKS                       R3 R0 K3 ["Y"]
       37 GETTABLEKS                       R4 R2 K3 ["Y"]
       39 JUMPIFNOTLE                      R4 R3 ; [+4]
       41 LOADNIL                          R3
       42 LOADNIL                          R4
       43 RETURN                           R3 2
       44 GETUPVAL                         R3 1
       45 GETTABLEKS                       R3 R3 K4 ["current"]
       47 JUMPIF                           R3 ; [+3]
       48 LOADNIL                          R4
       49 LOADNIL                          R5
       50 RETURN                           R4 2
       51 GETUPVAL                         R4 2
       52 MOVE                             R5 R3
       53 MOVE                             R6 R0
       54 GETUPVAL                         R7 3
       55 CALL                             R4 3 1
       56 JUMPIFNOT                        R4 ; [+3]
       57 LOADNIL                          R4
       58 LOADNIL                          R5
       59 RETURN                           R4 2
       60 MOVE                             R4 R0
       61 MOVE                             R5 R2
       62 RETURN                           R4 2

PROTO_10:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+17]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["current"]
        5 JUMPIFNOT                        R1 ; [+13]
        6 LOADB                            R1 0
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K0 ["current"]
       10 JUMPIFEQKNIL                     R2 ; [+7]
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K0 ["current"]
       15 GETTABLEKS                       R1 R1 K1 ["ownsInput"]
       17 CALL                             R1 0 1
       18 JUMPIF                           R1 ; [+1]
       19 RETURN                           R0 0
       20 GETUPVAL                         R1 3
       21 MOVE                             R2 R0
       22 CALL                             R1 1 2
       23 JUMPIFNOT                        R1 ; [+1]
       24 JUMPIF                           R2 ; [+1]
       25 RETURN                           R0 0
       26 GETUPVAL                         R3 4
       27 GETTABLEKS                       R3 R3 K0 ["current"]
       29 JUMPIFNOT                        R3 ; [+4]
       30 GETUPVAL                         R3 5
       31 CALL                             R3 0 1
       32 JUMPIF                           R3 ; [+1]
       33 RETURN                           R0 0
       34 GETUPVAL                         R3 6
       35 GETTABLEKS                       R3 R3 K2 ["begin"]
       37 MOVE                             R4 R1
       38 MOVE                             R5 R2
       39 CALL                             R3 2 1
       40 JUMPIFNOT                        R3 ; [+18]
       41 GETUPVAL                         R3 4
       42 GETTABLEKS                       R3 R3 K0 ["current"]
       44 JUMPIF                           R3 ; [+11]
       45 GETUPVAL                         R3 4
       46 GETUPVAL                         R4 7
       47 GETTABLEKS                       R4 R4 K3 ["acquire"]
       49 GETUPVAL                         R5 8
       50 GETTABLEKS                       R5 R5 K4 ["CurrentCamera"]
       52 GETUPVAL                         R6 9
       53 CALL                             R4 2 1
       54 SETTABLEKS                       R4 R3 K0 ["current"]
       56 GETUPVAL                         R3 10
       57 LOADB                            R4 1
       58 CALL                             R3 1 0
       59 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["getStrokes"]
        6 CALL                             R1 0 1
        7 JUMPIFNOT                        R0 ; [+6]
        8 GETUPVAL                         R2 2
        9 CALL                             R2 0 1
       10 JUMPIFNOT                        R2 ; [+3]
       11 LENGTH                           R2 R1
       12 JUMPIFNOTEQKN                    R2 K2 [0] ; [+2]
       14 RETURN                           R0 0
       15 LENGTH                           R5 R1
       16 GETTABLE                         R4 R1 R5
       17 GETTABLEKS                       R4 R4 K3 ["points"]
       19 LENGTH                           R7 R1
       20 GETTABLE                         R6 R1 R7
       21 GETTABLEKS                       R6 R6 K3 ["points"]
       23 LENGTH                           R5 R6
       24 GETTABLE                         R3 R4 R5
       25 GETTABLEKS                       R4 R0 K4 ["view"]
       27 GETTABLEKS                       R4 R4 K5 ["viewportSize"]
       29 MUL                              R2 R3 R4
       30 GETUPVAL                         R3 3
       31 DUPTABLE                         R4 K12 [{["context"], ["anchor"], ["view"], ["requiresScreenshot"] = True, ["label"], ["release"]}]
       32 DUPTABLE                         R5 K16 [{["kind"] = "pen", ["strokes"]}]
       33 SETTABLEKS                       R1 R5 K15 ["strokes"]
       35 SETTABLEKS                       R5 R4 K6 ["context"]
       37 DUPTABLE                         R5 K19 [{["kind"] = "screen", ["position"], ["viewportSize"]}]
       38 SETTABLEKS                       R2 R5 K18 ["position"]
       40 GETTABLEKS                       R6 R0 K4 ["view"]
       42 GETTABLEKS                       R6 R6 K5 ["viewportSize"]
       44 SETTABLEKS                       R6 R5 K5 ["viewportSize"]
       46 SETTABLEKS                       R5 R4 K7 ["anchor"]
       48 GETTABLEKS                       R5 R0 K4 ["view"]
       50 SETTABLEKS                       R5 R4 K4 ["view"]
       52 LOADK                            R5 K20 ["%* drawing %*"]
       53 LENGTH                           R7 R1
       54 LENGTH                           R9 R1
       55 JUMPIFNOTEQKN                    R9 K21 [1] ; [+3]
       57 LOADK                            R8 K22 ["stroke"]
       58 JUMP                             ; [+1]
       59 LOADK                            R8 K15 ["strokes"]
       60 NAMECALL                         R5 R5 K23 ["format"]
       62 CALL                             R5 3 1
       63 SETTABLEKS                       R5 R4 K10 ["label"]
       65 GETUPVAL                         R5 4
       66 SETTABLEKS                       R5 R4 K11 ["release"]
       68 CALL                             R3 1 0
       69 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isDrawing"]
        3 CALL                             R0 0 1
        4 JUMPIF                           R0 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K1 ["finish"]
        9 CALL                             R0 0 0
       10 GETUPVAL                         R0 1
       11 LOADB                            R1 0
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 2
       14 CALL                             R0 0 0
       15 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+8]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["isDrawing"]
        5 CALL                             R2 0 1
        6 JUMPIFNOT                        R2 ; [+3]
        7 GETUPVAL                         R2 2
        8 CALL                             R2 0 1
        9 JUMPIF                           R2 ; [+1]
       10 RETURN                           R0 0
       11 GETUPVAL                         R2 3
       12 MOVE                             R3 R0
       13 CALL                             R2 1 2
       14 JUMPIFNOT                        R2 ; [+1]
       15 JUMPIF                           R3 ; [+3]
       16 GETUPVAL                         R4 4
       17 CALL                             R4 0 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K1 ["sample"]
       22 MOVE                             R5 R2
       23 MOVE                             R6 R3
       24 MOVE                             R7 R1
       25 CALL                             R4 3 0
       26 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADB                            R3 1
        3 CALL                             R1 2 0
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 0
        6 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+8]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["current"]
        8 GETTABLEKS                       R1 R1 K1 ["getViewportPosition"]
       10 CALL                             R1 0 -1
       11 CALL                             R0 -1 0
       12 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["undo"]
        6 CALL                             R0 0 0
        7 GETUPVAL                         R0 2
        8 LOADB                            R1 0
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 1
       11 GETTABLEKS                       R0 R0 K1 ["getStrokeCount"]
       13 CALL                             R0 0 1
       14 JUMPIFNOTEQKN                    R0 K2 [0] ; [+4]
       16 GETUPVAL                         R0 3
       17 CALL                             R0 0 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R0 4
       20 CALL                             R0 0 0
       21 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+11]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K0 ["current"]
        7 GETTABLEKS                       R1 R1 K1 ["release"]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 0
       12 LOADNIL                          R2
       13 SETTABLEKS                       R2 R1 K0 ["current"]
       15 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+20]
        2 LOADB                            R0 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["current"]
        6 JUMPIFEQKNIL                     R1 ; [+7]
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K0 ["current"]
       11 GETTABLEKS                       R0 R0 K1 ["ownsInput"]
       13 CALL                             R0 0 1
       14 JUMPIFNOT                        R0 ; [+7]
       15 GETUPVAL                         R0 2
       16 NAMECALL                         R0 R0 K2 ["GetFocusedTextBox"]
       18 CALL                             R0 1 1
       19 JUMPIF                           R0 ; [+2]
       20 GETUPVAL                         R0 3
       21 CALL                             R0 0 0
       22 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+31]
        2 LOADB                            R0 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["current"]
        6 JUMPIFEQKNIL                     R1 ; [+7]
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K0 ["current"]
       11 GETTABLEKS                       R0 R0 K1 ["ownsInput"]
       13 CALL                             R0 0 1
       14 JUMPIFNOT                        R0 ; [+18]
       15 GETUPVAL                         R1 2
       16 GETTABLEKS                       R1 R1 K0 ["current"]
       18 NOT                              R0 R1
       19 JUMPIFNOT                        R0 ; [+13]
       20 LOADB                            R0 0
       21 GETUPVAL                         R1 3
       22 GETTABLEKS                       R1 R1 K2 ["getStrokeCount"]
       24 CALL                             R1 0 1
       25 LOADN                            R2 0
       26 JUMPIFNOTLT                      R2 R1 ; [+6]
       28 GETUPVAL                         R1 4
       29 NAMECALL                         R1 R1 K3 ["GetFocusedTextBox"]
       31 CALL                             R1 1 1
       32 NOT                              R0 R1
       33 GETUPVAL                         R1 5
       34 GETTABLEKS                       R1 R1 K4 ["Enabled"]
       36 JUMPIFEQ                         R1 R0 ; [+4]
       38 GETUPVAL                         R1 5
       39 SETTABLEKS                       R0 R1 K4 ["Enabled"]
       41 RETURN                           R0 0

PROTO_20:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADB                            R3 0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_23:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 0
        5 JUMPIFNOT                        R0 ; [+31]
        6 LOADB                            R0 0
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K0 ["current"]
       10 JUMPIFEQKNIL                     R1 ; [+7]
       12 GETUPVAL                         R0 2
       13 GETTABLEKS                       R0 R0 K0 ["current"]
       15 GETTABLEKS                       R0 R0 K1 ["ownsInput"]
       17 CALL                             R0 0 1
       18 JUMPIFNOT                        R0 ; [+18]
       19 GETUPVAL                         R1 3
       20 GETTABLEKS                       R1 R1 K0 ["current"]
       22 NOT                              R0 R1
       23 JUMPIFNOT                        R0 ; [+13]
       24 LOADB                            R0 0
       25 GETUPVAL                         R1 4
       26 GETTABLEKS                       R1 R1 K2 ["getStrokeCount"]
       28 CALL                             R1 0 1
       29 LOADN                            R2 0
       30 JUMPIFNOTLT                      R2 R1 ; [+6]
       32 GETUPVAL                         R1 5
       33 NAMECALL                         R1 R1 K3 ["GetFocusedTextBox"]
       35 CALL                             R1 1 1
       36 NOT                              R0 R1
       37 GETUPVAL                         R1 6
       38 GETTABLEKS                       R1 R1 K4 ["Enabled"]
       40 JUMPIFEQ                         R1 R0 ; [+4]
       42 GETUPVAL                         R1 6
       43 SETTABLEKS                       R0 R1 K4 ["Enabled"]
       45 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Disconnect"]
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 2
        9 NAMECALL                         R0 R0 K0 ["Disconnect"]
       11 CALL                             R0 1 0
       12 GETUPVAL                         R0 3
       13 NAMECALL                         R0 R0 K1 ["Destroy"]
       15 CALL                             R0 1 0
       16 GETUPVAL                         R0 4
       17 NAMECALL                         R0 R0 K0 ["Disconnect"]
       19 CALL                             R0 1 0
       20 GETUPVAL                         R0 5
       21 CALL                             R0 0 0
       22 GETUPVAL                         R0 6
       23 CALL                             R0 0 0
       24 GETUPVAL                         R0 7
       25 CALL                             R0 0 0
       26 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKS                       R0 K0 ["draw"] ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 LOADB                            R0 1
        6 GETUPVAL                         R1 1
        7 LOADK                            R3 K1 ["AnnotationsDrawingUndo"]
        8 LOADK                            R4 K2 ["Undo drawing stroke"]
        9 LOADK                            R5 K3 [""]
       10 LOADNIL                          R6
       11 LOADB                            R7 0
       12 NAMECALL                         R1 R1 K4 ["CreatePluginAction"]
       14 CALL                             R1 6 1
       15 LOADK                            R2 K5 ["Ctrl+Z"]
       16 SETTABLEKS                       R2 R1 K6 ["DefaultShortcut"]
       18 LOADB                            R2 0
       19 SETTABLEKS                       R2 R1 K7 ["Enabled"]
       21 GETTABLEKS                       R2 R1 K8 ["Triggered"]
       23 NEWCLOSURE                       R4 P0
       24 CAPTURE                          REF R0
       25 CAPTURE                          UPVAL U2
       26 CAPTURE                          UPVAL U3
       27 CAPTURE                          UPVAL U4
       28 NAMECALL                         R2 R2 K9 ["Connect"]
       30 CALL                             R2 2 1
       31 NEWCLOSURE                       R3 P1
       32 CAPTURE                          REF R0
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          UPVAL U5
       35 CAPTURE                          UPVAL U6
       36 CAPTURE                          UPVAL U3
       37 CAPTURE                          VAL R1
       38 GETUPVAL                         R4 7
       39 GETTABLEKS                       R4 R4 K10 ["RenderStepped"]
       41 MOVE                             R6 R3
       42 NAMECALL                         R4 R4 K9 ["Connect"]
       44 CALL                             R4 2 1
       45 GETUPVAL                         R5 3
       46 GETTABLEKS                       R5 R5 K11 ["WindowFocused"]
       48 NEWCLOSURE                       R7 P2
       49 CAPTURE                          REF R0
       50 NAMECALL                         R5 R5 K9 ["Connect"]
       52 CALL                             R5 2 1
       53 GETUPVAL                         R6 2
       54 GETUPVAL                         R7 8
       55 GETUPVAL                         R8 1
       56 LOADK                            R9 K12 ["rbxasset://SystemCursors/Cross"]
       57 DUPTABLE                         R10 K17 [{"onPress", "onMove", "onRelease", "onDeactivated"}]
       58 GETUPVAL                         R11 9
       59 SETTABLEKS                       R11 R10 K13 ["onPress"]
       61 NEWCLOSURE                       R11 P3
       62 CAPTURE                          UPVAL U10
       63 SETTABLEKS                       R11 R10 K14 ["onMove"]
       65 GETUPVAL                         R11 11
       66 SETTABLEKS                       R11 R10 K15 ["onRelease"]
       68 NEWCLOSURE                       R11 P4
       69 CAPTURE                          UPVAL U12
       70 CAPTURE                          UPVAL U13
       71 SETTABLEKS                       R11 R10 K16 ["onDeactivated"]
       73 CALL                             R7 3 1
       74 SETTABLEKS                       R7 R6 K18 ["current"]
       76 GETUPVAL                         R6 3
       77 GETTABLEKS                       R6 R6 K19 ["WindowFocusReleased"]
       79 NEWCLOSURE                       R8 P5
       80 CAPTURE                          REF R0
       81 CAPTURE                          UPVAL U12
       82 CAPTURE                          UPVAL U2
       83 CAPTURE                          UPVAL U5
       84 CAPTURE                          UPVAL U6
       85 CAPTURE                          UPVAL U3
       86 CAPTURE                          VAL R1
       87 NAMECALL                         R6 R6 K9 ["Connect"]
       89 CALL                             R6 2 1
       90 NEWCLOSURE                       R7 P6
       91 CAPTURE                          VAL R4
       92 CAPTURE                          VAL R5
       93 CAPTURE                          VAL R2
       94 CAPTURE                          VAL R1
       95 CAPTURE                          VAL R6
       96 CAPTURE                          UPVAL U14
       97 CAPTURE                          UPVAL U15
       98 CAPTURE                          UPVAL U16
       99 CLOSEUPVALS                      R0
      100 RETURN                           R7 1

PROTO_26:
        0 GETTABLEKS                       R1 R0 K0 ["acquirePointer"]
        2 GETTABLEKS                       R2 R0 K1 ["plugin"]
        4 GETTABLEKS                       R3 R0 K2 ["activeTool"]
        6 GETTABLEKS                       R4 R0 K3 ["isSaving"]
        8 GETTABLEKS                       R5 R0 K4 ["editorUiRefs"]
       10 GETTABLEKS                       R6 R0 K5 ["onCaptureChanged"]
       12 GETTABLEKS                       R7 R0 K6 ["onCaptureRemoved"]
       14 GETTABLEKS                       R8 R0 K7 ["onDeactivated"]
       16 GETUPVAL                         R9 0
       17 GETTABLEKS                       R9 R9 K8 ["useRef"]
       19 MOVE                             R10 R4
       20 CALL                             R9 1 1
       21 SETTABLEKS                       R4 R9 K9 ["current"]
       23 GETUPVAL                         R10 0
       24 GETTABLEKS                       R10 R10 K10 ["useMemo"]
       26 GETUPVAL                         R11 1
       27 GETTABLEKS                       R11 R11 K11 ["create"]
       29 NEWTABLE                         R12 0 0
       31 CALL                             R10 2 1
       32 GETUPVAL                         R11 0
       33 GETTABLEKS                       R11 R11 K8 ["useRef"]
       35 LOADB                            R12 0
       36 CALL                             R11 1 1
       37 GETUPVAL                         R12 0
       38 GETTABLEKS                       R12 R12 K12 ["useCallback"]
       40 NEWCLOSURE                       R13 P0
       41 CAPTURE                          VAL R11
       42 NEWTABLE                         R14 0 0
       44 CALL                             R12 2 1
       45 GETUPVAL                         R13 0
       46 GETTABLEKS                       R13 R13 K13 ["useState"]
       48 LOADB                            R14 0
       49 CALL                             R13 1 2
       50 GETUPVAL                         R15 0
       51 GETTABLEKS                       R15 R15 K8 ["useRef"]
       53 LOADNIL                          R16
       54 CALL                             R15 1 1
       55 GETUPVAL                         R16 0
       56 GETTABLEKS                       R16 R16 K8 ["useRef"]
       58 LOADNIL                          R17
       59 CALL                             R16 1 1
       60 NEWCLOSURE                       R17 P1
       61 CAPTURE                          VAL R16
       62 GETUPVAL                         R18 0
       63 GETTABLEKS                       R18 R18 K12 ["useCallback"]
       65 NEWCLOSURE                       R19 P2
       66 CAPTURE                          VAL R15
       67 NEWTABLE                         R20 0 0
       69 CALL                             R18 2 1
       70 GETUPVAL                         R19 0
       71 GETTABLEKS                       R19 R19 K12 ["useCallback"]
       73 NEWCLOSURE                       R20 P3
       74 CAPTURE                          VAL R10
       75 CAPTURE                          VAL R14
       76 CAPTURE                          VAL R18
       77 NEWTABLE                         R21 0 2
       79 MOVE                             R22 R10
       80 MOVE                             R23 R18
       81 SETLIST                          R21 R22 2 [1]
       83 CALL                             R19 2 1
       84 GETUPVAL                         R20 2
       85 GETTABLEKS                       R20 R20 K14 ["useEventCallback"]
       87 NEWCLOSURE                       R21 P4
       88 CAPTURE                          VAL R19
       89 CAPTURE                          VAL R7
       90 CALL                             R20 1 1
       91 GETUPVAL                         R21 2
       92 GETTABLEKS                       R21 R21 K14 ["useEventCallback"]
       94 NEWCLOSURE                       R22 P5
       95 CAPTURE                          VAL R10
       96 CAPTURE                          VAL R14
       97 CALL                             R21 1 1
       98 GETUPVAL                         R22 2
       99 GETTABLEKS                       R22 R22 K14 ["useEventCallback"]
      101 NEWCLOSURE                       R23 P6
      102 CAPTURE                          VAL R10
      103 CAPTURE                          VAL R18
      104 CALL                             R22 1 1
      105 GETUPVAL                         R23 0
      106 GETTABLEKS                       R23 R23 K12 ["useCallback"]
      108 NEWCLOSURE                       R24 P7
      109 CAPTURE                          VAL R15
      110 NEWTABLE                         R25 0 0
      112 CALL                             R23 2 1
      113 GETUPVAL                         R24 2
      114 GETTABLEKS                       R24 R24 K14 ["useEventCallback"]
      116 NEWCLOSURE                       R25 P8
      117 CAPTURE                          UPVAL U3
      118 CAPTURE                          VAL R16
      119 CAPTURE                          UPVAL U4
      120 CAPTURE                          VAL R5
      121 CALL                             R24 1 1
      122 GETUPVAL                         R25 2
      123 GETTABLEKS                       R25 R25 K14 ["useEventCallback"]
      125 NEWCLOSURE                       R26 P9
      126 CAPTURE                          VAL R4
      127 CAPTURE                          VAL R11
      128 CAPTURE                          VAL R16
      129 CAPTURE                          VAL R24
      130 CAPTURE                          VAL R15
      131 CAPTURE                          VAL R23
      132 CAPTURE                          VAL R10
      133 CAPTURE                          UPVAL U5
      134 CAPTURE                          UPVAL U3
      135 CAPTURE                          VAL R20
      136 CAPTURE                          VAL R14
      137 CALL                             R25 1 1
      138 GETUPVAL                         R26 2
      139 GETTABLEKS                       R26 R26 K14 ["useEventCallback"]
      141 NEWCLOSURE                       R27 P10
      142 CAPTURE                          VAL R15
      143 CAPTURE                          VAL R10
      144 CAPTURE                          VAL R23
      145 CAPTURE                          VAL R6
      146 CAPTURE                          VAL R19
      147 CALL                             R26 1 1
      148 GETUPVAL                         R27 2
      149 GETTABLEKS                       R27 R27 K14 ["useEventCallback"]
      151 NEWCLOSURE                       R28 P11
      152 CAPTURE                          VAL R10
      153 CAPTURE                          VAL R14
      154 CAPTURE                          VAL R26
      155 CALL                             R27 1 1
      156 GETUPVAL                         R28 2
      157 GETTABLEKS                       R28 R28 K14 ["useEventCallback"]
      159 NEWCLOSURE                       R29 P12
      160 CAPTURE                          VAL R4
      161 CAPTURE                          VAL R10
      162 CAPTURE                          VAL R23
      163 CAPTURE                          VAL R24
      164 CAPTURE                          VAL R27
      165 CALL                             R28 1 1
      166 GETUPVAL                         R29 2
      167 GETTABLEKS                       R29 R29 K14 ["useEventCallback"]
      169 NEWCLOSURE                       R30 P13
      170 CAPTURE                          VAL R28
      171 CAPTURE                          VAL R27
      172 CALL                             R29 1 1
      173 GETUPVAL                         R30 2
      174 GETTABLEKS                       R30 R30 K14 ["useEventCallback"]
      176 NEWCLOSURE                       R31 P14
      177 CAPTURE                          VAL R16
      178 CAPTURE                          VAL R29
      179 CALL                             R30 1 1
      180 GETUPVAL                         R31 2
      181 GETTABLEKS                       R31 R31 K14 ["useEventCallback"]
      183 NEWCLOSURE                       R32 P15
      184 CAPTURE                          VAL R4
      185 CAPTURE                          VAL R10
      186 CAPTURE                          VAL R14
      187 CAPTURE                          VAL R20
      188 CAPTURE                          VAL R26
      189 CALL                             R31 1 1
      190 GETUPVAL                         R32 0
      191 GETTABLEKS                       R32 R32 K12 ["useCallback"]
      193 NEWCLOSURE                       R33 P16
      194 CAPTURE                          VAL R16
      195 NEWTABLE                         R34 0 0
      197 CALL                             R32 2 1
      198 GETUPVAL                         R33 0
      199 GETTABLEKS                       R33 R33 K15 ["useEffect"]
      201 NEWCLOSURE                       R34 P17
      202 CAPTURE                          VAL R3
      203 CAPTURE                          VAL R2
      204 CAPTURE                          VAL R16
      205 CAPTURE                          UPVAL U6
      206 CAPTURE                          VAL R31
      207 CAPTURE                          VAL R9
      208 CAPTURE                          VAL R10
      209 CAPTURE                          UPVAL U7
      210 CAPTURE                          VAL R1
      211 CAPTURE                          VAL R25
      212 CAPTURE                          VAL R28
      213 CAPTURE                          VAL R29
      214 CAPTURE                          VAL R30
      215 CAPTURE                          VAL R8
      216 CAPTURE                          VAL R21
      217 CAPTURE                          VAL R22
      218 CAPTURE                          VAL R32
      219 NEWTABLE                         R35 0 13
      221 MOVE                             R36 R1
      222 MOVE                             R37 R2
      223 MOVE                             R38 R3
      224 MOVE                             R39 R10
      225 MOVE                             R40 R21
      226 MOVE                             R41 R22
      227 MOVE                             R42 R25
      228 MOVE                             R43 R28
      229 MOVE                             R44 R29
      230 MOVE                             R45 R30
      231 MOVE                             R46 R8
      232 MOVE                             R47 R32
      233 MOVE                             R48 R31
      234 SETLIST                          R35 R36 13 [1]
      236 CALL                             R33 2 0
      237 DUPTABLE                         R33 K21 [{"session", "onRendererReady", "isDrawing", "validate", "stopCapture"}]
      238 SETTABLEKS                       R10 R33 K16 ["session"]
      240 SETTABLEKS                       R12 R33 K17 ["onRendererReady"]
      242 SETTABLEKS                       R13 R33 K18 ["isDrawing"]
      244 SETTABLEKS                       R23 R33 K19 ["validate"]
      246 SETTABLEKS                       R32 R33 K20 ["stopCapture"]
      248 RETURN                           R33 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["UserInputService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["Workspace"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K7 [script]
       21 LOADK                            R5 K8 ["Annotations"]
       22 NAMECALL                         R3 R3 K9 ["FindFirstAncestor"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K11 [require]
       27 GETTABLEKS                       R5 R3 K12 ["Parent"]
       29 GETTABLEKS                       R5 R5 K13 ["React"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K11 [require]
       34 GETTABLEKS                       R6 R3 K12 ["Parent"]
       36 GETTABLEKS                       R6 R6 K14 ["ReactUtils"]
       38 CALL                             R5 1 1
       39 GETIMPORT                        R6 K11 [require]
       41 GETTABLEKS                       R7 R3 K15 ["Tools"]
       43 GETTABLEKS                       R7 R7 K16 ["Types"]
       45 CALL                             R6 1 1
       46 GETIMPORT                        R7 K11 [require]
       48 GETTABLEKS                       R8 R3 K15 ["Tools"]
       50 GETTABLEKS                       R8 R8 K17 ["Draw"]
       52 GETTABLEKS                       R8 R8 K16 ["Types"]
       54 CALL                             R7 1 1
       55 GETIMPORT                        R8 K11 [require]
       57 GETTABLEKS                       R9 R3 K15 ["Tools"]
       59 GETTABLEKS                       R9 R9 K17 ["Draw"]
       61 GETTABLEKS                       R9 R9 K18 ["DrawingSession"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K11 [require]
       66 GETTABLEKS                       R10 R3 K19 ["Viewport"]
       68 GETTABLEKS                       R10 R10 K20 ["CameraHold"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K11 [require]
       73 GETTABLEKS                       R11 R3 K15 ["Tools"]
       75 GETTABLEKS                       R11 R11 K21 ["isOverEditorOrStudioUi"]
       77 CALL                             R10 1 1
       78 DUPCLOSURE                       R11 K22 [PROTO_0]
       79 DUPCLOSURE                       R12 K23 [PROTO_26]
       80 CAPTURE                          VAL R4
       81 CAPTURE                          VAL R8
       82 CAPTURE                          VAL R5
       83 CAPTURE                          VAL R2
       84 CAPTURE                          VAL R10
       85 CAPTURE                          VAL R9
       86 CAPTURE                          VAL R1
       87 CAPTURE                          VAL R0
       88 RETURN                           R12 1
