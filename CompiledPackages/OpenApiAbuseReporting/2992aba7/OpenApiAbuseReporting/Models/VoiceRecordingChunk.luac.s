MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETTABLEKS                       R2 R1 K4 ["object"]
        9 DUPTABLE                         R3 K11 [{"endTrackOffsetSeconds", "endWallTime", "startTrackOffsetSeconds", "startWallTime", "userId", "voiceChannelId"}]
       10 GETTABLEKS                       R4 R1 K12 ["Integer"]
       12 SETTABLEKS                       R4 R3 K5 ["endTrackOffsetSeconds"]
       14 GETTABLEKS                       R4 R1 K12 ["Integer"]
       16 SETTABLEKS                       R4 R3 K6 ["endWallTime"]
       18 GETTABLEKS                       R4 R1 K12 ["Integer"]
       20 SETTABLEKS                       R4 R3 K7 ["startTrackOffsetSeconds"]
       22 GETTABLEKS                       R4 R1 K12 ["Integer"]
       24 SETTABLEKS                       R4 R3 K8 ["startWallTime"]
       26 GETTABLEKS                       R4 R1 K12 ["Integer"]
       28 SETTABLEKS                       R4 R3 K9 ["userId"]
       30 GETTABLEKS                       R4 R1 K13 ["String"]
       32 SETTABLEKS                       R4 R3 K10 ["voiceChannelId"]
       34 CALL                             R2 1 -1
       35 RETURN                           R2 -1
