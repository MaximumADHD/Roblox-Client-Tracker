MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AvatarChatSettingsAudioLink"]
        4 LOADK                            R3 K3 ["https://developer.roblox.com/articles/chat-with-avatars-audio"]
        5 NAMECALL                         R0 R0 K4 ["DefineFastString"]
        7 CALL                             R0 3 1
        8 GETIMPORT                        R1 K1 [game]
       10 LOADK                            R3 K5 ["AvatarChatSettingsVideoLink"]
       11 LOADK                            R4 K6 ["https://developer.roblox.com/articles/chat-with-avatars-video"]
       12 NAMECALL                         R1 R1 K4 ["DefineFastString"]
       14 CALL                             R1 3 1
       15 GETIMPORT                        R2 K1 [game]
       17 LOADK                            R4 K7 ["ChatGroupApiLink1"]
       18 LOADK                            R5 K8 ["https://help.roblox.com/hc/articles/115004647846-Roblox-Terms-of-Use"]
       19 NAMECALL                         R2 R2 K4 ["DefineFastString"]
       21 CALL                             R2 3 1
       22 GETIMPORT                        R3 K1 [game]
       24 LOADK                            R5 K9 ["ChatGroupApiLink2"]
       25 LOADK                            R6 K10 ["https://help.roblox.com/hc/articles/203313410-Roblox-Community-Standards"]
       26 NAMECALL                         R3 R3 K4 ["DefineFastString"]
       28 CALL                             R3 3 1
       29 GETIMPORT                        R4 K1 [game]
       31 LOADK                            R6 K11 ["ChatGroupApiLink3"]
       32 LOADK                            R7 K12 [""]
       33 NAMECALL                         R4 R4 K4 ["DefineFastString"]
       35 CALL                             R4 3 1
       36 DUPTABLE                         R5 K18 [{"audio", "video", "link1", "link2", "link3"}]
       37 SETTABLEKS                       R0 R5 K13 ["audio"]
       39 SETTABLEKS                       R1 R5 K14 ["video"]
       41 SETTABLEKS                       R2 R5 K15 ["link1"]
       43 SETTABLEKS                       R3 R5 K16 ["link2"]
       45 SETTABLEKS                       R4 R5 K17 ["link3"]
       47 RETURN                           R5 1
