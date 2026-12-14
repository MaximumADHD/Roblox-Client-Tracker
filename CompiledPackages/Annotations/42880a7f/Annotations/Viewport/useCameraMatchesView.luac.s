PROTO_0:
        0 GETTABLEKS                       R2 R1 K0 ["camera"]
        2 JUMPIFNOT                        R0 ; [+1]
        3 JUMPIF                           R2 ; [+2]
        4 LOADB                            R3 0
        5 RETURN                           R3 1
        6 GETTABLEKS                       R3 R0 K1 ["CFrame"]
        8 LOADB                            R4 0
        9 GETTABLEKS                       R6 R3 K2 ["Position"]
       11 GETTABLEKS                       R7 R2 K3 ["transform"]
       13 GETTABLEKS                       R7 R7 K2 ["Position"]
       15 SUB                              R5 R6 R7
       16 GETTABLEKS                       R5 R5 K4 ["Magnitude"]
       18 LOADK                            R6 K5 [0.01]
       19 JUMPIFNOTLT                      R5 R6 ; [+48]
       21 LOADB                            R4 0
       22 GETTABLEKS                       R5 R3 K6 ["LookVector"]
       24 GETTABLEKS                       R7 R2 K3 ["transform"]
       26 GETTABLEKS                       R7 R7 K6 ["LookVector"]
       28 NAMECALL                         R5 R5 K7 ["Dot"]
       30 CALL                             R5 2 1
       31 LOADK                            R6 K8 [0.99999]
       32 JUMPIFNOTLT                      R6 R5 ; [+35]
       34 LOADB                            R4 0
       35 GETTABLEKS                       R5 R3 K9 ["UpVector"]
       37 GETTABLEKS                       R7 R2 K3 ["transform"]
       39 GETTABLEKS                       R7 R7 K9 ["UpVector"]
       41 NAMECALL                         R5 R5 K7 ["Dot"]
       43 CALL                             R5 2 1
       44 LOADK                            R6 K8 [0.99999]
       45 JUMPIFNOTLT                      R6 R5 ; [+22]
       47 LOADB                            R4 0
       48 GETTABLEKS                       R7 R0 K10 ["FieldOfView"]
       50 GETTABLEKS                       R8 R2 K11 ["fieldOfView"]
       52 SUB                              R6 R7 R8
       53 FASTCALL1                        MATH_ABS R6 ; [+2]
       54 GETIMPORT                        R5 K14 [math.abs]
       56 CALL                             R5 1 1
       57 LOADK                            R6 K5 [0.01]
       58 JUMPIFNOTLT                      R5 R6 ; [+9]
       60 GETTABLEKS                       R5 R0 K15 ["FieldOfViewMode"]
       62 GETTABLEKS                       R6 R2 K16 ["fieldOfViewMode"]
       64 JUMPIFEQ                         R5 R6 ; [+2]
       66 LOADB                            R4 0 +1
       67 LOADB                            R4 1
       68 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["CurrentCamera"]
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 1
        6 GETUPVAL                         R1 3
        7 NAMECALL                         R1 R1 K1 ["getValue"]
        9 CALL                             R1 1 1
       10 JUMPIFEQ                         R1 R0 ; [+4]
       12 GETUPVAL                         R1 4
       13 MOVE                             R2 R0
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 GETUPVAL                         R1 0
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K0 ["CurrentCamera"]
       10 GETUPVAL                         R3 2
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 3
       13 NAMECALL                         R2 R2 K1 ["getValue"]
       15 CALL                             R2 1 1
       16 JUMPIFEQ                         R2 R1 ; [+4]
       18 GETUPVAL                         R2 4
       19 MOVE                             R3 R1
       20 CALL                             R2 1 0
       21 GETUPVAL                         R1 5
       22 GETTABLEKS                       R1 R1 K2 ["RenderStepped"]
       24 MOVE                             R3 R0
       25 NAMECALL                         R1 R1 K3 ["Connect"]
       27 CALL                             R1 2 1
       28 NEWCLOSURE                       R2 P1
       29 CAPTURE                          VAL R1
       30 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useBinding"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K1 ["CurrentCamera"]
        7 MOVE                             R4 R0
        8 CALL                             R2 2 1
        9 CALL                             R1 1 2
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K2 ["useEffect"]
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          VAL R0
       17 CAPTURE                          VAL R1
       18 CAPTURE                          VAL R2
       19 CAPTURE                          UPVAL U3
       20 NEWTABLE                         R5 0 3
       22 MOVE                             R6 R0
       23 MOVE                             R7 R1
       24 MOVE                             R8 R2
       25 SETLIST                          R5 R6 3 [1]
       27 CALL                             R3 2 0
       28 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["Workspace"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 LOADK                            R4 K7 ["Annotations"]
       16 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R2 K11 ["Parent"]
       23 GETTABLEKS                       R4 R4 K12 ["React"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K10 [require]
       28 GETTABLEKS                       R5 R2 K13 ["Viewport"]
       30 GETTABLEKS                       R5 R5 K14 ["Types"]
       32 CALL                             R4 1 1
       33 DUPCLOSURE                       R5 K15 [PROTO_0]
       34 DUPCLOSURE                       R6 K16 [PROTO_4]
       35 CAPTURE                          VAL R3
       36 CAPTURE                          VAL R5
       37 CAPTURE                          VAL R1
       38 CAPTURE                          VAL R0
       39 RETURN                           R6 1
