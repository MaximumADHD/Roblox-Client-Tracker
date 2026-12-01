PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["fflagStudioUserReportingComments"]
        3 JUMPIF                           R3 ; [+2]
        4 LOADNIL                          R3
        5 RETURN                           R3 1
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["new"]
        9 GETUPVAL                         R4 2
       10 GETTABLEKS                       R4 R4 K2 ["createRuntime"]
       12 CALL                             R4 0 -1
       13 CALL                             R3 -1 1
       14 DUPTABLE                         R4 K11 [{["abuseVector"] = "studio_comment", ["category"], ["comment"], ["custom"], ["targetId"], ["targetType"] = "User"}]
       15 SETTABLEKS                       R1 R4 K5 ["category"]
       17 SETTABLEKS                       R2 R4 K6 ["comment"]
       19 DUPTABLE                         R5 K14 [{"STUDIO_COMMENT_ID", "STUDIO_CHANNEL_ID"}]
       20 NAMECALL                         R6 R0 K15 ["GetStringUniqueId"]
       22 CALL                             R6 1 1
       23 SETTABLEKS                       R6 R5 K12 ["STUDIO_COMMENT_ID"]
       25 GETTABLEKS                       R6 R0 K16 ["ChannelId"]
       27 SETTABLEKS                       R6 R5 K13 ["STUDIO_CHANNEL_ID"]
       29 SETTABLEKS                       R5 R4 K7 ["custom"]
       31 GETTABLEKS                       R5 R0 K17 ["AuthorId"]
       33 SETTABLEKS                       R5 R4 K8 ["targetId"]
       35 GETTABLEKS                       R5 R3 K18 ["AbuseReporting"]
       37 GETTABLEKS                       R5 R5 K19 ["postSubmitAbuseReport"]
       39 DUPTABLE                         R6 K21 [{"payload"}]
       40 SETTABLEKS                       R4 R6 K20 ["payload"]
       42 CALL                             R5 1 1
       43 NAMECALL                         R5 R5 K22 ["sendAsync"]
       45 CALL                             R5 1 -1
       46 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["PlaceAnnotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["OpenApiAbuseReporting"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["StudioOpenApi"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Bin"]
       25 GETTABLEKS                       R4 R4 K10 ["Common"]
       27 GETTABLEKS                       R4 R4 K11 ["defineLuaFlags"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K12 ["Src"]
       34 GETTABLEKS                       R5 R5 K13 ["Types"]
       36 CALL                             R4 1 1
       37 DUPCLOSURE                       R5 K14 [PROTO_0]
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R2
       41 RETURN                           R5 1
