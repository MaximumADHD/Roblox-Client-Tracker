PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["AbsoluteSize"]
        2 GETTABLEKS                       R2 R1 K1 ["X"]
        4 LOADN                            R3 0
        5 JUMPIFLE                         R2 R3 ; [+11]
        7 GETTABLEKS                       R2 R1 K2 ["Y"]
        9 LOADN                            R3 0
       10 JUMPIFLE                         R2 R3 ; [+6]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K3 ["current"]
       15 JUMPIFNOTEQ                      R1 R2 ; [+2]
       17 RETURN                           R0 0
       18 GETUPVAL                         R2 0
       19 SETTABLEKS                       R1 R2 K3 ["current"]
       21 GETUPVAL                         R2 1
       22 GETTABLEKS                       R2 R2 K4 ["onReady"]
       24 LOADB                            R3 0
       25 CALL                             R2 1 0
       26 GETUPVAL                         R2 2
       27 GETIMPORT                        R3 K7 [Content.none]
       29 CALL                             R2 1 0
       30 GETUPVAL                         R2 3
       31 GETTABLEKS                       R2 R2 K3 ["current"]
       33 JUMPIFNOT                        R2 ; [+10]
       34 GETUPVAL                         R2 3
       35 GETTABLEKS                       R2 R2 K3 ["current"]
       37 GETTABLEKS                       R2 R2 K8 ["destroy"]
       39 CALL                             R2 0 0
       40 GETUPVAL                         R2 3
       41 LOADNIL                          R3
       42 SETTABLEKS                       R3 R2 K3 ["current"]
       44 GETUPVAL                         R3 4
       45 GETTABLEKS                       R3 R3 K9 ["create"]
       47 MOVE                             R4 R1
       48 FASTPCALL                        pcall 2 ; [+2]
       49 GETIMPORT                        R2 K11 [pcall]
       51 CALL                             R2 2 2
       52 JUMPIFNOT                        R2 ; [+1]
       53 JUMPIF                           R3 ; [+4]
       54 GETUPVAL                         R4 5
       55 LOADB                            R5 1
       56 CALL                             R4 1 0
       57 RETURN                           R0 0
       58 GETUPVAL                         R4 3
       59 SETTABLEKS                       R3 R4 K3 ["current"]
       61 GETTABLEKS                       R4 R3 K12 ["redraw"]
       63 GETUPVAL                         R5 1
       64 GETTABLEKS                       R5 R5 K13 ["session"]
       66 GETTABLEKS                       R5 R5 K14 ["getStrokes"]
       68 CALL                             R5 0 -1
       69 CALL                             R4 -1 0
       70 GETUPVAL                         R4 2
       71 GETIMPORT                        R5 K16 [Content.fromObject]
       73 GETTABLEKS                       R6 R3 K17 ["image"]
       75 CALL                             R5 1 -1
       76 CALL                             R4 -1 0
       77 GETUPVAL                         R4 5
       78 LOADB                            R5 0
       79 CALL                             R4 1 0
       80 GETUPVAL                         R4 1
       81 GETTABLEKS                       R4 R4 K4 ["onReady"]
       83 LOADB                            R5 1
       84 CALL                             R4 1 0
       85 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+15]
        4 GETTABLEKS                       R2 R0 K1 ["kind"]
        6 JUMPIFNOTEQKS                    R2 K2 ["append"] ; [+7]
        8 GETTABLEKS                       R2 R1 K2 ["append"]
       10 GETTABLEKS                       R3 R0 K3 ["segment"]
       12 CALL                             R2 1 0
       13 JUMP                             ; [+5]
       14 GETTABLEKS                       R2 R1 K4 ["redraw"]
       16 GETTABLEKS                       R3 R0 K5 ["strokes"]
       18 CALL                             R2 1 0
       19 GETUPVAL                         R2 1
       20 GETTABLEKS                       R2 R2 K6 ["session"]
       22 GETTABLEKS                       R2 R2 K7 ["getStrokeCount"]
       24 CALL                             R2 0 1
       25 GETUPVAL                         R3 2
       26 LOADK                            R5 K8 ["AnnotationsStrokeCount"]
       27 NAMECALL                         R3 R3 K9 ["GetAttribute"]
       29 CALL                             R3 2 1
       30 JUMPIFEQ                         R3 R2 ; [+7]
       32 GETUPVAL                         R3 2
       33 LOADK                            R5 K8 ["AnnotationsStrokeCount"]
       34 MOVE                             R6 R2
       35 NAMECALL                         R3 R3 K10 ["SetAttribute"]
       37 CALL                             R3 3 0
       38 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["onReady"]
        5 LOADB                            R1 0
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K1 ["current"]
       10 JUMPIFNOT                        R0 ; [+10]
       11 GETUPVAL                         R0 2
       12 GETTABLEKS                       R0 R0 K1 ["current"]
       14 GETTABLEKS                       R0 R0 K2 ["destroy"]
       16 CALL                             R0 0 0
       17 GETUPVAL                         R0 2
       18 LOADNIL                          R1
       19 SETTABLEKS                       R1 R0 K1 ["current"]
       21 GETUPVAL                         R0 3
       22 GETIMPORT                        R1 K5 [Vector2.zero]
       24 SETTABLEKS                       R1 R0 K1 ["current"]
       26 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 FASTCALL2K                       ASSERT R0 K1 ; [+5]
        5 MOVE                             R2 R0
        6 LOADK                            R3 K1 ["Drawing requires a mounted canvas"]
        7 GETIMPORT                        R1 K3 [assert]
        9 CALL                             R1 2 0
       10 GETUPVAL                         R1 1
       11 MOVE                             R2 R0
       12 CALL                             R1 1 0
       13 LOADK                            R3 K4 ["AnnotationsStrokeCount"]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K5 ["session"]
       17 GETTABLEKS                       R4 R4 K6 ["getStrokeCount"]
       19 CALL                             R4 0 -1
       20 NAMECALL                         R1 R0 K7 ["SetAttribute"]
       22 CALL                             R1 -1 0
       23 GETUPVAL                         R1 2
       24 GETTABLEKS                       R1 R1 K5 ["session"]
       26 GETTABLEKS                       R1 R1 K8 ["subscribe"]
       28 NEWCLOSURE                       R2 P0
       29 CAPTURE                          UPVAL U3
       30 CAPTURE                          UPVAL U2
       31 CAPTURE                          VAL R0
       32 CALL                             R1 1 1
       33 NEWCLOSURE                       R2 P1
       34 CAPTURE                          VAL R1
       35 CAPTURE                          UPVAL U2
       36 CAPTURE                          UPVAL U3
       37 CAPTURE                          UPVAL U4
       38 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useRef"]
        3 LOADNIL                          R2
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["useRef"]
        8 LOADNIL                          R3
        9 CALL                             R2 1 1
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K0 ["useRef"]
       13 GETIMPORT                        R4 K3 [Vector2.zero]
       15 CALL                             R3 1 1
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K4 ["useBinding"]
       19 GETIMPORT                        R5 K7 [Content.none]
       21 CALL                             R4 1 2
       22 GETUPVAL                         R6 0
       23 GETTABLEKS                       R6 R6 K8 ["useState"]
       25 LOADB                            R7 0
       26 CALL                             R6 1 2
       27 GETUPVAL                         R8 0
       28 GETTABLEKS                       R8 R8 K9 ["useCallback"]
       30 NEWCLOSURE                       R9 P0
       31 CAPTURE                          VAL R3
       32 CAPTURE                          VAL R0
       33 CAPTURE                          VAL R5
       34 CAPTURE                          VAL R2
       35 CAPTURE                          UPVAL U1
       36 CAPTURE                          VAL R7
       37 NEWTABLE                         R10 0 3
       39 GETTABLEKS                       R11 R0 K10 ["session"]
       41 GETTABLEKS                       R12 R0 K11 ["onReady"]
       43 MOVE                             R13 R5
       44 SETLIST                          R10 R11 3 [1]
       46 CALL                             R8 2 1
       47 GETUPVAL                         R9 0
       48 GETTABLEKS                       R9 R9 K12 ["useLayoutEffect"]
       50 NEWCLOSURE                       R10 P1
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R8
       53 CAPTURE                          VAL R0
       54 CAPTURE                          VAL R2
       55 CAPTURE                          VAL R3
       56 NEWTABLE                         R11 0 3
       58 GETTABLEKS                       R12 R0 K10 ["session"]
       60 GETTABLEKS                       R13 R0 K11 ["onReady"]
       62 MOVE                             R14 R8
       63 SETLIST                          R11 R12 3 [1]
       65 CALL                             R9 2 0
       66 GETUPVAL                         R9 2
       67 GETUPVAL                         R10 3
       68 GETTABLEKS                       R10 R10 K13 ["View"]
       70 DUPTABLE                         R11 K22 [{["tag"] = "size-full clip", ["ZIndex"] = 1, ["ref"], ["onAbsoluteSizeChanged"], ["testId"] = "AnnotationsDrawingCanvas"}]
       71 SETTABLEKS                       R1 R11 K18 ["ref"]
       73 SETTABLEKS                       R8 R11 K19 ["onAbsoluteSizeChanged"]
       75 DUPTABLE                         R12 K25 [{"Ink", "Error"}]
       76 GETUPVAL                         R13 2
       77 GETUPVAL                         R14 3
       78 GETTABLEKS                       R14 R14 K26 ["Image"]
       80 DUPTABLE                         R15 K31 [{["tag"] = "size-full", ["ImageContent"], ["ScaleType"], ["testId"] = "AnnotationsInk"}]
       81 SETTABLEKS                       R4 R15 K28 ["ImageContent"]
       83 GETIMPORT                        R16 K34 [Enum.ScaleType.Stretch]
       85 SETTABLEKS                       R16 R15 K29 ["ScaleType"]
       87 CALL                             R13 2 1
       88 SETTABLEKS                       R13 R12 K23 ["Ink"]
       90 JUMPIFNOT                        R6 ; [+7]
       91 GETUPVAL                         R13 2
       92 GETUPVAL                         R14 3
       93 GETTABLEKS                       R14 R14 K35 ["Text"]
       95 DUPTABLE                         R15 K39 [{["tag"] = "size-full text-body-medium text-wrap content-default", ["Text"] = "Drawing is unavailable. Choose another tool and try again.", ["testId"] = "AnnotationsDrawingError"}]
       96 CALL                             R13 2 1
       97 JUMP                             ; [+1]
       98 LOADNIL                          R13
       99 SETTABLEKS                       R13 R12 K24 ["Error"]
      101 CALL                             R9 3 -1
      102 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Tools"]
       25 GETTABLEKS                       R4 R4 K10 ["Draw"]
       27 GETTABLEKS                       R4 R4 K11 ["DrawingSession"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Tools"]
       34 GETTABLEKS                       R5 R5 K10 ["Draw"]
       36 GETTABLEKS                       R5 R5 K12 ["InkRenderer"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K9 ["Tools"]
       43 GETTABLEKS                       R6 R6 K10 ["Draw"]
       45 GETTABLEKS                       R6 R6 K13 ["Types"]
       47 CALL                             R5 1 1
       48 GETTABLEKS                       R6 R2 K14 ["createElement"]
       50 DUPCLOSURE                       R7 K15 [PROTO_4]
       51 CAPTURE                          VAL R2
       52 CAPTURE                          VAL R4
       53 CAPTURE                          VAL R6
       54 CAPTURE                          VAL R1
       55 GETTABLEKS                       R8 R2 K16 ["memo"]
       57 MOVE                             R9 R7
       58 CALL                             R8 1 -1
       59 RETURN                           R8 -1
