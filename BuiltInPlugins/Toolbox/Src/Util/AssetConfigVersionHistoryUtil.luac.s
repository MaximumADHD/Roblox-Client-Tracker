PROTO_0:
        0 JUMPIF                           R0 ; [+3]
        1 NEWTABLE                         R3 0 0
        3 RETURN                           R3 1
        4 SUBK                             R5 R1 K0 [1]
        5 MUL                              R4 R5 R2
        6 ADDK                             R3 R4 K0 [1]
        7 ADD                              R5 R3 R2
        8 SUBK                             R4 R5 K0 [1]
        9 NEWTABLE                         R5 0 0
       11 LENGTH                           R8 R0
       12 LOADN                            R6 1
       13 LOADN                            R7 -1
       14 FORNPREP                         R6
       15 GETTABLE                         R11 R0 R8
       16 FASTCALL2                        TABLE_INSERT R5 R11 ; [+4]
       18 MOVE                             R10 R5
       19 GETIMPORT                        R9 K3 [table.insert]
       21 CALL                             R9 2 0
       22 FORNLOOP                         R6
       23 GETUPVAL                         R6 0
       24 MOVE                             R7 R5
       25 MOVE                             R8 R3
       26 MOVE                             R9 R4
       27 CALL                             R6 3 -1
       28 RETURN                           R6 -1

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 GETIMPORT                        R2 K1 [ipairs]
        4 MOVE                             R3 R0
        5 CALL                             R2 1 3
        6 FORGPREP_INEXT                   R2
        7 GETUPVAL                         R8 0
        8 CALL                             R8 0 1
        9 JUMPIFNOT                        R8 ; [+4]
       10 GETTABLEKS                       R8 R6 K3 ["versionDescription"]
       12 ORK                              R7 R8 K2 [""]
       13 JUMP                             ; [+2]
       14 GETTABLEKS                       R7 R6 K3 ["versionDescription"]
       16 GETTABLEKS                       R8 R6 K4 ["assetVersionNumber"]
       18 DUPTABLE                         R9 K8 [{"versionColumn", "descriptionColumn", "restoreColumn"}]
       19 GETTABLEKS                       R10 R6 K4 ["assetVersionNumber"]
       21 SETTABLEKS                       R10 R9 K5 ["versionColumn"]
       23 DUPTABLE                         R10 K13 [{"versionDescription", "created", "assetVersionNumber", "creatorId", "creatorType", "moderationState"}]
       24 SETTABLEKS                       R7 R10 K3 ["versionDescription"]
       26 GETTABLEKS                       R11 R6 K9 ["created"]
       28 SETTABLEKS                       R11 R10 K9 ["created"]
       30 GETTABLEKS                       R11 R6 K4 ["assetVersionNumber"]
       32 SETTABLEKS                       R11 R10 K4 ["assetVersionNumber"]
       34 GETTABLEKS                       R11 R6 K14 ["creatorTargetId"]
       36 SETTABLEKS                       R11 R10 K10 ["creatorId"]
       38 GETTABLEKS                       R11 R6 K11 ["creatorType"]
       40 SETTABLEKS                       R11 R10 K11 ["creatorType"]
       42 GETUPVAL                         R12 1
       43 CALL                             R12 0 1
       44 JUMPIFNOT                        R12 ; [+3]
       45 GETTABLEKS                       R11 R6 K12 ["moderationState"]
       47 JUMP                             ; [+1]
       48 LOADNIL                          R11
       49 SETTABLEKS                       R11 R10 K12 ["moderationState"]
       51 SETTABLEKS                       R10 R9 K6 ["descriptionColumn"]
       53 GETTABLEKS                       R10 R6 K4 ["assetVersionNumber"]
       55 SETTABLEKS                       R10 R9 K7 ["restoreColumn"]
       57 SETTABLE                         R9 R1 R8
       58 FORGLOOP                         R2 2 [inext] ; [-52]
       60 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+14]
        3 LOADB                            R3 0
        4 GETIMPORT                        R4 K1 [next]
        6 MOVE                             R5 R0
        7 CALL                             R4 1 1
        8 JUMPIFEQKNIL                     R4 ; [+8]
       10 LOADB                            R3 0
       11 JUMPIFEQKNIL                     R1 ; [+5]
       13 JUMPIFNOTEQ                      R1 R2 ; [+2]
       15 LOADB                            R3 0 +1
       16 LOADB                            R3 1
       17 GETIMPORT                        R6 K1 [next]
       19 MOVE                             R7 R0
       20 CALL                             R6 1 1
       21 NOT                              R5 R6
       22 AND                              R4 R5 R1
       23 DUPTABLE                         R5 K4 [{"shouldRebuild", "isRefreshed"}]
       24 JUMPIF                           R4 ; [+1]
       25 JUMPIFNOT                        R3 ; [+2]
       26 LOADB                            R6 1
       27 JUMP                             ; [+1]
       28 LOADB                            R6 0
       29 SETTABLEKS                       R6 R5 K2 ["shouldRebuild"]
       31 JUMPIFNOT                        R3 ; [+2]
       32 LOADB                            R6 1
       33 JUMP                             ; [+1]
       34 LOADB                            R6 0
       35 SETTABLEKS                       R6 R5 K3 ["isRefreshed"]
       37 RETURN                           R5 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+3]
        3 GETTABLEKS                       R1 R0 K0 ["versionHistoryWithDescriptions"]
        5 RETURN                           R1 1
        6 GETTABLEKS                       R1 R0 K1 ["versionHistory"]
        8 RETURN                           R1 1

