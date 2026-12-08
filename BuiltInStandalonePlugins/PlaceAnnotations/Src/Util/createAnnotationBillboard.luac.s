PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Mode"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["None"]
        6 JUMPIFEQ                         R0 R1 ; [+2]
        8 RETURN                           R0 0
        9 GETUPVAL                         R0 2
       10 GETTABLEKS                       R0 R0 K2 ["Contents"]
       12 JUMPIFNOT                        R0 ; [+9]
       13 GETUPVAL                         R0 2
       14 GETTABLEKS                       R0 R0 K2 ["Contents"]
       16 JUMPIFEQKS                       R0 K3 [""] ; [+5]
       18 GETUPVAL                         R0 0
       19 GETUPVAL                         R1 2
       20 SETTABLEKS                       R1 R0 K4 ["Hovered"]
       22 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Mode"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["None"]
        6 JUMPIFEQ                         R0 R1 ; [+2]
        8 RETURN                           R0 0
        9 GETUPVAL                         R0 0
       10 LOADNIL                          R1
       11 SETTABLEKS                       R1 R0 K2 ["Hovered"]
       13 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Hovered"]
        4 GETUPVAL                         R3 2
        5 JUMPIFEQ                         R2 R3 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 SETTABLEKS                       R1 R0 K1 ["Visible"]
       11 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Mode"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["None"]
        6 JUMPIFEQ                         R0 R1 ; [+2]
        8 RETURN                           R0 0
        9 GETUPVAL                         R0 0
       10 GETTABLEKS                       R0 R0 K2 ["Selected"]
       12 GETUPVAL                         R1 2
       13 JUMPIFEQ                         R0 R1 ; [+32]
       15 GETUPVAL                         R0 0
       16 GETTABLEKS                       R0 R0 K3 ["Hovered"]
       18 GETUPVAL                         R1 2
       19 JUMPIFNOTEQ                      R0 R1 ; [+26]
       21 GETUPVAL                         R0 0
       22 GETUPVAL                         R1 2
       23 SETTABLEKS                       R1 R0 K2 ["Selected"]
       25 GETUPVAL                         R0 2
       26 GETTABLEKS                       R0 R0 K4 ["LoadingReplies"]
       28 JUMPIF                           R0 ; [+17]
       29 GETUPVAL                         R1 2
       30 NAMECALL                         R1 R1 K5 ["GetChildren"]
       32 CALL                             R1 1 1
       33 LENGTH                           R0 R1
       34 GETUPVAL                         R1 2
       35 GETTABLEKS                       R1 R1 K6 ["ReplyCount"]
       37 JUMPIFEQ                         R0 R1 ; [+8]
       39 GETUPVAL                         R0 0
       40 GETUPVAL                         R2 2
       41 LOADB                            R3 1
       42 LOADB                            R4 1
       43 NAMECALL                         R0 R0 K7 ["LoadAnnotationReplies"]
       45 CALL                             R0 4 0
       46 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Selected"]
        4 GETUPVAL                         R3 2
        5 JUMPIFEQ                         R2 R3 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 SETTABLEKS                       R1 R0 K1 ["Visible"]
       11 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Resolved"]
        3 JUMPIFNOT                        R0 ; [+10]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["Parent"]
        7 JUMPIFNOT                        R0 ; [+6]
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K1 ["Parent"]
       11 NAMECALL                         R0 R0 K2 ["Destroy"]
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_7:
        0 RETURN                           R0 0

PROTO_8:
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
       13 NAMECALL                         R0 R0 K0 ["Disconnect"]
       15 CALL                             R0 1 0
       16 GETUPVAL                         R0 4
       17 NAMECALL                         R0 R0 K0 ["Disconnect"]
       19 CALL                             R0 1 0
       20 GETUPVAL                         R0 5
       21 NAMECALL                         R0 R0 K0 ["Disconnect"]
       23 CALL                             R0 1 0
       24 GETUPVAL                         R0 6
       25 NAMECALL                         R0 R0 K0 ["Disconnect"]
       27 CALL                             R0 1 0
       28 RETURN                           R0 0

