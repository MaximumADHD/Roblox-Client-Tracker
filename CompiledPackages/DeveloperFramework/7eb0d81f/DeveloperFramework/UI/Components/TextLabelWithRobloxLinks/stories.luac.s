PROTO_0:
        0 GETIMPORT                        R0 K1 [require]
        2 GETIMPORT                        R1 K3 [script]
        4 GETTABLEKS                       R1 R1 K4 ["Parent"]
        6 CALL                             R0 1 1
        7 DUPTABLE                         R1 K10 [{"Basic", "LongWrapping", "MixOfValidAndInvalidLinks", "MultipleLinks", "InvalidLink"}]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K11 ["createElement"]
       11 MOVE                             R3 R0
       12 DUPTABLE                         R4 K18 [{["AutomaticSize"], ["Size"], ["Text"] = "Before https://www.roblox.com/users/1/profile After", ["TextWrapped"] = True}]
       13 GETIMPORT                        R5 K21 [Enum.AutomaticSize.Y]
       15 SETTABLEKS                       R5 R4 K12 ["AutomaticSize"]
       17 GETIMPORT                        R5 K24 [UDim2.fromScale]
       19 LOADN                            R6 1
       20 LOADN                            R7 0
       21 CALL                             R5 2 1
       22 SETTABLEKS                       R5 R4 K13 ["Size"]
       24 CALL                             R2 2 1
       25 SETTABLEKS                       R2 R1 K5 ["Basic"]
       27 GETUPVAL                         R2 0
       28 GETTABLEKS                       R2 R2 K11 ["createElement"]
       30 MOVE                             R3 R0
       31 DUPTABLE                         R4 K26 [{["AutomaticSize"], ["Size"], ["Text"] = "I want to be the best there ever was To beat all the rest, yeah, that's my cause https://www.roblox.com/games/8211530112/UPDATE-1-Honk?gameSetTypeId=100000003&homePageSessionInfo=551e0c7d-ffe2-4fb4-ba56-009a4d625f64&isAd=false&numberOfLoadedTiles=6&page=homePage&placeId=8211530112&position=1&sortPos=0&universeId=3152539461 I will travel across the land, Searching far and wide, Teach Pokémon to understand, The power that's inside", ["TextWrapped"] = True}]
       32 GETIMPORT                        R5 K21 [Enum.AutomaticSize.Y]
       34 SETTABLEKS                       R5 R4 K12 ["AutomaticSize"]
       36 GETIMPORT                        R5 K24 [UDim2.fromScale]
       38 LOADN                            R6 1
       39 LOADN                            R7 0
       40 CALL                             R5 2 1
       41 SETTABLEKS                       R5 R4 K13 ["Size"]
       43 CALL                             R2 2 1
       44 SETTABLEKS                       R2 R1 K6 ["LongWrapping"]
       46 GETUPVAL                         R2 0
       47 GETTABLEKS                       R2 R2 K11 ["createElement"]
       49 MOVE                             R3 R0
       50 DUPTABLE                         R4 K28 [{["AutomaticSize"], ["Size"], ["Text"] = "a valid link: https://create.roblox.com/profile/bro_i25?p=h&i=pi|pe ...no https will not work: roblox.com ...but add an https and it's good: https://roblox.com ...not a whitelisted subDomain: https://virus.roblox.com ...sneaky url might be broken but why was it being sneaky?: https://roblox.com.google/ok", ["TextWrapped"] = True}]
       51 GETIMPORT                        R5 K21 [Enum.AutomaticSize.Y]
       53 SETTABLEKS                       R5 R4 K12 ["AutomaticSize"]
       55 GETIMPORT                        R5 K24 [UDim2.fromScale]
       57 LOADN                            R6 1
       58 LOADN                            R7 0
       59 CALL                             R5 2 1
       60 SETTABLEKS                       R5 R4 K13 ["Size"]
       62 CALL                             R2 2 1
       63 SETTABLEKS                       R2 R1 K7 ["MixOfValidAndInvalidLinks"]
       65 GETUPVAL                         R2 0
       66 GETTABLEKS                       R2 R2 K11 ["createElement"]
       68 MOVE                             R3 R0
       69 DUPTABLE                         R4 K30 [{["AutomaticSize"], ["Size"], ["Text"] = "http://roblox.com/ or https://create.roblox.com", ["TextWrapped"] = True}]
       70 GETIMPORT                        R5 K21 [Enum.AutomaticSize.Y]
       72 SETTABLEKS                       R5 R4 K12 ["AutomaticSize"]
       74 GETIMPORT                        R5 K24 [UDim2.fromScale]
       76 LOADN                            R6 1
       77 LOADN                            R7 0
       78 CALL                             R5 2 1
       79 SETTABLEKS                       R5 R4 K13 ["Size"]
       81 CALL                             R2 2 1
       82 SETTABLEKS                       R2 R1 K8 ["MultipleLinks"]
       84 GETUPVAL                         R2 0
       85 GETTABLEKS                       R2 R2 K11 ["createElement"]
       87 MOVE                             R3 R0
       88 DUPTABLE                         R4 K32 [{["AutomaticSize"], ["Size"], ["Text"] = "https://google.com/", ["TextWrapped"] = True}]
       89 GETIMPORT                        R5 K21 [Enum.AutomaticSize.Y]
       91 SETTABLEKS                       R5 R4 K12 ["AutomaticSize"]
       93 GETIMPORT                        R5 K24 [UDim2.fromScale]
       95 LOADN                            R6 1
       96 LOADN                            R7 0
       97 CALL                             R5 2 1
       98 SETTABLEKS                       R5 R4 K13 ["Size"]
      100 CALL                             R2 2 1
      101 SETTABLEKS                       R2 R1 K9 ["InvalidLink"]
      103 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K4 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["Roact"]
       15 CALL                             R1 1 1
       16 DUPCLOSURE                       R2 K8 [PROTO_0]
       17 CAPTURE                          VAL R1
       18 RETURN                           R2 1
