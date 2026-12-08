PROTO_0:
        0 NAMECALL                         R2 R0 K0 ["getState"]
        2 CALL                             R2 1 1
        3 GETTABLEKS                       R3 R2 K1 ["PendingPlayTesters"]
        5 JUMPIF                           R3 ; [+2]
        6 NEWTABLE                         R3 0 0
        8 GETTABLEKS                       R4 R3 K2 ["NewPlayTesters"]
       10 JUMPIF                           R4 ; [+5]
       11 GETTABLEKS                       R4 R3 K3 ["CurrentPlayTesters"]
       13 JUMPIF                           R4 ; [+2]
       14 NEWTABLE                         R4 0 0
       16 GETUPVAL                         R6 0
       17 GETTABLE                         R5 R4 R6
       18 JUMPIFEQKNIL                     R5 ; [+2]
       20 RETURN                           R0 0
       21 GETUPVAL                         R5 1
       22 MOVE                             R6 R2
       23 CALL                             R5 1 1
       24 GETUPVAL                         R6 2
       25 CALL                             R6 0 1
       26 JUMPIFNOTLE                      R6 R5 ; [+2]
       28 RETURN                           R0 0
       29 GETTABLEKS                       R5 R2 K4 ["Permissions"]
       31 GETTABLEKS                       R5 R5 K5 ["NewPermissions"]
       33 JUMPIF                           R5 ; [+4]
       34 GETTABLEKS                       R5 R2 K4 ["Permissions"]
       36 GETTABLEKS                       R5 R5 K6 ["CurrentPermissions"]
       38 MOVE                             R6 R5
       39 JUMPIFNOT                        R6 ; [+4]
       40 GETUPVAL                         R7 3
       41 GETTABLEKS                       R7 R7 K7 ["UserSubjectKey"]
       43 GETTABLE                         R6 R5 R7
       44 JUMPIFNOT                        R6 ; [+36]
       45 GETUPVAL                         R8 0
       46 GETTABLE                         R7 R6 R8
       47 JUMPIFEQKNIL                     R7 ; [+33]
       49 GETUPVAL                         R9 4
       50 GETUPVAL                         R10 0
       51 GETIMPORT                        R11 K9 [select]
       53 LOADN                            R12 1
       54 GETUPVAL                         R13 5
       55 MOVE                             R14 R2
       56 GETUPVAL                         R15 0
       57 CALL                             R13 2 -1
       58 CALL                             R11 -1 1
       59 JUMPIF                           R11 ; [+3]
       60 GETUPVAL                         R11 3
       61 GETTABLEKS                       R11 R11 K10 ["PlayTestKey"]
       63 CALL                             R9 2 -1
       64 NAMECALL                         R7 R0 K11 ["dispatch"]
       66 CALL                             R7 -1 0
       67 GETUPVAL                         R9 6
       68 GETUPVAL                         R10 0
       69 GETUPVAL                         R11 7
       70 CALL                             R9 2 -1
       71 NAMECALL                         R7 R0 K11 ["dispatch"]
       73 CALL                             R7 -1 0
       74 GETUPVAL                         R9 8
       75 GETUPVAL                         R10 0
       76 CALL                             R9 1 -1
       77 NAMECALL                         R7 R0 K11 ["dispatch"]
       79 CALL                             R7 -1 0
       80 RETURN                           R0 0
       81 GETUPVAL                         R9 4
       82 GETUPVAL                         R10 0
       83 GETUPVAL                         R11 3
       84 GETTABLEKS                       R11 R11 K10 ["PlayTestKey"]
       86 CALL                             R9 2 -1
       87 NAMECALL                         R7 R0 K11 ["dispatch"]
       89 CALL                             R7 -1 0
       90 GETUPVAL                         R9 6
       91 GETUPVAL                         R10 0
       92 GETUPVAL                         R11 7
       93 CALL                             R9 2 -1
       94 NAMECALL                         R7 R0 K11 ["dispatch"]
       96 CALL                             R7 -1 0
       97 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 CAPTURE                          UPVAL U5
        8 CAPTURE                          VAL R1
        9 CAPTURE                          UPVAL U6
       10 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Actions"]
       15 GETTABLEKS                       R2 R2 K7 ["AddPendingPlayTester"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Src"]
       22 GETTABLEKS                       R3 R3 K8 ["Thunks"]
       24 GETTABLEKS                       R3 R3 K9 ["RemoveUserCollaborator"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K4 [require]
       29 GETTABLEKS                       R4 R0 K5 ["Src"]
       31 GETTABLEKS                       R4 R4 K10 ["Selectors"]
       33 GETTABLEKS                       R4 R4 K11 ["GetAudienceRole"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K4 [require]
       38 GETTABLEKS                       R5 R0 K5 ["Src"]
       40 GETTABLEKS                       R5 R5 K12 ["Util"]
       42 GETTABLEKS                       R5 R5 K13 ["PermissionsConstants"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K4 [require]
       47 GETTABLEKS                       R6 R0 K5 ["Src"]
       49 GETTABLEKS                       R6 R6 K10 ["Selectors"]
       51 GETTABLEKS                       R6 R6 K14 ["GetPendingPlayTesterCount"]
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K4 [require]
       56 GETTABLEKS                       R7 R0 K5 ["Src"]
       58 GETTABLEKS                       R7 R7 K12 ["Util"]
       60 GETTABLEKS                       R7 R7 K15 ["GetPlayTesterPermissionMaxCount"]
       62 CALL                             R6 1 1
       63 GETIMPORT                        R7 K4 [require]
       65 GETTABLEKS                       R8 R0 K5 ["Src"]
       67 GETTABLEKS                       R8 R8 K6 ["Actions"]
       69 GETTABLEKS                       R8 R8 K16 ["RecordAudienceOriginRole"]
       71 CALL                             R7 1 1
       72 DUPCLOSURE                       R8 K17 [PROTO_1]
       73 CAPTURE                          VAL R5
       74 CAPTURE                          VAL R6
       75 CAPTURE                          VAL R4
       76 CAPTURE                          VAL R7
       77 CAPTURE                          VAL R3
       78 CAPTURE                          VAL R1
       79 CAPTURE                          VAL R2
       80 RETURN                           R8 1