PROTO_9:
        0 LOADK                            R4 K0 ["Highlight"]
        1 NAMECALL                         R2 R1 K1 ["FindFirstChild"]
        3 CALL                             R2 2 1
        4 GETTABLEKS                       R3 R1 K2 ["MouseEnter"]
        6 NEWCLOSURE                       R5 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R0
       10 NAMECALL                         R3 R3 K3 ["Connect"]
       12 CALL                             R3 2 1
       13 GETTABLEKS                       R4 R1 K4 ["MouseLeave"]
       15 DUPCLOSURE                       R6 K5 [PROTO_1]
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          UPVAL U1
       18 NAMECALL                         R4 R4 K3 ["Connect"]
       20 CALL                             R4 2 1
       21 GETUPVAL                         R5 0
       22 LOADK                            R7 K6 ["Hovered"]
       23 NAMECALL                         R5 R5 K7 ["GetPropertyChangedSignal"]
       25 CALL                             R5 2 1
       26 NEWCLOSURE                       R7 P2
       27 CAPTURE                          VAL R2
       28 CAPTURE                          UPVAL U0
       29 CAPTURE                          VAL R0
       30 NAMECALL                         R5 R5 K3 ["Connect"]
       32 CALL                             R5 2 1
       33 GETTABLEKS                       R6 R1 K8 ["MouseButton1Click"]
       35 NEWCLOSURE                       R8 P3
       36 CAPTURE                          UPVAL U0
       37 CAPTURE                          UPVAL U1
       38 CAPTURE                          VAL R0
       39 NAMECALL                         R6 R6 K3 ["Connect"]
       41 CALL                             R6 2 1
       42 GETUPVAL                         R7 0
       43 LOADK                            R9 K9 ["Selected"]
       44 NAMECALL                         R7 R7 K7 ["GetPropertyChangedSignal"]
       46 CALL                             R7 2 1
       47 NEWCLOSURE                       R9 P4
       48 CAPTURE                          VAL R2
       49 CAPTURE                          UPVAL U0
       50 CAPTURE                          VAL R0
       51 NAMECALL                         R7 R7 K3 ["Connect"]
       53 CALL                             R7 2 1
       54 LOADK                            R10 K10 ["Resolved"]
       55 NAMECALL                         R8 R0 K7 ["GetPropertyChangedSignal"]
       57 CALL                             R8 2 1
       58 NEWCLOSURE                       R10 P5
       59 CAPTURE                          VAL R0
       60 CAPTURE                          VAL R1
       61 NAMECALL                         R8 R8 K3 ["Connect"]
       63 CALL                             R8 2 1
       64 LOADK                            R11 K11 ["ReplyCount"]
       65 NAMECALL                         R9 R0 K7 ["GetPropertyChangedSignal"]
       67 CALL                             R9 2 1
       68 NEWCLOSURE                       R11 P6
       69 CAPTURE                          UPVAL U2
       70 CAPTURE                          VAL R0
       71 CAPTURE                          VAL R1
       72 NAMECALL                         R9 R9 K3 ["Connect"]
       74 CALL                             R9 2 1
       75 GETTABLEKS                       R10 R0 K12 ["Destroying"]
       77 DUPCLOSURE                       R12 K13 [PROTO_7]
       78 NAMECALL                         R10 R10 K14 ["Once"]
       80 CALL                             R10 2 0
       81 GETTABLEKS                       R10 R1 K12 ["Destroying"]
       83 NEWCLOSURE                       R12 P8
       84 CAPTURE                          VAL R7
       85 CAPTURE                          VAL R5
       86 CAPTURE                          VAL R3
       87 CAPTURE                          VAL R4
       88 CAPTURE                          VAL R6
       89 CAPTURE                          VAL R8
       90 CAPTURE                          VAL R9
       91 NAMECALL                         R10 R10 K3 ["Connect"]
       93 CALL                             R10 2 0
       94 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["Success"]
        3 JUMPIFNOTEQ                      R2 R3 ; [+5]
        5 GETUPVAL                         R3 1
        6 NAMECALL                         R3 R3 K1 ["Destroy"]
        8 CALL                             R3 1 0
        9 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R2 R0 K0 ["Adornee"]
        2 JUMPIFNOT                        R2 ; [+2]
        3 GETTABLEKS                       R2 R0 K1 ["AdorneeOffset"]
        5 FASTCALL2K                       ASSERT R2 K2 ; [+4]
        7 LOADK                            R3 K2 ["Billboards are only created for top-level annotations."]
        8 GETIMPORT                        R1 K4 [assert]
       10 CALL                             R1 2 0
       11 GETIMPORT                        R1 K6 [game]
       13 LOADK                            R3 K7 ["CoreGui"]
       14 NAMECALL                         R1 R1 K8 ["GetService"]
       16 CALL                             R1 2 1
       17 LOADK                            R3 K9 ["PlaceAnnotations"]
       18 NAMECALL                         R1 R1 K10 ["FindFirstChild"]
       20 CALL                             R1 2 1
       21 JUMPIFNOT                        R1 ; [+8]
       22 NAMECALL                         R4 R0 K11 ["GetStringUniqueId"]
       24 CALL                             R4 1 1
       25 LOADB                            R5 1
       26 NAMECALL                         R2 R1 K10 ["FindFirstChild"]
       28 CALL                             R2 3 1
       29 JUMPIFNOT                        R2 ; [+3]
       30 LOADNIL                          R2
       31 LOADNIL                          R3
       32 RETURN                           R2 2
       33 GETTABLEKS                       R3 R0 K12 ["ReplyCount"]
       35 JUMPIFEQKN                       R3 K13 [0] ; [+2]
       37 LOADB                            R2 0 +1
       38 LOADB                            R2 1
       39 GETIMPORT                        R3 K16 [Instance.new]
       41 LOADK                            R4 K17 ["BillboardGui"]
       42 CALL                             R3 1 1
       43 NAMECALL                         R4 R0 K11 ["GetStringUniqueId"]
       45 CALL                             R4 1 1
       46 SETTABLEKS                       R4 R3 K18 ["Name"]
       48 GETTABLEKS                       R4 R0 K0 ["Adornee"]
       50 SETTABLEKS                       R4 R3 K0 ["Adornee"]
       52 GETTABLEKS                       R4 R0 K1 ["AdorneeOffset"]
       54 SETTABLEKS                       R4 R3 K19 ["StudsOffsetWorldSpace"]
       56 LOADB                            R4 1
       57 SETTABLEKS                       R4 R3 K20 ["AlwaysOnTop"]
       59 JUMPIFNOT                        R2 ; [+8]
       60 GETIMPORT                        R4 K22 [UDim2.new]
       62 LOADN                            R5 2
       63 GETUPVAL                         R6 0
       64 LOADN                            R7 2
       65 GETUPVAL                         R8 0
       66 CALL                             R4 4 1
       67 JUMP                             ; [+8]
       68 GETIMPORT                        R4 K22 [UDim2.new]
       70 LOADN                            R5 3
       71 GETUPVAL                         R7 0
       72 MULK                             R6 R7 K23 [1.5]
       73 LOADN                            R7 2
       74 GETUPVAL                         R8 0
       75 CALL                             R4 4 1
       76 SETTABLEKS                       R4 R3 K24 ["Size"]
       78 GETIMPORT                        R4 K26 [Vector2.new]
       80 LOADK                            R5 K27 [0.5]
       81 LOADK                            R6 K27 [0.5]
       82 CALL                             R4 2 1
       83 SETTABLEKS                       R4 R3 K28 ["SizeOffset"]
       85 LOADB                            R4 1
       86 SETTABLEKS                       R4 R3 K29 ["Active"]
       88 SETTABLEKS                       R1 R3 K30 ["Parent"]
       90 LOADK                            R6 K31 ["IsDraft"]
       91 NAMECALL                         R4 R0 K32 ["GetAttribute"]
       93 CALL                             R4 2 1
       94 JUMPIFNOT                        R4 ; [+20]
       95 LOADK                            R4 K33 ["Draft"]
       96 SETTABLEKS                       R4 R3 K18 ["Name"]
       98 LOADB                            R4 1
       99 SETTABLEKS                       R4 R3 K34 ["Enabled"]
      101 LOADK                            R6 K31 ["IsDraft"]
      102 LOADB                            R7 1
      103 NAMECALL                         R4 R3 K35 ["SetAttribute"]
      105 CALL                             R4 3 0
      106 GETTABLEKS                       R4 R0 K36 ["RequestCompleted"]
      108 NEWCLOSURE                       R6 P0
      109 CAPTURE                          UPVAL U1
      110 CAPTURE                          VAL R3
      111 NAMECALL                         R4 R4 K37 ["Once"]
      113 CALL                             R4 2 0
      114 JUMP                             ; [+5]
      115 GETUPVAL                         R4 2
      116 GETTABLEKS                       R4 R4 K38 ["AnnotationsVisible"]
      118 SETTABLEKS                       R4 R3 K34 ["Enabled"]
      120 GETTABLEKS                       R4 R0 K39 ["Destroying"]
      122 NEWCLOSURE                       R6 P1
      123 CAPTURE                          VAL R3
      124 NAMECALL                         R4 R4 K40 ["Connect"]
      126 CALL                             R4 2 0
      127 GETIMPORT                        R4 K16 [Instance.new]
      129 LOADK                            R5 K41 ["ImageButton"]
      130 MOVE                             R6 R3
      131 CALL                             R4 2 1
      132 LOADK                            R5 K42 ["Indicator"]
      133 SETTABLEKS                       R5 R4 K18 ["Name"]
      135 JUMPIFNOT                        R2 ; [+2]
      136 LOADK                            R5 K43 ["rbxasset://textures/PlaceAnnotations/AnnotationSingle.png"]
      137 JUMP                             ; [+1]
      138 LOADK                            R5 K44 ["rbxasset://textures/PlaceAnnotations/AnnotationMulti.png"]
      139 SETTABLEKS                       R5 R4 K45 ["Image"]
      141 LOADN                            R5 0
      142 SETTABLEKS                       R5 R4 K46 ["BorderSizePixel"]
      144 LOADN                            R5 1
      145 SETTABLEKS                       R5 R4 K47 ["BackgroundTransparency"]
      147 GETIMPORT                        R5 K49 [UDim2.fromScale]
      149 LOADN                            R6 1
      150 LOADN                            R7 1
      151 CALL                             R5 2 1
      152 SETTABLEKS                       R5 R4 K24 ["Size"]
      154 GETIMPORT                        R5 K26 [Vector2.new]
      156 LOADN                            R6 0
      157 LOADN                            R7 1
      158 CALL                             R5 2 1
      159 SETTABLEKS                       R5 R4 K50 ["AnchorPoint"]
      161 GETIMPORT                        R5 K49 [UDim2.fromScale]
      163 LOADN                            R6 0
      164 LOADN                            R7 1
      165 CALL                             R5 2 1
      166 SETTABLEKS                       R5 R4 K51 ["Position"]
      168 GETIMPORT                        R5 K16 [Instance.new]
      170 LOADK                            R6 K52 ["UISizeConstraint"]
      171 MOVE                             R7 R4
      172 CALL                             R5 2 1
      173 JUMPIFNOT                        R2 ; [+15]
      174 GETIMPORT                        R6 K26 [Vector2.new]
      176 GETUPVAL                         R7 3
      177 GETUPVAL                         R8 3
      178 CALL                             R6 2 1
      179 SETTABLEKS                       R6 R5 K53 ["MaxSize"]
      181 GETIMPORT                        R6 K26 [Vector2.new]
      183 GETUPVAL                         R7 0
      184 GETUPVAL                         R8 0
      185 CALL                             R6 2 1
      186 SETTABLEKS                       R6 R5 K54 ["MinSize"]
      188 JUMP                             ; [+16]
      189 GETIMPORT                        R6 K26 [Vector2.new]
      191 GETUPVAL                         R8 3
      192 MULK                             R7 R8 K23 [1.5]
      193 GETUPVAL                         R8 3
      194 CALL                             R6 2 1
      195 SETTABLEKS                       R6 R5 K53 ["MaxSize"]
      197 GETIMPORT                        R6 K26 [Vector2.new]
      199 GETUPVAL                         R8 0
      200 MULK                             R7 R8 K23 [1.5]
      201 GETUPVAL                         R8 0
      202 CALL                             R6 2 1
      203 SETTABLEKS                       R6 R5 K54 ["MinSize"]
      205 GETIMPORT                        R6 K16 [Instance.new]
      207 LOADK                            R7 K55 ["ImageLabel"]
      208 MOVE                             R8 R4
      209 CALL                             R6 2 1
      210 LOADK                            R7 K56 ["Highlight"]
      211 SETTABLEKS                       R7 R6 K18 ["Name"]
      213 JUMPIFNOT                        R2 ; [+2]
      214 LOADK                            R7 K57 ["rbxasset://textures/PlaceAnnotations/AnnotationSingleHighlight.png"]
      215 JUMP                             ; [+1]
      216 LOADK                            R7 K58 ["rbxasset://textures/PlaceAnnotations/AnnotationMultiHighlight.png"]
      217 SETTABLEKS                       R7 R6 K45 ["Image"]
      219 LOADN                            R7 0
      220 SETTABLEKS                       R7 R6 K46 ["BorderSizePixel"]
      222 LOADN                            R7 1
      223 SETTABLEKS                       R7 R6 K47 ["BackgroundTransparency"]
      225 GETIMPORT                        R7 K49 [UDim2.fromScale]
      227 LOADN                            R8 1
      228 LOADN                            R9 1
      229 CALL                             R7 2 1
      230 SETTABLEKS                       R7 R6 K24 ["Size"]
      232 GETIMPORT                        R7 K61 [Color3.fromHex]
      234 LOADK                            R8 K62 ["#2BB1FF"]
      235 CALL                             R7 1 1
      236 SETTABLEKS                       R7 R6 K63 ["ImageColor3"]
      238 LOADB                            R7 0
      239 SETTABLEKS                       R7 R6 K64 ["Visible"]
      241 GETUPVAL                         R7 4
      242 MOVE                             R8 R0
      243 CALL                             R7 1 1
      244 SETTABLEKS                       R4 R7 K30 ["Parent"]
      246 GETTABLEKS                       R8 R0 K12 ["ReplyCount"]
      248 LOADN                            R9 0
      249 JUMPIFNOTLT                      R9 R8 ; [+6]
      251 GETUPVAL                         R8 5
      252 MOVE                             R9 R0
      253 CALL                             R8 1 1
      254 SETTABLEKS                       R4 R8 K30 ["Parent"]
      256 GETUPVAL                         R8 6
      257 MOVE                             R9 R0
      258 MOVE                             R10 R4
      259 CALL                             R8 2 0
      260 MOVE                             R8 R4
      261 MOVE                             R9 R6
      262 RETURN                           R8 2

