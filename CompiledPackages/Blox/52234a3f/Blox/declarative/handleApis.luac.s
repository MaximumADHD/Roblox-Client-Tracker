PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETTABLEKS                       R2 R1 K1 ["scope"]
        5 JUMPIFEQKNIL                     R2 ; [+6]
        7 GETTABLEKS                       R3 R2 K2 ["alive"]
        9 JUMPIFEQKNIL                     R3 ; [+2]
       11 RETURN                           R2 1
       12 GETTABLEKS                       R3 R1 K3 ["owner"]
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K4 ["createHandle"]
       17 JUMPIFNOT                        R3 ; [+4]
       18 GETTABLEKS                       R7 R3 K7 ["depth"]
       20 ORK                              R6 R7 K6 [0]
       21 JUMP                             ; [+1]
       22 LOADN                            R6 0
       23 ADDK                             R5 R6 K5 [1]
       24 MOVE                             R6 R3
       25 LOADNIL                          R7
       26 LOADN                            R8 0
       27 GETTABLEKS                       R9 R1 K8 ["publish"]
       29 CALL                             R4 5 1
       30 LOADB                            R5 1
       31 SETTABLEKS                       R5 R4 K9 ["mounted"]
       33 JUMPIFNOTEQKNIL                  R2 ; [+4]
       35 SETTABLEKS                       R4 R1 K1 ["scope"]
       37 JUMP                             ; [+2]
       38 SETTABLEKS                       R4 R2 K10 ["parent"]
       40 SETTABLEKS                       R4 R1 K3 ["owner"]
       42 GETUPVAL                         R5 2
       43 GETTABLEKS                       R5 R5 K11 ["setContext"]
       45 MOVE                             R6 R4
       46 GETTABLEKS                       R7 R1 K8 ["publish"]
       48 CALL                             R5 2 0
       49 GETUPVAL                         R5 3
       50 GETTABLEKS                       R5 R5 K12 ["markMaterialised"]
       52 MOVE                             R6 R4
       53 CALL                             R5 1 0
       54 GETUPVAL                         R5 4
       55 GETTABLEKS                       R5 R5 K13 ["warn"]
       57 LOADK                            R7 K14 ["Blox: %*() ran in a component whose first mount did not reach it, so the component's "]
       58 MOVE                             R9 R0
       59 NAMECALL                         R7 R7 K15 ["format"]
       61 CALL                             R7 2 1
       62 LOADK                            R8 K16 ["tier was corrected during this mount. Later mounts are unaffected; calling it "]
       63 LOADK                            R9 K17 ["unconditionally avoids the correction entirely."]
       64 CONCAT                           R6 R7 R9
       65 CALL                             R5 1 0
       66 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["createRef"]
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["createRef"]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 -1
        8 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["provide"]
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["provide"]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 -1
        8 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 LOADK                            R4 K0 ["registerProvider"]
        2 CALL                             R3 1 0
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["_registerProvider"]
        6 MOVE                             R4 R0
        7 MOVE                             R5 R1
        8 MOVE                             R6 R2
        9 CALL                             R3 3 -1
       10 RETURN                           R3 -1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["deferredEffect"]
        2 CALL                             R2 1 0
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["createDeferredEffect"]
        6 MOVE                             R3 R0
        7 MOVE                             R4 R1
        8 CALL                             R2 2 -1
        9 RETURN                           R2 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R4 R1 K2 ["apiUses"]
        5 ORK                              R3 R4 K1 [0]
        6 ADDK                             R2 R3 K0 [1]
        7 SETTABLEKS                       R2 R1 K2 ["apiUses"]
        9 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["runtime"]
       11 GETTABLEKS                       R2 R2 K6 ["Api"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K7 ["Debug"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K4 [require]
       21 GETTABLEKS                       R4 R0 K8 ["imperative"]
       23 GETTABLEKS                       R4 R4 K9 ["Handle"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K4 [require]
       28 GETIMPORT                        R5 K1 [script]
       30 GETTABLEKS                       R5 R5 K2 ["Parent"]
       32 GETTABLEKS                       R5 R5 K10 ["Env"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K4 [require]
       37 GETIMPORT                        R6 K1 [script]
       39 GETTABLEKS                       R6 R6 K2 ["Parent"]
       41 GETTABLEKS                       R6 R6 K11 ["Components"]
       43 CALL                             R5 1 1
       44 DUPCLOSURE                       R6 K12 [PROTO_0]
       45 CAPTURE                          VAL R4
       46 CAPTURE                          VAL R3
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R5
       49 CAPTURE                          VAL R2
       50 NEWTABLE                         R7 8 0
       52 DUPCLOSURE                       R8 K13 [PROTO_1]
       53 CAPTURE                          VAL R6
       54 CAPTURE                          VAL R1
       55 SETTABLEKS                       R8 R7 K14 ["createRef"]
       57 DUPCLOSURE                       R8 K15 [PROTO_2]
       58 CAPTURE                          VAL R6
       59 CAPTURE                          VAL R1
       60 SETTABLEKS                       R8 R7 K16 ["provide"]
       62 DUPCLOSURE                       R8 K17 [PROTO_3]
       63 CAPTURE                          VAL R6
       64 CAPTURE                          VAL R1
       65 SETTABLEKS                       R8 R7 K18 ["registerProvider"]
       67 DUPCLOSURE                       R8 K19 [PROTO_4]
       68 CAPTURE                          VAL R6
       69 CAPTURE                          VAL R1
       70 SETTABLEKS                       R8 R7 K20 ["deferredEffect"]
       72 DUPCLOSURE                       R8 K21 [PROTO_5]
       73 CAPTURE                          VAL R6
       74 SETTABLEKS                       R8 R7 K22 ["claimHandle"]
       76 RETURN                           R7 1
