MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./Asset"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./AssetVersion"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["./VoiceRecordingChunk"]
       18 CALL                             R4 1 1
       19 GETTABLEKS                       R5 R1 K7 ["object"]
       21 DUPTABLE                         R6 K19 [{"abuserUserId", "assetVersions", "assets", "displayName", "inGameChatLines", "label", "targetType", "targets", "userBlurb", "username", "voiceRecordingChunks"}]
       22 GETTABLEKS                       R7 R1 K20 ["Integer"]
       24 SETTABLEKS                       R7 R6 K8 ["abuserUserId"]
       26 GETTABLEKS                       R7 R1 K21 ["arrayOf"]
       28 MOVE                             R8 R3
       29 CALL                             R7 1 1
       30 SETTABLEKS                       R7 R6 K9 ["assetVersions"]
       32 GETTABLEKS                       R7 R1 K21 ["arrayOf"]
       34 MOVE                             R8 R2
       35 CALL                             R7 1 1
       36 SETTABLEKS                       R7 R6 K10 ["assets"]
       38 GETTABLEKS                       R7 R1 K22 ["String"]
       40 SETTABLEKS                       R7 R6 K11 ["displayName"]
       42 GETTABLEKS                       R7 R1 K21 ["arrayOf"]
       44 GETTABLEKS                       R8 R1 K22 ["String"]
       46 CALL                             R7 1 1
       47 SETTABLEKS                       R7 R6 K12 ["inGameChatLines"]
       49 GETTABLEKS                       R7 R1 K22 ["String"]
       51 SETTABLEKS                       R7 R6 K13 ["label"]
       53 GETTABLEKS                       R7 R1 K22 ["String"]
       55 SETTABLEKS                       R7 R6 K14 ["targetType"]
       57 GETTABLEKS                       R7 R1 K23 ["dictOf"]
       59 GETTABLEKS                       R8 R1 K22 ["String"]
       61 CALL                             R7 1 1
       62 SETTABLEKS                       R7 R6 K15 ["targets"]
       64 GETTABLEKS                       R7 R1 K22 ["String"]
       66 SETTABLEKS                       R7 R6 K16 ["userBlurb"]
       68 GETTABLEKS                       R7 R1 K22 ["String"]
       70 SETTABLEKS                       R7 R6 K17 ["username"]
       72 GETTABLEKS                       R7 R1 K21 ["arrayOf"]
       74 MOVE                             R8 R4
       75 CALL                             R7 1 1
       76 SETTABLEKS                       R7 R6 K18 ["voiceRecordingChunks"]
       78 CALL                             R5 1 -1
       79 RETURN                           R5 -1
