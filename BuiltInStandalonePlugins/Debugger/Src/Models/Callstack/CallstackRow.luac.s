PROTO_0:
        0 DUPTABLE                         R0 K5 [{[1] = "", ["functionColumn"] = "", ["lineColumn"] = "", ["sourceColumn"] = ""}]
        1 RETURN                           R0 1

PROTO_1:
        0 DUPTABLE                         R1 K4 [{"frameColumn", "functionColumn", "lineColumn", "sourceColumn"}]
        1 GETTABLEKS                       R2 R0 K0 ["frameColumn"]
        3 SETTABLEKS                       R2 R1 K0 ["frameColumn"]
        5 GETTABLEKS                       R2 R0 K1 ["functionColumn"]
        7 SETTABLEKS                       R2 R1 K1 ["functionColumn"]
        9 GETTABLEKS                       R2 R0 K2 ["lineColumn"]
       11 SETTABLEKS                       R2 R1 K2 ["lineColumn"]
       13 GETTABLEKS                       R2 R0 K3 ["sourceColumn"]
       15 SETTABLEKS                       R2 R1 K3 ["sourceColumn"]
       17 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 2 0
        3 NEWTABLE                         R1 2 0
        5 LOADK                            R2 K0 ["rbxasset://textures/Debugger/debugger_arrow.png"]
        6 SETTABLEKS                       R2 R1 K1 ["Image"]
        8 GETIMPORT                        R2 K4 [UDim2.fromOffset]
       10 LOADN                            R3 14
       11 LOADN                            R4 14
       12 CALL                             R2 2 1
       13 SETTABLEKS                       R2 R1 K5 ["Size"]
       15 SETTABLEKS                       R1 R0 K6 ["LeftIcon"]
       17 LOADK                            R1 K7 [""]
       18 SETTABLEKS                       R1 R0 K8 ["Value"]
       20 NEWTABLE                         R1 2 0
       22 NEWTABLE                         R2 2 0
       24 LOADK                            R3 K9 ["rbxasset://textures/Debugger/debugger_arrow_curve_left.png"]
       25 SETTABLEKS                       R3 R2 K1 ["Image"]
       27 GETIMPORT                        R3 K4 [UDim2.fromOffset]
       29 LOADN                            R4 14
       30 LOADN                            R5 14
       31 CALL                             R3 2 1
       32 SETTABLEKS                       R3 R2 K5 ["Size"]
       34 SETTABLEKS                       R2 R1 K6 ["LeftIcon"]
       36 LOADK                            R2 K7 [""]
       37 SETTABLEKS                       R2 R1 K8 ["Value"]
       39 DUPCLOSURE                       R2 K10 [PROTO_0]
       40 DUPCLOSURE                       R3 K11 [PROTO_1]
       41 DUPTABLE                         R4 K16 [{"new", "fromData", "ICON_FRAME_TOP", "ICON_CURRENT_FRAME"}]
       42 SETTABLEKS                       R2 R4 K12 ["new"]
       44 SETTABLEKS                       R3 R4 K13 ["fromData"]
       46 SETTABLEKS                       R0 R4 K14 ["ICON_FRAME_TOP"]
       48 SETTABLEKS                       R1 R4 K15 ["ICON_CURRENT_FRAME"]
       50 RETURN                           R4 1
