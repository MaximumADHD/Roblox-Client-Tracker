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
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 LOADB                            R7 1
        7 SETTABLE                         R7 R1 R6
        8 FORGLOOP                         R2 2 ; [-3]
       10 GETUPVAL                         R2 0
       11 NAMECALL                         R2 R2 K0 ["Get"]
       13 CALL                             R2 1 1
       14 NEWTABLE                         R3 0 0
       16 MOVE                             R4 R2
       17 LOADNIL                          R5
       18 LOADNIL                          R6
       19 FORGPREP                         R4
       20 GETTABLE                         R9 R1 R8
       21 JUMPIF                           R9 ; [+7]
       22 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       24 MOVE                             R10 R3
       25 MOVE                             R11 R8
       26 GETIMPORT                        R9 K3 [table.insert]
       28 CALL                             R9 2 0
       29 FORGLOOP                         R4 2 ; [-10]
       31 LENGTH                           R4 R3
       32 LENGTH                           R5 R2
       33 JUMPIFEQ                         R4 R5 ; [+6]
       35 GETUPVAL                         R4 0
       36 MOVE                             R6 R3
       37 NAMECALL                         R4 R4 K4 ["Set"]
       39 CALL                             R4 2 0
       40 RETURN                           R0 0

PROTO_2:
        0 LOADK                            R1 K0 ["%* %* selected"]
        1 LENGTH                           R3 R0
        2 LENGTH                           R5 R0
        3 JUMPIFNOTEQKN                    R5 K1 [1] ; [+3]
        5 LOADK                            R4 K2 ["object"]
        6 JUMP                             ; [+1]
        7 LOADK                            R4 K3 ["objects"]
        8 NAMECALL                         R1 R1 K4 ["format"]
       10 CALL                             R1 3 1
       11 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_4:
        0 LENGTH                           R1 R0
        1 JUMPIFNOTEQKN                    R1 K0 [0] ; [+3]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 DUPTABLE                         R1 K7 [{["context"], ["anchor"], ["requiresScreenshot"] = False, ["label"], ["release"]}]
        6 DUPTABLE                         R2 K11 [{["kind"] = "selection", ["objects"]}]
        7 SETTABLEKS                       R0 R2 K10 ["objects"]
        9 SETTABLEKS                       R2 R1 K1 ["context"]
       11 GETUPVAL                         R2 0
       12 MOVE                             R3 R0
       13 GETUPVAL                         R4 1
       14 NAMECALL                         R4 R4 K12 ["GetMouseLocation"]
       16 CALL                             R4 1 -1
       17 CALL                             R2 -1 1
       18 SETTABLEKS                       R2 R1 K2 ["anchor"]
       20 LOADK                            R2 K13 ["%* %* selected"]
       21 LENGTH                           R4 R0
       22 LENGTH                           R6 R0
       23 JUMPIFNOTEQKN                    R6 K14 [1] ; [+3]
       25 LOADK                            R5 K15 ["object"]
       26 JUMP                             ; [+1]
       27 LOADK                            R5 K10 ["objects"]
       28 NAMECALL                         R2 R2 K16 ["format"]
       30 CALL                             R2 3 1
       31 SETTABLEKS                       R2 R1 K5 ["label"]
       33 NEWCLOSURE                       R2 P0
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          VAL R0
       36 SETTABLEKS                       R2 R1 K6 ["release"]
       38 RETURN                           R1 1

PROTO_5:
        0 GETTABLEKS                       R2 R0 K0 ["context"]
        2 GETTABLEKS                       R3 R2 K1 ["kind"]
        4 JUMPIFNOTEQKS                    R3 K2 ["selection"] ; [+7]
        6 GETTABLEKS                       R4 R2 K3 ["objects"]
        8 LENGTH                           R3 R4
        9 LENGTH                           R4 R1
       10 JUMPIFEQ                         R3 R4 ; [+3]
       12 LOADB                            R3 0
       13 RETURN                           R3 1
       14 MOVE                             R3 R1
       15 LOADNIL                          R4
       16 LOADNIL                          R5
       17 FORGPREP                         R3
       18 GETTABLEKS                       R9 R2 K3 ["objects"]
       20 GETTABLE                         R8 R9 R6
       21 JUMPIFEQ                         R8 R7 ; [+3]
       23 LOADB                            R8 0
       24 RETURN                           R8 1
       25 FORGLOOP                         R3 2 ; [-8]
       27 LOADB                            R3 1
       28 RETURN                           R3 1

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["anchor"]
        2 GETTABLEKS                       R3 R1 K1 ["kind"]
        4 JUMPIFNOTEQKS                    R3 K2 ["world"] ; [+4]
        6 GETTABLEKS                       R2 R1 K3 ["part"]
        8 RETURN                           R2 1
        9 LOADNIL                          R2
       10 RETURN                           R2 1

PROTO_7:
        0 MOVE                             R2 R1
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 JUMPIFEQ                         R0 R6 ; [+6]
        6 MOVE                             R9 R6
        7 NAMECALL                         R7 R0 K0 ["IsDescendantOf"]
        9 CALL                             R7 2 1
       10 JUMPIFNOT                        R7 ; [+2]
       11 LOADB                            R7 1
       12 RETURN                           R7 1
       13 FORGLOOP                         R2 2 ; [-10]
       15 LOADB                            R2 0
       16 RETURN                           R2 1

