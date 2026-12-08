PROTO_0:
        0 GETIMPORT                        R2 K2 [Vector2.new]
        2 GETIMPORT                        R3 K4 [game]
        4 MOVE                             R5 R0
        5 NAMECALL                         R3 R3 K5 ["GetFastInt"]
        7 CALL                             R3 2 1
        8 GETIMPORT                        R4 K4 [game]
       10 MOVE                             R6 R1
       11 NAMECALL                         R4 R4 K5 ["GetFastInt"]
       13 CALL                             R4 2 -1
       14 CALL                             R2 -1 -1
       15 RETURN                           R2 -1

PROTO_1:
        0 LOADK                            R1 K0 ["DoNotShowPublishStatusModalAgain_%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_2:
        0 LOADK                            R1 K0 ["PublishStatusModalLastAutoOpenedAt_%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["PublishStatusDefaultContentWidth"]
        2 LOADK                            R2 K1 ["PublishStatusDefaultContentHeight"]
        3 CALL                             R0 2 -1
        4 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["PublishStatusMinContentWidth"]
        2 LOADK                            R2 K1 ["PublishStatusMinContentHeight"]
        3 CALL                             R0 2 -1
        4 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["PublishStatusDefaultContentWidth"]
        4 LOADN                            R3 640
        5 NAMECALL                         R0 R0 K3 ["DefineFastInt"]
        7 CALL                             R0 3 0
        8 GETIMPORT                        R0 K1 [game]
       10 LOADK                            R2 K4 ["PublishStatusDefaultContentHeight"]
       11 LOADN                            R3 480
       12 NAMECALL                         R0 R0 K3 ["DefineFastInt"]
       14 CALL                             R0 3 0
       15 GETIMPORT                        R0 K1 [game]
       17 LOADK                            R2 K5 ["PublishStatusMinContentWidth"]
       18 LOADN                            R3 250
       19 NAMECALL                         R0 R0 K3 ["DefineFastInt"]
       21 CALL                             R0 3 0
       22 GETIMPORT                        R0 K1 [game]
       24 LOADK                            R2 K6 ["PublishStatusMinContentHeight"]
       25 LOADN                            R3 200
       26 NAMECALL                         R0 R0 K3 ["DefineFastInt"]
       28 CALL                             R0 3 0
       29 DUPCLOSURE                       R0 K7 [PROTO_0]
       30 DUPTABLE                         R1 K25 [{["WidgetId"] = "PublishStatus", ["MessageBusNamespace"] = "publishStatus", ["LocalizationNamespace"] = "PublishStatus", ["WebEvents"], ["DontShowCapability"] = "publish-status-dont-show:v1", ["EntryPoint"], ["DontShowAgainVariant"], ["AutoOpenDecision"], ["PublishAction"], ["getDontShowAgainSettingKey"], ["getLastAutoOpenedAtSettingKey"], ["AllowedStudioActionUris"], ["getDefaultContentSize"], ["getMinContentSize"]}]
       31 DUPTABLE                         R2 K34 [{["ActivateAction"] = "activateAction", ["Close"] = "close", ["DoNotShowPublishingModalAgain"] = "doNotShowPublishingModalAgain", ["Resize"] = "resize"}]
       32 SETTABLEKS                       R2 R1 K13 ["WebEvents"]
       34 GETIMPORT                        R2 K37 [table.freeze]
       36 DUPTABLE                         R3 K44 [{["FirstPublish"] = "firstPublish", ["FollowupPublish"] = "followupPublish", ["ManageAudience"] = "manageAudience"}]
       37 CALL                             R2 1 1
       38 SETTABLEKS                       R2 R1 K16 ["EntryPoint"]
       40 GETIMPORT                        R2 K37 [table.freeze]
       42 DUPTABLE                         R3 K49 [{["Control"] = "control", ["Treatment"] = "treatment"}]
       43 CALL                             R2 1 1
       44 SETTABLEKS                       R2 R1 K17 ["DontShowAgainVariant"]
       46 GETIMPORT                        R2 K37 [table.freeze]
       48 DUPTABLE                         R3 K64 [{["ShownFirstPublish"] = "shownFirstPublish", ["ShownFollowupPublish"] = "shownFollowupPublish", ["SkippedDontShow"] = "skippedDontShow", ["SkippedCooldown"] = "skippedCooldown", ["SkippedPublic"] = "skippedPublic", ["ControlNoPopup"] = "controlNoPopup", ["Error"] = "error"}]
       49 CALL                             R2 1 1
       50 SETTABLEKS                       R2 R1 K18 ["AutoOpenDecision"]
       52 GETIMPORT                        R2 K37 [table.freeze]
       54 DUPTABLE                         R3 K69 [{["Publish"] = "publish", ["PublishAs"] = "publishAs"}]
       55 CALL                             R2 1 1
       56 SETTABLEKS                       R2 R1 K19 ["PublishAction"]
       58 DUPCLOSURE                       R2 K70 [PROTO_1]
       59 SETTABLEKS                       R2 R1 K20 ["getDontShowAgainSettingKey"]
       61 DUPCLOSURE                       R2 K71 [PROTO_2]
       62 SETTABLEKS                       R2 R1 K21 ["getLastAutoOpenedAtSettingKey"]
       64 DUPTABLE                         R2 K73 [{"ManageCollaborators"}]
       65 DUPTABLE                         R3 K81 [{["DataModel"] = "Standalone", ["PluginId"] = "ManageCollaborators", ["Category"] = "Actions", ["ItemId"] = "Open"}]
       66 SETTABLEKS                       R3 R2 K72 ["ManageCollaborators"]
       68 SETTABLEKS                       R2 R1 K22 ["AllowedStudioActionUris"]
       70 DUPCLOSURE                       R2 K82 [PROTO_3]
       71 CAPTURE                          VAL R0
       72 SETTABLEKS                       R2 R1 K23 ["getDefaultContentSize"]
       74 DUPCLOSURE                       R2 K83 [PROTO_4]
       75 CAPTURE                          VAL R0
       76 SETTABLEKS                       R2 R1 K24 ["getMinContentSize"]
       78 RETURN                           R1 1
