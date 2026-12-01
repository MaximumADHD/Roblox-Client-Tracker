PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R0 K1 [{"Connect"}]
        1 DUPCLOSURE                       R1 K2 [PROTO_0]
        2 SETTABLEKS                       R1 R0 K0 ["Connect"]
        4 RETURN                           R0 1

PROTO_2:
        0 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R0 K2 [{"Click", "SetActive"}]
        1 DUPTABLE                         R1 K4 [{"Connect"}]
        2 DUPCLOSURE                       R2 K5 [PROTO_0]
        3 SETTABLEKS                       R2 R1 K3 ["Connect"]
        5 SETTABLEKS                       R1 R0 K0 ["Click"]
        7 DUPCLOSURE                       R1 K6 [PROTO_2]
        8 SETTABLEKS                       R1 R0 K1 ["SetActive"]
       10 RETURN                           R0 1

PROTO_4:
        0 DUPTABLE                         R0 K2 [{"Click", "SetActive"}]
        1 DUPTABLE                         R1 K4 [{"Connect"}]
        2 DUPCLOSURE                       R2 K5 [PROTO_0]
        3 SETTABLEKS                       R2 R1 K3 ["Connect"]
        5 SETTABLEKS                       R1 R0 K0 ["Click"]
        7 DUPCLOSURE                       R1 K6 [PROTO_2]
        8 SETTABLEKS                       R1 R0 K1 ["SetActive"]
       10 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["src"]
       13 GETTABLEKS                       R2 R2 K6 ["Globals"]
       15 CALL                             R1 1 1
       16 DUPCLOSURE                       R2 K7 [PROTO_1]
       17 DUPCLOSURE                       R3 K8 [PROTO_3]
       18 DUPTABLE                         R4 K10 [{"CreateButton"}]
       19 DUPCLOSURE                       R5 K11 [PROTO_4]
       20 SETTABLEKS                       R5 R4 K9 ["CreateButton"]
       22 DUPTABLE                         R5 K13 [{"CreateToolbar"}]
       23 DUPCLOSURE                       R6 K14 [PROTO_5]
       24 CAPTURE                          VAL R4
       25 SETTABLEKS                       R6 R5 K12 ["CreateToolbar"]
       27 GETTABLEKS                       R6 R1 K15 ["plugin"]
       29 JUMPIF                           R6 ; [+2]
       30 SETTABLEKS                       R5 R1 K15 ["plugin"]
       32 GETTABLEKS                       R6 R1 K16 ["toolbar"]
       34 JUMPIF                           R6 ; [+2]
       35 SETTABLEKS                       R4 R1 K16 ["toolbar"]
       37 LOADB                            R6 1
       38 RETURN                           R6 1
