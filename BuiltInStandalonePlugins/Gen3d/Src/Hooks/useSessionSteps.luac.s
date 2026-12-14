PROTO_0:
        0 DUPTABLE                         R2 K4 [{[1], ["run"], ["hasProgress"] = False}]
        1 DUPTABLE                         R3 K7 [{"id", "name"}]
        2 GETUPVAL                         R4 0
        3 LOADB                            R6 0
        4 NAMECALL                         R4 R4 K8 ["GenerateGUID"]
        6 CALL                             R4 2 1
        7 SETTABLEKS                       R4 R3 K5 ["id"]
        9 SETTABLEKS                       R0 R3 K6 ["name"]
       11 SETTABLEKS                       R3 R2 K0 ["step"]
       13 SETTABLEKS                       R1 R2 K1 ["run"]
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K9 ["current"]
       18 GETTABLEKS                       R4 R2 K0 ["step"]
       20 GETTABLEKS                       R4 R4 K5 ["id"]
       22 SETTABLE                         R2 R3 R4
       23 GETUPVAL                         R3 2
       24 SETTABLEKS                       R2 R3 K9 ["current"]
       26 JUMPIFNOT                        R1 ; [+2]
       27 MOVE                             R3 R1
       28 CALL                             R3 0 0
       29 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFEQKNIL                     R1 ; [+7]
        5 GETTABLEKS                       R2 R1 K1 ["step"]
        7 GETTABLEKS                       R2 R2 K2 ["name"]
        9 JUMPIFEQ                         R2 R0 ; [+4]
       11 GETUPVAL                         R2 1
       12 MOVE                             R3 R0
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 SETTABLEKS                       R2 R1 K0 ["current"]
        4 JUMPIFNOT                        R0 ; [+5]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K0 ["current"]
        8 GETTABLE                         R1 R2 R0
        9 JUMP                             ; [+1]
       10 LOADNIL                          R1
       11 GETUPVAL                         R2 2
       12 SETTABLEKS                       R1 R2 K0 ["current"]
       14 JUMPIFNOT                        R1 ; [+6]
       15 GETTABLEKS                       R3 R1 K1 ["hasProgress"]
       17 JUMPIF                           R3 ; [+3]
       18 GETTABLEKS                       R2 R1 K2 ["run"]
       20 RETURN                           R2 1
       21 LOADNIL                          R2
       22 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+13]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["current"]
        7 JUMPIFEQKNIL                     R2 ; [+9]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K0 ["current"]
       12 JUMPIFEQ                         R0 R2 ; [+4]
       14 LOADB                            R2 1
       15 SETTABLEKS                       R2 R1 K1 ["hasProgress"]
       17 GETUPVAL                         R2 1
       18 SETTABLEKS                       R0 R2 K0 ["current"]
       20 JUMPIFNOT                        R1 ; [+3]
       21 GETTABLEKS                       R2 R1 K2 ["step"]
       23 RETURN                           R2 1
       24 LOADNIL                          R2
       25 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+5]
        4 GETTABLEKS                       R1 R0 K1 ["step"]
        6 GETTABLEKS                       R1 R1 K2 ["id"]
        8 RETURN                           R1 1
        9 LOADNIL                          R1
       10 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETTABLE                         R1 R2 R0
        4 JUMPIFNOT                        R1 ; [+3]
        5 LOADB                            R2 1
        6 SETTABLEKS                       R2 R1 K1 ["hasProgress"]
        8 RETURN                           R0 0

PROTO_7:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 DUPTABLE                         R1 K7 [{"begin", "edit", "restore", "finish", "stepFor", "currentStepId", "complete"}]
        5 SETTABLEKS                       R0 R1 K0 ["begin"]
        7 NEWCLOSURE                       R2 P1
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          VAL R0
       10 SETTABLEKS                       R2 R1 K1 ["edit"]
       12 NEWCLOSURE                       R2 P2
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U2
       16 SETTABLEKS                       R2 R1 K2 ["restore"]
       18 NEWCLOSURE                       R2 P3
       19 CAPTURE                          UPVAL U2
       20 SETTABLEKS                       R2 R1 K3 ["finish"]
       22 NEWCLOSURE                       R2 P4
       23 CAPTURE                          UPVAL U2
       24 CAPTURE                          UPVAL U3
       25 SETTABLEKS                       R2 R1 K4 ["stepFor"]
       27 NEWCLOSURE                       R2 P5
       28 CAPTURE                          UPVAL U2
       29 SETTABLEKS                       R2 R1 K5 ["currentStepId"]
       31 NEWCLOSURE                       R2 P6
       32 CAPTURE                          UPVAL U1
       33 SETTABLEKS                       R2 R1 K6 ["complete"]
       35 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useRef"]
        3 NEWTABLE                         R1 0 0
        5 CALL                             R0 1 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["useRef"]
        9 LOADNIL                          R2
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K0 ["useRef"]
       14 LOADNIL                          R3
       15 CALL                             R2 1 1
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K1 ["useMemo"]
       19 NEWCLOSURE                       R4 P0
       20 CAPTURE                          UPVAL U1
       21 CAPTURE                          VAL R0
       22 CAPTURE                          VAL R1
       23 CAPTURE                          VAL R2
       24 NEWTABLE                         R5 0 0
       26 CALL                             R3 2 -1
       27 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Util"]
       26 GETTABLEKS                       R4 R4 K14 ["BoxSessionsViewModel"]
       28 CALL                             R3 1 1
       29 DUPCLOSURE                       R4 K15 [PROTO_8]
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R0
       32 RETURN                           R4 1