PROTO_13:
        0 GETTABLEKS                       R2 R0 K0 ["ReplyCount"]
        2 JUMPIFEQKN                       R2 K1 [0] ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 GETIMPORT                        R2 K4 [Instance.new]
        8 LOADK                            R3 K5 ["ImageLabel"]
        9 CALL                             R2 1 1
       10 LOADK                            R3 K6 ["Avatar"]
       11 SETTABLEKS                       R3 R2 K7 ["Name"]
       13 LOADK                            R3 K8 ["rbxthumb://type=AvatarHeadShot&id=%*&filters=circular&w=150&h=150"]
       14 GETTABLEKS                       R5 R0 K9 ["AuthorId"]
       16 NAMECALL                         R3 R3 K10 ["format"]
       18 CALL                             R3 2 1
       19 SETTABLEKS                       R3 R2 K11 ["Image"]
       21 LOADN                            R3 0
       22 SETTABLEKS                       R3 R2 K12 ["BorderSizePixel"]
       24 LOADN                            R3 0
       25 SETTABLEKS                       R3 R2 K13 ["BackgroundTransparency"]
       27 GETIMPORT                        R3 K16 [Color3.fromHex]
       29 LOADK                            R4 K17 ["#989898"]
       30 CALL                             R3 1 1
       31 SETTABLEKS                       R3 R2 K18 ["BackgroundColor3"]
       33 JUMPIFNOT                        R1 ; [+6]
       34 GETIMPORT                        R3 K21 [UDim2.fromScale]
       36 LOADK                            R4 K22 [0.75]
       37 LOADK                            R5 K22 [0.75]
       38 CALL                             R3 2 1
       39 JUMP                             ; [+5]
       40 GETIMPORT                        R3 K21 [UDim2.fromScale]
       42 LOADK                            R4 K23 [0.5]
       43 LOADK                            R5 K22 [0.75]
       44 CALL                             R3 2 1
       45 SETTABLEKS                       R3 R2 K24 ["Size"]
       47 JUMPIFNOT                        R1 ; [+6]
       48 GETIMPORT                        R3 K21 [UDim2.fromScale]
       50 LOADK                            R4 K23 [0.5]
       51 LOADK                            R5 K23 [0.5]
       52 CALL                             R3 2 1
       53 JUMP                             ; [+5]
       54 GETIMPORT                        R3 K21 [UDim2.fromScale]
       56 LOADK                            R4 K25 [0.3333333333333333]
       57 LOADK                            R5 K23 [0.5]
       58 CALL                             R3 2 1
       59 SETTABLEKS                       R3 R2 K26 ["Position"]
       61 GETIMPORT                        R3 K28 [Vector2.new]
       63 LOADK                            R4 K23 [0.5]
       64 LOADK                            R5 K23 [0.5]
       65 CALL                             R3 2 1
       66 SETTABLEKS                       R3 R2 K29 ["AnchorPoint"]
       68 GETIMPORT                        R3 K4 [Instance.new]
       70 LOADK                            R4 K30 ["UICorner"]
       71 MOVE                             R5 R2
       72 CALL                             R3 2 1
       73 GETIMPORT                        R4 K32 [UDim.new]
       75 LOADN                            R5 1
       76 LOADN                            R6 0
       77 CALL                             R4 2 1
       78 SETTABLEKS                       R4 R3 K33 ["CornerRadius"]
       80 RETURN                           R2 1

