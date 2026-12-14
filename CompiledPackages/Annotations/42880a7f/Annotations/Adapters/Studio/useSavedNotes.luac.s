PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["editNote"]
        3 GETIMPORT                        R3 K2 [game]
        5 MOVE                             R4 R0
        6 MOVE                             R5 R1
        7 CALL                             R2 3 -1
        8 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["setNoteResolved"]
        3 GETIMPORT                        R3 K2 [game]
        5 MOVE                             R4 R0
        6 MOVE                             R5 R1
        7 CALL                             R2 3 -1
        8 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["deleteNote"]
        3 GETIMPORT                        R2 K2 [game]
        5 MOVE                             R3 R0
        6 CALL                             R1 2 -1
        7 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["listNotes"]
        3 GETIMPORT                        R1 K2 [game]
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["listNotes"]
        4 GETIMPORT                        R2 K2 [game]
        6 CALL                             R1 1 -1
        7 CALL                             R0 -1 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["listNotes"]
        4 GETIMPORT                        R2 K2 [game]
        6 CALL                             R1 1 -1
        7 CALL                             R0 -1 0
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K3 ["observeNotes"]
       11 GETIMPORT                        R1 K2 [game]
       13 NEWCLOSURE                       R2 P0
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U1
       16 CALL                             R0 2 -1
       17 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useState"]
        3 DUPCLOSURE                       R1 K1 [PROTO_3]
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 2
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K2 ["useEffect"]
        9 NEWCLOSURE                       R3 P1
       10 CAPTURE                          VAL R1
       11 CAPTURE                          UPVAL U1
       12 NEWTABLE                         R4 0 0
       14 CALL                             R2 2 0
       15 DUPTABLE                         R2 K7 [{"notes", "editNote", "setNoteResolved", "deleteNote"}]
       16 SETTABLEKS                       R0 R2 K3 ["notes"]
       18 GETUPVAL                         R3 2
       19 SETTABLEKS                       R3 R2 K4 ["editNote"]
       21 GETUPVAL                         R3 3
       22 SETTABLEKS                       R3 R2 K5 ["setNoteResolved"]
       24 GETUPVAL                         R3 4
       25 SETTABLEKS                       R3 R2 K6 ["deleteNote"]
       27 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Adapters"]
       18 GETTABLEKS                       R3 R3 K9 ["Persistence"]
       20 GETTABLEKS                       R3 R3 K10 ["NoteStore"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Adapters"]
       27 GETTABLEKS                       R4 R4 K9 ["Persistence"]
       29 GETTABLEKS                       R4 R4 K11 ["Types"]
       31 CALL                             R3 1 1
       32 DUPCLOSURE                       R4 K12 [PROTO_0]
       33 CAPTURE                          VAL R2
       34 DUPCLOSURE                       R5 K13 [PROTO_1]
       35 CAPTURE                          VAL R2
       36 DUPCLOSURE                       R6 K14 [PROTO_2]
       37 CAPTURE                          VAL R2
       38 DUPCLOSURE                       R7 K15 [PROTO_6]
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R2
       41 CAPTURE                          VAL R4
       42 CAPTURE                          VAL R5
       43 CAPTURE                          VAL R6
       44 RETURN                           R7 1
