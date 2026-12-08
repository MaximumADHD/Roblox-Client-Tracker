PROTO_0:
        0 LOADK                            R3 K0 ["AnimationValueNodeDefinition"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_1:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["FindFirstChild"]
        3 CALL                             R2 2 1
        4 JUMPIF                           R2 ; [+1]
        5 RETURN                           R1 1
        6 LOADN                            R2 1
        7 LOADK                            R5 K1 ["%*%*"]
        8 MOVE                             R7 R1
        9 MOVE                             R8 R2
       10 NAMECALL                         R5 R5 K2 ["format"]
       12 CALL                             R5 3 1
       13 NAMECALL                         R3 R0 K0 ["FindFirstChild"]
       15 CALL                             R3 2 1
       16 JUMPIFNOT                        R3 ; [+2]
       17 ADDK                             R2 R2 K3 [1]
       18 JUMPBACK                         ; [-12]
       19 LOADK                            R3 K1 ["%*%*"]
       20 MOVE                             R5 R1
       21 MOVE                             R6 R2
       22 NAMECALL                         R3 R3 K2 ["format"]
       24 CALL                             R3 3 1
       25 RETURN                           R3 1

PROTO_2:
        0 LOADK                            R3 K0 ["AnimationValueOutputDefinition"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_3:
        0 GETIMPORT                        R2 K2 [Instance.new]
        2 LOADK                            R3 K3 ["AnimationValueNodeDefinition"]
        3 CALL                             R2 1 1
        4 GETIMPORT                        R3 K6 [Enum.AnimationValueNodeType]
        6 GETTABLEKS                       R3 R3 K7 ["FeatureMatching"]
        8 SETTABLEKS                       R3 R2 K8 ["NodeType"]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K9 ["getUniqueValueNodeName"]
       13 MOVE                             R4 R1
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R5 R5 K10 ["FEATURE_MATCH_NODE_CLASSNAME"]
       17 CALL                             R3 2 1
       18 SETTABLEKS                       R3 R2 K11 ["Name"]
       20 SETTABLEKS                       R1 R2 K12 ["Parent"]
       22 MOVE                             R5 R2
       23 NAMECALL                         R3 R0 K13 ["instanceToId"]
       25 CALL                             R3 2 0
       26 RETURN                           R2 1

PROTO_4:
        0 GETIMPORT                        R3 K2 [Instance.new]
        2 LOADK                            R4 K3 ["AnimationValueNodeDefinition"]
        3 CALL                             R3 1 1
        4 GETIMPORT                        R4 K7 [Enum.AnimationValueNodeType.Expression]
        6 SETTABLEKS                       R4 R3 K8 ["NodeType"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K9 ["getUniqueValueNodeName"]
       11 MOVE                             R5 R1
       12 GETIMPORT                        R6 K7 [Enum.AnimationValueNodeType.Expression]
       14 GETTABLEKS                       R6 R6 K10 ["Name"]
       16 CALL                             R4 2 1
       17 SETTABLEKS                       R4 R3 K10 ["Name"]
       19 GETUPVAL                         R6 1
       20 GETTABLEKS                       R6 R6 K11 ["NODE_ATTRIBUTES"]
       22 GETTABLEKS                       R6 R6 K6 ["Expression"]
       24 LOADK                            R7 K12 [""]
       25 NAMECALL                         R4 R3 K13 ["SetAttribute"]
       27 CALL                             R4 3 0
       28 SETTABLEKS                       R1 R3 K14 ["Parent"]
       30 MOVE                             R6 R3
       31 NAMECALL                         R4 R0 K15 ["instanceToId"]
       33 CALL                             R4 2 0
       34 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["NODE_ATTRIBUTES"]
        3 GETTABLEKS                       R4 R4 K1 ["Expression"]
        5 MOVE                             R5 R1
        6 NAMECALL                         R2 R0 K2 ["SetAttribute"]
        8 CALL                             R2 3 0
        9 RETURN                           R0 0

PROTO_6:
        0 LOADK                            R3 K0 ["ObjectValue"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+11]
        5 LOADB                            R1 0
        6 GETTABLEKS                       R2 R0 K2 ["Value"]
        8 JUMPIFEQKNIL                     R2 ; [+7]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K3 ["isValueOutputEndpoint"]
       13 GETTABLEKS                       R2 R0 K2 ["Value"]
       15 CALL                             R1 1 1
       16 RETURN                           R1 1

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
       16 GETTABLEKS                       R3 R0 K6 ["Util"]
       18 GETTABLEKS                       R3 R3 K8 ["Instances"]
       20 GETTABLEKS                       R3 R3 K9 ["InstanceRegistry"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K10 ["Parent"]
       27 GETTABLEKS                       R4 R4 K11 ["NodeGraphing"]
       29 CALL                             R3 1 1
       30 NEWTABLE                         R4 8 0
       32 DUPCLOSURE                       R5 K12 [PROTO_0]
       33 SETTABLEKS                       R5 R4 K13 ["isValueNode"]
       35 DUPCLOSURE                       R5 K14 [PROTO_1]
       36 SETTABLEKS                       R5 R4 K15 ["getUniqueValueNodeName"]
       38 DUPCLOSURE                       R5 K16 [PROTO_2]
       39 SETTABLEKS                       R5 R4 K17 ["isValueOutputEndpoint"]
       41 DUPCLOSURE                       R5 K18 [PROTO_3]
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R1
       44 SETTABLEKS                       R5 R4 K19 ["createFeatureMatchNodeInstance"]
       46 DUPCLOSURE                       R5 K20 [PROTO_4]
       47 CAPTURE                          VAL R4
       48 CAPTURE                          VAL R1
       49 SETTABLEKS                       R5 R4 K21 ["getOrCreateExpressionInstance"]
       51 DUPCLOSURE                       R5 K22 [PROTO_5]
       52 CAPTURE                          VAL R1
       53 SETTABLEKS                       R5 R4 K23 ["setExpressionNodeValue"]
       55 DUPCLOSURE                       R5 K24 [PROTO_6]
       56 CAPTURE                          VAL R4
       57 SETTABLEKS                       R5 R4 K25 ["isAValueNodeWire"]
       59 RETURN                           R4 1
