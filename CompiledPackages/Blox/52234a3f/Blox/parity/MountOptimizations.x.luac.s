PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextLabel"]
        3 DUPTABLE                         R1 K4 [{["Name"] = "Compact", ["Text"]}]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K5 ["label"]
        7 SETTABLEKS                       R2 R1 K3 ["Text"]
        9 CALL                             R0 1 -1
       10 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextLabel"]
        3 DUPTABLE                         R1 K4 [{["Name"] = "Full", ["Text"]}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K3 ["Text"]
        7 CALL                             R0 1 -1
        8 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextLabel"]
        3 DUPTABLE                         R1 K5 [{["Name"] = "Shown", ["Text"] = "shown"}]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["mode"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQKS                       R1 K1 ["compact"] ; [+2]
        5 LOADB                            R3 0 +1
        6 LOADB                            R3 1
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R5 R0 K2 ["onPress"]
       11 JUMPIFNOTEQKNIL                  R5 ; [+2]
       13 LOADB                            R4 0 +1
       14 LOADB                            R4 1
       15 CALL                             R3 1 1
       16 GETUPVAL                         R4 0
       17 GETIMPORT                        R5 K5 [string.upper]
       19 GETTABLEKS                       R6 R0 K6 ["label"]
       21 CALL                             R5 1 -1
       22 CALL                             R4 -1 1
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R7 R0 K7 ["visible"]
       26 JUMPIFNOTEQKB                    R7 FALSE ; [+2]
       28 LOADB                            R6 0 +1
       29 LOADB                            R6 1
       30 CALL                             R5 1 1
       31 GETUPVAL                         R6 0
       32 GETTABLEKS                       R6 R6 K8 ["Frame"]
       34 NEWTABLE                         R7 2 3
       36 LOADK                            R11 K9 ["Root"]
       37 SETTABLEKS                       R11 R7 K10 ["Name"]
       39 SETTABLEKS                       R3 R7 K11 ["Active"]
       41 GETUPVAL                         R8 0
       42 GETTABLEKS                       R8 R8 K12 ["TextLabel"]
       44 DUPTABLE                         R9 K15 [{["Name"] = "Upper", ["Text"]}]
       45 SETTABLEKS                       R4 R9 K14 ["Text"]
       47 CALL                             R8 1 1
       48 GETUPVAL                         R9 0
       49 GETTABLEKS                       R9 R9 K16 ["If"]
       51 DUPTABLE                         R10 K20 [{"when", "Then", "Else"}]
       52 SETTABLEKS                       R2 R10 K17 ["when"]
       54 NEWCLOSURE                       R11 P0
       55 CAPTURE                          UPVAL U0
       56 CAPTURE                          VAL R0
       57 SETTABLEKS                       R11 R10 K18 ["Then"]
       59 NEWCLOSURE                       R11 P1
       60 CAPTURE                          UPVAL U0
       61 CAPTURE                          VAL R4
       62 SETTABLEKS                       R11 R10 K19 ["Else"]
       64 CALL                             R9 1 1
       65 GETUPVAL                         R10 0
       66 GETTABLEKS                       R10 R10 K16 ["If"]
       68 DUPTABLE                         R11 K21 [{"when", "Then"}]
       69 SETTABLEKS                       R5 R11 K17 ["when"]
       71 DUPCLOSURE                       R12 K22 [PROTO_2]
       72 CAPTURE                          UPVAL U0
       73 SETTABLEKS                       R12 R11 K18 ["Then"]
       75 CALL                             R10 1 -1
       76 SETLIST                          R7 R8 -1 [1]
       78 CALL                             R6 1 -1
       79 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Blox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 GETTABLEKS                       R2 R1 K6 ["X"]
       13 DUPCLOSURE                       R3 K7 [PROTO_3]
       14 CAPTURE                          VAL R2
       15 RETURN                           R3 1
