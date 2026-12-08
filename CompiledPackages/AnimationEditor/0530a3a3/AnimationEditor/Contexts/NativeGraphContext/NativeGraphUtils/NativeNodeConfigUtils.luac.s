PROTO_0:
        0 LOADK                            R5 K0 ["Configuration"]
        1 NAMECALL                         R3 R0 K1 ["IsA"]
        3 CALL                             R3 2 1
        4 JUMPIFNOT                        R3 ; [+1]
        5 RETURN                           R0 1
        6 JUMPIF                           R2 ; [+7]
        7 MOVE                             R5 R1
        8 NAMECALL                         R3 R0 K2 ["FindFirstChild"]
       10 CALL                             R3 2 1
       11 JUMPIFEQKNIL                     R3 ; [+2]
       13 RETURN                           R3 1
       14 GETIMPORT                        R3 K5 [Instance.new]
       16 LOADK                            R4 K0 ["Configuration"]
       17 CALL                             R3 1 1
       18 SETTABLEKS                       R1 R3 K6 ["Name"]
       20 SETTABLEKS                       R0 R3 K7 ["Parent"]
       22 RETURN                           R3 1

PROTO_1:
        0 LOADK                            R3 K0 ["Configuration"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_2:
        0 LOADK                            R4 K0 ["Configuration"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+6]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["of"]
        8 MOVE                             R3 R0
        9 CALL                             R2 1 -1
       10 RETURN                           R2 -1
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K3 ["getOrCreateConfigInstance"]
       14 MOVE                             R3 R0
       15 MOVE                             R4 R1
       16 CALL                             R2 2 0
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K4 ["observeFirstNamedChild"]
       20 MOVE                             R3 R0
       21 DUPCLOSURE                       R4 K5 [PROTO_1]
       22 MOVE                             R5 R1
       23 CALL                             R2 3 1
       24 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getOrCreateConfigInstance"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["NODE_CONFIGURATION_NAME"]
        7 CALL                             R1 2 1
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K2 ["NODE_ATTRIBUTES"]
       11 GETTABLEKS                       R4 R4 K3 ["Position"]
       13 NAMECALL                         R2 R1 K4 ["GetAttribute"]
       15 CALL                             R2 2 1
       16 FASTCALL1                        TYPEOF R2 ; [+3]
       17 MOVE                             R5 R2
       18 GETIMPORT                        R4 K6 [typeof]
       20 CALL                             R4 1 1
       21 JUMPIFNOTEQKS                    R4 K7 ["Vector2"] ; [+3]
       23 MOVE                             R3 R2
       24 RETURN                           R3 1
       25 LOADNIL                          R3
       26 RETURN                           R3 1

PROTO_4:
        0 GETIMPORT                        R2 K2 [Vector2.new]
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K3 ["CHILD_WIDTH"]
        5 MINUS                            R3 R4
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K5 ["WELL_KNOWN_HEADER_HEIGHT"]
        9 DIVK                             R4 R5 K4 [2]
       10 CALL                             R2 2 1
       11 ADD                              R1 R0 R2
       12 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getOrCreateConfigInstance"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["NODE_CONFIGURATION_NAME"]
        7 CALL                             R2 2 1
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K2 ["NODE_ATTRIBUTES"]
       11 GETTABLEKS                       R5 R5 K3 ["Position"]
       13 MOVE                             R6 R1
       14 NAMECALL                         R3 R2 K4 ["SetAttribute"]
       16 CALL                             R3 3 0
       17 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getOrCreateConfigInstance"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["NODE_CONFIGURATION_NAME"]
        7 CALL                             R2 2 1
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K2 ["NODE_ATTRIBUTES"]
       11 GETTABLEKS                       R5 R5 K3 ["Size"]
       13 MOVE                             R6 R1
       14 NAMECALL                         R3 R2 K4 ["SetAttribute"]
       16 CALL                             R3 3 0
       17 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getOrCreateConfigInstance"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["NODE_CONFIGURATION_NAME"]
        7 CALL                             R2 2 1
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K2 ["NODE_ATTRIBUTES"]
       11 GETTABLEKS                       R5 R5 K3 ["Collapsed"]
       13 MOVE                             R6 R1
       14 NAMECALL                         R3 R2 K4 ["SetAttribute"]
       16 CALL                             R3 3 0
       17 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getOrCreateConfigInstance"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["NODE_CONFIGURATION_NAME"]
        7 CALL                             R2 2 1
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K2 ["NODE_ATTRIBUTES"]
       11 GETTABLEKS                       R5 R5 K3 ["DisplayName"]
       13 MOVE                             R6 R1
       14 NAMECALL                         R3 R2 K4 ["SetAttribute"]
       16 CALL                             R3 3 0
       17 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getOrCreateConfigInstance"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["NODE_CONFIGURATION_NAME"]
        7 CALL                             R2 2 1
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K2 ["NODE_ATTRIBUTES"]
       11 GETTABLEKS                       R5 R5 K3 ["ZIndex"]
       13 MOVE                             R6 R1
       14 NAMECALL                         R3 R2 K4 ["SetAttribute"]
       16 CALL                             R3 3 0
       17 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getOrCreateConfigInstance"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["NODE_CONFIGURATION_NAME"]
        7 CALL                             R2 2 1
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K2 ["NODE_ATTRIBUTES"]
       11 GETTABLEKS                       R5 R5 K3 ["ViewState"]
       13 MOVE                             R6 R1
       14 NAMECALL                         R3 R2 K4 ["SetAttribute"]
       16 CALL                             R3 3 0
       17 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["Constants"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["Signals"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Util"]
       25 GETTABLEKS                       R4 R4 K9 ["Signals"]
       27 GETTABLEKS                       R4 R4 K10 ["SignalsInstanceUtils"]
       29 CALL                             R3 1 1
       30 NEWTABLE                         R4 16 0
       32 DUPCLOSURE                       R5 K11 [PROTO_0]
       33 SETTABLEKS                       R5 R4 K12 ["getOrCreateConfigInstance"]
       35 DUPCLOSURE                       R5 K13 [PROTO_2]
       36 CAPTURE                          VAL R3
       37 CAPTURE                          VAL R4
       38 SETTABLEKS                       R5 R4 K14 ["observeOrCreateConfigInstance"]
       40 DUPCLOSURE                       R5 K15 [PROTO_3]
       41 CAPTURE                          VAL R4
       42 CAPTURE                          VAL R1
       43 SETTABLEKS                       R5 R4 K16 ["getNodePosition"]
       45 DUPCLOSURE                       R5 K17 [PROTO_4]
       46 CAPTURE                          VAL R1
       47 SETTABLEKS                       R5 R4 K18 ["predictOutputPosition"]
       49 DUPCLOSURE                       R5 K19 [PROTO_5]
       50 CAPTURE                          VAL R4
       51 CAPTURE                          VAL R1
       52 SETTABLEKS                       R5 R4 K20 ["setNodePosition"]
       54 DUPCLOSURE                       R5 K21 [PROTO_6]
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R1
       57 SETTABLEKS                       R5 R4 K22 ["setNodeSize"]
       59 DUPCLOSURE                       R5 K23 [PROTO_7]
       60 CAPTURE                          VAL R4
       61 CAPTURE                          VAL R1
       62 SETTABLEKS                       R5 R4 K24 ["setNodeIsCollapsed"]
       64 DUPCLOSURE                       R5 K25 [PROTO_8]
       65 CAPTURE                          VAL R4
       66 CAPTURE                          VAL R1
       67 SETTABLEKS                       R5 R4 K26 ["setDisplayName"]
       69 DUPCLOSURE                       R5 K27 [PROTO_9]
       70 CAPTURE                          VAL R4
       71 CAPTURE                          VAL R1
       72 SETTABLEKS                       R5 R4 K28 ["setZIndex"]
       74 DUPCLOSURE                       R5 K29 [PROTO_10]
       75 CAPTURE                          VAL R4
       76 CAPTURE                          VAL R1
       77 SETTABLEKS                       R5 R4 K30 ["setViewState"]
       79 RETURN                           R4 1
