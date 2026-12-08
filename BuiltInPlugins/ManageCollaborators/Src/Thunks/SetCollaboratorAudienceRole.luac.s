PROTO_0:
        0 NAMECALL                         R2 R0 K0 ["getState"]
        2 CALL                             R2 1 1
        3 GETUPVAL                         R3 0
        4 MOVE                             R4 R2
        5 GETUPVAL                         R5 1
        6 CALL                             R3 2 2
        7 GETUPVAL                         R5 2
        8 JUMPIFNOTEQ                      R5 R4 ; [+2]
       10 RETURN                           R0 0
       11 GETUPVAL                         R5 3
       12 MOVE                             R6 R2
       13 GETUPVAL                         R7 1
       14 CALL                             R5 2 1
       15 JUMPIFNOTEQKNIL                  R5 ; [+6]
       17 GETUPVAL                         R6 4
       18 MOVE                             R7 R2
       19 GETUPVAL                         R8 1
       20 CALL                             R6 2 1
       21 MOVE                             R5 R6
       22 JUMPIFNOTEQKNIL                  R5 ; [+2]
       24 RETURN                           R0 0
       25 GETUPVAL                         R6 2
       26 GETUPVAL                         R7 5
       27 GETTABLEKS                       R7 R7 K1 ["PlayTestKey"]
       29 JUMPIFNOTEQ                      R6 R7 ; [+63]
       31 GETTABLEKS                       R6 R2 K2 ["PendingPlayTesters"]
       33 GETTABLEKS                       R7 R6 K3 ["NewPlayTesters"]
       35 JUMPIF                           R7 ; [+2]
       36 GETTABLEKS                       R7 R6 K4 ["CurrentPlayTesters"]
       38 GETUPVAL                         R9 1
       39 GETTABLE                         R8 R7 R9
       40 JUMPIFNOTEQKNIL                  R8 ; [+9]
       42 GETUPVAL                         R8 6
       43 MOVE                             R9 R2
       44 CALL                             R8 1 1
       45 GETUPVAL                         R9 7
       46 CALL                             R9 0 1
       47 JUMPIFNOTLE                      R9 R8 ; [+2]
       49 RETURN                           R0 0
       50 GETUPVAL                         R10 8
       51 GETUPVAL                         R11 1
       52 MOVE                             R12 R3
       53 JUMPIF                           R12 ; [+1]
       54 GETUPVAL                         R12 2
       55 CALL                             R10 2 -1
       56 NAMECALL                         R8 R0 K5 ["dispatch"]
       58 CALL                             R8 -1 0
       59 GETUPVAL                         R10 9
       60 GETUPVAL                         R11 1
       61 MOVE                             R12 R5
       62 CALL                             R10 2 -1
       63 NAMECALL                         R8 R0 K5 ["dispatch"]
       65 CALL                             R8 -1 0
       66 GETTABLEKS                       R8 R2 K6 ["Permissions"]
       68 GETTABLEKS                       R8 R8 K7 ["NewPermissions"]
       70 JUMPIF                           R8 ; [+4]
       71 GETTABLEKS                       R8 R2 K6 ["Permissions"]
       73 GETTABLEKS                       R8 R8 K8 ["CurrentPermissions"]
       75 GETUPVAL                         R10 5
       76 GETTABLEKS                       R10 R10 K9 ["UserSubjectKey"]
       78 GETTABLE                         R9 R8 R10
       79 JUMPIF                           R9 ; [+2]
       80 NEWTABLE                         R9 0 0
       82 GETUPVAL                         R11 1
       83 GETTABLE                         R10 R9 R11
       84 JUMPIFEQKNIL                     R10 ; [+31]
       86 GETUPVAL                         R12 10
       87 GETUPVAL                         R13 1
       88 CALL                             R12 1 -1
       89 NAMECALL                         R10 R0 K5 ["dispatch"]
       91 CALL                             R10 -1 0
       92 RETURN                           R0 0
       93 GETUPVAL                         R8 8
       94 GETUPVAL                         R9 1
       95 MOVE                             R10 R3
       96 JUMPIF                           R10 ; [+1]
       97 GETUPVAL                         R10 2
       98 CALL                             R8 2 -1
       99 NAMECALL                         R6 R0 K5 ["dispatch"]
      101 CALL                             R6 -1 0
      102 GETUPVAL                         R8 11
      103 GETUPVAL                         R9 1
      104 CALL                             R8 1 -1
      105 NAMECALL                         R6 R0 K5 ["dispatch"]
      107 CALL                             R6 -1 0
      108 GETUPVAL                         R8 12
      109 GETUPVAL                         R9 1
      110 MOVE                             R10 R5
      111 GETUPVAL                         R11 2
      112 CALL                             R8 3 -1
      113 NAMECALL                         R6 R0 K5 ["dispatch"]
      115 CALL                             R6 -1 0
      116 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CAPTURE                          UPVAL U7
       11 CAPTURE                          UPVAL U8
       12 CAPTURE                          UPVAL U9
       13 CAPTURE                          UPVAL U10
       14 RETURN                           R2 1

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
       22 GETTABLEKS                       R3 R3 K6 ["Actions"]
       24 GETTABLEKS                       R3 R3 K8 ["RemovePendingPlayTester"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K4 [require]
       29 GETTABLEKS                       R4 R0 K5 ["Src"]
       31 GETTABLEKS                       R4 R4 K6 ["Actions"]
       33 GETTABLEKS                       R4 R4 K9 ["RecordAudienceOriginRole"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K4 [require]
       38 GETTABLEKS                       R5 R0 K5 ["Src"]
       40 GETTABLEKS                       R5 R5 K10 ["Thunks"]
       42 GETTABLEKS                       R5 R5 K11 ["AddUserCollaborator"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K4 [require]
       47 GETTABLEKS                       R6 R0 K5 ["Src"]
       49 GETTABLEKS                       R6 R6 K10 ["Thunks"]
       51 GETTABLEKS                       R6 R6 K12 ["RemoveUserCollaborator"]
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K4 [require]
       56 GETTABLEKS                       R7 R0 K5 ["Src"]
       58 GETTABLEKS                       R7 R7 K13 ["Selectors"]
       60 GETTABLEKS                       R7 R7 K14 ["GetAudienceRole"]
       62 CALL                             R6 1 1
       63 GETIMPORT                        R7 K4 [require]
       65 GETTABLEKS                       R8 R0 K5 ["Src"]
       67 GETTABLEKS                       R8 R8 K13 ["Selectors"]
       69 GETTABLEKS                       R8 R8 K15 ["GetPendingPlayTesterName"]
       71 CALL                             R7 1 1
       72 GETIMPORT                        R8 K4 [require]
       74 GETTABLEKS                       R9 R0 K5 ["Src"]
       76 GETTABLEKS                       R9 R9 K13 ["Selectors"]
       78 GETTABLEKS                       R9 R9 K16 ["GetUserName"]
       80 CALL                             R8 1 1
       81 GETIMPORT                        R9 K4 [require]
       83 GETTABLEKS                       R10 R0 K5 ["Src"]
       85 GETTABLEKS                       R10 R10 K17 ["Util"]
       87 GETTABLEKS                       R10 R10 K18 ["PermissionsConstants"]
       89 CALL                             R9 1 1
       90 GETIMPORT                        R10 K4 [require]
       92 GETTABLEKS                       R11 R0 K5 ["Src"]
       94 GETTABLEKS                       R11 R11 K13 ["Selectors"]
       96 GETTABLEKS                       R11 R11 K19 ["GetPendingPlayTesterCount"]
       98 CALL                             R10 1 1
       99 GETIMPORT                        R11 K4 [require]
      101 GETTABLEKS                       R12 R0 K5 ["Src"]
      103 GETTABLEKS                       R12 R12 K17 ["Util"]
      105 GETTABLEKS                       R12 R12 K20 ["GetPlayTesterPermissionMaxCount"]
      107 CALL                             R11 1 1
      108 DUPCLOSURE                       R12 K21 [PROTO_1]
      109 CAPTURE                          VAL R6
      110 CAPTURE                          VAL R7
      111 CAPTURE                          VAL R8
      112 CAPTURE                          VAL R9
      113 CAPTURE                          VAL R10
      114 CAPTURE                          VAL R11
      115 CAPTURE                          VAL R3
      116 CAPTURE                          VAL R1
      117 CAPTURE                          VAL R5
      118 CAPTURE                          VAL R2
      119 CAPTURE                          VAL R4
      120 RETURN                           R12 1