PROTO_14:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["TextLabel"]
        3 CALL                             R1 1 1
        4 LOADK                            R2 K4 ["ReplyCount"]
        5 SETTABLEKS                       R2 R1 K5 ["Name"]
        7 LOADK                            R2 K6 [""]
        8 SETTABLEKS                       R2 R1 K7 ["Text"]
       10 LOADN                            R2 0
       11 SETTABLEKS                       R2 R1 K8 ["BackgroundTransparency"]
       13 GETIMPORT                        R2 K11 [Color3.fromRGB]
       15 LOADN                            R3 255
       16 LOADN                            R4 255
       17 LOADN                            R5 255
       18 CALL                             R2 3 1
       19 SETTABLEKS                       R2 R1 K12 ["BackgroundColor3"]
       21 GETIMPORT                        R2 K15 [UDim2.fromScale]
       23 LOADK                            R3 K16 [0.53]
       24 LOADK                            R4 K17 [0.8]
       25 CALL                             R2 2 1
       26 SETTABLEKS                       R2 R1 K18 ["Size"]
       28 GETIMPORT                        R2 K15 [UDim2.fromScale]
       30 LOADK                            R3 K19 [0.7]
       31 LOADK                            R4 K20 [0.5]
       32 CALL                             R2 2 1
       33 SETTABLEKS                       R2 R1 K21 ["Position"]
       35 GETIMPORT                        R2 K23 [Vector2.new]
       37 LOADK                            R3 K20 [0.5]
       38 LOADK                            R4 K20 [0.5]
       39 CALL                             R2 2 1
       40 SETTABLEKS                       R2 R1 K24 ["AnchorPoint"]
       42 GETIMPORT                        R2 K28 [Enum.TextXAlignment.Center]
       44 SETTABLEKS                       R2 R1 K26 ["TextXAlignment"]
       46 GETIMPORT                        R2 K30 [Enum.TextYAlignment.Center]
       48 SETTABLEKS                       R2 R1 K29 ["TextYAlignment"]
       50 GETIMPORT                        R2 K2 [Instance.new]
       52 LOADK                            R3 K31 ["UICorner"]
       53 MOVE                             R4 R1
       54 CALL                             R2 2 1
       55 GETIMPORT                        R3 K33 [UDim.new]
       57 LOADN                            R4 1
       58 LOADN                            R5 0
       59 CALL                             R3 2 1
       60 SETTABLEKS                       R3 R2 K34 ["CornerRadius"]
       62 GETIMPORT                        R3 K2 [Instance.new]
       64 LOADK                            R4 K3 ["TextLabel"]
       65 MOVE                             R5 R1
       66 CALL                             R3 2 1
       67 LOADK                            R4 K35 ["ReplyCountInner"]
       68 SETTABLEKS                       R4 R3 K5 ["Name"]
       70 LOADK                            R4 K6 [""]
       71 SETTABLEKS                       R4 R3 K7 ["Text"]
       73 GETIMPORT                        R4 K37 [Color3.fromHex]
       75 LOADK                            R5 K38 ["#008BDB"]
       76 CALL                             R4 1 1
       77 SETTABLEKS                       R4 R3 K12 ["BackgroundColor3"]
       79 GETIMPORT                        R4 K15 [UDim2.fromScale]
       81 LOADK                            R5 K39 [0.85]
       82 LOADK                            R6 K39 [0.85]
       83 CALL                             R4 2 1
       84 SETTABLEKS                       R4 R3 K18 ["Size"]
       86 GETIMPORT                        R4 K23 [Vector2.new]
       88 LOADK                            R5 K20 [0.5]
       89 LOADK                            R6 K20 [0.5]
       90 CALL                             R4 2 1
       91 SETTABLEKS                       R4 R3 K24 ["AnchorPoint"]
       93 GETIMPORT                        R4 K15 [UDim2.fromScale]
       95 LOADK                            R5 K20 [0.5]
       96 LOADK                            R6 K20 [0.5]
       97 CALL                             R4 2 1
       98 SETTABLEKS                       R4 R3 K21 ["Position"]
      100 GETIMPORT                        R4 K2 [Instance.new]
      102 LOADK                            R5 K3 ["TextLabel"]
      103 MOVE                             R6 R3
      104 CALL                             R4 2 1
      105 LOADK                            R5 K40 ["ReplyCountText"]
      106 SETTABLEKS                       R5 R4 K5 ["Name"]
      108 LOADN                            R5 1
      109 SETTABLEKS                       R5 R4 K8 ["BackgroundTransparency"]
      111 LOADK                            R5 K41 ["+%*"]
      112 GETTABLEKS                       R8 R0 K4 ["ReplyCount"]
      114 FASTCALL1                        TOSTRING R8 ; [+2]
      115 GETIMPORT                        R7 K43 [tostring]
      117 CALL                             R7 1 1
      118 NAMECALL                         R5 R5 K44 ["format"]
      120 CALL                             R5 2 1
      121 SETTABLEKS                       R5 R4 K7 ["Text"]
      123 GETIMPORT                        R5 K11 [Color3.fromRGB]
      125 LOADN                            R6 255
      126 LOADN                            R7 255
      127 LOADN                            R8 255
      128 CALL                             R5 3 1
      129 SETTABLEKS                       R5 R4 K45 ["TextColor3"]
      131 GETIMPORT                        R5 K48 [Enum.Font.SourceSansBold]
      133 SETTABLEKS                       R5 R4 K46 ["Font"]
      135 LOADB                            R5 1
      136 SETTABLEKS                       R5 R4 K49 ["TextScaled"]
      138 GETIMPORT                        R5 K23 [Vector2.new]
      140 LOADK                            R6 K20 [0.5]
      141 LOADK                            R7 K20 [0.5]
      142 CALL                             R5 2 1
      143 SETTABLEKS                       R5 R4 K24 ["AnchorPoint"]
      145 GETIMPORT                        R5 K15 [UDim2.fromScale]
      147 LOADK                            R6 K20 [0.5]
      148 LOADK                            R7 K20 [0.5]
      149 CALL                             R5 2 1
      150 SETTABLEKS                       R5 R4 K21 ["Position"]
      152 GETIMPORT                        R5 K15 [UDim2.fromScale]
      154 LOADK                            R6 K50 [0.6]
      155 LOADK                            R7 K50 [0.6]
      156 CALL                             R5 2 1
      157 SETTABLEKS                       R5 R4 K18 ["Size"]
      159 GETIMPORT                        R5 K2 [Instance.new]
      161 LOADK                            R6 K31 ["UICorner"]
      162 MOVE                             R7 R3
      163 CALL                             R5 2 1
      164 MOVE                             R2 R5
      165 GETIMPORT                        R5 K33 [UDim.new]
      167 LOADN                            R6 1
      168 LOADN                            R7 0
      169 CALL                             R5 2 1
      170 SETTABLEKS                       R5 R2 K34 ["CornerRadius"]
      172 RETURN                           R1 1

