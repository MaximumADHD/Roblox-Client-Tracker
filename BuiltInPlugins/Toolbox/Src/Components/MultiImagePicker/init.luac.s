PROTO_0:
        0 JUMPIFNOTEQKS                    R0 K0 ["AddNew"] ; [+6]
        2 GETUPVAL                         R2 0
        3 NAMECALL                         R2 R2 K1 ["addNew"]
        5 CALL                             R2 1 0
        6 RETURN                           R0 0
        7 JUMPIFNOTEQKS                    R0 K2 ["Delete"] ; [+8]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R4 R1 K3 ["thumbnailId"]
       12 NAMECALL                         R2 R2 K4 ["deleteThumbnail"]
       14 CALL                             R2 2 0
       15 RETURN                           R0 0
       16 JUMPIFNOTEQKS                    R0 K5 ["MoveTo"] ; [+10]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R4 R1 K3 ["thumbnailId"]
       21 GETTABLEKS                       R5 R1 K6 ["index"]
       23 NAMECALL                         R2 R2 K7 ["moveToIndex"]
       25 CALL                             R2 3 0
       26 RETURN                           R0 0
       27 JUMPIFNOTEQKS                    R0 K8 ["UpdateAltTexts"] ; [+6]
       29 GETUPVAL                         R2 0
       30 MOVE                             R4 R1
       31 NAMECALL                         R2 R2 K9 ["updateAltTexts"]
       33 CALL                             R2 2 0
       34 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R1 R0 K0 ["dispatchAction"]
        4 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["AddThumbnail"]
        4 CALL                             R2 0 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["List"]
        5 GETTABLEKS                       R3 R3 K2 ["removeValue"]
        7 GETTABLEKS                       R4 R2 K3 ["Order"]
        9 MOVE                             R5 R1
       10 CALL                             R3 2 1
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K4 ["Dictionary"]
       14 GETTABLEKS                       R4 R4 K5 ["join"]
       16 GETTABLEKS                       R5 R2 K6 ["Thumbnails"]
       18 NEWTABLE                         R6 1 0
       20 GETUPVAL                         R7 0
       21 GETTABLEKS                       R7 R7 K7 ["None"]
       23 SETTABLE                         R7 R6 R1
       24 CALL                             R4 2 1
       25 GETTABLEKS                       R5 R2 K8 ["DeleteThumbnail"]
       27 JUMPIFNOT                        R5 ; [+6]
       28 GETTABLEKS                       R5 R2 K8 ["DeleteThumbnail"]
       30 MOVE                             R6 R3
       31 MOVE                             R7 R4
       32 CALL                             R5 2 0
       33 RETURN                           R0 0
       34 GETTABLEKS                       R5 R2 K9 ["ThumbnailOrderChanged"]
       36 MOVE                             R6 R3
       37 CALL                             R5 1 0
       38 GETTABLEKS                       R5 R2 K10 ["ThumbnailsChanged"]
       40 MOVE                             R6 R4
       41 CALL                             R5 1 0
       42 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R4 R2 K1 ["Thumbnails"]
        5 CALL                             R3 1 1
        6 GETIMPORT                        R4 K3 [pairs]
        8 MOVE                             R5 R1
        9 CALL                             R4 1 3
       10 FORGPREP_NEXT                    R4
       11 GETTABLE                         R9 R3 R7
       12 SETTABLEKS                       R8 R9 K4 ["altText"]
       14 FORGLOOP                         R4 2 ; [-4]
       16 GETTABLEKS                       R4 R2 K5 ["ThumbnailsChanged"]
       18 MOVE                             R5 R3
       19 CALL                             R4 1 0
       20 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R3 R0 K0 ["props"]
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K1 ["List"]
        5 GETTABLEKS                       R4 R4 K2 ["removeValue"]
        7 GETTABLEKS                       R5 R3 K3 ["Order"]
        9 MOVE                             R6 R1
       10 CALL                             R4 2 1
       11 FASTCALL3                        TABLE_INSERT R4 R2 R1
       13 MOVE                             R6 R4
       14 MOVE                             R7 R2
       15 MOVE                             R8 R1
       16 GETIMPORT                        R5 K6 [table.insert]
       18 CALL                             R5 3 0
       19 GETTABLEKS                       R5 R3 K7 ["ThumbnailOrderChanged"]
       21 MOVE                             R6 R4
       22 CALL                             R5 1 0
       23 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["createElement"]
        5 GETUPVAL                         R3 1
        6 GETUPVAL                         R4 2
        7 MOVE                             R5 R1
        8 DUPTABLE                         R6 K4 [{"Theme", "ThumbnailAction"}]
        9 GETTABLEKS                       R7 R1 K5 ["Stylizer"]
       11 SETTABLEKS                       R7 R6 K2 ["Theme"]
       13 GETTABLEKS                       R7 R0 K6 ["dispatchAction"]
       15 SETTABLEKS                       R7 R6 K3 ["ThumbnailAction"]
       17 CALL                             R4 2 -1
       18 CALL                             R2 -1 -1
       19 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Framework"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Roact"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["Cryo"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R2 K10 ["Util"]
       26 GETTABLEKS                       R5 R5 K11 ["deepCopy"]
       28 GETTABLEKS                       R6 R2 K12 ["ContextServices"]
       30 GETTABLEKS                       R7 R6 K13 ["withContext"]
       32 GETIMPORT                        R8 K6 [require]
       34 GETTABLEKS                       R9 R1 K14 ["Dash"]
       36 CALL                             R8 1 1
       37 GETTABLEKS                       R9 R8 K15 ["join"]
       39 GETIMPORT                        R10 K6 [require]
       41 GETIMPORT                        R11 K1 [script]
       43 GETTABLEKS                       R11 R11 K16 ["ThumbnailWidget"]
       45 CALL                             R10 1 1
       46 GETIMPORT                        R11 K6 [require]
       48 GETIMPORT                        R12 K1 [script]
       50 GETTABLEKS                       R12 R12 K17 ["types"]
       52 CALL                             R11 1 1
       53 GETTABLEKS                       R12 R3 K18 ["PureComponent"]
       55 LOADK                            R14 K19 ["MultiImagePicker"]
       56 NAMECALL                         R12 R12 K20 ["extend"]
       58 CALL                             R12 2 1
       59 DUPCLOSURE                       R13 K21 [PROTO_1]
       60 SETTABLEKS                       R13 R12 K22 ["init"]
       62 DUPCLOSURE                       R13 K23 [PROTO_2]
       63 SETTABLEKS                       R13 R12 K24 ["addNew"]
       65 DUPCLOSURE                       R13 K25 [PROTO_3]
       66 CAPTURE                          VAL R4
       67 SETTABLEKS                       R13 R12 K26 ["deleteThumbnail"]
       69 DUPCLOSURE                       R13 K27 [PROTO_4]
       70 CAPTURE                          VAL R5
       71 SETTABLEKS                       R13 R12 K28 ["updateAltTexts"]
       73 DUPCLOSURE                       R13 K29 [PROTO_5]
       74 CAPTURE                          VAL R4
       75 SETTABLEKS                       R13 R12 K30 ["moveToIndex"]
       77 DUPCLOSURE                       R13 K31 [PROTO_6]
       78 CAPTURE                          VAL R3
       79 CAPTURE                          VAL R10
       80 CAPTURE                          VAL R9
       81 SETTABLEKS                       R13 R12 K32 ["render"]
       83 MOVE                             R13 R7
       84 DUPTABLE                         R14 K34 [{"Stylizer"}]
       85 GETTABLEKS                       R15 R6 K33 ["Stylizer"]
       87 SETTABLEKS                       R15 R14 K33 ["Stylizer"]
       89 CALL                             R13 1 1
       90 MOVE                             R14 R12
       91 CALL                             R13 1 1
       92 MOVE                             R12 R13
       93 RETURN                           R12 1
