MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 32 0
        3 LOADK                            R1 K0 ["Parameter"]
        4 SETTABLEKS                       R1 R0 K1 ["PARAMETER_NODE_CLASSNAME"]
        6 LOADK                            R1 K2 ["Expression"]
        7 SETTABLEKS                       R1 R0 K3 ["EXPRESSION_NODE_CLASSNAME"]
        9 LOADK                            R1 K4 ["FeatureMatching"]
       10 SETTABLEKS                       R1 R0 K5 ["FEATURE_MATCH_NODE_CLASSNAME"]
       12 LOADK                            R1 K6 ["GraphOutput"]
       13 SETTABLEKS                       R1 R0 K7 ["OUTPUT_NODE_CLASSNAME"]
       15 LOADK                            R1 K8 ["Data"]
       16 SETTABLEKS                       R1 R0 K9 ["DEFAULT_PIN_DATA_TYPE"]
       18 DUPTABLE                         R1 K12 [{["Node"] = "Node", [2] = "Parameter", ["StateMachine"] = "StateMachine"}]
       19 SETTABLEKS                       R1 R0 K13 ["NodeType"]
       21 LOADN                            R1 38
       22 SETTABLEKS                       R1 R0 K14 ["ORIGINAL_TILE_SIZE"]
       24 LOADN                            R1 200
       25 SETTABLEKS                       R1 R0 K15 ["NODE_VIEW_CHILD_WIDTH"]
       27 LOADN                            R1 100
       28 SETTABLEKS                       R1 R0 K16 ["NODE_VIEW_CHILD_HEIGHT"]
       30 LOADN                            R1 3
       31 SETTABLEKS                       R1 R0 K17 ["NODE_EXPRESSION_MIN_NUM_LINES"]
       33 LOADK                            R1 K18 [16.65]
       34 SETTABLEKS                       R1 R0 K19 ["NODE_EXPRESSION_LINE_HEIGHT"]
       36 LOADN                            R1 30
       37 SETTABLEKS                       R1 R0 K20 ["SNAP_DISTANCE"]
       39 LOADN                            R1 28
       40 SETTABLEKS                       R1 R0 K21 ["WELL_KNOWN_HEADER_HEIGHT"]
       42 DUPTABLE                         R1 K34 [{["Curves"] = 1, ["Nodes"] = 2, ["Selected"] = 3, ["Preview"] = 4, ["Anchors"] = 5, ["CurveEnds"] = 6}]
       43 SETTABLEKS                       R1 R0 K35 ["NODEVIEW_ZINDEX"]
       45 DUPTABLE                         R1 K42 [{["Angle"] = 3, ["Float"] = 3, ["Integer"] = 0, ["Timestamp"] = 3, ["TimestampFrames"] = 2}]
       46 SETTABLEKS                       R1 R0 K43 ["NUMBER_PRECISION"]
       48 DUPTABLE                         R1 K46 [{["Angle"] = 0.005, ["Float"] = 0.005, ["Integer"] = 0.05, ["Timestamp"] = 0.005, ["TimestampFrames"] = 1}]
       49 SETTABLEKS                       R1 R0 K47 ["NUMBER_STEP"]
       51 LOADN                            R1 15
       52 SETTABLEKS                       R1 R0 K48 ["SLOPPY_SELECTION_BOUNDARY"]
       54 RETURN                           R0 1
