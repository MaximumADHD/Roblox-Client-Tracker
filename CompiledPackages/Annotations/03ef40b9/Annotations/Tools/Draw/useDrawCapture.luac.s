PROTO_0:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 RETURN                           R0 0

PROTO_1:
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["current"]
        4 JUMPIFEQKNIL                     R1 ; [+7]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["current"]
        9 GETTABLEKS                       R0 R0 K1 ["ownsInput"]
       11 CALL                             R0 0 1
       12 RETURN                           R0 1

PROTO_2:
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

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clear"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 LOADB                            R1 0
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 2
        8 CALL                             R0 0 0
        9 GETUPVAL                         R0 3
       10 LOADNIL                          R1
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_5:
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["current"]
        4 JUMPIFEQKNIL                     R1 ; [+7]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["current"]
        9 GETTABLEKS                       R0 R0 K1 ["validate"]
       11 CALL                             R0 0 1
       12 RETURN                           R0 1

PROTO_6:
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
       51 GETTABLEKS                       R4 R3 K5 ["isOverGuiObjects"]
       53 MOVE                             R5 R0
       54 NEWTABLE                         R6 0 2
       56 GETUPVAL                         R7 2
       57 GETTABLEKS                       R7 R7 K4 ["current"]
       59 GETUPVAL                         R8 3
       60 GETTABLEKS                       R8 R8 K4 ["current"]
       62 SETLIST                          R6 R7 2 [1]
       64 CALL                             R4 2 1
       65 JUMPIF                           R4 ; [+5]
       66 GETTABLEKS                       R4 R3 K6 ["isOverActiveCoreGui"]
       68 MOVE                             R5 R0
       69 CALL                             R4 1 1
       70 JUMPIFNOT                        R4 ; [+3]
       71 LOADNIL                          R4
       72 LOADNIL                          R5
       73 RETURN                           R4 2
       74 MOVE                             R4 R0
       75 MOVE                             R5 R2
       76 RETURN                           R4 2

PROTO_7:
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

PROTO_8:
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
       31 DUPTABLE                         R4 K10 [{["context"], ["anchor"], ["view"], ["requiresScreenshot"] = True}]
       32 DUPTABLE                         R5 K14 [{["kind"] = "pen", ["strokes"]}]
       33 SETTABLEKS                       R1 R5 K13 ["strokes"]
       35 SETTABLEKS                       R5 R4 K6 ["context"]
       37 DUPTABLE                         R5 K17 [{["kind"] = "screen", ["position"], ["viewportSize"]}]
       38 SETTABLEKS                       R2 R5 K16 ["position"]
       40 GETTABLEKS                       R6 R0 K4 ["view"]
       42 GETTABLEKS                       R6 R6 K5 ["viewportSize"]
       44 SETTABLEKS                       R6 R5 K5 ["viewportSize"]
       46 SETTABLEKS                       R5 R4 K7 ["anchor"]
       48 GETTABLEKS                       R5 R0 K4 ["view"]
       50 SETTABLEKS                       R5 R4 K4 ["view"]
       52 CALL                             R3 1 0
       53 RETURN                           R0 0

PROTO_9:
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

PROTO_10:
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

PROTO_11:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADB                            R3 1
        3 CALL                             R1 2 0
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 0
        6 RETURN                           R0 0

PROTO_12:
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

PROTO_13:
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
       15 GETUPVAL                         R1 1
       16 CALL                             R1 0 0
       17 RETURN                           R0 0

PROTO_14:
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

PROTO_15:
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

PROTO_16:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADB                            R3 0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_18:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["current"]
        5 JUMPIFNOT                        R0 ; [+8]
        6 GETUPVAL                         R0 2
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K0 ["current"]
       10 GETTABLEKS                       R1 R1 K1 ["getViewportPosition"]
       12 CALL                             R1 0 -1
       13 CALL                             R0 -1 0
       14 GETUPVAL                         R0 0
       15 JUMPIFNOT                        R0 ; [+31]
       16 LOADB                            R0 0
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R1 R1 K0 ["current"]
       20 JUMPIFEQKNIL                     R1 ; [+7]
       22 GETUPVAL                         R0 1
       23 GETTABLEKS                       R0 R0 K0 ["current"]
       25 GETTABLEKS                       R0 R0 K2 ["ownsInput"]
       27 CALL                             R0 0 1
       28 JUMPIFNOT                        R0 ; [+18]
       29 GETUPVAL                         R1 3
       30 GETTABLEKS                       R1 R1 K0 ["current"]
       32 NOT                              R0 R1
       33 JUMPIFNOT                        R0 ; [+13]
       34 LOADB                            R0 0
       35 GETUPVAL                         R1 4
       36 GETTABLEKS                       R1 R1 K3 ["getStrokeCount"]
       38 CALL                             R1 0 1
       39 LOADN                            R2 0
       40 JUMPIFNOTLT                      R2 R1 ; [+6]
       42 GETUPVAL                         R1 5
       43 NAMECALL                         R1 R1 K4 ["GetFocusedTextBox"]
       45 CALL                             R1 1 1
       46 NOT                              R0 R1
       47 GETUPVAL                         R1 6
       48 GETTABLEKS                       R1 R1 K5 ["Enabled"]
       50 JUMPIFEQ                         R1 R0 ; [+4]
       52 GETUPVAL                         R1 6
       53 SETTABLEKS                       R0 R1 K5 ["Enabled"]
       55 RETURN                           R0 0

