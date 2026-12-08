PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R0
        2 NAMECALL                         R3 R3 K0 ["GetAnimationNodeDefinition"]
        4 CALL                             R3 2 1
        5 GETUPVAL                         R4 1
        6 MOVE                             R5 R0
        7 MOVE                             R6 R3
        8 CALL                             R4 2 1
        9 MOVE                             R3 R4
       10 GETTABLEKS                       R4 R3 K1 ["Group"]
       12 GETIMPORT                        R7 K4 [table.find]
       14 GETUPVAL                         R8 2
       15 MOVE                             R9 R4
       16 CALL                             R7 2 1
       17 JUMPIFNOTEQKNIL                  R7 ; [+2]
       19 LOADB                            R6 0 +1
       20 LOADB                            R6 1
       21 LOADK                            R7 K5 ["Unknown group: %*"]
       22 MOVE                             R9 R4
       23 NAMECALL                         R7 R7 K6 ["format"]
       25 CALL                             R7 2 1
       26 FASTCALL2                        ASSERT R6 R7 ; [+3]
       28 GETIMPORT                        R5 K8 [assert]
       30 CALL                             R5 2 0
       31 GETUPVAL                         R6 3
       32 GETTABLE                         R5 R6 R4
       33 JUMPIFNOTEQKNIL                  R5 ; [+5]
       35 GETUPVAL                         R5 3
       36 NEWTABLE                         R6 0 0
       38 SETTABLE                         R6 R5 R4
       39 DUPTABLE                         R5 K13 [{"id", "definition", "displayName", "render"}]
       40 FASTCALL1                        TOSTRING R0 ; [+3]
       41 MOVE                             R7 R0
       42 GETIMPORT                        R6 K15 [tostring]
       44 CALL                             R6 1 1
       45 SETTABLEKS                       R6 R5 K9 ["id"]
       47 SETTABLEKS                       R3 R5 K10 ["definition"]
       49 MOVE                             R6 R2
       50 JUMPIF                           R6 ; [+6]
       51 GETUPVAL                         R6 4
       52 GETTABLEKS                       R6 R6 K16 ["formatName"]
       54 GETTABLEKS                       R7 R0 K17 ["Name"]
       56 CALL                             R6 1 1
       57 SETTABLEKS                       R6 R5 K11 ["displayName"]
       59 NEWCLOSURE                       R6 P0
       60 CAPTURE                          UPVAL U5
       61 CAPTURE                          VAL R1
       62 SETTABLEKS                       R6 R5 K12 ["render"]
       64 GETUPVAL                         R8 3
       65 GETTABLE                         R7 R8 R4
       66 FASTCALL2                        TABLE_INSERT R7 R5 ; [+4]
       68 MOVE                             R8 R5
       69 GETIMPORT                        R6 K19 [table.insert]
       71 CALL                             R6 2 0
       72 RETURN                           R5 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["CompositorNode"]
        6 MOVE                             R3 R0
        7 CALL                             R1 2 -1
        8 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["set"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETTABLEKS                       R2 R2 K1 ["getAssetNameAsync"]
        7 GETUPVAL                         R3 1
        8 CALL                             R2 1 -1
        9 CALL                             R0 -1 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R2 R1 K0 ["AnimationId"]
        5 FASTCALL1                        TYPEOF R2 ; [+3]
        6 MOVE                             R4 R2
        7 GETIMPORT                        R3 K2 [typeof]
        9 CALL                             R3 1 1
       10 JUMPIFEQKS                       R3 K3 ["number"] ; [+10]
       12 FASTCALL1                        TYPEOF R2 ; [+3]
       13 MOVE                             R4 R2
       14 GETIMPORT                        R3 K2 [typeof]
       16 CALL                             R3 1 1
       17 JUMPIFEQKS                       R3 K4 ["string"] ; [+3]
       19 LOADNIL                          R3
       20 RETURN                           R3 1
       21 GETUPVAL                         R3 1
       22 GETTABLEKS                       R3 R3 K5 ["observe"]
       24 MOVE                             R4 R2
       25 CALL                             R3 1 1
       26 MOVE                             R4 R0
       27 CALL                             R3 1 1
       28 JUMPIFNOTEQKNIL                  R3 ; [+8]
       30 GETIMPORT                        R4 K8 [task.defer]
       32 NEWCLOSURE                       R5 P0
       33 CAPTURE                          UPVAL U1
       34 CAPTURE                          VAL R2
       35 CAPTURE                          UPVAL U2
       36 CALL                             R4 1 0
       37 RETURN                           R3 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createComputed"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CALL                             R1 1 -1
        8 RETURN                           R1 -1

PROTO_7:
        0 NEWTABLE                         R0 0 0
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          VAL R0
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 MOVE                             R2 R1
       10 GETIMPORT                        R3 K3 [Enum.AnimationNodeType.AddNode]
       12 GETIMPORT                        R4 K5 [require]
       14 GETUPVAL                         R5 5
       15 GETTABLEKS                       R5 R5 K6 ["Components"]
       17 GETTABLEKS                       R5 R5 K7 ["NodeView"]
       19 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
       21 GETTABLEKS                       R5 R5 K2 ["AddNode"]
       23 CALL                             R4 1 -1
       24 CALL                             R2 -1 0
       25 MOVE                             R2 R1
       26 GETIMPORT                        R3 K10 [Enum.AnimationNodeType.Blend1DNode]
       28 GETIMPORT                        R4 K5 [require]
       30 GETUPVAL                         R5 5
       31 GETTABLEKS                       R5 R5 K6 ["Components"]
       33 GETTABLEKS                       R5 R5 K7 ["NodeView"]
       35 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
       37 GETTABLEKS                       R5 R5 K9 ["Blend1DNode"]
       39 CALL                             R4 1 -1
       40 CALL                             R2 -1 0
       41 MOVE                             R2 R1
       42 GETIMPORT                        R3 K12 [Enum.AnimationNodeType.Blend2DNode]
       44 GETIMPORT                        R4 K5 [require]
       46 GETUPVAL                         R5 5
       47 GETTABLEKS                       R5 R5 K6 ["Components"]
       49 GETTABLEKS                       R5 R5 K7 ["NodeView"]
       51 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
       53 GETTABLEKS                       R5 R5 K11 ["Blend2DNode"]
       55 CALL                             R4 1 -1
       56 CALL                             R2 -1 0
       57 MOVE                             R2 R1
       58 GETIMPORT                        R3 K14 [Enum.AnimationNodeType.GraphOutput]
       60 GETIMPORT                        R4 K5 [require]
       62 GETUPVAL                         R5 5
       63 GETTABLEKS                       R5 R5 K6 ["Components"]
       65 GETTABLEKS                       R5 R5 K7 ["NodeView"]
       67 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
       69 GETTABLEKS                       R5 R5 K13 ["GraphOutput"]
       71 CALL                             R4 1 -1
       72 CALL                             R2 -1 0
       73 MOVE                             R2 R1
       74 GETIMPORT                        R3 K16 [Enum.AnimationNodeType.OverNode]
       76 GETIMPORT                        R4 K5 [require]
       78 GETUPVAL                         R5 5
       79 GETTABLEKS                       R5 R5 K6 ["Components"]
       81 GETTABLEKS                       R5 R5 K7 ["NodeView"]
       83 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
       85 GETTABLEKS                       R5 R5 K15 ["OverNode"]
       87 CALL                             R4 1 -1
       88 CALL                             R2 -1 0
       89 MOVE                             R2 R1
       90 GETIMPORT                        R3 K18 [Enum.AnimationNodeType.PrioritySelectNode]
       92 GETIMPORT                        R4 K5 [require]
       94 GETUPVAL                         R5 5
       95 GETTABLEKS                       R5 R5 K6 ["Components"]
       97 GETTABLEKS                       R5 R5 K7 ["NodeView"]
       99 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
      101 GETTABLEKS                       R5 R5 K17 ["PrioritySelectNode"]
      103 CALL                             R4 1 -1
      104 CALL                             R2 -1 0
      105 MOVE                             R2 R1
      106 GETIMPORT                        R3 K20 [Enum.AnimationNodeType.RandomSequenceNode]
      108 GETIMPORT                        R4 K5 [require]
      110 GETUPVAL                         R5 5
      111 GETTABLEKS                       R5 R5 K6 ["Components"]
      113 GETTABLEKS                       R5 R5 K7 ["NodeView"]
      115 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
      117 GETTABLEKS                       R5 R5 K19 ["RandomSequenceNode"]
      119 CALL                             R4 1 -1
      120 CALL                             R2 -1 0
      121 MOVE                             R2 R1
      122 GETIMPORT                        R3 K22 [Enum.AnimationNodeType.SelectNode]
      124 GETIMPORT                        R4 K5 [require]
      126 GETUPVAL                         R5 5
      127 GETTABLEKS                       R5 R5 K6 ["Components"]
      129 GETTABLEKS                       R5 R5 K7 ["NodeView"]
      131 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
      133 GETTABLEKS                       R5 R5 K21 ["SelectNode"]
      135 CALL                             R4 1 -1
      136 CALL                             R2 -1 0
      137 MOVE                             R2 R1
      138 GETIMPORT                        R3 K24 [Enum.AnimationNodeType.SequenceNode]
      140 GETIMPORT                        R4 K5 [require]
      142 GETUPVAL                         R5 5
      143 GETTABLEKS                       R5 R5 K6 ["Components"]
      145 GETTABLEKS                       R5 R5 K7 ["NodeView"]
      147 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
      149 GETTABLEKS                       R5 R5 K23 ["SequenceNode"]
      151 CALL                             R4 1 -1
      152 CALL                             R2 -1 0
      153 MOVE                             R2 R1
      154 GETIMPORT                        R3 K26 [Enum.AnimationNodeType.SpeedNode]
      156 GETIMPORT                        R4 K5 [require]
      158 GETUPVAL                         R5 5
      159 GETTABLEKS                       R5 R5 K6 ["Components"]
      161 GETTABLEKS                       R5 R5 K7 ["NodeView"]
      163 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
      165 GETTABLEKS                       R5 R5 K25 ["SpeedNode"]
      167 CALL                             R4 1 -1
      168 CALL                             R2 -1 0
      169 MOVE                             R2 R1
      170 GETIMPORT                        R3 K28 [Enum.AnimationNodeType.SubtractNode]
      172 GETIMPORT                        R4 K5 [require]
      174 GETUPVAL                         R5 5
      175 GETTABLEKS                       R5 R5 K6 ["Components"]
      177 GETTABLEKS                       R5 R5 K7 ["NodeView"]
      179 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
      181 GETTABLEKS                       R5 R5 K27 ["SubtractNode"]
      183 CALL                             R4 1 -1
      184 CALL                             R2 -1 0
      185 MOVE                             R2 R1
      186 GETIMPORT                        R3 K30 [Enum.AnimationNodeType.MaskNode]
      188 GETIMPORT                        R4 K5 [require]
      190 GETUPVAL                         R5 5
      191 GETTABLEKS                       R5 R5 K6 ["Components"]
      193 GETTABLEKS                       R5 R5 K7 ["NodeView"]
      195 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
      197 GETTABLEKS                       R5 R5 K29 ["MaskNode"]
      199 CALL                             R4 1 -1
      200 CALL                             R2 -1 0
      201 GETUPVAL                         R2 6
      202 JUMPIFNOT                        R2 ; [+16]
      203 MOVE                             R2 R1
      204 GETIMPORT                        R3 K32 [Enum.AnimationNodeType.OneShotNode]
      206 GETIMPORT                        R4 K5 [require]
      208 GETUPVAL                         R5 5
      209 GETTABLEKS                       R5 R5 K6 ["Components"]
      211 GETTABLEKS                       R5 R5 K7 ["NodeView"]
      213 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
      215 GETTABLEKS                       R5 R5 K31 ["OneShotNode"]
      217 CALL                             R4 1 -1
      218 CALL                             R2 -1 0
      219 GETUPVAL                         R2 7
      220 CALL                             R2 0 1
      221 JUMPIFNOT                        R2 ; [+64]
      222 GETUPVAL                         R2 0
      223 GETIMPORT                        R4 K35 [Enum.AnimationValueNodeType.Expression]
      225 NAMECALL                         R2 R2 K36 ["GetAnimationValueNodeDefinition"]
      227 CALL                             R2 2 1
      228 JUMPIFEQKNIL                     R2 ; [+57]
      230 GETTABLEKS                       R3 R2 K37 ["Group"]
      232 GETIMPORT                        R6 K40 [table.find]
      234 GETUPVAL                         R7 2
      235 MOVE                             R8 R3
      236 CALL                             R6 2 1
      237 JUMPIFNOTEQKNIL                  R6 ; [+2]
      239 LOADB                            R5 0 +1
      240 LOADB                            R5 1
      241 LOADK                            R6 K41 ["Unknown group: %*"]
      242 MOVE                             R8 R3
      243 NAMECALL                         R6 R6 K42 ["format"]
      245 CALL                             R6 2 1
      246 FASTCALL2                        ASSERT R5 R6 ; [+3]
      248 GETIMPORT                        R4 K44 [assert]
      250 CALL                             R4 2 0
      251 GETTABLE                         R4 R0 R3
      252 JUMPIFNOTEQKNIL                  R4 ; [+4]
      254 NEWTABLE                         R4 0 0
      256 SETTABLE                         R4 R0 R3
      257 GETTABLE                         R5 R0 R3
      258 DUPTABLE                         R6 K49 [{"id", "definition", "displayName", "render"}]
      259 GETUPVAL                         R7 8
      260 GETTABLEKS                       R7 R7 K50 ["EXPRESSION_NODE_CLASSNAME"]
      262 SETTABLEKS                       R7 R6 K45 ["id"]
      264 SETTABLEKS                       R2 R6 K46 ["definition"]
      266 GETUPVAL                         R7 3
      267 GETTABLEKS                       R7 R7 K51 ["formatName"]
      269 GETIMPORT                        R8 K35 [Enum.AnimationValueNodeType.Expression]
      271 GETTABLEKS                       R8 R8 K52 ["Name"]
      273 CALL                             R7 1 1
      274 SETTABLEKS                       R7 R6 K47 ["displayName"]
      276 DUPCLOSURE                       R7 K53 [PROTO_2]
      277 CAPTURE                          UPVAL U4
      278 CAPTURE                          UPVAL U9
      279 SETTABLEKS                       R7 R6 K48 ["render"]
      281 FASTCALL2                        TABLE_INSERT R5 R6 ; [+3]
      283 GETIMPORT                        R4 K55 [table.insert]
      285 CALL                             R4 2 0
      286 GETUPVAL                         R2 10
      287 CALL                             R2 0 1
      288 JUMPIFNOT                        R2 ; [+85]
      289 GETIMPORT                        R2 K5 [require]
      291 GETUPVAL                         R3 5
      292 GETTABLEKS                       R3 R3 K6 ["Components"]
      294 GETTABLEKS                       R3 R3 K7 ["NodeView"]
      296 GETTABLEKS                       R3 R3 K8 ["CompositorNodes"]
      298 GETTABLEKS                       R3 R3 K56 ["FeatureMatchNode"]
      300 CALL                             R2 1 1
      301 GETIMPORT                        R3 K57 [Enum.AnimationValueNodeType]
      303 GETTABLEKS                       R3 R3 K58 ["FeatureMatching"]
      305 GETIMPORT                        R4 K5 [require]
      307 GETUPVAL                         R5 5
      308 GETTABLEKS                       R5 R5 K59 ["Contexts"]
      310 GETTABLEKS                       R5 R5 K60 ["NativeGraphContext"]
      312 GETTABLEKS                       R5 R5 K61 ["FeatureMatchNodeUtils"]
      314 CALL                             R4 1 1
      315 GETTABLEKS                       R4 R4 K62 ["nodeDefinition"]
      317 CALL                             R4 0 1
      318 JUMPIFEQKNIL                     R4 ; [+55]
      320 GETTABLEKS                       R5 R4 K37 ["Group"]
      322 GETIMPORT                        R8 K40 [table.find]
      324 GETUPVAL                         R9 2
      325 MOVE                             R10 R5
      326 CALL                             R8 2 1
      327 JUMPIFNOTEQKNIL                  R8 ; [+2]
      329 LOADB                            R7 0 +1
      330 LOADB                            R7 1
      331 LOADK                            R8 K41 ["Unknown group: %*"]
      332 MOVE                             R10 R5
      333 NAMECALL                         R8 R8 K42 ["format"]
      335 CALL                             R8 2 1
      336 FASTCALL2                        ASSERT R7 R8 ; [+3]
      338 GETIMPORT                        R6 K44 [assert]
      340 CALL                             R6 2 0
      341 GETTABLE                         R6 R0 R5
      342 JUMPIFNOTEQKNIL                  R6 ; [+4]
      344 NEWTABLE                         R6 0 0
      346 SETTABLE                         R6 R0 R5
      347 GETTABLE                         R7 R0 R5
      348 DUPTABLE                         R8 K49 [{"id", "definition", "displayName", "render"}]
      349 GETUPVAL                         R9 8
      350 GETTABLEKS                       R9 R9 K63 ["FEATURE_MATCH_NODE_CLASSNAME"]
      352 SETTABLEKS                       R9 R8 K45 ["id"]
      354 SETTABLEKS                       R4 R8 K46 ["definition"]
      356 GETUPVAL                         R9 3
      357 GETTABLEKS                       R9 R9 K51 ["formatName"]
      359 GETTABLEKS                       R10 R3 K52 ["Name"]
      361 CALL                             R9 1 1
      362 SETTABLEKS                       R9 R8 K47 ["displayName"]
      364 NEWCLOSURE                       R9 P2
      365 CAPTURE                          UPVAL U4
      366 CAPTURE                          VAL R2
      367 SETTABLEKS                       R9 R8 K48 ["render"]
      369 FASTCALL2                        TABLE_INSERT R7 R8 ; [+3]
      371 GETIMPORT                        R6 K55 [table.insert]
      373 CALL                             R6 2 0
      374 MOVE                             R2 R1
      375 GETIMPORT                        R3 K65 [Enum.AnimationNodeType.ClipNode]
      377 GETIMPORT                        R4 K5 [require]
      379 GETUPVAL                         R5 5
      380 GETTABLEKS                       R5 R5 K6 ["Components"]
      382 GETTABLEKS                       R5 R5 K7 ["NodeView"]
      384 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
      386 GETTABLEKS                       R5 R5 K64 ["ClipNode"]
      388 CALL                             R4 1 -1
      389 CALL                             R2 -1 1
      390 NEWCLOSURE                       R3 P3
      391 CAPTURE                          UPVAL U11
      392 CAPTURE                          UPVAL U12
      393 CAPTURE                          UPVAL U13
      394 SETTABLEKS                       R3 R2 K66 ["observeDynamicName"]
      396 GETUPVAL                         R3 14
      397 CALL                             R3 0 1
      398 JUMPIFNOT                        R3 ; [+19]
      399 GETUPVAL                         R3 15
      400 JUMPIFNOT                        R3 ; [+17]
      401 MOVE                             R3 R1
      402 GETIMPORT                        R4 K68 [Enum.AnimationNodeType.StateMachineNode]
      404 GETIMPORT                        R5 K5 [require]
      406 GETUPVAL                         R6 5
      407 GETTABLEKS                       R6 R6 K6 ["Components"]
      409 GETTABLEKS                       R6 R6 K7 ["NodeView"]
      411 GETTABLEKS                       R6 R6 K8 ["CompositorNodes"]
      413 GETTABLEKS                       R6 R6 K69 ["PoseStateMachineNode"]
      415 CALL                             R5 1 1
      416 LOADK                            R6 K70 ["State Machine"]
      417 CALL                             R3 3 0
      418 NEWTABLE                         R3 0 0
      420 GETUPVAL                         R4 2
      421 LOADNIL                          R5
      422 LOADNIL                          R6
      423 FORGPREP                         R4
      424 GETTABLE                         R11 R0 R8
      425 JUMPIFNOTEQKNIL                  R11 ; [+2]
      427 LOADB                            R10 0 +1
      428 LOADB                            R10 1
      429 FASTCALL2K                       ASSERT R10 K71 ; [+4]
      431 LOADK                            R11 K71 ["Ordering group with no items"]
      432 GETIMPORT                        R9 K44 [assert]
      434 CALL                             R9 2 0
      435 GETTABLE                         R11 R0 R8
      436 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
      438 MOVE                             R10 R3
      439 GETIMPORT                        R9 K55 [table.insert]
      441 CALL                             R9 2 0
      442 FORGLOOP                         R4 2 ; [-19]
      444 RETURN                           R3 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useContext"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Context"]
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 2
        8 CALL                             R1 0 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K2 ["useMemo"]
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U6
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          UPVAL U7
       19 CAPTURE                          UPVAL U8
       20 CAPTURE                          UPVAL U9
       21 CAPTURE                          UPVAL U10
       22 CAPTURE                          UPVAL U11
       23 CAPTURE                          UPVAL U12
       24 CAPTURE                          UPVAL U13
       25 CAPTURE                          VAL R1
       26 CAPTURE                          VAL R0
       27 CAPTURE                          UPVAL U14
       28 CAPTURE                          UPVAL U15
       29 NEWTABLE                         R4 0 1
       31 GETTABLEKS                       R5 R1 K3 ["observe"]
       33 SETLIST                          R4 R5 1 [1]
       35 CALL                             R2 2 -1
       36 RETURN                           R2 -1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["Type"]
        3 GETTABLE                         R1 R2 R3
        4 JUMPIFEQKNIL                     R1 ; [+8]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["createElement"]
        9 MOVE                             R3 R1
       10 MOVE                             R4 R0
       11 CALL                             R2 2 -1
       12 RETURN                           R2 -1
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R4 R0 K0 ["Type"]
       16 GETTABLE                         R2 R3 R4
       17 JUMPIFEQKNIL                     R2 ; [+59]
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K1 ["createElement"]
       22 GETUPVAL                         R4 3
       23 GETTABLEKS                       R4 R4 K2 ["EnumProperty"]
       25 DUPTABLE                         R5 K14 [{"Label", "Type", "Value", "DefaultValue", "IsParameterized", "IsParameterOverridden", "IsDisabled", "OnChanged", "OnParameterOverrideRevert", "LayoutOrder", "tags", "testId"}]
       26 GETTABLEKS                       R7 R0 K3 ["Label"]
       28 ORK                              R6 R7 K15 [""]
       29 SETTABLEKS                       R6 R5 K3 ["Label"]
       31 SETTABLEKS                       R2 R5 K0 ["Type"]
       33 GETTABLEKS                       R6 R0 K4 ["Value"]
       35 SETTABLEKS                       R6 R5 K4 ["Value"]
       37 GETTABLEKS                       R6 R0 K5 ["DefaultValue"]
       39 SETTABLEKS                       R6 R5 K5 ["DefaultValue"]
       41 GETTABLEKS                       R6 R0 K6 ["IsParameterized"]
       43 SETTABLEKS                       R6 R5 K6 ["IsParameterized"]
       45 GETTABLEKS                       R6 R0 K7 ["IsParameterOverridden"]
       47 SETTABLEKS                       R6 R5 K7 ["IsParameterOverridden"]
       49 GETTABLEKS                       R6 R0 K8 ["IsDisabled"]
       51 SETTABLEKS                       R6 R5 K8 ["IsDisabled"]
       53 GETTABLEKS                       R6 R0 K9 ["OnChanged"]
       55 SETTABLEKS                       R6 R5 K9 ["OnChanged"]
       57 GETTABLEKS                       R6 R0 K10 ["OnParameterOverrideRevert"]
       59 SETTABLEKS                       R6 R5 K10 ["OnParameterOverrideRevert"]
       61 GETTABLEKS                       R6 R0 K11 ["LayoutOrder"]
       63 SETTABLEKS                       R6 R5 K11 ["LayoutOrder"]
       65 GETTABLEKS                       R6 R0 K12 ["tags"]
       67 SETTABLEKS                       R6 R5 K12 ["tags"]
       69 GETTABLEKS                       R6 R0 K13 ["testId"]
       71 SETTABLEKS                       R6 R5 K13 ["testId"]
       73 GETTABLEKS                       R6 R0 K16 ["children"]
       75 CALL                             R3 3 -1
       76 RETURN                           R3 -1
       77 GETTABLEKS                       R3 R0 K0 ["Type"]
       79 JUMPIFNOTEQKS                    R3 K17 ["Trigger"] ; [+61]
       81 GETUPVAL                         R4 4
       82 CALL                             R4 0 1
       83 JUMPIFNOT                        R4 ; [+4]
       84 GETUPVAL                         R3 3
       85 GETTABLEKS                       R3 R3 K18 ["TriggerProperty"]
       87 JUMP                             ; [+3]
       88 GETUPVAL                         R3 3
       89 GETTABLEKS                       R3 R3 K19 ["BoolProperty"]
       91 GETUPVAL                         R4 1
       92 GETTABLEKS                       R4 R4 K1 ["createElement"]
       94 MOVE                             R5 R3
       95 DUPTABLE                         R6 K20 [{["Label"], [2] = "Trigger", ["Value"], ["IsParameterized"], ["IsParameterOverridden"], ["IsDisabled"], ["OnChanged"], ["OnParameterOverrideRevert"], ["LayoutOrder"], ["tags"], ["testId"]}]
       96 GETTABLEKS                       R8 R0 K3 ["Label"]
       98 ORK                              R7 R8 K15 [""]
       99 SETTABLEKS                       R7 R6 K3 ["Label"]
      101 GETTABLEKS                       R7 R0 K4 ["Value"]
      103 SETTABLEKS                       R7 R6 K4 ["Value"]
      105 GETTABLEKS                       R7 R0 K6 ["IsParameterized"]
      107 SETTABLEKS                       R7 R6 K6 ["IsParameterized"]
      109 GETTABLEKS                       R7 R0 K7 ["IsParameterOverridden"]
      111 SETTABLEKS                       R7 R6 K7 ["IsParameterOverridden"]
      113 GETTABLEKS                       R7 R0 K8 ["IsDisabled"]
      115 SETTABLEKS                       R7 R6 K8 ["IsDisabled"]
      117 GETTABLEKS                       R7 R0 K9 ["OnChanged"]
      119 SETTABLEKS                       R7 R6 K9 ["OnChanged"]
      121 GETTABLEKS                       R7 R0 K10 ["OnParameterOverrideRevert"]
      123 SETTABLEKS                       R7 R6 K10 ["OnParameterOverrideRevert"]
      125 GETTABLEKS                       R7 R0 K11 ["LayoutOrder"]
      127 SETTABLEKS                       R7 R6 K11 ["LayoutOrder"]
      129 GETTABLEKS                       R7 R0 K12 ["tags"]
      131 SETTABLEKS                       R7 R6 K12 ["tags"]
      133 GETTABLEKS                       R7 R0 K13 ["testId"]
      135 SETTABLEKS                       R7 R6 K13 ["testId"]
      137 GETTABLEKS                       R7 R0 K16 ["children"]
      139 CALL                             R4 3 -1
      140 RETURN                           R4 -1
      141 LOADNIL                          R3
      142 RETURN                           R3 1

