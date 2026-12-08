PROTO_0:
        0 NAMECALL                         R1 R0 K0 ["GetSelectedRibbonTool"]
        2 CALL                             R1 1 1
        3 GETIMPORT                        R2 K4 [Enum.RibbonTool.Select]
        5 JUMPIFEQ                         R1 R2 ; [+11]
        7 GETIMPORT                        R3 K4 [Enum.RibbonTool.Select]
        9 GETIMPORT                        R4 K7 [UDim2.fromOffset]
       11 LOADN                            R5 0
       12 LOADN                            R6 0
       13 CALL                             R4 2 -1
       14 NAMECALL                         R1 R0 K8 ["SelectRibbonTool"]
       16 CALL                             R1 -1 0
       17 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R2 0 0
        3 NAMECALL                         R0 R0 K0 ["Set"]
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 LENGTH                           R1 R0
        5 JUMPIFNOTEQKN                    R1 K1 [0] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 DUPTABLE                         R1 K6 [{["context"], ["anchor"], ["requiresScreenshot"] = False}]
       10 DUPTABLE                         R2 K10 [{["kind"] = "selection", ["objects"]}]
       11 SETTABLEKS                       R0 R2 K9 ["objects"]
       13 SETTABLEKS                       R2 R1 K2 ["context"]
       15 GETUPVAL                         R2 1
       16 MOVE                             R3 R0
       17 GETUPVAL                         R4 2
       18 NAMECALL                         R4 R4 K11 ["GetMouseLocation"]
       20 CALL                             R4 1 -1
       21 CALL                             R2 -1 1
       22 SETTABLEKS                       R2 R1 K3 ["anchor"]
       24 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["IsDescendantOf"]
        4 CALL                             R0 2 1
        5 JUMPIF                           R0 ; [+2]
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 1
        9 CALL                             R0 0 1
       10 GETUPVAL                         R1 2
       11 MOVE                             R2 R0
       12 CALL                             R1 1 0
       13 JUMPIFNOT                        R0 ; [+3]
       14 GETTABLEKS                       R1 R0 K1 ["anchor"]
       16 JUMP                             ; [+1]
       17 LOADNIL                          R1
       18 JUMPIFNOT                        R1 ; [+19]
       19 GETTABLEKS                       R2 R1 K2 ["kind"]
       21 JUMPIFNOTEQKS                    R2 K3 ["world"] ; [+16]
       23 GETTABLEKS                       R2 R1 K4 ["part"]
       25 JUMPIFNOT                        R2 ; [+12]
       26 GETTABLEKS                       R2 R1 K4 ["part"]
       28 GETTABLEKS                       R3 R2 K5 ["AncestryChanged"]
       30 NEWCLOSURE                       R5 P0
       31 CAPTURE                          VAL R2
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          UPVAL U4
       34 NAMECALL                         R3 R3 K6 ["Connect"]
       36 CALL                             R3 2 1
       37 SETUPVAL                         R3 0
       38 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K0 ["Disconnect"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_6:
        0 LOADNIL                          R1
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R1
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          VAL R2
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K0 ["SelectionChanged"]
       10 MOVE                             R5 R2
       11 NAMECALL                         R3 R3 K1 ["Connect"]
       13 CALL                             R3 2 1
       14 MOVE                             R4 R2
       15 CALL                             R4 0 0
       16 NEWCLOSURE                       R4 P1
       17 CAPTURE                          VAL R3
       18 CAPTURE                          REF R1
       19 CLOSEUPVALS                      R1
       20 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Selection"]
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
       27 GETTABLEKS                       R5 R3 K12 ["Tools"]
       29 GETTABLEKS                       R5 R5 K13 ["Types"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K11 [require]
       34 GETTABLEKS                       R6 R3 K14 ["Adapters"]
       36 GETTABLEKS                       R6 R6 K15 ["Studio"]
       38 GETTABLEKS                       R6 R6 K16 ["findSelectionAnchor"]
       40 CALL                             R5 1 1
       41 DUPCLOSURE                       R6 K17 [PROTO_0]
       42 DUPCLOSURE                       R7 K18 [PROTO_1]
       43 CAPTURE                          VAL R0
       44 DUPCLOSURE                       R8 K19 [PROTO_2]
       45 CAPTURE                          VAL R0
       46 CAPTURE                          VAL R5
       47 CAPTURE                          VAL R1
       48 DUPCLOSURE                       R9 K20 [PROTO_6]
       49 CAPTURE                          VAL R8
       50 CAPTURE                          VAL R2
       51 CAPTURE                          VAL R0
       52 DUPTABLE                         R10 K24 [{"activate", "clear", "subscribe"}]
       53 SETTABLEKS                       R6 R10 K21 ["activate"]
       55 SETTABLEKS                       R7 R10 K22 ["clear"]
       57 SETTABLEKS                       R9 R10 K23 ["subscribe"]
       59 RETURN                           R10 1