PROTO_4:
        0 JUMPIFEQKNIL                     R1 ; [+3]
        2 JUMPIFNOTEQ                      R0 R1 ; [+3]
        4 JUMPIFNOTEQKNIL                  R0 ; [+2]
        6 RETURN                           R1 1
        7 LOADNIL                          R2
        8 RETURN                           R2 1

PROTO_5:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 JUMPIFNOTEQKNIL                  R1 ; [+3]
        4 LOADNIL                          R2
        5 RETURN                           R2 1
        6 GETTABLE                         R2 R0 R1
        7 RETURN                           R2 1

PROTO_6:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 JUMPIFNOTEQKNIL                  R1 ; [+3]
        4 LOADNIL                          R4
        5 JUMP                             ; [+1]
        6 GETTABLE                         R4 R0 R1
        7 MOVE                             R6 R3
        8 JUMPIFNOT                        R6 ; [+13]
        9 MOVE                             R6 R4
       10 JUMPIFNOT                        R6 ; [+11]
       11 GETTABLEKS                       R6 R4 K0 ["descriptionColumn"]
       13 JUMPIFNOT                        R6 ; [+8]
       14 GETTABLEKS                       R7 R4 K0 ["descriptionColumn"]
       16 GETTABLEKS                       R7 R7 K1 ["versionDescription"]
       18 JUMPIFNOTEQ                      R2 R7 ; [+2]
       20 LOADB                            R6 0 +1
       21 LOADB                            R6 1
       22 JUMPIFEQKB                       R6 TRUE ; [+2]
       24 LOADB                            R5 0 +1
       25 LOADB                            R5 1
       26 RETURN                           R5 1

PROTO_7:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 JUMPIFNOTEQKNIL                  R1 ; [+3]
        4 LOADNIL                          R4
        5 JUMP                             ; [+1]
        6 GETTABLE                         R4 R0 R1
        7 NOT                              R6 R3
        8 JUMPIFNOT                        R6 ; [+10]
        9 MOVE                             R6 R4
       10 JUMPIFNOT                        R6 ; [+8]
       11 GETTABLEKS                       R7 R4 K0 ["descriptionColumn"]
       13 GETTABLEKS                       R7 R7 K1 ["versionDescription"]
       15 JUMPIFNOTEQ                      R2 R7 ; [+2]
       17 LOADB                            R6 0 +1
       18 LOADB                            R6 1
       19 JUMPIFEQKB                       R6 TRUE ; [+2]
       21 LOADB                            R5 0 +1
       22 LOADB                            R5 1
       23 RETURN                           R5 1

PROTO_8:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 JUMPIF                           R4 ; [+2]
        3 NEWTABLE                         R4 0 0
        5 CALL                             R3 1 1
        6 SETTABLE                         R2 R3 R1
        7 RETURN                           R3 1

PROTO_9:
        0 DUPTABLE                         R5 K2 [{"versionsPageRootItems", "versionsRootItems"}]
        1 GETUPVAL                         R6 0
        2 GETTABLEKS                       R6 R6 K3 ["getPageRootItems"]
        4 MOVE                             R7 R0
        5 OR                               R8 R2 R4
        6 JUMPIFNOT                        R3 ; [+2]
        7 MOVE                             R9 R3
        8 JUMP                             ; [+3]
        9 GETUPVAL                         R9 1
       10 GETTABLEKS                       R9 R9 K4 ["VERSIONS_ROWS_PER_PAGE"]
       12 CALL                             R6 3 1
       13 SETTABLEKS                       R6 R5 K0 ["versionsPageRootItems"]
       15 SETTABLEKS                       R0 R5 K1 ["versionsRootItems"]
       17 JUMPIFNOT                        R1 ; [+2]
       18 SETTABLEKS                       R1 R5 K5 ["versionsOpenInputKey"]
       20 JUMPIFNOT                        R2 ; [+2]
       21 SETTABLEKS                       R2 R5 K6 ["versionsPageIndex"]
       23 RETURN                           R5 1