PROTO_15:
        0 LOADK                            R5 K0 ["ReplyCount"]
        1 LOADB                            R6 1
        2 NAMECALL                         R3 R1 K1 ["FindFirstChild"]
        4 CALL                             R3 3 1
        5 JUMPIFEQKNIL                     R3 ; [+2]
        7 LOADB                            R2 0 +1
        8 LOADB                            R2 1
        9 GETTABLEKS                       R3 R0 K0 ["ReplyCount"]
       11 JUMPIFNOTEQKN                    R3 K2 [0] ; [+68]
       13 JUMPIF                           R2 ; [+66]
       14 GETTABLEKS                       R3 R1 K3 ["Parent"]
       16 GETIMPORT                        R4 K6 [UDim2.new]
       18 LOADN                            R5 2
       19 GETUPVAL                         R6 0
       20 LOADN                            R7 2
       21 GETUPVAL                         R8 0
       22 CALL                             R4 4 1
       23 SETTABLEKS                       R4 R3 K7 ["Size"]
       25 LOADK                            R3 K8 ["rbxasset://textures/PlaceAnnotations/AnnotationSingle.png"]
       26 SETTABLEKS                       R3 R1 K9 ["Image"]
       28 LOADK                            R5 K10 ["UISizeConstraint"]
       29 NAMECALL                         R3 R1 K11 ["FindFirstChildWhichIsA"]
       31 CALL                             R3 2 1
       32 GETIMPORT                        R4 K13 [Vector2.new]
       34 GETUPVAL                         R5 1
       35 GETUPVAL                         R6 1
       36 CALL                             R4 2 1
       37 SETTABLEKS                       R4 R3 K14 ["MaxSize"]
       39 GETIMPORT                        R4 K13 [Vector2.new]
       41 GETUPVAL                         R5 0
       42 GETUPVAL                         R6 0
       43 CALL                             R4 2 1
       44 SETTABLEKS                       R4 R3 K15 ["MinSize"]
       46 LOADK                            R6 K16 ["Highlight"]
       47 NAMECALL                         R4 R1 K1 ["FindFirstChild"]
       49 CALL                             R4 2 1
       50 LOADK                            R5 K17 ["rbxasset://textures/PlaceAnnotations/AnnotationSingleHighlight.png"]
       51 SETTABLEKS                       R5 R4 K9 ["Image"]
       53 LOADK                            R7 K18 ["Avatar"]
       54 NAMECALL                         R5 R1 K1 ["FindFirstChild"]
       56 CALL                             R5 2 1
       57 GETIMPORT                        R6 K20 [UDim2.fromScale]
       59 LOADK                            R7 K21 [0.5]
       60 LOADK                            R8 K21 [0.5]
       61 CALL                             R6 2 1
       62 SETTABLEKS                       R6 R5 K22 ["Position"]
       64 GETIMPORT                        R6 K20 [UDim2.fromScale]
       66 LOADK                            R7 K23 [0.75]
       67 LOADK                            R8 K23 [0.75]
       68 CALL                             R6 2 1
       69 SETTABLEKS                       R6 R5 K7 ["Size"]
       71 LOADK                            R8 K0 ["ReplyCount"]
       72 LOADB                            R9 1
       73 NAMECALL                         R6 R1 K1 ["FindFirstChild"]
       75 CALL                             R6 3 1
       76 NAMECALL                         R6 R6 K24 ["Destroy"]
       78 CALL                             R6 1 0
       79 RETURN                           R0 0
       80 GETTABLEKS                       R3 R0 K0 ["ReplyCount"]
       82 LOADN                            R4 0
       83 JUMPIFNOTLT                      R4 R3 ; [+70]
       85 JUMPIFNOT                        R2 ; [+68]
       86 GETTABLEKS                       R3 R1 K3 ["Parent"]
       88 GETIMPORT                        R4 K6 [UDim2.new]
       90 LOADN                            R5 3
       91 GETUPVAL                         R7 0
       92 MULK                             R6 R7 K25 [1.5]
       93 LOADN                            R7 2
       94 GETUPVAL                         R8 0
       95 CALL                             R4 4 1
       96 SETTABLEKS                       R4 R3 K7 ["Size"]
       98 LOADK                            R3 K26 ["rbxasset://textures/PlaceAnnotations/AnnotationMulti.png"]
       99 SETTABLEKS                       R3 R1 K9 ["Image"]
      101 LOADK                            R5 K16 ["Highlight"]
      102 NAMECALL                         R3 R1 K1 ["FindFirstChild"]
      104 CALL                             R3 2 1
      105 LOADK                            R4 K27 ["rbxasset://textures/PlaceAnnotations/AnnotationMultiHighlight.png"]
      106 SETTABLEKS                       R4 R3 K9 ["Image"]
      108 LOADK                            R6 K10 ["UISizeConstraint"]
      109 NAMECALL                         R4 R1 K11 ["FindFirstChildWhichIsA"]
      111 CALL                             R4 2 1
      112 GETIMPORT                        R5 K13 [Vector2.new]
      114 LOADK                            R7 K25 [1.5]
      115 GETUPVAL                         R8 1
      116 MUL                              R6 R7 R8
      117 GETUPVAL                         R7 1
      118 CALL                             R5 2 1
      119 SETTABLEKS                       R5 R4 K14 ["MaxSize"]
      121 GETIMPORT                        R5 K13 [Vector2.new]
      123 LOADK                            R7 K25 [1.5]
      124 GETUPVAL                         R8 0
      125 MUL                              R6 R7 R8
      126 GETUPVAL                         R7 0
      127 CALL                             R5 2 1
      128 SETTABLEKS                       R5 R4 K15 ["MinSize"]
      130 LOADK                            R7 K18 ["Avatar"]
      131 NAMECALL                         R5 R1 K1 ["FindFirstChild"]
      133 CALL                             R5 2 1
      134 GETIMPORT                        R6 K20 [UDim2.fromScale]
      136 LOADK                            R7 K28 [0.3333333333333333]
      137 LOADK                            R8 K21 [0.5]
      138 CALL                             R6 2 1
      139 SETTABLEKS                       R6 R5 K22 ["Position"]
      141 GETIMPORT                        R6 K20 [UDim2.fromScale]
      143 LOADK                            R7 K21 [0.5]
      144 LOADK                            R8 K23 [0.75]
      145 CALL                             R6 2 1
      146 SETTABLEKS                       R6 R5 K7 ["Size"]
      148 GETUPVAL                         R6 2
      149 MOVE                             R7 R0
      150 CALL                             R6 1 1
      151 SETTABLEKS                       R1 R6 K3 ["Parent"]
      153 RETURN                           R0 0
      154 GETTABLEKS                       R3 R0 K0 ["ReplyCount"]
      156 LOADN                            R4 0
      157 JUMPIFNOTLT                      R4 R3 ; [+18]
      159 LOADK                            R5 K29 ["ReplyCountText"]
      160 LOADB                            R6 1
      161 NAMECALL                         R3 R1 K1 ["FindFirstChild"]
      163 CALL                             R3 3 1
      164 LOADK                            R4 K30 ["+%*"]
      165 GETTABLEKS                       R7 R0 K0 ["ReplyCount"]
      167 FASTCALL1                        TOSTRING R7 ; [+2]
      168 GETIMPORT                        R6 K32 [tostring]
      170 CALL                             R6 1 1
      171 NAMECALL                         R4 R4 K33 ["format"]
      173 CALL                             R4 2 1
      174 SETTABLEKS                       R4 R3 K34 ["Text"]
      176 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["PlaceAnnotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Bin"]
       18 GETTABLEKS                       R3 R3 K9 ["Common"]
       20 GETTABLEKS                       R3 R3 K10 ["defineLuaFlags"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Enums"]
       29 GETTABLEKS                       R4 R4 K12 ["AnnotationEditingMode"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Src"]
       36 GETTABLEKS                       R5 R5 K11 ["Enums"]
       38 GETTABLEKS                       R5 R5 K13 ["AnnotationRequestStatus"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K15 [game]
       43 LOADK                            R7 K16 ["AnnotationsService"]
       44 NAMECALL                         R5 R5 K17 ["GetService"]
       46 CALL                             R5 2 1
       47 GETTABLEKS                       R6 R2 K18 ["fintAnnotationsPointerMaxSize"]
       49 GETTABLEKS                       R7 R2 K19 ["fintAnnotationsPointerMinSize"]
       51 LOADNIL                          R8
       52 LOADNIL                          R9
       53 LOADNIL                          R10
       54 NEWCLOSURE                       R11 P0
       55 CAPTURE                          VAL R5
       56 CAPTURE                          VAL R3
       57 CAPTURE                          REF R10
       58 NEWCLOSURE                       R12 P1
       59 CAPTURE                          VAL R7
       60 CAPTURE                          VAL R4
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R6
       63 CAPTURE                          REF R8
       64 CAPTURE                          REF R9
       65 CAPTURE                          VAL R11
       66 DUPCLOSURE                       R8 K20 [PROTO_13]
       67 DUPCLOSURE                       R9 K21 [PROTO_14]
       68 NEWCLOSURE                       R10 P4
       69 CAPTURE                          VAL R7
       70 CAPTURE                          VAL R6
       71 CAPTURE                          REF R9
       72 CLOSEUPVALS                      R8
       73 RETURN                           R12 1
