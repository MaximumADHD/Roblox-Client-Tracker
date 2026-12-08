PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["TextLabel"]
        3 DUPTABLE                         R3 K3 [{"Name", "LayoutOrder"}]
        4 LOADK                            R4 K4 ["Row_%*"]
        5 GETUPVAL                         R6 1
        6 GETTABLEKS                       R6 R6 K5 ["peek"]
        8 MOVE                             R7 R1
        9 CALL                             R6 1 1
       10 GETTABLEKS                       R6 R6 K6 ["id"]
       12 NAMECALL                         R4 R4 K7 ["format"]
       14 CALL                             R4 2 1
       15 SETTABLEKS                       R4 R3 K1 ["Name"]
       17 SETTABLEKS                       R0 R3 K2 ["LayoutOrder"]
       19 CALL                             R2 1 -1
       20 RETURN                           R2 -1

PROTO_1:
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
       16 DUPTABLE                         R5 K11 [{["items"], ["keyBy"] = "id", ["Each"]}]
       17 GETTABLEKS                       R6 R0 K7 ["items"]
       19 SETTABLEKS                       R6 R5 K7 ["items"]
       21 DUPCLOSURE                       R6 K12 [PROTO_0]
       22 CAPTURE                          UPVAL U0
       23 CAPTURE                          UPVAL U1
       24 SETTABLEKS                       R6 R5 K10 ["Each"]
       26 CALL                             R4 1 -1
       27 SETLIST                          R2 R3 -1 [1]
       29 CALL                             R1 1 -1
       30 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 LOADK                            R3 K4 ["Blox"]
        6 NAMECALL                         R1 R1 K5 ["FindFirstAncestor"]
        8 CALL                             R1 2 -1
        9 CALL                             R0 -1 1
       10 GETTABLEKS                       R1 R0 K6 ["X"]
       12 DUPCLOSURE                       R2 K7 [PROTO_1]
       13 CAPTURE                          VAL R1
       14 CAPTURE                          VAL R0
       15 RETURN                           R2 1
