PROTO_0:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["peek"]
        3 GETTABLEKS                       R7 R0 K1 ["interactiveRow"]
        5 CALL                             R6 1 1
        6 JUMPIF                           R6 ; [+9]
        7 GETUPVAL                         R6 1
        8 MOVE                             R7 R0
        9 MOVE                             R8 R1
       10 MOVE                             R9 R2
       11 MOVE                             R10 R3
       12 MOVE                             R11 R4
       13 MOVE                             R12 R5
       14 CALL                             R6 6 -1
       15 RETURN                           R6 -1
       16 GETIMPORT                        R6 K4 [table.clone]
       18 MOVE                             R7 R0
       19 CALL                             R6 1 1
       20 LOADNIL                          R7
       21 SETTABLEKS                       R7 R6 K1 ["interactiveRow"]
       23 DUPTABLE                         R7 K6 [{"affordance"}]
       24 GETUPVAL                         R8 2
       25 GETTABLEKS                       R8 R8 K7 ["Background"]
       27 SETTABLEKS                       R8 R7 K5 ["affordance"]
       29 SETTABLEKS                       R7 R6 K8 ["stateLayer"]
       31 GETUPVAL                         R7 1
       32 MOVE                             R8 R6
       33 MOVE                             R9 R1
       34 MOVE                             R10 R2
       35 MOVE                             R11 R3
       36 MOVE                             R12 R4
       37 MOVE                             R13 R5
       38 CALL                             R7 6 -1
       39 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Blox"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["BloxComponents"]
       23 GETTABLEKS                       R3 R3 K10 ["View"]
       25 GETTABLEKS                       R4 R2 K11 ["Enums"]
       27 GETTABLEKS                       R4 R4 K12 ["StateLayerAffordance"]
       29 DUPCLOSURE                       R5 K13 [PROTO_0]
       30 CAPTURE                          VAL R1
       31 CAPTURE                          VAL R3
       32 CAPTURE                          VAL R4
       33 RETURN                           R5 1