PROTO_19:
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
       21 GETTABLEKS                       R0 R0 K2 ["clear"]
       23 CALL                             R0 0 0
       24 GETUPVAL                         R0 6
       25 LOADB                            R1 0
       26 CALL                             R0 1 0
       27 GETUPVAL                         R0 7
       28 CALL                             R0 0 0
       29 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKS                       R0 K0 ["draw"] ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 CALL                             R0 0 0
        7 LOADB                            R0 1
        8 GETUPVAL                         R1 2
        9 LOADK                            R3 K1 ["AnnotationsDrawingUndo"]
       10 LOADK                            R4 K2 ["Undo drawing stroke"]
       11 LOADK                            R5 K3 [""]
       12 LOADNIL                          R6
       13 LOADB                            R7 0
       14 NAMECALL                         R1 R1 K4 ["CreatePluginAction"]
       16 CALL                             R1 6 1
       17 LOADK                            R2 K5 ["Ctrl+Z"]
       18 SETTABLEKS                       R2 R1 K6 ["DefaultShortcut"]
       20 LOADB                            R2 0
       21 SETTABLEKS                       R2 R1 K7 ["Enabled"]
       23 GETTABLEKS                       R2 R1 K8 ["Triggered"]
       25 NEWCLOSURE                       R4 P0
       26 CAPTURE                          REF R0
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          UPVAL U4
       29 CAPTURE                          UPVAL U5
       30 NAMECALL                         R2 R2 K9 ["Connect"]
       32 CALL                             R2 2 1
       33 NEWCLOSURE                       R3 P1
       34 CAPTURE                          REF R0
       35 CAPTURE                          UPVAL U3
       36 CAPTURE                          UPVAL U6
       37 CAPTURE                          UPVAL U7
       38 CAPTURE                          UPVAL U4
       39 CAPTURE                          VAL R1
       40 GETUPVAL                         R4 8
       41 GETTABLEKS                       R4 R4 K10 ["RenderStepped"]
       43 MOVE                             R6 R3
       44 NAMECALL                         R4 R4 K9 ["Connect"]
       46 CALL                             R4 2 1
       47 GETUPVAL                         R5 4
       48 GETTABLEKS                       R5 R5 K11 ["WindowFocused"]
       50 NEWCLOSURE                       R7 P2
       51 CAPTURE                          REF R0
       52 NAMECALL                         R5 R5 K9 ["Connect"]
       54 CALL                             R5 2 1
       55 GETUPVAL                         R6 3
       56 GETUPVAL                         R7 9
       57 GETUPVAL                         R8 2
       58 LOADK                            R9 K12 ["rbxasset://SystemCursors/Cross"]
       59 DUPTABLE                         R10 K17 [{"onPress", "onMove", "onRelease", "onDeactivated"}]
       60 GETUPVAL                         R11 10
       61 SETTABLEKS                       R11 R10 K13 ["onPress"]
       63 NEWCLOSURE                       R11 P3
       64 CAPTURE                          UPVAL U11
       65 SETTABLEKS                       R11 R10 K14 ["onMove"]
       67 GETUPVAL                         R11 12
       68 SETTABLEKS                       R11 R10 K15 ["onRelease"]
       70 GETUPVAL                         R11 13
       71 SETTABLEKS                       R11 R10 K16 ["onDeactivated"]
       73 CALL                             R7 3 1
       74 SETTABLEKS                       R7 R6 K18 ["current"]
       76 GETUPVAL                         R6 4
       77 GETTABLEKS                       R6 R6 K19 ["WindowFocusReleased"]
       79 NEWCLOSURE                       R8 P4
       80 CAPTURE                          REF R0
       81 CAPTURE                          UPVAL U3
       82 CAPTURE                          UPVAL U12
       83 CAPTURE                          UPVAL U6
       84 CAPTURE                          UPVAL U7
       85 CAPTURE                          UPVAL U4
       86 CAPTURE                          VAL R1
       87 NAMECALL                         R6 R6 K9 ["Connect"]
       89 CALL                             R6 2 1
       90 NEWCLOSURE                       R7 P5
       91 CAPTURE                          VAL R4
       92 CAPTURE                          VAL R5
       93 CAPTURE                          VAL R2
       94 CAPTURE                          VAL R1
       95 CAPTURE                          VAL R6
       96 CAPTURE                          UPVAL U7
       97 CAPTURE                          UPVAL U14
       98 CAPTURE                          UPVAL U15
       99 CLOSEUPVALS                      R0
      100 RETURN                           R7 1

