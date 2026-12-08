PROTO_0:
        0 JUMPIFNOT                        R1 ; [+6]
        1 GETTABLEKS                       R3 R1 K0 ["onPublishSettings"]
        3 JUMPIFNOT                        R3 ; [+3]
        4 GETTABLEKS                       R2 R1 K0 ["onPublishSettings"]
        6 JUMP                             ; [+3]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["onPublishSettings"]
       10 JUMPIFNOT                        R1 ; [+6]
       11 GETTABLEKS                       R4 R1 K1 ["captureBaseline"]
       13 JUMPIFNOT                        R4 ; [+3]
       14 GETTABLEKS                       R3 R1 K1 ["captureBaseline"]
       16 JUMP                             ; [+3]
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K1 ["captureBaseline"]
       20 JUMPIFNOT                        R1 ; [+6]
       21 GETTABLEKS                       R5 R1 K2 ["isPlaceAvatarRulesEnabled"]
       23 JUMPIFNOT                        R5 ; [+3]
       24 GETTABLEKS                       R4 R1 K2 ["isPlaceAvatarRulesEnabled"]
       26 JUMP                             ; [+1]
       27 GETUPVAL                         R4 2
       28 GETUPVAL                         R5 3
       29 GETTABLEKS                       R5 R5 K3 ["beginPublishRequest"]
       31 CALL                             R5 0 1
       32 LOADN                            R6 1
       33 JUMPIFNOTLT                      R6 R5 ; [+6]
       35 GETUPVAL                         R6 3
       36 GETTABLEKS                       R6 R6 K4 ["waitForPublishSettled"]
       38 SUBK                             R7 R5 K5 [1]
       39 CALL                             R6 1 0
       40 MOVE                             R6 R2
       41 CALL                             R6 0 1
       42 GETUPVAL                         R7 3
       43 GETTABLEKS                       R7 R7 K6 ["settlePublishRequest"]
       45 MOVE                             R8 R5
       46 MOVE                             R9 R6
       47 CALL                             R7 2 0
       48 JUMPIFNOT                        R6 ; [+12]
       49 MOVE                             R7 R4
       50 CALL                             R7 0 1
       51 JUMPIFNOT                        R7 ; [+3]
       52 MOVE                             R7 R3
       53 MOVE                             R8 R0
       54 CALL                             R7 1 0
       55 GETUPVAL                         R9 4
       56 GETTABLEKS                       R9 R9 K7 ["onSettingsPublished"]
       58 NAMECALL                         R7 R0 K8 ["Invoke"]
       60 CALL                             R7 2 0
       61 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["Interfaces"]
       15 GETTABLEKS                       R2 R2 K9 ["PublishingInterface"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K6 ["Src"]
       22 GETTABLEKS                       R3 R3 K7 ["Util"]
       24 GETTABLEKS                       R3 R3 K10 ["BridgingFiles"]
       26 GETTABLEKS                       R3 R3 K11 ["AssetDmFiles"]
       28 GETTABLEKS                       R3 R3 K12 ["assetDmDatabaseLoadedManager"]
       30 CALL                             R2 1 1
       31 GETIMPORT                        R3 K5 [require]
       33 GETTABLEKS                       R4 R0 K6 ["Src"]
       35 GETTABLEKS                       R4 R4 K7 ["Util"]
       37 GETTABLEKS                       R4 R4 K10 ["BridgingFiles"]
       39 GETTABLEKS                       R4 R4 K11 ["AssetDmFiles"]
       41 GETTABLEKS                       R4 R4 K13 ["assetDmPlaceSettingsStatus"]
       43 CALL                             R3 1 1
       44 GETIMPORT                        R4 K5 [require]
       46 GETTABLEKS                       R5 R0 K6 ["Src"]
       48 GETTABLEKS                       R5 R5 K14 ["Flags"]
       50 GETTABLEKS                       R5 R5 K15 ["getEngineFeatureAvatarSettingsPlaceAvatarRules"]
       52 CALL                             R4 1 1
       53 GETIMPORT                        R5 K5 [require]
       55 GETTABLEKS                       R6 R0 K6 ["Src"]
       57 GETTABLEKS                       R6 R6 K7 ["Util"]
       59 GETTABLEKS                       R6 R6 K16 ["InvokeKeys"]
       61 CALL                             R5 1 1
       62 NEWTABLE                         R6 1 0
       64 DUPCLOSURE                       R7 K17 [PROTO_0]
       65 CAPTURE                          VAL R1
       66 CAPTURE                          VAL R3
       67 CAPTURE                          VAL R4
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R5
       70 SETTABLEKS                       R7 R6 K18 ["handlePublishSettings"]
       72 RETURN                           R6 1
