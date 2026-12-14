PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["Parent"]
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 SETTABLEKS                       R1 R0 K1 ["Parent"]
        6 NEWCLOSURE                       R1 P0
        7 CAPTURE                          VAL R0
        8 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 NAMECALL                         R1 R0 K1 ["Destroy"]
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useRef"]
        3 LOADNIL                          R2
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R2 R1 K1 ["current"]
        7 JUMPIFNOTEQKNIL                  R2 ; [+17]
        9 GETIMPORT                        R2 K4 [Instance.new]
       11 LOADK                            R3 K5 ["Frame"]
       12 CALL                             R2 1 1
       13 GETIMPORT                        R3 K8 [UDim2.fromScale]
       15 LOADN                            R4 1
       16 LOADN                            R5 1
       17 CALL                             R3 2 1
       18 SETTABLEKS                       R3 R2 K9 ["Size"]
       20 LOADN                            R3 1
       21 SETTABLEKS                       R3 R2 K10 ["BackgroundTransparency"]
       23 SETTABLEKS                       R2 R1 K1 ["current"]
       25 GETUPVAL                         R2 0
       26 GETTABLEKS                       R2 R2 K11 ["useEffect"]
       28 NEWCLOSURE                       R3 P0
       29 CAPTURE                          VAL R1
       30 CAPTURE                          VAL R0
       31 NEWTABLE                         R4 0 1
       33 ORK                              R5 R0 K12 [False]
       34 SETLIST                          R4 R5 1 [1]
       36 CALL                             R2 2 0
       37 GETUPVAL                         R2 0
       38 GETTABLEKS                       R2 R2 K11 ["useEffect"]
       40 NEWCLOSURE                       R3 P1
       41 CAPTURE                          VAL R1
       42 NEWTABLE                         R4 0 0
       44 CALL                             R2 2 0
       45 GETTABLEKS                       R2 R1 K1 ["current"]
       47 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["focus"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createElement"]
        7 GETUPVAL                         R3 2
        8 DUPTABLE                         R4 K5 [{"theme", "device", "overlayGui"}]
        9 GETUPVAL                         R6 3
       10 GETTABLEKS                       R7 R0 K2 ["theme"]
       12 GETTABLE                         R5 R6 R7
       13 SETTABLEKS                       R5 R4 K2 ["theme"]
       15 GETUPVAL                         R6 4
       16 GETTABLEKS                       R7 R0 K6 ["platform"]
       18 GETTABLE                         R5 R6 R7
       19 SETTABLEKS                       R5 R4 K3 ["device"]
       21 SETTABLEKS                       R1 R4 K4 ["overlayGui"]
       23 DUPTABLE                         R5 K8 [{"Child"}]
       24 GETUPVAL                         R6 1
       25 GETTABLEKS                       R6 R6 K1 ["createElement"]
       27 GETUPVAL                         R7 5
       28 MOVE                             R8 R0
       29 CALL                             R6 2 1
       30 SETTABLEKS                       R6 R5 K7 ["Child"]
       32 CALL                             R2 3 -1
       33 RETURN                           R2 -1

PROTO_6:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          VAL R0
        7 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["MaterialFramework"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["React"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R2 K9 ["FoundationProvider"]
       21 GETTABLEKS                       R5 R2 K10 ["Enums"]
       23 GETTABLEKS                       R5 R5 K11 ["Theme"]
       25 GETTABLEKS                       R6 R2 K10 ["Enums"]
       27 GETTABLEKS                       R6 R6 K12 ["Device"]
       29 DUPCLOSURE                       R7 K13 [PROTO_4]
       30 CAPTURE                          VAL R3
       31 DUPCLOSURE                       R8 K14 [PROTO_6]
       32 CAPTURE                          VAL R7
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R4
       35 CAPTURE                          VAL R5
       36 CAPTURE                          VAL R6
       37 RETURN                           R8 1
