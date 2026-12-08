PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["TextLabel"]
        3 DUPTABLE                         R2 K3 [{"Name", "Text"}]
        4 LOADK                            R3 K4 ["Row_%*"]
        5 GETTABLEKS                       R5 R0 K5 ["id"]
        7 NAMECALL                         R3 R3 K6 ["format"]
        9 CALL                             R3 2 1
       10 SETTABLEKS                       R3 R2 K1 ["Name"]
       12 GETTABLEKS                       R3 R0 K7 ["suffix"]
       14 SETTABLEKS                       R3 R2 K2 ["Text"]
       16 CALL                             R1 1 -1
       17 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K2 [{"id", "suffix"}]
        3 GETUPVAL                         R5 2
        4 GETTABLEKS                       R5 R5 K3 ["peek"]
        6 MOVE                             R6 R1
        7 CALL                             R5 1 1
        8 GETTABLEKS                       R5 R5 K0 ["id"]
       10 SETTABLEKS                       R5 R4 K0 ["id"]
       12 GETUPVAL                         R5 3
       13 GETTABLEKS                       R5 R5 K1 ["suffix"]
       15 SETTABLEKS                       R5 R4 K1 ["suffix"]
       17 CALL                             R3 1 -1
       18 CALL                             R2 -1 -1
       19 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextLabel"]
        3 DUPTABLE                         R1 K5 [{["Name"] = "Empty", ["Text"] = "nothing here"}]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Frame"]
        3 NEWTABLE                         R2 1 2
        5 LOADK                            R5 K1 ["List"]
        6 SETTABLEKS                       R5 R2 K2 ["Name"]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K3 ["UIListLayout"]
       11 DUPTABLE                         R4 K5 [{["Name"] = "Layout"}]
       12 CALL                             R3 1 1
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K6 ["For"]
       16 DUPTABLE                         R5 K12 [{["items"], ["keyBy"] = "id", ["Each"], ["None"]}]
       17 GETTABLEKS                       R6 R0 K7 ["items"]
       19 SETTABLEKS                       R6 R5 K7 ["items"]
       21 NEWCLOSURE                       R6 P0
       22 CAPTURE                          UPVAL U0
       23 CAPTURE                          UPVAL U1
       24 CAPTURE                          UPVAL U2
       25 CAPTURE                          VAL R0
       26 SETTABLEKS                       R6 R5 K10 ["Each"]
       28 DUPCLOSURE                       R6 K13 [PROTO_2]
       29 CAPTURE                          UPVAL U0
       30 SETTABLEKS                       R6 R5 K11 ["None"]
       32 CALL                             R4 1 -1
       33 SETLIST                          R2 R3 -1 [1]
       35 CALL                             R1 1 -1
       36 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 LOADK                            R3 K4 ["Blox"]
        6 NAMECALL                         R1 R1 K5 ["FindFirstAncestor"]
        8 CALL                             R1 2 -1
        9 CALL                             R0 -1 1
       10 GETTABLEKS                       R1 R0 K6 ["X"]
       12 DUPCLOSURE                       R2 K7 [PROTO_0]
       13 CAPTURE                          VAL R1
       14 DUPCLOSURE                       R3 K8 [PROTO_3]
       15 CAPTURE                          VAL R1
       16 CAPTURE                          VAL R2
       17 CAPTURE                          VAL R0
       18 RETURN                           R3 1