PROTO_21:
        0 GETUPVAL                         R8 0
        1 GETTABLEKS                       R8 R8 K0 ["useRef"]
        3 MOVE                             R9 R3
        4 CALL                             R8 1 1
        5 SETTABLEKS                       R3 R8 K1 ["current"]
        7 GETUPVAL                         R9 0
        8 GETTABLEKS                       R9 R9 K2 ["useMemo"]
       10 GETUPVAL                         R10 1
       11 GETTABLEKS                       R10 R10 K3 ["create"]
       13 NEWTABLE                         R11 0 0
       15 CALL                             R9 2 1
       16 GETUPVAL                         R10 0
       17 GETTABLEKS                       R10 R10 K0 ["useRef"]
       19 LOADB                            R11 0
       20 CALL                             R10 1 1
       21 GETUPVAL                         R11 0
       22 GETTABLEKS                       R11 R11 K4 ["useCallback"]
       24 NEWCLOSURE                       R12 P0
       25 CAPTURE                          VAL R10
       26 NEWTABLE                         R13 0 0
       28 CALL                             R11 2 1
       29 GETUPVAL                         R12 0
       30 GETTABLEKS                       R12 R12 K5 ["useState"]
       32 LOADB                            R13 0
       33 CALL                             R12 1 2
       34 GETUPVAL                         R14 0
       35 GETTABLEKS                       R14 R14 K0 ["useRef"]
       37 LOADNIL                          R15
       38 CALL                             R14 1 1
       39 GETUPVAL                         R15 0
       40 GETTABLEKS                       R15 R15 K0 ["useRef"]
       42 LOADNIL                          R16
       43 CALL                             R15 1 1
       44 NEWCLOSURE                       R16 P1
       45 CAPTURE                          VAL R15
       46 GETUPVAL                         R17 0
       47 GETTABLEKS                       R17 R17 K4 ["useCallback"]
       49 NEWCLOSURE                       R18 P2
       50 CAPTURE                          VAL R14
       51 NEWTABLE                         R19 0 0
       53 CALL                             R17 2 1
       54 GETUPVAL                         R18 2
       55 GETTABLEKS                       R18 R18 K6 ["useEventCallback"]
       57 NEWCLOSURE                       R19 P3
       58 CAPTURE                          VAL R9
       59 CAPTURE                          VAL R13
       60 CAPTURE                          VAL R17
       61 CAPTURE                          VAL R6
       62 CALL                             R18 1 1
       63 GETUPVAL                         R19 2
       64 GETTABLEKS                       R19 R19 K6 ["useEventCallback"]
       66 NEWCLOSURE                       R20 P4
       67 CAPTURE                          VAL R18
       68 CALL                             R19 1 1
       69 GETUPVAL                         R20 0
       70 GETTABLEKS                       R20 R20 K4 ["useCallback"]
       72 NEWCLOSURE                       R21 P5
       73 CAPTURE                          VAL R14
       74 NEWTABLE                         R22 0 0
       76 CALL                             R20 2 1
       77 GETUPVAL                         R21 2
       78 GETTABLEKS                       R21 R21 K6 ["useEventCallback"]
       80 NEWCLOSURE                       R22 P6
       81 CAPTURE                          UPVAL U3
       82 CAPTURE                          VAL R15
       83 CAPTURE                          VAL R4
       84 CAPTURE                          VAL R5
       85 CALL                             R21 1 1
       86 GETUPVAL                         R22 2
       87 GETTABLEKS                       R22 R22 K6 ["useEventCallback"]
       89 NEWCLOSURE                       R23 P7
       90 CAPTURE                          VAL R3
       91 CAPTURE                          VAL R10
       92 CAPTURE                          VAL R15
       93 CAPTURE                          VAL R21
       94 CAPTURE                          VAL R14
       95 CAPTURE                          VAL R20
       96 CAPTURE                          VAL R9
       97 CAPTURE                          UPVAL U4
       98 CAPTURE                          UPVAL U3
       99 CAPTURE                          VAL R19
      100 CAPTURE                          VAL R13
      101 CALL                             R22 1 1
      102 GETUPVAL                         R23 2
      103 GETTABLEKS                       R23 R23 K6 ["useEventCallback"]
      105 NEWCLOSURE                       R24 P8
      106 CAPTURE                          VAL R14
      107 CAPTURE                          VAL R9
      108 CAPTURE                          VAL R20
      109 CAPTURE                          VAL R6
      110 CALL                             R23 1 1
      111 GETUPVAL                         R24 2
      112 GETTABLEKS                       R24 R24 K6 ["useEventCallback"]
      114 NEWCLOSURE                       R25 P9
      115 CAPTURE                          VAL R9
      116 CAPTURE                          VAL R13
      117 CAPTURE                          VAL R23
      118 CALL                             R24 1 1
      119 GETUPVAL                         R25 2
      120 GETTABLEKS                       R25 R25 K6 ["useEventCallback"]
      122 NEWCLOSURE                       R26 P10
      123 CAPTURE                          VAL R3
      124 CAPTURE                          VAL R9
      125 CAPTURE                          VAL R20
      126 CAPTURE                          VAL R21
      127 CAPTURE                          VAL R24
      128 CALL                             R25 1 1
      129 GETUPVAL                         R26 2
      130 GETTABLEKS                       R26 R26 K6 ["useEventCallback"]
      132 NEWCLOSURE                       R27 P11
      133 CAPTURE                          VAL R25
      134 CAPTURE                          VAL R24
      135 CALL                             R26 1 1
      136 GETUPVAL                         R27 2
      137 GETTABLEKS                       R27 R27 K6 ["useEventCallback"]
      139 NEWCLOSURE                       R28 P12
      140 CAPTURE                          VAL R3
      141 CAPTURE                          VAL R9
      142 CAPTURE                          VAL R13
      143 CAPTURE                          VAL R7
      144 CAPTURE                          VAL R23
      145 CALL                             R27 1 1
      146 GETUPVAL                         R28 0
      147 GETTABLEKS                       R28 R28 K4 ["useCallback"]
      149 NEWCLOSURE                       R29 P13
      150 CAPTURE                          VAL R15
      151 CAPTURE                          VAL R17
      152 NEWTABLE                         R30 0 1
      154 MOVE                             R31 R17
      155 SETLIST                          R30 R31 1 [1]
      157 CALL                             R28 2 1
      158 GETUPVAL                         R29 0
      159 GETTABLEKS                       R29 R29 K7 ["useEffect"]
      161 NEWCLOSURE                       R30 P14
      162 CAPTURE                          VAL R2
      163 CAPTURE                          VAL R18
      164 CAPTURE                          VAL R1
      165 CAPTURE                          VAL R15
      166 CAPTURE                          UPVAL U5
      167 CAPTURE                          VAL R27
      168 CAPTURE                          VAL R8
      169 CAPTURE                          VAL R9
      170 CAPTURE                          UPVAL U6
      171 CAPTURE                          VAL R0
      172 CAPTURE                          VAL R22
      173 CAPTURE                          VAL R25
      174 CAPTURE                          VAL R26
      175 CAPTURE                          VAL R7
      176 CAPTURE                          VAL R13
      177 CAPTURE                          VAL R28
      178 NEWTABLE                         R31 0 11
      180 MOVE                             R32 R0
      181 MOVE                             R33 R1
      182 MOVE                             R34 R2
      183 MOVE                             R35 R9
      184 MOVE                             R36 R18
      185 MOVE                             R37 R22
      186 MOVE                             R38 R25
      187 MOVE                             R39 R26
      188 MOVE                             R40 R7
      189 MOVE                             R41 R28
      190 MOVE                             R42 R27
      191 SETLIST                          R31 R32 11 [1]
      193 CALL                             R29 2 0
      194 DUPTABLE                         R29 K13 [{"session", "onRendererReady", "isDrawing", "validate", "stopCapture"}]
      195 SETTABLEKS                       R9 R29 K8 ["session"]
      197 SETTABLEKS                       R11 R29 K9 ["onRendererReady"]
      199 SETTABLEKS                       R12 R29 K10 ["isDrawing"]
      201 SETTABLEKS                       R20 R29 K11 ["validate"]
      203 SETTABLEKS                       R28 R29 K12 ["stopCapture"]
      205 RETURN                           R29 1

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
       52 GETTABLEKS                       R8 R8 K18 ["DrawingSession"]
       54 CALL                             R7 1 1
       55 GETIMPORT                        R8 K11 [require]
       57 GETTABLEKS                       R9 R3 K19 ["Viewport"]
       59 GETTABLEKS                       R9 R9 K20 ["CameraHold"]
       61 CALL                             R8 1 1
       62 DUPCLOSURE                       R9 K21 [PROTO_21]
       63 CAPTURE                          VAL R4
       64 CAPTURE                          VAL R7
       65 CAPTURE                          VAL R5
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R8
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R0
       70 RETURN                           R9 1