PROTO_10:
        0 GETIMPORT                        R1 K1 [pairs]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 3
        4 FORGPREP_NEXT                    R1
        5 JUMPIFNOT                        R5 ; [+2]
        6 LOADB                            R6 0
        7 RETURN                           R6 1
        8 FORGLOOP                         R1 2 ; [-4]
       10 LOADB                            R1 1
       11 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Src"]
       11 GETTABLEKS                       R1 R1 K4 ["Util"]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETIMPORT                        R3 K7 [require]
       17 GETTABLEKS                       R4 R2 K8 ["Framework"]
       19 CALL                             R3 1 1
       20 GETTABLEKS                       R4 R3 K4 ["Util"]
       22 GETTABLEKS                       R4 R4 K9 ["deepCopy"]
       24 GETTABLEKS                       R5 R3 K10 ["Dash"]
       26 GETTABLEKS                       R5 R5 K11 ["slice"]
       28 GETIMPORT                        R6 K7 [require]
       30 GETTABLEKS                       R7 R1 K12 ["Constants"]
       32 CALL                             R6 1 1
       33 GETIMPORT                        R7 K7 [require]
       35 GETTABLEKS                       R8 R0 K3 ["Src"]
       37 GETTABLEKS                       R8 R8 K13 ["Flags"]
       39 GETTABLEKS                       R8 R8 K14 ["getFFlagFetchFullVersionHistoryWithVersionNotesV2"]
       41 CALL                             R7 1 1
       42 GETIMPORT                        R8 K7 [require]
       44 GETTABLEKS                       R9 R0 K3 ["Src"]
       46 GETTABLEKS                       R9 R9 K13 ["Flags"]
       48 GETTABLEKS                       R9 R9 K15 ["getFFlagToolboxEnableExtendedVersioning"]
       50 CALL                             R8 1 1
       51 NEWTABLE                         R9 16 0
       53 DUPCLOSURE                       R10 K16 [PROTO_0]
       54 CAPTURE                          VAL R5
       55 SETTABLEKS                       R10 R9 K17 ["getPageRootItems"]
       57 DUPCLOSURE                       R10 K18 [PROTO_1]
       58 CAPTURE                          VAL R7
       59 CAPTURE                          VAL R8
       60 SETTABLEKS                       R10 R9 K19 ["buildRootItems"]
       62 DUPCLOSURE                       R10 K20 [PROTO_2]
       63 CAPTURE                          VAL R8
       64 SETTABLEKS                       R10 R9 K21 ["getRebuildDecision"]
       66 DUPCLOSURE                       R10 K22 [PROTO_3]
       67 CAPTURE                          VAL R7
       68 SETTABLEKS                       R10 R9 K23 ["selectVersionHistory"]
       70 DUPCLOSURE                       R10 K24 [PROTO_4]
       71 SETTABLEKS                       R10 R9 K25 ["getOpenInputKey"]
       73 DUPCLOSURE                       R10 K26 [PROTO_5]
       74 DUPCLOSURE                       R11 K27 [PROTO_6]
       75 SETTABLEKS                       R11 R9 K28 ["shouldTrackDiscard"]
       77 DUPCLOSURE                       R11 K29 [PROTO_7]
       78 SETTABLEKS                       R11 R9 K30 ["shouldSaveDescription"]
       80 DUPCLOSURE                       R11 K31 [PROTO_8]
       81 CAPTURE                          VAL R4
       82 SETTABLEKS                       R11 R9 K32 ["withDescription"]
       84 DUPCLOSURE                       R11 K33 [PROTO_9]
       85 CAPTURE                          VAL R9
       86 CAPTURE                          VAL R6
       87 SETTABLEKS                       R11 R9 K34 ["getStatePatch"]
       89 DUPCLOSURE                       R11 K35 [PROTO_10]
       90 SETTABLEKS                       R11 R9 K36 ["hasNoErrors"]
       92 RETURN                           R9 1
