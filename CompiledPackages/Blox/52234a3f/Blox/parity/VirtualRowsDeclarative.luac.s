PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["TextLabel"]
        3 DUPTABLE                         R3 K4 [{["Name"] = "VRow", ["Text"]}]
        4 GETUPVAL                         R5 1
        5 MOVE                             R6 R1
        6 CALL                             R5 1 -1
        7 FASTCALL                         TOSTRING ; [+2]
        8 GETIMPORT                        R4 K6 [tostring]
       10 CALL                             R4 -1 1
       11 SETTABLEKS                       R4 R3 K3 ["Text"]
       13 CALL                             R2 1 -1
       14 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextLabel"]
        3 DUPTABLE                         R1 K5 [{["Name"] = "Empty", ["Text"] = "nothing here"}]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Frame"]
        3 NEWTABLE                         R2 2 1
        5 LOADK                            R4 K1 ["Root"]
        6 SETTABLEKS                       R4 R2 K2 ["Name"]
        8 GETIMPORT                        R4 K5 [UDim2.fromOffset]
       10 LOADN                            R5 200
       11 LOADN                            R6 100
       12 CALL                             R4 2 1
       13 SETTABLEKS                       R4 R2 K6 ["Size"]
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K7 ["VirtualList"]
       18 DUPTABLE                         R4 K15 [{["items"], ["itemSize"] = 30, ["overscan"] = 0, ["each"], ["none"]}]
       19 GETTABLEKS                       R5 R0 K8 ["items"]
       21 SETTABLEKS                       R5 R4 K8 ["items"]
       23 DUPCLOSURE                       R5 K16 [PROTO_0]
       24 CAPTURE                          UPVAL U0
       25 CAPTURE                          UPVAL U1
       26 SETTABLEKS                       R5 R4 K13 ["each"]
       28 DUPCLOSURE                       R5 K17 [PROTO_1]
       29 CAPTURE                          UPVAL U0
       30 SETTABLEKS                       R5 R4 K14 ["none"]
       32 CALL                             R3 1 -1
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
       10 GETTABLEKS                       R1 R0 K6 ["declarative"]
       12 GETTABLEKS                       R2 R0 K7 ["peek"]
       14 DUPCLOSURE                       R3 K8 [PROTO_2]
       15 CAPTURE                          VAL R1
       16 CAPTURE                          VAL R2
       17 RETURN                           R3 1
