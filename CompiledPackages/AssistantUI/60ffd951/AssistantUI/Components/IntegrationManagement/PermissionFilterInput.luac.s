PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+10]
        4 GETIMPORT                        R0 K3 [task.cancel]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["current"]
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 0
       11 LOADNIL                          R1
       12 SETTABLEKS                       R1 R0 K0 ["current"]
       14 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 GETUPVAL                         R1 2
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["current"]
        6 JUMPIFNOT                        R1 ; [+10]
        7 GETIMPORT                        R1 K3 [task.cancel]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K0 ["current"]
       12 CALL                             R1 1 0
       13 GETUPVAL                         R1 1
       14 LOADNIL                          R2
       15 SETTABLEKS                       R2 R1 K0 ["current"]
       17 GETUPVAL                         R1 1
       18 GETIMPORT                        R2 K5 [task.delay]
       20 LOADK                            R3 K6 [0.15]
       21 NEWCLOSURE                       R4 P0
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          UPVAL U2
       24 CAPTURE                          VAL R0
       25 CALL                             R2 2 1
       26 SETTABLEKS                       R2 R1 K0 ["current"]
       28 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 LOADK                            R2 K1 [""]
        4 CALL                             R1 1 2
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R4 R0 K2 ["onQueryChanged"]
        8 CALL                             R3 1 1
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K3 ["useRef"]
       12 LOADNIL                          R5
       13 CALL                             R4 1 1
       14 NEWCLOSURE                       R5 P0
       15 CAPTURE                          VAL R4
       16 GETUPVAL                         R6 0
       17 GETTABLEKS                       R6 R6 K4 ["useEffect"]
       19 NEWCLOSURE                       R7 P1
       20 CAPTURE                          VAL R5
       21 NEWTABLE                         R8 0 0
       23 CALL                             R6 2 0
       24 GETUPVAL                         R6 0
       25 GETTABLEKS                       R6 R6 K5 ["useCallback"]
       27 NEWCLOSURE                       R7 P2
       28 CAPTURE                          VAL R2
       29 CAPTURE                          VAL R4
       30 CAPTURE                          VAL R3
       31 NEWTABLE                         R8 0 0
       33 CALL                             R6 2 1
       34 GETUPVAL                         R7 2
       35 GETUPVAL                         R8 3
       36 DUPTABLE                         R9 K15 [{["text"], ["placeholder"], ["onChanged"], ["size"], ["shape"], ["width"], ["hasClearButton"] = True, ["testId"]}]
       37 SETTABLEKS                       R1 R9 K6 ["text"]
       39 GETTABLEKS                       R10 R0 K7 ["placeholder"]
       41 SETTABLEKS                       R10 R9 K7 ["placeholder"]
       43 SETTABLEKS                       R6 R9 K8 ["onChanged"]
       45 GETUPVAL                         R10 4
       46 GETTABLEKS                       R10 R10 K16 ["Small"]
       48 SETTABLEKS                       R10 R9 K9 ["size"]
       50 GETUPVAL                         R10 5
       51 GETTABLEKS                       R10 R10 K17 ["Rounded"]
       53 SETTABLEKS                       R10 R9 K10 ["shape"]
       55 GETIMPORT                        R10 K20 [UDim.new]
       57 LOADN                            R11 1
       58 LOADN                            R12 0
       59 CALL                             R10 2 1
       60 SETTABLEKS                       R10 R9 K11 ["width"]
       62 GETTABLEKS                       R10 R0 K14 ["testId"]
       64 JUMPIF                           R10 ; [+5]
       65 GETUPVAL                         R10 6
       66 GETTABLEKS                       R10 R10 K21 ["ScopePermissions"]
       68 GETTABLEKS                       R10 R10 K22 ["FilterInput"]
       70 SETTABLEKS                       R10 R9 K14 ["testId"]
       72 CALL                             R7 2 -1
       73 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Util"]
       25 GETTABLEKS                       R4 R4 K10 ["TestIds"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["Hooks"]
       32 GETTABLEKS                       R5 R5 K12 ["useLatest"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R1 K13 ["SearchInput"]
       37 GETTABLEKS                       R6 R1 K14 ["Enums"]
       39 GETTABLEKS                       R6 R6 K15 ["InputSize"]
       41 GETTABLEKS                       R7 R1 K14 ["Enums"]
       43 GETTABLEKS                       R7 R7 K16 ["SearchInputShape"]
       45 GETTABLEKS                       R8 R2 K17 ["createElement"]
       47 DUPCLOSURE                       R9 K18 [PROTO_4]
       48 CAPTURE                          VAL R2
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R8
       51 CAPTURE                          VAL R5
       52 CAPTURE                          VAL R6
       53 CAPTURE                          VAL R7
       54 CAPTURE                          VAL R3
       55 GETTABLEKS                       R10 R2 K19 ["memo"]
       57 MOVE                             R11 R9
       58 CALL                             R10 1 -1
       59 RETURN                           R10 -1
