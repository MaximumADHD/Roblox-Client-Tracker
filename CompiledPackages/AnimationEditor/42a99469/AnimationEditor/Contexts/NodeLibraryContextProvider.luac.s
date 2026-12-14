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
      221 JUMPIFNOT                        R2 ; [+16]
      222 MOVE                             R2 R1
      223 GETIMPORT                        R3 K34 [Enum.AnimationNodeType.CompositeNode]
      225 GETIMPORT                        R4 K5 [require]
      227 GETUPVAL                         R5 5
      228 GETTABLEKS                       R5 R5 K6 ["Components"]
      230 GETTABLEKS                       R5 R5 K7 ["NodeView"]
      232 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
      234 GETTABLEKS                       R5 R5 K33 ["CompositeNode"]
      236 CALL                             R4 1 -1
      237 CALL                             R2 -1 0
      238 GETUPVAL                         R2 8
      239 CALL                             R2 0 1
      240 JUMPIFNOT                        R2 ; [+64]
      241 GETUPVAL                         R2 0
      242 GETIMPORT                        R4 K37 [Enum.AnimationValueNodeType.Expression]
      244 NAMECALL                         R2 R2 K38 ["GetAnimationValueNodeDefinition"]
      246 CALL                             R2 2 1
      247 JUMPIFEQKNIL                     R2 ; [+57]
      249 GETTABLEKS                       R3 R2 K39 ["Group"]
      251 GETIMPORT                        R6 K42 [table.find]
      253 GETUPVAL                         R7 2
      254 MOVE                             R8 R3
      255 CALL                             R6 2 1
      256 JUMPIFNOTEQKNIL                  R6 ; [+2]
      258 LOADB                            R5 0 +1
      259 LOADB                            R5 1
      260 LOADK                            R6 K43 ["Unknown group: %*"]
      261 MOVE                             R8 R3
      262 NAMECALL                         R6 R6 K44 ["format"]
      264 CALL                             R6 2 1
      265 FASTCALL2                        ASSERT R5 R6 ; [+3]
      267 GETIMPORT                        R4 K46 [assert]
      269 CALL                             R4 2 0
      270 GETTABLE                         R4 R0 R3
      271 JUMPIFNOTEQKNIL                  R4 ; [+4]
      273 NEWTABLE                         R4 0 0
      275 SETTABLE                         R4 R0 R3
      276 GETTABLE                         R5 R0 R3
      277 DUPTABLE                         R6 K51 [{"id", "definition", "displayName", "render"}]
      278 GETUPVAL                         R7 9
      279 GETTABLEKS                       R7 R7 K52 ["EXPRESSION_NODE_CLASSNAME"]
      281 SETTABLEKS                       R7 R6 K47 ["id"]
      283 SETTABLEKS                       R2 R6 K48 ["definition"]
      285 GETUPVAL                         R7 3
      286 GETTABLEKS                       R7 R7 K53 ["formatName"]
      288 GETIMPORT                        R8 K37 [Enum.AnimationValueNodeType.Expression]
      290 GETTABLEKS                       R8 R8 K54 ["Name"]
      292 CALL                             R7 1 1
      293 SETTABLEKS                       R7 R6 K49 ["displayName"]
      295 DUPCLOSURE                       R7 K55 [PROTO_2]
      296 CAPTURE                          UPVAL U4
      297 CAPTURE                          UPVAL U10
      298 SETTABLEKS                       R7 R6 K50 ["render"]
      300 FASTCALL2                        TABLE_INSERT R5 R6 ; [+3]
      302 GETIMPORT                        R4 K57 [table.insert]
      304 CALL                             R4 2 0
      305 GETUPVAL                         R2 11
      306 CALL                             R2 0 1
      307 JUMPIFNOT                        R2 ; [+85]
      308 GETIMPORT                        R2 K5 [require]
      310 GETUPVAL                         R3 5
      311 GETTABLEKS                       R3 R3 K6 ["Components"]
      313 GETTABLEKS                       R3 R3 K7 ["NodeView"]
      315 GETTABLEKS                       R3 R3 K8 ["CompositorNodes"]
      317 GETTABLEKS                       R3 R3 K58 ["FeatureMatchNode"]
      319 CALL                             R2 1 1
      320 GETIMPORT                        R3 K59 [Enum.AnimationValueNodeType]
      322 GETTABLEKS                       R3 R3 K60 ["FeatureMatching"]
      324 GETIMPORT                        R4 K5 [require]
      326 GETUPVAL                         R5 5
      327 GETTABLEKS                       R5 R5 K61 ["Contexts"]
      329 GETTABLEKS                       R5 R5 K62 ["NativeGraphContext"]
      331 GETTABLEKS                       R5 R5 K63 ["FeatureMatchNodeUtils"]
      333 CALL                             R4 1 1
      334 GETTABLEKS                       R4 R4 K64 ["nodeDefinition"]
      336 CALL                             R4 0 1
      337 JUMPIFEQKNIL                     R4 ; [+55]
      339 GETTABLEKS                       R5 R4 K39 ["Group"]
      341 GETIMPORT                        R8 K42 [table.find]
      343 GETUPVAL                         R9 2
      344 MOVE                             R10 R5
      345 CALL                             R8 2 1
      346 JUMPIFNOTEQKNIL                  R8 ; [+2]
      348 LOADB                            R7 0 +1
      349 LOADB                            R7 1
      350 LOADK                            R8 K43 ["Unknown group: %*"]
      351 MOVE                             R10 R5
      352 NAMECALL                         R8 R8 K44 ["format"]
      354 CALL                             R8 2 1
      355 FASTCALL2                        ASSERT R7 R8 ; [+3]
      357 GETIMPORT                        R6 K46 [assert]
      359 CALL                             R6 2 0
      360 GETTABLE                         R6 R0 R5
      361 JUMPIFNOTEQKNIL                  R6 ; [+4]
      363 NEWTABLE                         R6 0 0
      365 SETTABLE                         R6 R0 R5
      366 GETTABLE                         R7 R0 R5
      367 DUPTABLE                         R8 K51 [{"id", "definition", "displayName", "render"}]
      368 GETUPVAL                         R9 9
      369 GETTABLEKS                       R9 R9 K65 ["FEATURE_MATCH_NODE_CLASSNAME"]
      371 SETTABLEKS                       R9 R8 K47 ["id"]
      373 SETTABLEKS                       R4 R8 K48 ["definition"]
      375 GETUPVAL                         R9 3
      376 GETTABLEKS                       R9 R9 K53 ["formatName"]
      378 GETTABLEKS                       R10 R3 K54 ["Name"]
      380 CALL                             R9 1 1
      381 SETTABLEKS                       R9 R8 K49 ["displayName"]
      383 NEWCLOSURE                       R9 P2
      384 CAPTURE                          UPVAL U4
      385 CAPTURE                          VAL R2
      386 SETTABLEKS                       R9 R8 K50 ["render"]
      388 FASTCALL2                        TABLE_INSERT R7 R8 ; [+3]
      390 GETIMPORT                        R6 K57 [table.insert]
      392 CALL                             R6 2 0
      393 MOVE                             R2 R1
      394 GETIMPORT                        R3 K67 [Enum.AnimationNodeType.ClipNode]
      396 GETIMPORT                        R4 K5 [require]
      398 GETUPVAL                         R5 5
      399 GETTABLEKS                       R5 R5 K6 ["Components"]
      401 GETTABLEKS                       R5 R5 K7 ["NodeView"]
      403 GETTABLEKS                       R5 R5 K8 ["CompositorNodes"]
      405 GETTABLEKS                       R5 R5 K66 ["ClipNode"]
      407 CALL                             R4 1 -1
      408 CALL                             R2 -1 1
      409 NEWCLOSURE                       R3 P3
      410 CAPTURE                          UPVAL U12
      411 CAPTURE                          UPVAL U13
      412 CAPTURE                          UPVAL U14
      413 SETTABLEKS                       R3 R2 K68 ["observeDynamicName"]
      415 GETUPVAL                         R3 15
      416 CALL                             R3 0 1
      417 JUMPIFNOT                        R3 ; [+19]
      418 GETUPVAL                         R3 16
      419 JUMPIFNOT                        R3 ; [+17]
      420 MOVE                             R3 R1
      421 GETIMPORT                        R4 K70 [Enum.AnimationNodeType.StateMachineNode]
      423 GETIMPORT                        R5 K5 [require]
      425 GETUPVAL                         R6 5
      426 GETTABLEKS                       R6 R6 K6 ["Components"]
      428 GETTABLEKS                       R6 R6 K7 ["NodeView"]
      430 GETTABLEKS                       R6 R6 K8 ["CompositorNodes"]
      432 GETTABLEKS                       R6 R6 K71 ["PoseStateMachineNode"]
      434 CALL                             R5 1 1
      435 LOADK                            R6 K72 ["State Machine"]
      436 CALL                             R3 3 0
      437 NEWTABLE                         R3 0 0
      439 GETUPVAL                         R4 2
      440 LOADNIL                          R5
      441 LOADNIL                          R6
      442 FORGPREP                         R4
      443 GETTABLE                         R11 R0 R8
      444 JUMPIFNOTEQKNIL                  R11 ; [+2]
      446 LOADB                            R10 0 +1
      447 LOADB                            R10 1
      448 FASTCALL2K                       ASSERT R10 K73 ; [+4]
      450 LOADK                            R11 K73 ["Ordering group with no items"]
      451 GETIMPORT                        R9 K46 [assert]
      453 CALL                             R9 2 0
      454 GETTABLE                         R11 R0 R8
      455 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
      457 MOVE                             R10 R3
      458 GETIMPORT                        R9 K57 [table.insert]
      460 CALL                             R9 2 0
      461 FORGLOOP                         R4 2 ; [-19]
      463 RETURN                           R3 1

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
       25 CAPTURE                          UPVAL U14
       26 CAPTURE                          VAL R1
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U15
       29 CAPTURE                          UPVAL U16
       30 NEWTABLE                         R4 0 1
       32 GETTABLEKS                       R5 R1 K3 ["observe"]
       34 SETLIST                          R4 R5 1 [1]
       36 CALL                             R2 2 -1
       37 RETURN                           R2 -1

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
       61 GETTABLEKS                       R9 R9 K21 ["getEngineFeatureAnimGraphCompositeNode"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K9 [require]
       66 GETTABLEKS                       R10 R1 K20 ["Flags"]
       68 GETTABLEKS                       R10 R10 K22 ["getFFlagAnimGraphUIEnableExpressionNodes"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K9 [require]
       73 GETTABLEKS                       R11 R1 K20 ["Flags"]
       75 GETTABLEKS                       R11 R11 K23 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       77 CALL                             R10 1 1
       78 GETIMPORT                        R11 K9 [require]
       80 GETTABLEKS                       R12 R1 K20 ["Flags"]
       82 GETTABLEKS                       R12 R12 K24 ["getFFlagAnimGraphUI_PoseStateMachineNode"]
       84 CALL                             R11 1 1
       85 GETIMPORT                        R12 K9 [require]
       87 GETTABLEKS                       R13 R1 K20 ["Flags"]
       89 GETTABLEKS                       R13 R13 K25 ["getFFlagAnimGraphUI_TriggerParamButton"]
       91 CALL                             R12 1 1
       92 GETIMPORT                        R13 K9 [require]
       94 GETTABLEKS                       R14 R1 K26 ["Components"]
       96 GETTABLEKS                       R14 R14 K27 ["NodeView"]
       98 GETTABLEKS                       R14 R14 K28 ["StateMachine"]
      100 GETTABLEKS                       R14 R14 K29 ["resolveStateMachineNodeDefinition"]
      102 CALL                             R13 1 1
      103 GETIMPORT                        R14 K9 [require]
      105 GETTABLEKS                       R15 R1 K26 ["Components"]
      107 GETTABLEKS                       R15 R15 K27 ["NodeView"]
      109 GETTABLEKS                       R15 R15 K28 ["StateMachine"]
      111 GETTABLEKS                       R15 R15 K30 ["supportsStateMachineNode"]
      113 CALL                             R14 1 1
      114 GETIMPORT                        R15 K9 [require]
      116 GETTABLEKS                       R16 R1 K31 ["Hooks"]
      118 GETTABLEKS                       R16 R16 K32 ["useSignalDispatcher"]
      120 CALL                             R15 1 1
      121 GETIMPORT                        R16 K1 [game]
      123 LOADK                            R18 K33 ["AnimGraphOneShotNode"]
      124 NAMECALL                         R16 R16 K34 ["GetEngineFeature"]
      126 CALL                             R16 2 1
      127 NEWTABLE                         R17 0 6
      129 LOADK                            R18 K35 ["Content"]
      130 LOADK                            R19 K36 ["State"]
      131 LOADK                            R20 K37 ["Sequence"]
      132 LOADK                            R21 K38 ["Blend"]
      133 LOADK                            R22 K39 ["Misc"]
      134 LOADK                            R23 K40 ["Output"]
      135 SETLIST                          R17 R18 6 [1]
      137 DUPCLOSURE                       R18 K41 [PROTO_8]
      138 CAPTURE                          VAL R6
      139 CAPTURE                          VAL R2
      140 CAPTURE                          VAL R15
      141 CAPTURE                          VAL R0
      142 CAPTURE                          VAL R13
      143 CAPTURE                          VAL R17
      144 CAPTURE                          VAL R5
      145 CAPTURE                          VAL R1
      146 CAPTURE                          VAL R16
      147 CAPTURE                          VAL R8
      148 CAPTURE                          VAL R9
      149 CAPTURE                          VAL R3
      150 CAPTURE                          VAL R4
      151 CAPTURE                          VAL R10
      152 CAPTURE                          VAL R7
      153 CAPTURE                          VAL R11
      154 CAPTURE                          VAL R14
      155 DUPTABLE                         R19 K50 [{"Angle", "Animation", "AnimationVersion", "ClampedWeight", "Timestamp", "TimeProgress", "Transition", "Mask"}]
      156 GETIMPORT                        R20 K9 [require]
      158 GETTABLEKS                       R21 R1 K26 ["Components"]
      160 GETTABLEKS                       R21 R21 K27 ["NodeView"]
      162 GETTABLEKS                       R21 R21 K51 ["CompositorNodeProperty"]
      164 GETTABLEKS                       R21 R21 K52 ["AngleProperty"]
      166 CALL                             R20 1 1
      167 SETTABLEKS                       R20 R19 K42 ["Angle"]
      169 GETIMPORT                        R20 K9 [require]
      171 GETTABLEKS                       R21 R1 K26 ["Components"]
      173 GETTABLEKS                       R21 R21 K27 ["NodeView"]
      175 GETTABLEKS                       R21 R21 K51 ["CompositorNodeProperty"]
      177 GETTABLEKS                       R21 R21 K53 ["AssetProperty"]
      179 CALL                             R20 1 1
      180 SETTABLEKS                       R20 R19 K43 ["Animation"]
      182 GETIMPORT                        R20 K9 [require]
      184 GETTABLEKS                       R21 R1 K26 ["Components"]
      186 GETTABLEKS                       R21 R21 K27 ["NodeView"]
      188 GETTABLEKS                       R21 R21 K51 ["CompositorNodeProperty"]
      190 GETTABLEKS                       R21 R21 K54 ["AnimationVersionProperty"]
      192 CALL                             R20 1 1
      193 SETTABLEKS                       R20 R19 K44 ["AnimationVersion"]
      195 GETIMPORT                        R20 K9 [require]
      197 GETTABLEKS                       R21 R1 K26 ["Components"]
      199 GETTABLEKS                       R21 R21 K27 ["NodeView"]
      201 GETTABLEKS                       R21 R21 K51 ["CompositorNodeProperty"]
      203 GETTABLEKS                       R21 R21 K55 ["ClampedWeightProperty"]
      205 CALL                             R20 1 1
      206 SETTABLEKS                       R20 R19 K45 ["ClampedWeight"]
      208 GETIMPORT                        R20 K9 [require]
      210 GETTABLEKS                       R21 R1 K26 ["Components"]
      212 GETTABLEKS                       R21 R21 K27 ["NodeView"]
      214 GETTABLEKS                       R21 R21 K51 ["CompositorNodeProperty"]
      216 GETTABLEKS                       R21 R21 K56 ["TimestampProperty"]
      218 CALL                             R20 1 1
      219 SETTABLEKS                       R20 R19 K46 ["Timestamp"]
      221 GETIMPORT                        R20 K9 [require]
      223 GETTABLEKS                       R21 R1 K26 ["Components"]
      225 GETTABLEKS                       R21 R21 K27 ["NodeView"]
      227 GETTABLEKS                       R21 R21 K51 ["CompositorNodeProperty"]
      229 GETTABLEKS                       R21 R21 K57 ["TimeProgressProperty"]
      231 CALL                             R20 1 1
      232 SETTABLEKS                       R20 R19 K47 ["TimeProgress"]
      234 GETIMPORT                        R20 K9 [require]
      236 GETTABLEKS                       R21 R1 K26 ["Components"]
      238 GETTABLEKS                       R21 R21 K27 ["NodeView"]
      240 GETTABLEKS                       R21 R21 K51 ["CompositorNodeProperty"]
      242 GETTABLEKS                       R21 R21 K58 ["TransitionProperty"]
      244 CALL                             R20 1 1
      245 SETTABLEKS                       R20 R19 K48 ["Transition"]
      247 GETIMPORT                        R20 K9 [require]
      249 GETTABLEKS                       R21 R1 K26 ["Components"]
      251 GETTABLEKS                       R21 R21 K27 ["NodeView"]
      253 GETTABLEKS                       R21 R21 K51 ["CompositorNodeProperty"]
      255 GETTABLEKS                       R21 R21 K59 ["MaskProperty"]
      257 CALL                             R20 1 1
      258 SETTABLEKS                       R20 R19 K49 ["Mask"]
      260 MOVE                             R20 R10
      261 CALL                             R20 0 1
      262 JUMPIFNOT                        R20 ; [+28]
      263 GETIMPORT                        R20 K9 [require]
      265 GETTABLEKS                       R21 R1 K26 ["Components"]
      267 GETTABLEKS                       R21 R21 K27 ["NodeView"]
      269 GETTABLEKS                       R21 R21 K51 ["CompositorNodeProperty"]
      271 GETTABLEKS                       R21 R21 K60 ["VectorProperty"]
      273 CALL                             R20 1 1
      274 SETTABLEKS                       R20 R19 K61 ["Vector2"]
      276 SETTABLEKS                       R20 R19 K62 ["Vector3"]
      278 GETIMPORT                        R21 K9 [require]
      280 GETTABLEKS                       R22 R1 K26 ["Components"]
      282 GETTABLEKS                       R22 R22 K27 ["NodeView"]
      284 GETTABLEKS                       R22 R22 K51 ["CompositorNodeProperty"]
      286 GETTABLEKS                       R22 R22 K63 ["ModelProperty"]
      288 CALL                             R21 1 1
      289 SETTABLEKS                       R21 R19 K64 ["FeatureMatchingTable"]
      291 DUPTABLE                         R20 K73 [{["PlayMode"] = "Enum.AnimationNodePlayMode", ["InputMode"] = "Enum.AnimationNodeBlend2DInputMode", ["PhaseSync"] = "Enum.AnimationNodePhaseSync", ["BlendMode"] = "Enum.AnimationNodeBlendMode"}]
      292 DUPCLOSURE                       R21 K74 [PROTO_9]
      293 CAPTURE                          VAL R19
      294 CAPTURE                          VAL R6
      295 CAPTURE                          VAL R20
      296 CAPTURE                          VAL R4
      297 CAPTURE                          VAL R12
      298 DUPCLOSURE                       R22 K75 [PROTO_11]
      299 CAPTURE                          VAL R18
      300 CAPTURE                          VAL R6
      301 CAPTURE                          VAL R21
      302 CAPTURE                          VAL R4
      303 RETURN                           R22 1
