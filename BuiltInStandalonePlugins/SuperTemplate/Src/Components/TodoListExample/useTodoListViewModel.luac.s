PROTO_0:
        0 GETTABLEKS                       R2 R1 K0 ["type"]
        2 JUMPIFNOTEQKS                    R2 K1 ["Add"] ; [+34]
        4 GETIMPORT                        R2 K4 [table.clone]
        6 GETTABLEKS                       R3 R0 K5 ["items"]
        8 CALL                             R2 1 1
        9 DUPTABLE                         R5 K10 [{["id"], ["text"], ["isDone"] = False}]
       10 GETTABLEKS                       R6 R0 K11 ["nextId"]
       12 SETTABLEKS                       R6 R5 K6 ["id"]
       14 LOADK                            R6 K12 ["Item %*"]
       15 GETTABLEKS                       R8 R0 K11 ["nextId"]
       17 NAMECALL                         R6 R6 K13 ["format"]
       19 CALL                             R6 2 1
       20 SETTABLEKS                       R6 R5 K7 ["text"]
       22 FASTCALL2                        TABLE_INSERT R2 R5 ; [+4]
       24 MOVE                             R4 R2
       25 GETIMPORT                        R3 K15 [table.insert]
       27 CALL                             R3 2 0
       28 DUPTABLE                         R3 K16 [{"items", "nextId"}]
       29 SETTABLEKS                       R2 R3 K5 ["items"]
       31 GETTABLEKS                       R5 R0 K11 ["nextId"]
       33 ADDK                             R4 R5 K17 [1]
       34 SETTABLEKS                       R4 R3 K11 ["nextId"]
       36 RETURN                           R3 1
       37 GETTABLEKS                       R2 R1 K0 ["type"]
       39 JUMPIFNOTEQKS                    R2 K18 ["Toggle"] ; [+50]
       41 GETIMPORT                        R2 K20 [table.create]
       43 GETTABLEKS                       R4 R0 K5 ["items"]
       45 LENGTH                           R3 R4
       46 CALL                             R2 1 1
       47 GETTABLEKS                       R3 R0 K5 ["items"]
       49 LOADNIL                          R4
       50 LOADNIL                          R5
       51 FORGPREP                         R3
       52 GETTABLEKS                       R11 R7 K6 ["id"]
       54 GETTABLEKS                       R12 R1 K6 ["id"]
       56 JUMPIFNOTEQ                      R11 R12 ; [+16]
       58 DUPTABLE                         R10 K21 [{"id", "text", "isDone"}]
       59 GETTABLEKS                       R11 R7 K6 ["id"]
       61 SETTABLEKS                       R11 R10 K6 ["id"]
       63 GETTABLEKS                       R11 R7 K7 ["text"]
       65 SETTABLEKS                       R11 R10 K7 ["text"]
       67 GETTABLEKS                       R12 R7 K8 ["isDone"]
       69 NOT                              R11 R12
       70 SETTABLEKS                       R11 R10 K8 ["isDone"]
       72 JUMP                             ; [+1]
       73 MOVE                             R10 R7
       74 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       76 MOVE                             R9 R2
       77 GETIMPORT                        R8 K15 [table.insert]
       79 CALL                             R8 2 0
       80 FORGLOOP                         R3 2 ; [-29]
       82 DUPTABLE                         R3 K16 [{"items", "nextId"}]
       83 SETTABLEKS                       R2 R3 K5 ["items"]
       85 GETTABLEKS                       R4 R0 K11 ["nextId"]
       87 SETTABLEKS                       R4 R3 K11 ["nextId"]
       89 RETURN                           R3 1
       90 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K2 [{[1] = "Add"}]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R2 K3 [{[1] = "Toggle", ["id"]}]
        2 SETTABLEKS                       R0 R2 K2 ["id"]
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useReducer"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 2
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K1 ["useCallback"]
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          VAL R1
       11 NEWTABLE                         R4 0 0
       13 CALL                             R2 2 1
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K1 ["useCallback"]
       17 NEWCLOSURE                       R4 P1
       18 CAPTURE                          VAL R1
       19 NEWTABLE                         R5 0 0
       21 CALL                             R3 2 1
       22 DUPTABLE                         R4 K5 [{"items", "onAdd", "onToggle"}]
       23 GETTABLEKS                       R5 R0 K2 ["items"]
       25 SETTABLEKS                       R5 R4 K2 ["items"]
       27 SETTABLEKS                       R2 R4 K3 ["onAdd"]
       29 SETTABLEKS                       R3 R4 K4 ["onToggle"]
       31 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SuperTemplate"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETIMPORT                        R3 K1 [script]
       18 GETTABLEKS                       R3 R3 K8 ["Parent"]
       20 GETTABLEKS                       R3 R3 K9 ["TodoListView"]
       22 CALL                             R2 1 1
       23 DUPTABLE                         R3 K13 [{["items"], ["nextId"] = 1}]
       24 NEWTABLE                         R4 0 0
       26 SETTABLEKS                       R4 R3 K10 ["items"]
       28 DUPCLOSURE                       R4 K14 [PROTO_0]
       29 DUPCLOSURE                       R5 K15 [PROTO_3]
       30 CAPTURE                          VAL R1
       31 CAPTURE                          VAL R4
       32 CAPTURE                          VAL R3
       33 RETURN                           R5 1
