PROTO_0:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_2:
        0 NEWTABLE                         R0 0 0
        2 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 NEWTABLE                         R1 0 0
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Provider"]
        6 DUPTABLE                         R3 K3 [{"value"}]
        7 GETTABLEKS                       R4 R0 K2 ["value"]
        9 SETTABLEKS                       R4 R3 K2 ["value"]
       11 GETTABLEKS                       R4 R0 K4 ["children"]
       13 CALL                             R1 3 -1
       14 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K1 [script]
       11 GETTABLEKS                       R2 R2 K6 ["GraphContextTypes"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K7 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K7 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K7 ["Parent"]
       32 GETTABLEKS                       R5 R5 K10 ["Signals"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Flags"]
       39 GETTABLEKS                       R6 R6 K12 ["getFFlagAnimGraphUI_BatchInputPinPropertyWrites"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K13 ["Hooks"]
       46 GETTABLEKS                       R7 R7 K14 ["useSignalDispatcher"]
       48 CALL                             R6 1 1
       49 DUPTABLE                         R7 K21 [{"get", "set", "observe", "setMap", "getMap", "observeMap"}]
       50 DUPCLOSURE                       R8 K22 [PROTO_0]
       51 SETTABLEKS                       R8 R7 K15 ["get"]
       53 GETTABLEKS                       R8 R3 K23 ["createUnimplemented"]
       55 LOADK                            R9 K16 ["set"]
       56 CALL                             R8 1 1
       57 SETTABLEKS                       R8 R7 K16 ["set"]
       59 DUPCLOSURE                       R8 K24 [PROTO_1]
       60 CAPTURE                          VAL R4
       61 SETTABLEKS                       R8 R7 K17 ["observe"]
       63 GETTABLEKS                       R8 R3 K23 ["createUnimplemented"]
       65 LOADK                            R9 K18 ["setMap"]
       66 CALL                             R8 1 1
       67 SETTABLEKS                       R8 R7 K18 ["setMap"]
       69 DUPCLOSURE                       R8 K25 [PROTO_2]
       70 SETTABLEKS                       R8 R7 K19 ["getMap"]
       72 GETTABLEKS                       R8 R4 K26 ["createSignal"]
       74 NEWTABLE                         R9 0 0
       76 CALL                             R8 1 1
       77 SETTABLEKS                       R8 R7 K20 ["observeMap"]
       79 DUPTABLE                         R8 K58 [{["isReadonly"] = False, ["nodePayloadDispatcher"], ["nodeRenderInfoDispatcher"], ["reorderPins"], ["createNode"], ["createParameter"], ["createConnectedParameterAsync"], ["createExistingParameterAsync"], ["selectAllParameterNodesWithName"], ["selectNodes"], ["setNodePositions"], ["setNodeSize"], ["deleteNodeInput"], ["removeNodeInputConnectionAsync"], ["removeNodeOutputConnectionAsync"], ["removeParameter"], ["renameNode"], ["renameParameter"], ["deleteNodeInstance"], ["removeNodes"], ["setNodeConnection"], ["setCollapsed"], ["setZIndex"], ["setNodeProperty"], ["setInputPinNodeProperty"], ["setInputPinNodeProperties"], ["setParameterNodeType"], ["observeNodePropsById"], ["observeNodeStateById"], ["observeNodeInputBindings"]}]
       80 SETTABLEKS                       R7 R8 K29 ["nodePayloadDispatcher"]
       82 SETTABLEKS                       R7 R8 K30 ["nodeRenderInfoDispatcher"]
       84 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
       86 LOADK                            R10 K31 ["reorderPins"]
       87 CALL                             R9 1 1
       88 SETTABLEKS                       R9 R8 K31 ["reorderPins"]
       90 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
       92 LOADK                            R10 K32 ["createNode"]
       93 CALL                             R9 1 1
       94 SETTABLEKS                       R9 R8 K32 ["createNode"]
       96 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
       98 LOADK                            R10 K33 ["createParameter"]
       99 CALL                             R9 1 1
      100 SETTABLEKS                       R9 R8 K33 ["createParameter"]
      102 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      104 LOADK                            R10 K34 ["createConnectedParameterAsync"]
      105 CALL                             R9 1 1
      106 SETTABLEKS                       R9 R8 K34 ["createConnectedParameterAsync"]
      108 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      110 LOADK                            R10 K35 ["createExistingParameterAsync"]
      111 CALL                             R9 1 1
      112 SETTABLEKS                       R9 R8 K35 ["createExistingParameterAsync"]
      114 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      116 LOADK                            R10 K36 ["selectAllParameterNodesWithName"]
      117 CALL                             R9 1 1
      118 SETTABLEKS                       R9 R8 K36 ["selectAllParameterNodesWithName"]
      120 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      122 LOADK                            R10 K37 ["selectNodes"]
      123 CALL                             R9 1 1
      124 SETTABLEKS                       R9 R8 K37 ["selectNodes"]
      126 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      128 LOADK                            R10 K38 ["setNodePositions"]
      129 CALL                             R9 1 1
      130 SETTABLEKS                       R9 R8 K38 ["setNodePositions"]
      132 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      134 LOADK                            R10 K39 ["setNodeSize"]
      135 CALL                             R9 1 1
      136 SETTABLEKS                       R9 R8 K39 ["setNodeSize"]
      138 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      140 LOADK                            R10 K40 ["deleteNodeInput"]
      141 CALL                             R9 1 1
      142 SETTABLEKS                       R9 R8 K40 ["deleteNodeInput"]
      144 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      146 LOADK                            R10 K41 ["removeNodeInputConnectionAsync"]
      147 CALL                             R9 1 1
      148 SETTABLEKS                       R9 R8 K41 ["removeNodeInputConnectionAsync"]
      150 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      152 LOADK                            R10 K42 ["removeNodeOutputConnectionAsync"]
      153 CALL                             R9 1 1
      154 SETTABLEKS                       R9 R8 K42 ["removeNodeOutputConnectionAsync"]
      156 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      158 LOADK                            R10 K43 ["removeParameter"]
      159 CALL                             R9 1 1
      160 SETTABLEKS                       R9 R8 K43 ["removeParameter"]
      162 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      164 LOADK                            R10 K44 ["renameNode"]
      165 CALL                             R9 1 1
      166 SETTABLEKS                       R9 R8 K44 ["renameNode"]
      168 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      170 LOADK                            R10 K45 ["renameParameter"]
      171 CALL                             R9 1 1
      172 SETTABLEKS                       R9 R8 K45 ["renameParameter"]
      174 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      176 LOADK                            R10 K46 ["deleteNodeInstance"]
      177 CALL                             R9 1 1
      178 SETTABLEKS                       R9 R8 K46 ["deleteNodeInstance"]
      180 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      182 LOADK                            R10 K47 ["removeNodes"]
      183 CALL                             R9 1 1
      184 SETTABLEKS                       R9 R8 K47 ["removeNodes"]
      186 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      188 LOADK                            R10 K48 ["setNodeConnection"]
      189 CALL                             R9 1 1
      190 SETTABLEKS                       R9 R8 K48 ["setNodeConnection"]
      192 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      194 LOADK                            R10 K49 ["setCollapsed"]
      195 CALL                             R9 1 1
      196 SETTABLEKS                       R9 R8 K49 ["setCollapsed"]
      198 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      200 LOADK                            R10 K50 ["setZIndex"]
      201 CALL                             R9 1 1
      202 SETTABLEKS                       R9 R8 K50 ["setZIndex"]
      204 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      206 LOADK                            R10 K51 ["setNodeProperty"]
      207 CALL                             R9 1 1
      208 SETTABLEKS                       R9 R8 K51 ["setNodeProperty"]
      210 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      212 LOADK                            R10 K52 ["setInputPinNodeProperty"]
      213 CALL                             R9 1 1
      214 SETTABLEKS                       R9 R8 K52 ["setInputPinNodeProperty"]
      216 MOVE                             R10 R5
      217 CALL                             R10 0 1
      218 JUMPIFNOT                        R10 ; [+5]
      219 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      221 LOADK                            R10 K53 ["setInputPinNodeProperties"]
      222 CALL                             R9 1 1
      223 JUMP                             ; [+1]
      224 LOADNIL                          R9
      225 SETTABLEKS                       R9 R8 K53 ["setInputPinNodeProperties"]
      227 GETTABLEKS                       R9 R3 K23 ["createUnimplemented"]
      229 LOADK                            R10 K54 ["setParameterNodeType"]
      230 CALL                             R9 1 1
      231 SETTABLEKS                       R9 R8 K54 ["setParameterNodeType"]
      233 DUPCLOSURE                       R9 K59 [PROTO_3]
      234 CAPTURE                          VAL R4
      235 SETTABLEKS                       R9 R8 K55 ["observeNodePropsById"]
      237 DUPCLOSURE                       R9 K60 [PROTO_4]
      238 CAPTURE                          VAL R4
      239 SETTABLEKS                       R9 R8 K56 ["observeNodeStateById"]
      241 DUPCLOSURE                       R9 K61 [PROTO_5]
      242 CAPTURE                          VAL R4
      243 SETTABLEKS                       R9 R8 K57 ["observeNodeInputBindings"]
      245 GETTABLEKS                       R9 R2 K62 ["createContext"]
      247 MOVE                             R10 R8
      248 CALL                             R9 1 1
      249 DUPCLOSURE                       R10 K63 [PROTO_6]
      250 CAPTURE                          VAL R2
      251 CAPTURE                          VAL R9
      252 DUPTABLE                         R11 K66 [{"Context", "Provider"}]
      253 SETTABLEKS                       R9 R11 K64 ["Context"]
      255 SETTABLEKS                       R10 R11 K65 ["Provider"]
      257 RETURN                           R11 1
