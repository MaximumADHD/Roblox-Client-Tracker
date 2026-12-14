PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantGen3dMcpArgsParity"]
        3 JUMPIFNOT                        R1 ; [+7]
        4 JUMPIFEQKNIL                     R0 ; [+6]
        6 GETTABLEKS                       R1 R0 K1 ["internal"]
        8 JUMPIF                           R1 ; [+2]
        9 GETUPVAL                         R1 1
       10 RETURN                           R1 1
       11 GETUPVAL                         R1 2
       12 RETURN                           R1 1

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          VAL R0
        4 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Flags"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Tools"]
       16 GETTABLEKS                       R3 R3 K8 ["ToolTypes"]
       18 CALL                             R2 1 1
       19 DUPCLOSURE                       R3 K9 [PROTO_1]
       20 CAPTURE                          VAL R1
       21 RETURN                           R3 1
