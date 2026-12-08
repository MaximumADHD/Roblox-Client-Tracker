PROTO_0:
        0 NAMECALL                         R2 R0 K0 ["getState"]
        2 CALL                             R2 1 1
        3 GETTABLEKS                       R3 R2 K1 ["Permissions"]
        5 GETTABLEKS                       R3 R3 K2 ["NewPermissions"]
        7 JUMPIF                           R3 ; [+4]
        8 GETTABLEKS                       R3 R2 K1 ["Permissions"]
       10 GETTABLEKS                       R3 R3 K3 ["CurrentPermissions"]
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K4 ["UserSubjectKey"]
       15 GETTABLE                         R4 R3 R5
       16 JUMPIF                           R4 ; [+2]
       17 NEWTABLE                         R4 0 0
       19 GETUPVAL                         R6 1
       20 GETTABLE                         R5 R4 R6
       21 JUMPIFEQKNIL                     R5 ; [+7]
       23 GETUPVAL                         R7 2
       24 GETUPVAL                         R8 1
       25 CALL                             R7 1 -1
       26 NAMECALL                         R5 R0 K5 ["dispatch"]
       28 CALL                             R5 -1 0
       29 GETTABLEKS                       R5 R2 K6 ["PendingPlayTesters"]
       31 GETTABLEKS                       R6 R5 K7 ["NewPlayTesters"]
       33 JUMPIF                           R6 ; [+2]
       34 GETTABLEKS                       R6 R5 K8 ["CurrentPlayTesters"]
       36 GETUPVAL                         R8 1
       37 GETTABLE                         R7 R6 R8
       38 JUMPIFEQKNIL                     R7 ; [+7]
       40 GETUPVAL                         R9 3
       41 GETUPVAL                         R10 1
       42 CALL                             R9 1 -1
       43 NAMECALL                         R7 R0 K5 ["dispatch"]
       45 CALL                             R7 -1 0
       46 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Actions"]
       15 GETTABLEKS                       R2 R2 K7 ["RemovePendingPlayTester"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Src"]
       22 GETTABLEKS                       R3 R3 K8 ["Thunks"]
       24 GETTABLEKS                       R3 R3 K9 ["RemoveUserCollaborator"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K4 [require]
       29 GETTABLEKS                       R4 R0 K5 ["Src"]
       31 GETTABLEKS                       R4 R4 K10 ["Util"]
       33 GETTABLEKS                       R4 R4 K11 ["PermissionsConstants"]
       35 CALL                             R3 1 1
       36 DUPCLOSURE                       R4 K12 [PROTO_1]
       37 CAPTURE                          VAL R3
       38 CAPTURE                          VAL R2
       39 CAPTURE                          VAL R1
       40 RETURN                           R4 1
