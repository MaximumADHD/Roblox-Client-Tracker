PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setIsPlayControlsDisabled"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R2 R0 K2 ["switchToStateAsyncRef"]
        9 GETTABLEKS                       R3 R1 K3 ["switchToStateAsync"]
       11 SETTABLEKS                       R3 R2 K4 ["current"]
       13 GETUPVAL                         R2 2
       14 NEWTABLE                         R3 0 0
       16 CALL                             R2 1 1
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R3 R3 K5 ["useEffect"]
       20 NEWCLOSURE                       R4 P0
       21 CAPTURE                          VAL R0
       22 CAPTURE                          VAL R2
       23 NEWTABLE                         R5 0 2
       25 GETTABLEKS                       R6 R0 K6 ["setIsPlayControlsDisabled"]
       27 MOVE                             R7 R2
       28 SETLIST                          R5 R6 2 [1]
       30 CALL                             R3 2 0
       31 LOADNIL                          R3
       32 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Contexts"]
       11 GETTABLEKS                       R2 R2 K7 ["PlayStateContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Components"]
       25 GETTABLEKS                       R4 R4 K11 ["Toolbar"]
       27 GETTABLEKS                       R4 R4 K12 ["useIsPlayControlsDisabled"]
       29 CALL                             R3 1 1
       30 DUPCLOSURE                       R4 K13 [PROTO_1]
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R3
       34 RETURN                           R4 1