PROTO_10:
        0 DUPTABLE                         R0 K2 [{"nodeLibrary", "renderProperty"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["nodeLibrary"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["renderProperty"]
        7 RETURN                           R0 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["useMemo"]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          VAL R1
        7 CAPTURE                          UPVAL U2
        8 NEWTABLE                         R4 0 0
       10 CALL                             R2 2 1
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K1 ["createElement"]
       14 GETUPVAL                         R4 3
       15 GETTABLEKS                       R4 R4 K2 ["NodeLibraryContext"]
       17 GETTABLEKS                       R4 R4 K3 ["Provider"]
       19 DUPTABLE                         R5 K5 [{"value"}]
       20 SETTABLEKS                       R2 R5 K4 ["value"]
       22 GETTABLEKS                       R6 R0 K6 ["children"]
       24 CALL                             R3 3 -1
       25 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AnimationClipProvider"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimationEditor"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Contexts"]
       17 GETTABLEKS                       R3 R3 K11 ["AssetNameContext"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Util"]
       24 GETTABLEKS                       R4 R4 K13 ["Constants"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K14 ["Parent"]
       31 GETTABLEKS                       R5 R5 K15 ["NodeGraphing"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K12 ["Util"]
       38 GETTABLEKS                       R6 R6 K16 ["Nodes"]
       40 GETTABLEKS                       R6 R6 K17 ["NodeNameFormattingUtils"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETTABLEKS                       R7 R1 K14 ["Parent"]
       47 GETTABLEKS                       R7 R7 K18 ["React"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K9 [require]
       52 GETTABLEKS                       R8 R1 K14 ["Parent"]
       54 GETTABLEKS                       R8 R8 K19 ["Signals"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K9 [require]
       59 GETTABLEKS                       R9 R1 K20 ["Flags"]
       61 GETTABLEKS                       R9 R9 K21 ["getFFlagAnimGraphUIEnableExpressionNodes"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K9 [require]
       66 GETTABLEKS                       R10 R1 K20 ["Flags"]
       68 GETTABLEKS                       R10 R10 K22 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K9 [require]
       73 GETTABLEKS                       R11 R1 K20 ["Flags"]
       75 GETTABLEKS                       R11 R11 K23 ["getFFlagAnimGraphUI_PoseStateMachineNode"]
       77 CALL                             R10 1 1
       78 GETIMPORT                        R11 K9 [require]
       80 GETTABLEKS                       R12 R1 K20 ["Flags"]
       82 GETTABLEKS                       R12 R12 K24 ["getFFlagAnimGraphUI_TriggerParamButton"]
       84 CALL                             R11 1 1
       85 GETIMPORT                        R12 K9 [require]
       87 GETTABLEKS                       R13 R1 K25 ["Components"]
       89 GETTABLEKS                       R13 R13 K26 ["NodeView"]
       91 GETTABLEKS                       R13 R13 K27 ["StateMachine"]
       93 GETTABLEKS                       R13 R13 K28 ["resolveStateMachineNodeDefinition"]
       95 CALL                             R12 1 1
       96 GETIMPORT                        R13 K9 [require]
       98 GETTABLEKS                       R14 R1 K25 ["Components"]
      100 GETTABLEKS                       R14 R14 K26 ["NodeView"]
      102 GETTABLEKS                       R14 R14 K27 ["StateMachine"]
      104 GETTABLEKS                       R14 R14 K29 ["supportsStateMachineNode"]
      106 CALL                             R13 1 1
      107 GETIMPORT                        R14 K9 [require]
      109 GETTABLEKS                       R15 R1 K30 ["Hooks"]
      111 GETTABLEKS                       R15 R15 K31 ["useSignalDispatcher"]
      113 CALL                             R14 1 1
      114 GETIMPORT                        R15 K1 [game]
      116 LOADK                            R17 K32 ["AnimGraphOneShotNode"]
      117 NAMECALL                         R15 R15 K33 ["GetEngineFeature"]
      119 CALL                             R15 2 1
      120 NEWTABLE                         R16 0 6
      122 LOADK                            R17 K34 ["Content"]
      123 LOADK                            R18 K35 ["State"]
      124 LOADK                            R19 K36 ["Sequence"]
      125 LOADK                            R20 K37 ["Blend"]
      126 LOADK                            R21 K38 ["Misc"]
      127 LOADK                            R22 K39 ["Output"]
      128 SETLIST                          R16 R17 6 [1]
      130 DUPCLOSURE                       R17 K40 [PROTO_8]
      131 CAPTURE                          VAL R6
      132 CAPTURE                          VAL R2
      133 CAPTURE                          VAL R14
      134 CAPTURE                          VAL R0
      135 CAPTURE                          VAL R12
      136 CAPTURE                          VAL R16
      137 CAPTURE                          VAL R5
      138 CAPTURE                          VAL R1
      139 CAPTURE                          VAL R15
      140 CAPTURE                          VAL R8
      141 CAPTURE                          VAL R3
      142 CAPTURE                          VAL R4
      143 CAPTURE                          VAL R9
      144 CAPTURE                          VAL R7
      145 CAPTURE                          VAL R10
      146 CAPTURE                          VAL R13
      147 DUPTABLE                         R18 K49 [{"Angle", "Animation", "AnimationVersion", "ClampedWeight", "Timestamp", "TimeProgress", "Transition", "Mask"}]
      148 GETIMPORT                        R19 K9 [require]
      150 GETTABLEKS                       R20 R1 K25 ["Components"]
      152 GETTABLEKS                       R20 R20 K26 ["NodeView"]
      154 GETTABLEKS                       R20 R20 K50 ["CompositorNodeProperty"]
      156 GETTABLEKS                       R20 R20 K51 ["AngleProperty"]
      158 CALL                             R19 1 1
      159 SETTABLEKS                       R19 R18 K41 ["Angle"]
      161 GETIMPORT                        R19 K9 [require]
      163 GETTABLEKS                       R20 R1 K25 ["Components"]
      165 GETTABLEKS                       R20 R20 K26 ["NodeView"]
      167 GETTABLEKS                       R20 R20 K50 ["CompositorNodeProperty"]
      169 GETTABLEKS                       R20 R20 K52 ["AssetProperty"]
      171 CALL                             R19 1 1
      172 SETTABLEKS                       R19 R18 K42 ["Animation"]
      174 GETIMPORT                        R19 K9 [require]
      176 GETTABLEKS                       R20 R1 K25 ["Components"]
      178 GETTABLEKS                       R20 R20 K26 ["NodeView"]
      180 GETTABLEKS                       R20 R20 K50 ["CompositorNodeProperty"]
      182 GETTABLEKS                       R20 R20 K53 ["AnimationVersionProperty"]
      184 CALL                             R19 1 1
      185 SETTABLEKS                       R19 R18 K43 ["AnimationVersion"]
      187 GETIMPORT                        R19 K9 [require]
      189 GETTABLEKS                       R20 R1 K25 ["Components"]
      191 GETTABLEKS                       R20 R20 K26 ["NodeView"]
      193 GETTABLEKS                       R20 R20 K50 ["CompositorNodeProperty"]
      195 GETTABLEKS                       R20 R20 K54 ["ClampedWeightProperty"]
      197 CALL                             R19 1 1
      198 SETTABLEKS                       R19 R18 K44 ["ClampedWeight"]
      200 GETIMPORT                        R19 K9 [require]
      202 GETTABLEKS                       R20 R1 K25 ["Components"]
      204 GETTABLEKS                       R20 R20 K26 ["NodeView"]
      206 GETTABLEKS                       R20 R20 K50 ["CompositorNodeProperty"]
      208 GETTABLEKS                       R20 R20 K55 ["TimestampProperty"]
      210 CALL                             R19 1 1
      211 SETTABLEKS                       R19 R18 K45 ["Timestamp"]
      213 GETIMPORT                        R19 K9 [require]
      215 GETTABLEKS                       R20 R1 K25 ["Components"]
      217 GETTABLEKS                       R20 R20 K26 ["NodeView"]
      219 GETTABLEKS                       R20 R20 K50 ["CompositorNodeProperty"]
      221 GETTABLEKS                       R20 R20 K56 ["TimeProgressProperty"]
      223 CALL                             R19 1 1
      224 SETTABLEKS                       R19 R18 K46 ["TimeProgress"]
      226 GETIMPORT                        R19 K9 [require]
      228 GETTABLEKS                       R20 R1 K25 ["Components"]
      230 GETTABLEKS                       R20 R20 K26 ["NodeView"]
      232 GETTABLEKS                       R20 R20 K50 ["CompositorNodeProperty"]
      234 GETTABLEKS                       R20 R20 K57 ["TransitionProperty"]
      236 CALL                             R19 1 1
      237 SETTABLEKS                       R19 R18 K47 ["Transition"]
      239 GETIMPORT                        R19 K9 [require]
      241 GETTABLEKS                       R20 R1 K25 ["Components"]
      243 GETTABLEKS                       R20 R20 K26 ["NodeView"]
      245 GETTABLEKS                       R20 R20 K50 ["CompositorNodeProperty"]
      247 GETTABLEKS                       R20 R20 K58 ["MaskProperty"]
      249 CALL                             R19 1 1
      250 SETTABLEKS                       R19 R18 K48 ["Mask"]
      252 MOVE                             R19 R9
      253 CALL                             R19 0 1
      254 JUMPIFNOT                        R19 ; [+28]
      255 GETIMPORT                        R19 K9 [require]
      257 GETTABLEKS                       R20 R1 K25 ["Components"]
      259 GETTABLEKS                       R20 R20 K26 ["NodeView"]
      261 GETTABLEKS                       R20 R20 K50 ["CompositorNodeProperty"]
      263 GETTABLEKS                       R20 R20 K59 ["VectorProperty"]
      265 CALL                             R19 1 1
      266 SETTABLEKS                       R19 R18 K60 ["Vector2"]
      268 SETTABLEKS                       R19 R18 K61 ["Vector3"]
      270 GETIMPORT                        R20 K9 [require]
      272 GETTABLEKS                       R21 R1 K25 ["Components"]
      274 GETTABLEKS                       R21 R21 K26 ["NodeView"]
      276 GETTABLEKS                       R21 R21 K50 ["CompositorNodeProperty"]
      278 GETTABLEKS                       R21 R21 K62 ["ModelProperty"]
      280 CALL                             R20 1 1
      281 SETTABLEKS                       R20 R18 K63 ["FeatureMatchingTable"]
      283 DUPTABLE                         R19 K72 [{["PlayMode"] = "Enum.AnimationNodePlayMode", ["InputMode"] = "Enum.AnimationNodeBlend2DInputMode", ["PhaseSync"] = "Enum.AnimationNodePhaseSync", ["BlendMode"] = "Enum.AnimationNodeBlendMode"}]
      284 DUPCLOSURE                       R20 K73 [PROTO_9]
      285 CAPTURE                          VAL R18
      286 CAPTURE                          VAL R6
      287 CAPTURE                          VAL R19
      288 CAPTURE                          VAL R4
      289 CAPTURE                          VAL R11
      290 DUPCLOSURE                       R21 K74 [PROTO_11]
      291 CAPTURE                          VAL R17
      292 CAPTURE                          VAL R6
      293 CAPTURE                          VAL R20
      294 CAPTURE                          VAL R4
      295 RETURN                           R21 1
