PROTO_0:
        0 LOADK                            R3 K0 ["ScrollingFrame"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstAncestorWhichIsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+1]
        5 RETURN                           R0 0
        6 GETTABLEKS                       R3 R0 K2 ["AbsolutePosition"]
        8 GETTABLEKS                       R3 R3 K3 ["Y"]
       10 GETTABLEKS                       R4 R1 K2 ["AbsolutePosition"]
       12 GETTABLEKS                       R4 R4 K3 ["Y"]
       14 SUB                              R2 R3 R4
       15 GETTABLEKS                       R4 R1 K4 ["CanvasPosition"]
       17 GETTABLEKS                       R4 R4 K3 ["Y"]
       19 ADD                              R3 R4 R2
       20 LOADN                            R6 0
       21 LOADN                            R8 0
       22 GETTABLEKS                       R10 R1 K5 ["AbsoluteCanvasSize"]
       24 GETTABLEKS                       R10 R10 K3 ["Y"]
       26 GETTABLEKS                       R11 R1 K6 ["AbsoluteSize"]
       28 GETTABLEKS                       R11 R11 K3 ["Y"]
       30 SUB                              R9 R10 R11
       31 FASTCALL2                        MATH_MAX R8 R9 ; [+3]
       33 GETIMPORT                        R7 K9 [math.max]
       35 CALL                             R7 2 1
       36 FASTCALL3                        MATH_CLAMP R3 R6 R7
       38 MOVE                             R5 R3
       39 GETIMPORT                        R4 K11 [math.clamp]
       41 CALL                             R4 3 1
       42 MOVE                             R3 R4
       43 GETIMPORT                        R4 K14 [Vector2.new]
       45 GETTABLEKS                       R5 R1 K4 ["CanvasPosition"]
       47 GETTABLEKS                       R5 R5 K15 ["X"]
       49 MOVE                             R6 R3
       50 CALL                             R4 2 1
       51 SETTABLEKS                       R4 R1 K4 ["CanvasPosition"]
       53 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["AbsoluteSize"]
        2 GETTABLEKS                       R1 R1 K1 ["X"]
        4 LOADN                            R2 1
        5 JUMPIFLT                         R1 R2 ; [+8]
        7 GETTABLEKS                       R1 R0 K0 ["AbsoluteSize"]
        9 GETTABLEKS                       R1 R1 K2 ["Y"]
       11 LOADN                            R2 1
       12 JUMPIFNOTLT                      R1 R2 ; [+3]
       14 LOADNIL                          R1
       15 RETURN                           R1 1
       16 GETTABLEKS                       R2 R0 K3 ["AbsolutePosition"]
       18 GETTABLEKS                       R4 R0 K0 ["AbsoluteSize"]
       20 DIVK                             R3 R4 K4 [2]
       21 ADD                              R1 R2 R3
       22 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Mouse"]
        3 GETTABLEKS                       R1 R1 K1 ["SendMouseMoveEvent"]
        5 GETTABLEKS                       R2 R0 K2 ["X"]
        7 GETTABLEKS                       R3 R0 K3 ["Y"]
        9 CALL                             R1 2 0
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K4 ["waitForInputEventsProcessed"]
       13 CALL                             R1 0 0
       14 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R0 K2 [task.wait]
        2 CALL                             R0 0 0
        3 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickInstance"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_5:
        0 NEWTABLE                         R2 0 0
        2 GETTABLEKS                       R4 R0 K0 ["AbsoluteSize"]
        4 GETTABLEKS                       R4 R4 K1 ["X"]
        6 LOADN                            R5 1
        7 JUMPIFLT                         R4 R5 ; [+8]
        9 GETTABLEKS                       R4 R0 K0 ["AbsoluteSize"]
       11 GETTABLEKS                       R4 R4 K2 ["Y"]
       13 LOADN                            R5 1
       14 JUMPIFNOTLT                      R4 R5 ; [+3]
       16 LOADNIL                          R3
       17 JUMP                             ; [+6]
       18 GETTABLEKS                       R4 R0 K3 ["AbsolutePosition"]
       20 GETTABLEKS                       R6 R0 K0 ["AbsoluteSize"]
       22 DIVK                             R5 R6 K4 [2]
       23 ADD                              R3 R4 R5
       24 JUMPIFNOT                        R3 ; [+14]
       25 GETUPVAL                         R4 0
       26 GETTABLEKS                       R4 R4 K5 ["Mouse"]
       28 GETTABLEKS                       R4 R4 K6 ["SendMouseMoveEvent"]
       30 GETTABLEKS                       R5 R3 K1 ["X"]
       32 GETTABLEKS                       R6 R3 K2 ["Y"]
       34 CALL                             R4 2 0
       35 GETUPVAL                         R4 0
       36 GETTABLEKS                       R4 R4 K7 ["waitForInputEventsProcessed"]
       38 CALL                             R4 0 0
       39 JUMPIFNOT                        R1 ; [+44]
       40 GETTABLEKS                       R4 R1 K8 ["resizeAncestors"]
       42 JUMPIFNOT                        R4 ; [+41]
       43 GETTABLEKS                       R4 R0 K9 ["Parent"]
       45 JUMPIFNOT                        R4 ; [+38]
       46 LOADK                            R7 K10 ["GuiObject"]
       47 NAMECALL                         R5 R4 K11 ["IsA"]
       49 CALL                             R5 2 1
       50 JUMPIFNOT                        R5 ; [+30]
       51 GETTABLEKS                       R5 R4 K0 ["AbsoluteSize"]
       53 GETTABLEKS                       R5 R5 K1 ["X"]
       55 LOADN                            R6 1
       56 JUMPIFLT                         R5 R6 ; [+8]
       58 GETTABLEKS                       R5 R4 K0 ["AbsoluteSize"]
       60 GETTABLEKS                       R5 R5 K2 ["Y"]
       62 LOADN                            R6 1
       63 JUMPIFNOTLT                      R5 R6 ; [+17]
       65 DUPTABLE                         R7 K14 [{"guiObject", "originalSize"}]
       66 SETTABLEKS                       R4 R7 K12 ["guiObject"]
       68 GETTABLEKS                       R8 R4 K15 ["Size"]
       70 SETTABLEKS                       R8 R7 K13 ["originalSize"]
       72 FASTCALL2                        TABLE_INSERT R2 R7 ; [+4]
       74 MOVE                             R6 R2
       75 GETIMPORT                        R5 K18 [table.insert]
       77 CALL                             R5 2 0
       78 GETUPVAL                         R5 1
       79 SETTABLEKS                       R5 R4 K15 ["Size"]
       81 GETTABLEKS                       R4 R4 K9 ["Parent"]
       83 JUMPBACK                         ; [-39]
       84 MOVE                             R4 R1
       85 JUMPIFNOT                        R4 ; [+2]
       86 GETTABLEKS                       R4 R1 K19 ["forceResize"]
       88 JUMPIF                           R4 ; [+14]
       89 GETTABLEKS                       R5 R0 K0 ["AbsoluteSize"]
       91 GETTABLEKS                       R5 R5 K1 ["X"]
       93 LOADN                            R6 1
       94 JUMPIFLT                         R5 R6 ; [+8]
       96 GETTABLEKS                       R5 R0 K0 ["AbsoluteSize"]
       98 GETTABLEKS                       R5 R5 K2 ["Y"]
      100 LOADN                            R6 1
      101 JUMPIFNOTLT                      R5 R6 ; [+17]
      103 DUPTABLE                         R7 K14 [{"guiObject", "originalSize"}]
      104 SETTABLEKS                       R0 R7 K12 ["guiObject"]
      106 GETTABLEKS                       R8 R0 K15 ["Size"]
      108 SETTABLEKS                       R8 R7 K13 ["originalSize"]
      110 FASTCALL2                        TABLE_INSERT R2 R7 ; [+4]
      112 MOVE                             R6 R2
      113 GETIMPORT                        R5 K18 [table.insert]
      115 CALL                             R5 2 0
      116 GETUPVAL                         R5 2
      117 SETTABLEKS                       R5 R0 K15 ["Size"]
      119 JUMPIFNOT                        R1 ; [+6]
      120 GETTABLEKS                       R5 R1 K20 ["scrollIntoView"]
      122 JUMPIFNOT                        R5 ; [+3]
      123 GETUPVAL                         R5 3
      124 MOVE                             R6 R0
      125 CALL                             R5 1 0
      126 GETTABLEKS                       R5 R0 K21 ["ZIndex"]
      128 JUMPIFNOT                        R1 ; [+6]
      129 GETTABLEKS                       R6 R1 K22 ["raiseZIndex"]
      131 JUMPIFNOT                        R6 ; [+3]
      132 ADDK                             R6 R5 K23 [100]
      133 SETTABLEKS                       R6 R0 K21 ["ZIndex"]
      135 GETUPVAL                         R6 4
      136 GETTABLEKS                       R6 R6 K24 ["act"]
      138 DUPCLOSURE                       R7 K25 [PROTO_3]
      139 CALL                             R6 1 0
      140 GETTABLEKS                       R7 R0 K0 ["AbsoluteSize"]
      142 GETTABLEKS                       R7 R7 K1 ["X"]
      144 LOADN                            R8 1
      145 JUMPIFLT                         R7 R8 ; [+8]
      147 GETTABLEKS                       R7 R0 K0 ["AbsoluteSize"]
      149 GETTABLEKS                       R7 R7 K2 ["Y"]
      151 LOADN                            R8 1
      152 JUMPIFNOTLT                      R7 R8 ; [+3]
      154 LOADNIL                          R6
      155 JUMP                             ; [+6]
      156 GETTABLEKS                       R7 R0 K3 ["AbsolutePosition"]
      158 GETTABLEKS                       R9 R0 K0 ["AbsoluteSize"]
      160 DIVK                             R8 R9 K4 [2]
      161 ADD                              R6 R7 R8
      162 JUMPIFNOT                        R6 ; [+22]
      163 JUMPIFEQKNIL                     R3 ; [+7]
      165 SUB                              R7 R6 R3
      166 GETTABLEKS                       R7 R7 K26 ["Magnitude"]
      168 LOADK                            R8 K27 [0.5]
      169 JUMPIFNOTLT                      R8 R7 ; [+15]
      171 GETUPVAL                         R7 0
      172 GETTABLEKS                       R7 R7 K5 ["Mouse"]
      174 GETTABLEKS                       R7 R7 K6 ["SendMouseMoveEvent"]
      176 GETTABLEKS                       R8 R6 K1 ["X"]
      178 GETTABLEKS                       R9 R6 K2 ["Y"]
      180 CALL                             R7 2 0
      181 GETUPVAL                         R7 0
      182 GETTABLEKS                       R7 R7 K7 ["waitForInputEventsProcessed"]
      184 CALL                             R7 0 0
      185 GETUPVAL                         R7 4
      186 GETTABLEKS                       R7 R7 K24 ["act"]
      188 NEWCLOSURE                       R8 P1
      189 CAPTURE                          UPVAL U0
      190 CAPTURE                          VAL R0
      191 CALL                             R7 1 0
      192 JUMPIFNOT                        R1 ; [+8]
      193 GETTABLEKS                       R7 R1 K22 ["raiseZIndex"]
      195 JUMPIFNOT                        R7 ; [+5]
      196 GETTABLEKS                       R7 R0 K9 ["Parent"]
      198 JUMPIFNOT                        R7 ; [+2]
      199 SETTABLEKS                       R5 R0 K21 ["ZIndex"]
      201 MOVE                             R7 R2
      202 LOADNIL                          R8
      203 LOADNIL                          R9
      204 FORGPREP                         R7
      205 GETTABLEKS                       R12 R11 K12 ["guiObject"]
      207 GETTABLEKS                       R12 R12 K9 ["Parent"]
      209 JUMPIFNOT                        R12 ; [+6]
      210 GETTABLEKS                       R12 R11 K12 ["guiObject"]
      212 GETTABLEKS                       R13 R11 K13 ["originalSize"]
      214 SETTABLEKS                       R13 R12 K15 ["Size"]
      216 FORGLOOP                         R7 2 ; [-12]
      218 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["ReactRoblox"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Testing"]
       20 GETTABLEKS                       R3 R3 K10 ["PreviewerTestHelpers"]
       22 GETTABLEKS                       R3 R3 K11 ["testInput"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K14 [UDim2.fromOffset]
       27 LOADN                            R4 50
       28 LOADN                            R5 24
       29 CALL                             R3 2 1
       30 GETIMPORT                        R4 K14 [UDim2.fromOffset]
       32 LOADN                            R5 400
       33 LOADN                            R6 300
       34 CALL                             R4 2 1
       35 DUPCLOSURE                       R5 K15 [PROTO_0]
       36 DUPCLOSURE                       R6 K16 [PROTO_1]
       37 DUPCLOSURE                       R7 K17 [PROTO_2]
       38 CAPTURE                          VAL R2
       39 DUPCLOSURE                       R8 K18 [PROTO_5]
       40 CAPTURE                          VAL R2
       41 CAPTURE                          VAL R4
       42 CAPTURE                          VAL R3
       43 CAPTURE                          VAL R5
       44 CAPTURE                          VAL R1
       45 RETURN                           R8 1
