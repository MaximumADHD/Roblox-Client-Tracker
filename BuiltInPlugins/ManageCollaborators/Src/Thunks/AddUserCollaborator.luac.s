PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NEWTABLE                         R3 0 1
        4 GETUPVAL                         R4 2
        5 SETLIST                          R3 R4 1 [1]
        7 CALL                             R2 1 -1
        8 NAMECALL                         R0 R0 K0 ["dispatch"]
       10 CALL                             R0 -1 0
       11 RETURN                           R0 0

PROTO_1:
        0 NAMECALL                         R2 R0 K0 ["getState"]
        2 CALL                             R2 1 1
        3 GETTABLEKS                       R3 R2 K1 ["PendingPlayTesters"]
        5 JUMPIFNOT                        R3 ; [+34]
        6 GETUPVAL                         R3 0
        7 MOVE                             R4 R2
        8 GETUPVAL                         R5 1
        9 CALL                             R3 2 1
       10 GETUPVAL                         R6 2
       11 GETUPVAL                         R7 1
       12 MOVE                             R8 R3
       13 JUMPIF                           R8 ; [+1]
       14 GETUPVAL                         R8 3
       15 CALL                             R6 2 -1
       16 NAMECALL                         R4 R0 K2 ["dispatch"]
       18 CALL                             R4 -1 0
       19 GETTABLEKS                       R4 R2 K1 ["PendingPlayTesters"]
       21 GETTABLEKS                       R4 R4 K3 ["NewPlayTesters"]
       23 JUMPIF                           R4 ; [+7]
       24 GETTABLEKS                       R4 R2 K1 ["PendingPlayTesters"]
       26 GETTABLEKS                       R4 R4 K4 ["CurrentPlayTesters"]
       28 JUMPIF                           R4 ; [+2]
       29 NEWTABLE                         R4 0 0
       31 GETUPVAL                         R6 1
       32 GETTABLE                         R5 R4 R6
       33 JUMPIFNOT                        R5 ; [+6]
       34 GETUPVAL                         R7 4
       35 GETUPVAL                         R8 1
       36 CALL                             R7 1 -1
       37 NAMECALL                         R5 R0 K2 ["dispatch"]
       39 CALL                             R5 -1 0
       40 GETTABLEKS                       R3 R2 K5 ["Permissions"]
       42 GETTABLEKS                       R3 R3 K6 ["NewPermissions"]
       44 JUMPIF                           R3 ; [+4]
       45 GETTABLEKS                       R3 R2 K5 ["Permissions"]
       47 GETTABLEKS                       R3 R3 K7 ["CurrentPermissions"]
       49 GETUPVAL                         R4 5
       50 MOVE                             R5 R3
       51 NEWTABLE                         R6 1 0
       53 GETUPVAL                         R7 6
       54 GETTABLEKS                       R7 R7 K8 ["UserSubjectKey"]
       56 NEWTABLE                         R8 1 0
       58 GETUPVAL                         R9 1
       59 NEWTABLE                         R10 4 0
       61 GETUPVAL                         R11 6
       62 GETTABLEKS                       R11 R11 K9 ["SubjectNameKey"]
       64 GETUPVAL                         R12 7
       65 SETTABLE                         R12 R10 R11
       66 GETUPVAL                         R11 6
       67 GETTABLEKS                       R11 R11 K10 ["SubjectIdKey"]
       69 GETUPVAL                         R12 1
       70 SETTABLE                         R12 R10 R11
       71 GETUPVAL                         R11 6
       72 GETTABLEKS                       R11 R11 K11 ["ActionKey"]
       74 GETUPVAL                         R12 3
       75 SETTABLE                         R12 R10 R11
       76 SETTABLE                         R10 R8 R9
       77 SETTABLE                         R8 R6 R7
       78 CALL                             R4 2 1
       79 GETUPVAL                         R7 8
       80 MOVE                             R8 R4
       81 CALL                             R7 1 -1
       82 NAMECALL                         R5 R0 K2 ["dispatch"]
       84 CALL                             R5 -1 0
       85 GETUPVAL                         R5 9
       86 GETTABLEKS                       R5 R5 K12 ["fflagManageCollaboratorsOutsideAgeBucketAlert"]
       88 JUMPIF                           R5 ; [+4]
       89 GETUPVAL                         R5 9
       90 GETTABLEKS                       R5 R5 K13 ["fflagManageCollaboratorsEditorBlockingBanner"]
       92 JUMPIFNOT                        R5 ; [+13]
       93 GETUPVAL                         R5 9
       94 GETTABLEKS                       R5 R5 K14 ["fflagManageCollaboratorsOwnerCountryBlocked"]
       96 JUMPIF                           R5 ; [+9]
       97 GETIMPORT                        R5 K17 [coroutine.wrap]
       99 NEWCLOSURE                       R6 P0
      100 CAPTURE                          VAL R0
      101 CAPTURE                          UPVAL U10
      102 CAPTURE                          UPVAL U1
      103 CALL                             R5 1 1
      104 MOVE                             R6 R5
      105 CALL                             R6 0 0
      106 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          VAL R2
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          VAL R1
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          UPVAL U6
       11 CAPTURE                          UPVAL U7
       12 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Framework"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K7 ["Bin"]
       20 GETTABLEKS                       R3 R3 K8 ["defineLuaFlags"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R1 K9 ["Util"]
       25 GETTABLEKS                       R3 R3 K10 ["deepJoin"]
       27 GETIMPORT                        R4 K4 [require]
       29 GETTABLEKS                       R5 R0 K11 ["Src"]
       31 GETTABLEKS                       R5 R5 K12 ["Actions"]
       33 GETTABLEKS                       R5 R5 K13 ["SetUserPermission"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K4 [require]
       38 GETTABLEKS                       R6 R0 K11 ["Src"]
       40 GETTABLEKS                       R6 R6 K9 ["Util"]
       42 GETTABLEKS                       R6 R6 K14 ["PermissionsConstants"]
       44 CALL                             R5 1 1
       45 GETIMPORT                        R6 K4 [require]
       47 GETTABLEKS                       R7 R0 K11 ["Src"]
       49 GETTABLEKS                       R7 R7 K15 ["Thunks"]
       51 GETTABLEKS                       R7 R7 K16 ["FetchCanCollaborateResponses"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K4 [require]
       56 GETTABLEKS                       R8 R0 K11 ["Src"]
       58 GETTABLEKS                       R8 R8 K12 ["Actions"]
       60 GETTABLEKS                       R8 R8 K17 ["RemovePendingPlayTester"]
       62 CALL                             R7 1 1
       63 GETIMPORT                        R8 K4 [require]
       65 GETTABLEKS                       R9 R0 K11 ["Src"]
       67 GETTABLEKS                       R9 R9 K12 ["Actions"]
       69 GETTABLEKS                       R9 R9 K18 ["RecordAudienceOriginRole"]
       71 CALL                             R8 1 1
       72 GETIMPORT                        R9 K4 [require]
       74 GETTABLEKS                       R10 R0 K11 ["Src"]
       76 GETTABLEKS                       R10 R10 K19 ["Selectors"]
       78 GETTABLEKS                       R10 R10 K20 ["GetAudienceRole"]
       80 CALL                             R9 1 1
       81 DUPCLOSURE                       R10 K21 [PROTO_2]
       82 CAPTURE                          VAL R9
       83 CAPTURE                          VAL R8
       84 CAPTURE                          VAL R7
       85 CAPTURE                          VAL R3
       86 CAPTURE                          VAL R5
       87 CAPTURE                          VAL R4
       88 CAPTURE                          VAL R2
       89 CAPTURE                          VAL R6
       90 RETURN                           R10 1
