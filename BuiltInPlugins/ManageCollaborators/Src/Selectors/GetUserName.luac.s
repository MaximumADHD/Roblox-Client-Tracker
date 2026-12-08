PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["Permissions"]
        2 GETTABLEKS                       R2 R2 K1 ["NewPermissions"]
        4 JUMPIF                           R2 ; [+4]
        5 GETTABLEKS                       R2 R0 K0 ["Permissions"]
        7 GETTABLEKS                       R2 R2 K2 ["CurrentPermissions"]
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K3 ["UserSubjectKey"]
       12 GETTABLE                         R3 R2 R4
       13 JUMPIF                           R3 ; [+2]
       14 NEWTABLE                         R3 0 0
       16 GETTABLE                         R4 R3 R1
       17 JUMPIFEQKNIL                     R4 ; [+6]
       19 GETUPVAL                         R6 0
       20 GETTABLEKS                       R6 R6 K4 ["SubjectNameKey"]
       22 GETTABLE                         R5 R4 R6
       23 RETURN                           R5 1
       24 GETTABLEKS                       R6 R0 K0 ["Permissions"]
       26 GETTABLEKS                       R6 R6 K2 ["CurrentPermissions"]
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K3 ["UserSubjectKey"]
       31 GETTABLE                         R5 R6 R7
       32 JUMPIF                           R5 ; [+2]
       33 NEWTABLE                         R5 0 0
       35 GETTABLE                         R6 R5 R1
       36 MOVE                             R7 R6
       37 JUMPIFNOT                        R7 ; [+4]
       38 GETUPVAL                         R8 0
       39 GETTABLEKS                       R8 R8 K4 ["SubjectNameKey"]
       41 GETTABLE                         R7 R6 R8
       42 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Util"]
       15 GETTABLEKS                       R2 R2 K7 ["PermissionsConstants"]
       17 CALL                             R1 1 1
       18 DUPCLOSURE                       R2 K8 [PROTO_0]
       19 CAPTURE                          VAL R1
       20 RETURN                           R2 1