PROTO_8:
        0 JUMPIFEQKNIL                     R0 ; [+30]
        2 GETTABLEKS                       R3 R0 K0 ["context"]
        4 GETTABLEKS                       R4 R3 K1 ["kind"]
        6 JUMPIFNOTEQKS                    R4 K2 ["selection"] ; [+7]
        8 GETTABLEKS                       R5 R3 K3 ["objects"]
       10 LENGTH                           R4 R5
       11 LENGTH                           R5 R1
       12 JUMPIFEQ                         R4 R5 ; [+3]
       14 LOADB                            R2 0
       15 JUMP                             ; [+14]
       16 MOVE                             R4 R1
       17 LOADNIL                          R5
       18 LOADNIL                          R6
       19 FORGPREP                         R4
       20 GETTABLEKS                       R10 R3 K3 ["objects"]
       22 GETTABLE                         R9 R10 R7
       23 JUMPIFEQ                         R9 R8 ; [+3]
       25 LOADB                            R2 0
       26 JUMP                             ; [+3]
       27 FORGLOOP                         R4 2 ; [-8]
       29 LOADB                            R2 1
       30 JUMPIF                           R2 ; [+2]
       31 LOADB                            R2 1
       32 RETURN                           R2 1
       33 GETTABLEKS                       R3 R0 K4 ["anchor"]
       35 GETTABLEKS                       R4 R3 K1 ["kind"]
       37 JUMPIFNOTEQKS                    R4 K5 ["world"] ; [+4]
       39 GETTABLEKS                       R2 R3 K6 ["part"]
       41 JUMP                             ; [+1]
       42 LOADNIL                          R2
       43 JUMPIFNOTEQKNIL                  R2 ; [+3]
       45 LOADB                            R3 0
       46 RETURN                           R3 1
       47 GETUPVAL                         R6 0
       48 NAMECALL                         R4 R2 K7 ["IsDescendantOf"]
       50 CALL                             R4 2 1
       51 NOT                              R3 R4
       52 JUMPIF                           R3 ; [+17]
       53 MOVE                             R5 R1
       54 LOADNIL                          R6
       55 LOADNIL                          R7
       56 FORGPREP                         R5
       57 JUMPIFEQ                         R2 R9 ; [+6]
       59 MOVE                             R12 R9
       60 NAMECALL                         R10 R2 K7 ["IsDescendantOf"]
       62 CALL                             R10 2 1
       63 JUMPIFNOT                        R10 ; [+2]
       64 LOADB                            R4 1
       65 JUMP                             ; [+3]
       66 FORGLOOP                         R5 2 ; [-10]
       68 LOADB                            R4 0
       69 NOT                              R3 R4
       70 RETURN                           R3 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R1 0
        3 NAMECALL                         R1 R1 K0 ["Disconnect"]
        5 CALL                             R1 1 0
        6 LOADNIL                          R1
        7 SETUPVAL                         R1 0
        8 JUMPIFNOT                        R0 ; [+11]
        9 GETTABLEKS                       R2 R0 K1 ["anchor"]
       11 GETTABLEKS                       R3 R2 K2 ["kind"]
       13 JUMPIFNOTEQKS                    R3 K3 ["world"] ; [+4]
       15 GETTABLEKS                       R1 R2 K4 ["part"]
       17 JUMP                             ; [+3]
       18 LOADNIL                          R1
       19 JUMP                             ; [+1]
       20 LOADNIL                          R1
       21 JUMPIFNOT                        R1 ; [+8]
       22 GETTABLEKS                       R2 R1 K5 ["AncestryChanged"]
       24 NEWCLOSURE                       R4 P0
       25 CAPTURE                          UPVAL U1
       26 NAMECALL                         R2 R2 K6 ["Connect"]
       28 CALL                             R2 2 1
       29 SETUPVAL                         R2 0
       30 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 GETUPVAL                         R2 2
        6 CALL                             R2 0 1
        7 MOVE                             R3 R0
        8 CALL                             R1 2 1
        9 JUMPIFNOT                        R1 ; [+5]
       10 GETUPVAL                         R1 3
       11 GETUPVAL                         R2 4
       12 MOVE                             R3 R0
       13 CALL                             R2 1 1
       14 CALL                             R1 1 0
       15 GETUPVAL                         R1 5
       16 GETUPVAL                         R2 2
       17 CALL                             R2 0 -1
       18 CALL                             R1 -1 0
       19 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K0 ["Disconnect"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_13:
        0 LOADNIL                          R2
        1 LOADNIL                          R3
        2 NEWCLOSURE                       R4 P0
        3 CAPTURE                          REF R2
        4 CAPTURE                          REF R3
        5 NEWCLOSURE                       R3 P1
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          VAL R1
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R4
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K0 ["SelectionChanged"]
       15 MOVE                             R7 R3
       16 NAMECALL                         R5 R5 K1 ["Connect"]
       18 CALL                             R5 2 1
       19 MOVE                             R6 R3
       20 CALL                             R6 0 0
       21 NEWCLOSURE                       R6 P2
       22 CAPTURE                          VAL R5
       23 CAPTURE                          REF R2
       24 CLOSEUPVALS                      R2
       25 RETURN                           R6 1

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
       45 DUPCLOSURE                       R9 K20 [PROTO_4]
       46 CAPTURE                          VAL R5
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R7
       49 DUPCLOSURE                       R10 K21 [PROTO_5]
       50 DUPCLOSURE                       R11 K22 [PROTO_6]
       51 DUPCLOSURE                       R12 K23 [PROTO_7]
       52 DUPCLOSURE                       R13 K24 [PROTO_8]
       53 CAPTURE                          VAL R2
       54 DUPCLOSURE                       R14 K25 [PROTO_13]
       55 CAPTURE                          VAL R0
       56 CAPTURE                          VAL R13
       57 CAPTURE                          VAL R9
       58 DUPTABLE                         R15 K28 [{"activate", "subscribe"}]
       59 SETTABLEKS                       R6 R15 K26 ["activate"]
       61 SETTABLEKS                       R14 R15 K27 ["subscribe"]
       63 RETURN                           R15 1
