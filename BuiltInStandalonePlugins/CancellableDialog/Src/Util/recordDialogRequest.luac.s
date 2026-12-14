PROTO_0:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["title"]
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["subtitle"]
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["status"]
        3 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["cancelButtonEnabled"]
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["imageRbxId"]
        3 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 SETTABLEKS                       R2 R1 K0 ["cancelButtonEnabled"]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R2 R0 K1 ["Title"]
        7 SETTABLEKS                       R2 R1 K2 ["title"]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R2 R0 K3 ["Subtitle"]
       12 SETTABLEKS                       R2 R1 K4 ["subtitle"]
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R2 R0 K5 ["Status"]
       17 SETTABLEKS                       R2 R1 K6 ["status"]
       19 GETUPVAL                         R1 1
       20 JUMPIFNOT                        R1 ; [+1]
       21 RETURN                           R0 0
       22 LOADB                            R1 1
       23 SETUPVAL                         R1 1
       24 GETUPVAL                         R1 2
       25 GETUPVAL                         R2 0
       26 CALL                             R1 1 0
       27 RETURN                           R0 0

PROTO_6:
        0 DUPTABLE                         R2 K8 [{[1] = "", ["subtitle"] = "", ["status"] = "", ["cancelButtonEnabled"] = True, ["imageRbxId"] = "", ["connections"]}]
        1 NEWTABLE                         R3 0 0
        3 SETTABLEKS                       R3 R2 K7 ["connections"]
        5 GETTABLEKS                       R3 R0 K9 ["UpdateTitleText"]
        7 NEWCLOSURE                       R5 P0
        8 CAPTURE                          VAL R2
        9 NAMECALL                         R3 R3 K10 ["Connect"]
       11 CALL                             R3 2 1
       12 GETTABLEKS                       R5 R2 K7 ["connections"]
       14 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       16 MOVE                             R6 R3
       17 GETIMPORT                        R4 K13 [table.insert]
       19 CALL                             R4 2 0
       20 GETTABLEKS                       R4 R0 K14 ["UpdateSubtitleText"]
       22 NEWCLOSURE                       R6 P1
       23 CAPTURE                          VAL R2
       24 NAMECALL                         R4 R4 K10 ["Connect"]
       26 CALL                             R4 2 1
       27 GETTABLEKS                       R6 R2 K7 ["connections"]
       29 FASTCALL2                        TABLE_INSERT R6 R4 ; [+4]
       31 MOVE                             R7 R4
       32 GETIMPORT                        R5 K13 [table.insert]
       34 CALL                             R5 2 0
       35 GETTABLEKS                       R5 R0 K15 ["UpdateStatusText"]
       37 NEWCLOSURE                       R7 P2
       38 CAPTURE                          VAL R2
       39 NAMECALL                         R5 R5 K10 ["Connect"]
       41 CALL                             R5 2 1
       42 GETTABLEKS                       R7 R2 K7 ["connections"]
       44 FASTCALL2                        TABLE_INSERT R7 R5 ; [+4]
       46 MOVE                             R8 R5
       47 GETIMPORT                        R6 K13 [table.insert]
       49 CALL                             R6 2 0
       50 GETTABLEKS                       R6 R0 K16 ["DisableCancel"]
       52 NEWCLOSURE                       R8 P3
       53 CAPTURE                          VAL R2
       54 NAMECALL                         R6 R6 K10 ["Connect"]
       56 CALL                             R6 2 1
       57 GETTABLEKS                       R8 R2 K7 ["connections"]
       59 FASTCALL2                        TABLE_INSERT R8 R6 ; [+4]
       61 MOVE                             R9 R6
       62 GETIMPORT                        R7 K13 [table.insert]
       64 CALL                             R7 2 0
       65 GETTABLEKS                       R7 R0 K17 ["UpdateImage"]
       67 NEWCLOSURE                       R9 P4
       68 CAPTURE                          VAL R2
       69 NAMECALL                         R7 R7 K10 ["Connect"]
       71 CALL                             R7 2 1
       72 GETTABLEKS                       R9 R2 K7 ["connections"]
       74 FASTCALL2                        TABLE_INSERT R9 R7 ; [+4]
       76 MOVE                             R10 R7
       77 GETIMPORT                        R8 K13 [table.insert]
       79 CALL                             R8 2 0
       80 LOADB                            R8 0
       81 GETTABLEKS                       R9 R0 K18 ["ShowDialog"]
       83 NEWCLOSURE                       R11 P5
       84 CAPTURE                          VAL R2
       85 CAPTURE                          REF R8
       86 CAPTURE                          VAL R1
       87 NAMECALL                         R9 R9 K10 ["Connect"]
       89 CALL                             R9 2 1
       90 GETTABLEKS                       R11 R2 K7 ["connections"]
       92 FASTCALL2                        TABLE_INSERT R11 R9 ; [+4]
       94 MOVE                             R12 R9
       95 GETIMPORT                        R10 K13 [table.insert]
       97 CALL                             R10 2 0
       98 NAMECALL                         R10 R0 K19 ["OnPluginInitializedAsync"]
      100 CALL                             R10 1 0
      101 CLOSEUPVALS                      R8
      102 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_6]
        2 RETURN                           R0 1
