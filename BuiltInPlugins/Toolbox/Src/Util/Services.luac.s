PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+6]
        3 GETUPVAL                         R2 1
        4 GETTABLE                         R1 R2 R0
        5 JUMPIFNOT                        R1 ; [+3]
        6 GETUPVAL                         R2 1
        7 GETTABLE                         R1 R2 R0
        8 RETURN                           R1 1
        9 GETIMPORT                        R1 K1 [game]
       11 MOVE                             R3 R0
       12 NAMECALL                         R1 R1 K2 ["GetService"]
       14 CALL                             R1 2 -1
       15 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["isCli"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Util"]
       22 GETTABLEKS                       R3 R3 K9 ["Test"]
       24 GETTABLEKS                       R3 R3 K10 ["MockAssetQualityService"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K5 [require]
       29 GETTABLEKS                       R4 R0 K6 ["Src"]
       31 GETTABLEKS                       R4 R4 K7 ["Util"]
       33 GETTABLEKS                       R4 R4 K9 ["Test"]
       35 GETTABLEKS                       R4 R4 K11 ["MockAssetService"]
       37 CALL                             R3 1 1
       38 GETIMPORT                        R4 K5 [require]
       40 GETTABLEKS                       R5 R0 K6 ["Src"]
       42 GETTABLEKS                       R5 R5 K7 ["Util"]
       44 GETTABLEKS                       R5 R5 K9 ["Test"]
       46 GETTABLEKS                       R5 R5 K12 ["MockInsertService"]
       48 CALL                             R4 1 1
       49 GETIMPORT                        R5 K5 [require]
       51 GETTABLEKS                       R6 R0 K6 ["Src"]
       53 GETTABLEKS                       R6 R6 K7 ["Util"]
       55 GETTABLEKS                       R6 R6 K9 ["Test"]
       57 GETTABLEKS                       R6 R6 K13 ["MockPublishService"]
       59 CALL                             R5 1 1
       60 NEWTABLE                         R6 1 0
       62 DUPTABLE                         R7 K18 [{"AssetQualityService", "AssetService", "InsertService", "PublishService"}]
       63 MOVE                             R9 R1
       64 CALL                             R9 0 1
       65 JUMPIFNOT                        R9 ; [+4]
       66 GETTABLEKS                       R8 R2 K19 ["new"]
       68 CALL                             R8 0 1
       69 JUMPIF                           R8 ; [+1]
       70 LOADNIL                          R8
       71 SETTABLEKS                       R8 R7 K14 ["AssetQualityService"]
       73 MOVE                             R9 R1
       74 CALL                             R9 0 1
       75 JUMPIFNOT                        R9 ; [+4]
       76 GETTABLEKS                       R8 R3 K19 ["new"]
       78 CALL                             R8 0 1
       79 JUMPIF                           R8 ; [+1]
       80 LOADNIL                          R8
       81 SETTABLEKS                       R8 R7 K15 ["AssetService"]
       83 MOVE                             R9 R1
       84 CALL                             R9 0 1
       85 JUMPIFNOT                        R9 ; [+4]
       86 GETTABLEKS                       R8 R4 K19 ["new"]
       88 CALL                             R8 0 1
       89 JUMPIF                           R8 ; [+1]
       90 LOADNIL                          R8
       91 SETTABLEKS                       R8 R7 K16 ["InsertService"]
       93 MOVE                             R9 R1
       94 CALL                             R9 0 1
       95 JUMPIFNOT                        R9 ; [+4]
       96 GETTABLEKS                       R8 R5 K19 ["new"]
       98 CALL                             R8 0 1
       99 JUMPIF                           R8 ; [+1]
      100 LOADNIL                          R8
      101 SETTABLEKS                       R8 R7 K17 ["PublishService"]
      103 DUPCLOSURE                       R8 K20 [PROTO_0]
      104 CAPTURE                          VAL R1
      105 CAPTURE                          VAL R7
      106 SETTABLEKS                       R8 R6 K21 ["GetService"]
      108 RETURN                           R6 1
