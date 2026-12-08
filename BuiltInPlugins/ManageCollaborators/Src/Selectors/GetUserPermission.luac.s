PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["PendingPlayTesters"]
        2 JUMPIFNOT                        R2 ; [+5]
        3 GETUPVAL                         R2 0
        4 MOVE                             R3 R0
        5 MOVE                             R4 R1
        6 CALL                             R2 2 2
        7 RETURN                           R3 1
        8 GETTABLEKS                       R2 R0 K1 ["Permissions"]
       10 GETTABLEKS                       R2 R2 K2 ["NewPermissions"]
       12 JUMPIF                           R2 ; [+4]
       13 GETTABLEKS                       R2 R0 K1 ["Permissions"]
       15 GETTABLEKS                       R2 R2 K3 ["CurrentPermissions"]
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K4 ["fflagFixMCSearchWidgetErrors"]
       20 JUMPIFNOT                        R3 ; [+14]
       21 GETUPVAL                         R4 2
       22 GETTABLEKS                       R4 R4 K5 ["UserSubjectKey"]
       24 GETTABLE                         R3 R2 R4
       25 MOVE                             R4 R3
       26 JUMPIFNOT                        R4 ; [+1]
       27 GETTABLE                         R4 R3 R1
       28 MOVE                             R5 R4
       29 JUMPIFNOT                        R5 ; [+4]
       30 GETUPVAL                         R6 2
       31 GETTABLEKS                       R6 R6 K6 ["ActionKey"]
       33 GETTABLE                         R5 R4 R6
       34 RETURN                           R5 1
       35 GETUPVAL                         R5 2
       36 GETTABLEKS                       R5 R5 K5 ["UserSubjectKey"]
       38 GETTABLE                         R4 R2 R5
       39 GETTABLE                         R3 R4 R1
       40 GETUPVAL                         R5 2
       41 GETTABLEKS                       R5 R5 K6 ["ActionKey"]
       43 GETTABLE                         R4 R3 R5
       44 RETURN                           R4 1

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
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K8 ["Bin"]
       22 GETTABLEKS                       R3 R3 K9 ["defineLuaFlags"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K5 ["Src"]
       29 GETTABLEKS                       R4 R4 K10 ["Selectors"]
       31 GETTABLEKS                       R4 R4 K11 ["GetAudienceRole"]
       33 CALL                             R3 1 1
       34 DUPCLOSURE                       R4 K12 [PROTO_0]
       35 CAPTURE                          VAL R3
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R1
       38 RETURN                           R4 1
