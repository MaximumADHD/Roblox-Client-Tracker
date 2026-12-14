PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+14]
        2 GETUPVAL                         R1 1
        3 GETUPVAL                         R3 2
        4 DUPTABLE                         R4 K4 [{[1], ["action"], ["upsellEntrySurface"] = "manage_collaborators"}]
        5 GETUPVAL                         R5 3
        6 NAMECALL                         R5 R5 K5 ["GetUserId"]
        8 CALL                             R5 1 1
        9 SETTABLEKS                       R5 R4 K0 ["userid"]
       11 SETTABLEKS                       R0 R4 K1 ["action"]
       13 NAMECALL                         R1 R1 K6 ["logRobloxTelemetryEvent"]
       15 CALL                             R1 3 0
       16 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["OpenBrowserWindow"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIF                           R1 ; [+10]
        8 GETIMPORT                        R3 K3 [warn]
       10 LOADK                            R5 K4 ["OpenUrl failed: "]
       11 FASTCALL1                        TOSTRING R2 ; [+3]
       12 MOVE                             R7 R2
       13 GETIMPORT                        R6 K6 [tostring]
       15 CALL                             R6 1 1
       16 CONCAT                           R4 R5 R6
       17 CALL                             R3 1 0
       18 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["OwnerType"]
        4 GETIMPORT                        R4 K5 [Enum.CreatorType.Group]
        6 JUMPIFEQ                         R2 R4 ; [+2]
        8 LOADB                            R3 0 +1
        9 LOADB                            R3 1
       10 RETURN                           R3 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["GetUserId"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K1 ["props"]
        6 GETTABLEKS                       R3 R2 K2 ["OwnerId"]
        8 GETTABLEKS                       R4 R2 K3 ["GroupOwnerUserId"]
       10 NAMECALL                         R5 R0 K4 ["isGroupGame"]
       12 CALL                             R5 1 1
       13 JUMPIFNOT                        R5 ; [+5]
       14 JUMPIFEQ                         R1 R4 ; [+2]
       16 LOADB                            R5 0 +1
       17 LOADB                            R5 1
       18 RETURN                           R5 1
       19 JUMPIFEQ                         R1 R3 ; [+2]
       21 LOADB                            R5 0 +1
       22 LOADB                            R5 1
       23 RETURN                           R5 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R2 R0 K0 ["isGroupGame"]
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 -1
        5 RETURN                           R1 -1

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["fflagGroupGameEarlyTesters"]
        5 JUMPIFNOT                        R2 ; [+11]
        6 NAMECALL                         R2 R0 K2 ["isGroupGame"]
        8 CALL                             R2 1 1
        9 JUMPIFNOT                        R2 ; [+7]
       10 GETTABLEKS                       R2 R1 K3 ["CanManageEarlyTesters"]
       12 JUMPIFNOT                        R2 ; [+4]
       13 NAMECALL                         R3 R0 K4 ["shouldShowAudienceTabs"]
       15 CALL                             R3 1 1
       16 NOT                              R2 R3
       17 RETURN                           R2 1

PROTO_7:
        0 NEWTABLE                         R2 0 2
        2 DUPTABLE                         R3 K2 [{"id", "text"}]
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K3 ["AUDIENCE_TAB_ACCESS"]
        6 SETTABLEKS                       R4 R3 K0 ["id"]
        8 LOADK                            R6 K4 ["AudienceTabs"]
        9 LOADK                            R7 K5 ["Access"]
       10 NAMECALL                         R4 R1 K6 ["getText"]
       12 CALL                             R4 3 1
       13 SETTABLEKS                       R4 R3 K1 ["text"]
       15 DUPTABLE                         R4 K2 [{"id", "text"}]
       16 GETUPVAL                         R5 0
       17 GETTABLEKS                       R5 R5 K7 ["AUDIENCE_TAB_EARLY_TESTERS"]
       19 SETTABLEKS                       R5 R4 K0 ["id"]
       21 LOADK                            R7 K4 ["AudienceTabs"]
       22 LOADK                            R8 K8 ["EarlyTesters"]
       23 NAMECALL                         R5 R1 K6 ["getText"]
       25 CALL                             R5 3 1
       26 SETTABLEKS                       R5 R4 K1 ["text"]
       28 SETLIST                          R2 R3 2 [1]
       30 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["AUDIENCE_TAB_EARLY_TESTERS"]
        3 JUMPIFNOTEQ                      R0 R1 ; [+14]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["state"]
        8 GETTABLEKS                       R1 R1 K2 ["ActiveAudienceTab"]
       10 JUMPIFEQ                         R1 R0 ; [+7]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K3 ["props"]
       15 GETTABLEKS                       R1 R1 K4 ["LogEarlyTestersTabOpened"]
       17 CALL                             R1 0 0
       18 GETUPVAL                         R1 1
       19 DUPTABLE                         R3 K5 [{"ActiveAudienceTab"}]
       20 SETTABLEKS                       R0 R3 K2 ["ActiveAudienceTab"]
       22 NAMECALL                         R1 R1 K6 ["setState"]
       24 CALL                             R1 2 0
       25 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["scrollingFrameRef"]
        3 GETTABLEKS                       R1 R1 K1 ["current"]
        5 JUMPIFNOT                        R1 ; [+22]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K2 ["props"]
        9 GETTABLEKS                       R2 R2 K3 ["Stylizer"]
       11 GETIMPORT                        R3 K6 [UDim2.new]
       13 LOADN                            R4 1
       14 LOADN                            R5 0
       15 LOADN                            R6 0
       16 GETTABLEKS                       R8 R0 K7 ["AbsoluteContentSize"]
       18 GETTABLEKS                       R8 R8 K8 ["Y"]
       20 GETTABLEKS                       R9 R2 K9 ["scrollingFrame"]
       22 GETTABLEKS                       R9 R9 K10 ["yPadding"]
       24 ADD                              R7 R8 R9
       25 CALL                             R3 4 1
       26 SETTABLEKS                       R3 R1 K11 ["CanvasSize"]
       28 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+12]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R2 2
        4 DUPTABLE                         R3 K5 [{[1], ["action"] = "start", ["upsellEntrySurface"] = "manage_collaborators"}]
        5 GETUPVAL                         R4 3
        6 NAMECALL                         R4 R4 K6 ["GetUserId"]
        8 CALL                             R4 1 1
        9 SETTABLEKS                       R4 R3 K0 ["userid"]
       11 NAMECALL                         R0 R0 K7 ["logRobloxTelemetryEvent"]
       13 CALL                             R0 3 0
       14 GETUPVAL                         R0 4
       15 NEWCLOSURE                       R2 P0
       16 CAPTURE                          UPVAL U5
       17 CAPTURE                          VAL R0
       18 FASTPCALL                        pcall 1 ; [+2]
       19 GETIMPORT                        R1 K9 [pcall]
       21 CALL                             R1 1 2
       22 JUMPIF                           R1 ; [+10]
       23 GETIMPORT                        R3 K11 [warn]
       25 LOADK                            R5 K12 ["OpenUrl failed: "]
       26 FASTCALL1                        TOSTRING R2 ; [+3]
       27 MOVE                             R7 R2
       28 GETIMPORT                        R6 K14 [tostring]
       30 CALL                             R6 1 1
       31 CONCAT                           R4 R5 R6
       32 CALL                             R3 1 0
       33 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+12]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R2 2
        4 DUPTABLE                         R3 K5 [{[1], ["action"] = "tc_start", ["upsellEntrySurface"] = "manage_collaborators"}]
        5 GETUPVAL                         R4 3
        6 NAMECALL                         R4 R4 K6 ["GetUserId"]
        8 CALL                             R4 1 1
        9 SETTABLEKS                       R4 R3 K0 ["userid"]
       11 NAMECALL                         R0 R0 K7 ["logRobloxTelemetryEvent"]
       13 CALL                             R0 3 0
       14 GETUPVAL                         R0 4
       15 GETTABLEKS                       R0 R0 K8 ["fstringCreatorHubImpactedExperiencesLink"]
       17 NEWCLOSURE                       R2 P0
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          VAL R0
       20 FASTPCALL                        pcall 1 ; [+2]
       21 GETIMPORT                        R1 K10 [pcall]
       23 CALL                             R1 1 2
       24 JUMPIF                           R1 ; [+10]
       25 GETIMPORT                        R3 K12 [warn]
       27 LOADK                            R5 K13 ["OpenUrl failed: "]
       28 FASTCALL1                        TOSTRING R2 ; [+3]
       29 MOVE                             R7 R2
       30 GETIMPORT                        R6 K15 [tostring]
       32 CALL                             R6 1 1
       33 CONCAT                           R4 R5 R6
       34 CALL                             R3 1 0
       35 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["fflagManageCollaboratorsAgeGatingTelemetry"]
        3 JUMPIFNOT                        R3 ; [+2]
        4 ORK                              R2 R1 K1 ["owners_view"]
        5 JUMP                             ; [+1]
        6 LOADK                            R2 K1 ["owners_view"]
        7 GETUPVAL                         R3 1
        8 JUMPIFNOT                        R3 ; [+14]
        9 GETUPVAL                         R3 2
       10 GETUPVAL                         R5 3
       11 DUPTABLE                         R6 K6 [{["userid"], ["action"], ["upsellEntrySurface"] = "manage_collaborators"}]
       12 GETUPVAL                         R7 4
       13 NAMECALL                         R7 R7 K7 ["GetUserId"]
       15 CALL                             R7 1 1
       16 SETTABLEKS                       R7 R6 K2 ["userid"]
       18 SETTABLEKS                       R2 R6 K3 ["action"]
       20 NAMECALL                         R3 R3 K8 ["logRobloxTelemetryEvent"]
       22 CALL                             R3 3 0
       23 GETIMPORT                        R2 K11 [string.format]
       25 GETUPVAL                         R3 0
       26 GETTABLEKS                       R3 R3 K12 ["fstringCreatorHubOwnersViewLinkFormatStr"]
       28 FASTCALL1                        TOSTRING R0 ; [+3]
       29 MOVE                             R5 R0
       30 GETIMPORT                        R4 K14 [tostring]
       32 CALL                             R4 1 1
       33 CALL                             R2 2 1
       34 NEWCLOSURE                       R4 P0
       35 CAPTURE                          UPVAL U5
       36 CAPTURE                          VAL R2
       37 FASTPCALL                        pcall 1 ; [+2]
       38 GETIMPORT                        R3 K16 [pcall]
       40 CALL                             R3 1 2
       41 JUMPIF                           R3 ; [+10]
       42 GETIMPORT                        R5 K18 [warn]
       44 LOADK                            R7 K19 ["OpenUrl failed: "]
       45 FASTCALL1                        TOSTRING R4 ; [+3]
       46 MOVE                             R9 R4
       47 GETIMPORT                        R8 K14 [tostring]
       49 CALL                             R8 1 1
       50 CONCAT                           R6 R7 R8
       51 CALL                             R5 1 0
       52 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+12]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R2 2
        4 DUPTABLE                         R3 K5 [{[1], ["action"] = "view_all_permissions", ["upsellEntrySurface"] = "manage_collaborators"}]
        5 GETUPVAL                         R4 3
        6 NAMECALL                         R4 R4 K6 ["GetUserId"]
        8 CALL                             R4 1 1
        9 SETTABLEKS                       R4 R3 K0 ["userid"]
       11 NAMECALL                         R0 R0 K7 ["logRobloxTelemetryEvent"]
       13 CALL                             R0 3 0
       14 GETIMPORT                        R0 K10 [string.format]
       16 GETUPVAL                         R1 4
       17 GETTABLEKS                       R1 R1 K11 ["fstringCreatorHubExperiencePermissionsLinkFormatStr"]
       19 GETIMPORT                        R3 K13 [game]
       21 GETTABLEKS                       R3 R3 K14 ["GameId"]
       23 FASTCALL1                        TOSTRING R3 ; [+2]
       24 GETIMPORT                        R2 K16 [tostring]
       26 CALL                             R2 1 1
       27 CALL                             R0 2 1
       28 NEWCLOSURE                       R2 P0
       29 CAPTURE                          UPVAL U5
       30 CAPTURE                          VAL R0
       31 FASTPCALL                        pcall 1 ; [+2]
       32 GETIMPORT                        R1 K18 [pcall]
       34 CALL                             R1 1 2
       35 JUMPIF                           R1 ; [+10]
       36 GETIMPORT                        R3 K20 [warn]
       38 LOADK                            R5 K21 ["OpenUrl failed: "]
       39 FASTCALL1                        TOSTRING R2 ; [+3]
       40 MOVE                             R7 R2
       41 GETIMPORT                        R6 K16 [tostring]
       43 CALL                             R6 1 1
       44 CONCAT                           R4 R5 R6
       45 CALL                             R3 1 0
       46 RETURN                           R0 0

PROTO_14:
        0 DUPTABLE                         R1 K2 [{[1] = True}]
        1 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K5 [{[1], ["telemetryType"] = "load", ["upsellEntrySurface"] = "manage_collaborators_tc_dialog"}]
        3 GETUPVAL                         R4 2
        4 NAMECALL                         R4 R4 K6 ["GetUserId"]
        6 CALL                             R4 1 1
        7 SETTABLEKS                       R4 R3 K0 ["userId"]
        9 NAMECALL                         R0 R0 K7 ["logRobloxTelemetryEvent"]
       11 CALL                             R0 3 0
       12 GETUPVAL                         R0 3
       13 DUPCLOSURE                       R2 K8 [PROTO_14]
       14 NAMECALL                         R0 R0 K9 ["setState"]
       16 CALL                             R0 2 0
       17 RETURN                           R0 0

PROTO_16:
        0 DUPTABLE                         R1 K3 [{[1] = False, ["ActiveAudienceTab"]}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K4 ["AUDIENCE_TAB_ACCESS"]
        4 SETTABLEKS                       R2 R1 K2 ["ActiveAudienceTab"]
        6 SETTABLEKS                       R1 R0 K5 ["state"]
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K6 ["onAudienceTabActivated"]
       13 GETUPVAL                         R1 1
       14 GETTABLEKS                       R1 R1 K7 ["createRef"]
       16 CALL                             R1 0 1
       17 SETTABLEKS                       R1 R0 K8 ["scrollingFrameRef"]
       19 NEWCLOSURE                       R1 P1
       20 CAPTURE                          VAL R0
       21 SETTABLEKS                       R1 R0 K9 ["contentHeightChanged"]
       23 DUPCLOSURE                       R1 K10 [PROTO_10]
       24 CAPTURE                          UPVAL U2
       25 CAPTURE                          UPVAL U3
       26 CAPTURE                          UPVAL U4
       27 CAPTURE                          UPVAL U5
       28 CAPTURE                          UPVAL U6
       29 CAPTURE                          UPVAL U7
       30 SETTABLEKS                       R1 R0 K11 ["launchFAEPlusVPC"]
       32 DUPCLOSURE                       R1 K12 [PROTO_11]
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          UPVAL U3
       35 CAPTURE                          UPVAL U4
       36 CAPTURE                          UPVAL U5
       37 CAPTURE                          UPVAL U8
       38 CAPTURE                          UPVAL U7
       39 SETTABLEKS                       R1 R0 K13 ["launchCreatorHub"]
       41 DUPCLOSURE                       R1 K14 [PROTO_12]
       42 CAPTURE                          UPVAL U8
       43 CAPTURE                          UPVAL U2
       44 CAPTURE                          UPVAL U3
       45 CAPTURE                          UPVAL U4
       46 CAPTURE                          UPVAL U5
       47 CAPTURE                          UPVAL U7
       48 SETTABLEKS                       R1 R0 K15 ["launchCreatorHubUniverseSafetyView"]
       50 DUPCLOSURE                       R1 K16 [PROTO_13]
       51 CAPTURE                          UPVAL U2
       52 CAPTURE                          UPVAL U3
       53 CAPTURE                          UPVAL U4
       54 CAPTURE                          UPVAL U5
       55 CAPTURE                          UPVAL U8
       56 CAPTURE                          UPVAL U7
       57 SETTABLEKS                       R1 R0 K17 ["launchCreatorHubExperiencePermissionsView"]
       59 NEWCLOSURE                       R1 P6
       60 CAPTURE                          UPVAL U3
       61 CAPTURE                          UPVAL U9
       62 CAPTURE                          UPVAL U5
       63 CAPTURE                          VAL R0
       64 SETTABLEKS                       R1 R0 K18 ["launchModal"]
       66 RETURN                           R0 0

PROTO_17:
        0 JUMPIFNOT                        R0 ; [+18]
        1 GETUPVAL                         R1 0
        2 GETUPVAL                         R3 1
        3 DUPTABLE                         R4 K5 [{[1], ["telemetryType"] = "load", ["upsellEntrySurface"] = "manage_collaborators"}]
        4 GETUPVAL                         R5 2
        5 NAMECALL                         R5 R5 K6 ["GetUserId"]
        7 CALL                             R5 1 1
        8 SETTABLEKS                       R5 R4 K0 ["userId"]
       10 NAMECALL                         R1 R1 K7 ["logRobloxTelemetryEvent"]
       12 CALL                             R1 3 0
       13 GETUPVAL                         R1 3
       14 DUPTABLE                         R3 K10 [{["ShowSafetyBanner"] = True}]
       15 NAMECALL                         R1 R1 K11 ["setState"]
       17 CALL                             R1 2 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R1 3
       20 DUPTABLE                         R3 K13 [{["ShowSafetyBanner"] = False}]
       21 NAMECALL                         R1 R1 K11 ["setState"]
       23 CALL                             R1 2 0
       24 RETURN                           R0 0

PROTO_18:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 RETURN                           R1 1

PROTO_19:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_18]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_20:
        0 JUMPIFNOT                        R0 ; [+18]
        1 GETUPVAL                         R1 0
        2 GETUPVAL                         R3 1
        3 DUPTABLE                         R4 K5 [{[1], ["telemetryType"] = "load", ["upsellEntrySurface"] = "manage_collaborators_establish_trust"}]
        4 GETUPVAL                         R5 2
        5 NAMECALL                         R5 R5 K6 ["GetUserId"]
        7 CALL                             R5 1 1
        8 SETTABLEKS                       R5 R4 K0 ["userId"]
       10 NAMECALL                         R1 R1 K7 ["logRobloxTelemetryEvent"]
       12 CALL                             R1 3 0
       13 GETUPVAL                         R1 3
       14 DUPTABLE                         R3 K10 [{["ShowTrustedConnectionsBanner"] = True}]
       15 NAMECALL                         R1 R1 K11 ["setState"]
       17 CALL                             R1 2 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R1 3
       20 DUPTABLE                         R3 K13 [{["ShowTrustedConnectionsBanner"] = False}]
       21 NAMECALL                         R1 R1 K11 ["setState"]
       23 CALL                             R1 2 0
       24 RETURN                           R0 0

PROTO_21:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 RETURN                           R1 1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_21]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"ShowTrustedConnectionsOption"}]
        2 SETTABLEKS                       R0 R3 K0 ["ShowTrustedConnectionsOption"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_24:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 RETURN                           R1 1

PROTO_25:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_24]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_26:
        0 JUMPIFNOT                        R0 ; [+18]
        1 GETUPVAL                         R1 0
        2 GETUPVAL                         R3 1
        3 DUPTABLE                         R4 K5 [{[1], ["telemetryType"] = "load", ["upsellEntrySurface"] = "manage_collaborators_reverification_banner"}]
        4 GETUPVAL                         R5 2
        5 NAMECALL                         R5 R5 K6 ["GetUserId"]
        7 CALL                             R5 1 1
        8 SETTABLEKS                       R5 R4 K0 ["userId"]
       10 NAMECALL                         R1 R1 K7 ["logRobloxTelemetryEvent"]
       12 CALL                             R1 3 0
       13 GETUPVAL                         R1 3
       14 DUPTABLE                         R3 K10 [{["ShowReverificationBanner"] = True}]
       15 NAMECALL                         R1 R1 K11 ["setState"]
       17 CALL                             R1 2 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R1 3
       20 DUPTABLE                         R3 K13 [{["ShowReverificationBanner"] = False}]
       21 NAMECALL                         R1 R1 K11 ["setState"]
       23 CALL                             R1 2 0
       24 RETURN                           R0 0

PROTO_27:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 RETURN                           R1 1

PROTO_28:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_27]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+25]
        2 GETTABLEKS                       R2 R1 K0 ["LoadState"]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["Loaded"]
        7 JUMPIFEQ                         R2 R3 ; [+19]
        9 GETTABLEKS                       R2 R0 K2 ["props"]
       11 GETTABLEKS                       R2 R2 K0 ["LoadState"]
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K1 ["Loaded"]
       16 JUMPIFNOTEQ                      R2 R3 ; [+10]
       18 GETTABLEKS                       R2 R0 K2 ["props"]
       20 GETTABLEKS                       R2 R2 K3 ["PrefetchLikelyCollaborators"]
       22 GETTABLEKS                       R3 R0 K2 ["props"]
       24 GETTABLEKS                       R3 R3 K4 ["Is17PlusGame"]
       26 CALL                             R2 1 0
       27 GETTABLEKS                       R2 R1 K5 ["Enabled"]
       29 JUMPIF                           R2 ; [+98]
       30 GETTABLEKS                       R2 R0 K2 ["props"]
       32 GETTABLEKS                       R2 R2 K5 ["Enabled"]
       34 JUMPIFNOT                        R2 ; [+93]
       35 GETTABLEKS                       R2 R0 K6 ["state"]
       37 GETTABLEKS                       R2 R2 K7 ["ActiveAudienceTab"]
       39 GETUPVAL                         R3 2
       40 GETTABLEKS                       R3 R3 K8 ["AUDIENCE_TAB_ACCESS"]
       42 JUMPIFEQ                         R2 R3 ; [+10]
       44 DUPTABLE                         R4 K9 [{"ActiveAudienceTab"}]
       45 GETUPVAL                         R5 2
       46 GETTABLEKS                       R5 R5 K8 ["AUDIENCE_TAB_ACCESS"]
       48 SETTABLEKS                       R5 R4 K7 ["ActiveAudienceTab"]
       50 NAMECALL                         R2 R0 K10 ["setState"]
       52 CALL                             R2 2 0
       53 GETUPVAL                         R2 3
       54 JUMPIFNOT                        R2 ; [+52]
       55 GETUPVAL                         R2 4
       56 LOADK                            R3 K11 ["ShouldShowCollabBanner"]
       57 LOADK                            R4 K12 ["studio/CollaborationSettings"]
       58 CALL                             R2 2 1
       59 NEWCLOSURE                       R4 P0
       60 CAPTURE                          UPVAL U5
       61 CAPTURE                          UPVAL U6
       62 CAPTURE                          UPVAL U7
       63 CAPTURE                          VAL R0
       64 NAMECALL                         R2 R2 K13 ["andThen"]
       66 CALL                             R2 2 1
       67 NEWCLOSURE                       R4 P1
       68 CAPTURE                          VAL R0
       69 NAMECALL                         R2 R2 K14 ["catch"]
       71 CALL                             R2 2 0
       72 GETUPVAL                         R2 4
       73 LOADK                            R3 K15 ["ShowEstablishTrustBanner"]
       74 LOADK                            R4 K12 ["studio/CollaborationSettings"]
       75 CALL                             R2 2 1
       76 NEWCLOSURE                       R4 P2
       77 CAPTURE                          UPVAL U5
       78 CAPTURE                          UPVAL U6
       79 CAPTURE                          UPVAL U7
       80 CAPTURE                          VAL R0
       81 NAMECALL                         R2 R2 K13 ["andThen"]
       83 CALL                             R2 2 1
       84 NEWCLOSURE                       R4 P3
       85 CAPTURE                          VAL R0
       86 NAMECALL                         R2 R2 K14 ["catch"]
       88 CALL                             R2 2 0
       89 GETUPVAL                         R2 8
       90 GETTABLEKS                       R2 R2 K16 ["fflagUpsellCollabTrustedConnectionShowUpsellDialog"]
       92 JUMPIFNOT                        R2 ; [+14]
       93 GETUPVAL                         R2 4
       94 LOADK                            R3 K17 ["ShowTrustedConnectionsOption"]
       95 LOADK                            R4 K12 ["studio/CollaborationSettings"]
       96 CALL                             R2 2 1
       97 NEWCLOSURE                       R4 P4
       98 CAPTURE                          VAL R0
       99 NAMECALL                         R2 R2 K13 ["andThen"]
      101 CALL                             R2 2 1
      102 NEWCLOSURE                       R4 P5
      103 CAPTURE                          VAL R0
      104 NAMECALL                         R2 R2 K14 ["catch"]
      106 CALL                             R2 2 0
      107 GETUPVAL                         R2 8
      108 GETTABLEKS                       R2 R2 K18 ["fflagUpsellMCCollabReverification"]
      110 JUMPIFNOT                        R2 ; [+17]
      111 GETUPVAL                         R2 4
      112 LOADK                            R3 K19 ["ShouldShowStudioAgeReverificationRequiredBanner"]
      113 LOADK                            R4 K12 ["studio/CollaborationSettings"]
      114 CALL                             R2 2 1
      115 NEWCLOSURE                       R4 P6
      116 CAPTURE                          UPVAL U5
      117 CAPTURE                          UPVAL U6
      118 CAPTURE                          UPVAL U7
      119 CAPTURE                          VAL R0
      120 NAMECALL                         R2 R2 K13 ["andThen"]
      122 CALL                             R2 2 1
      123 NEWCLOSURE                       R4 P7
      124 CAPTURE                          VAL R0
      125 NAMECALL                         R2 R2 K14 ["catch"]
      127 CALL                             R2 2 0
      128 GETUPVAL                         R2 8
      129 GETTABLEKS                       R2 R2 K20 ["fflagManageCollaboratorsOutsideAgeBucketAlert"]
      131 JUMPIFNOT                        R2 ; [+55]
      132 GETTABLEKS                       R2 R0 K2 ["props"]
      134 GETTABLEKS                       R2 R2 K21 ["HasOutsideAgeBucketEditCollaborators"]
      136 GETTABLEKS                       R3 R1 K21 ["HasOutsideAgeBucketEditCollaborators"]
      138 JUMPIFEQ                         R2 R3 ; [+48]
      140 GETUPVAL                         R2 8
      141 GETTABLEKS                       R2 R2 K22 ["fflagManageCollaboratorsAgeGatingTelemetry"]
      143 JUMPIFNOT                        R2 ; [+33]
      144 NAMECALL                         R2 R0 K23 ["isLoggedInUserGameOwner"]
      146 CALL                             R2 1 1
      147 JUMPIFNOT                        R2 ; [+29]
      148 GETTABLEKS                       R2 R0 K2 ["props"]
      150 GETTABLEKS                       R2 R2 K21 ["HasOutsideAgeBucketEditCollaborators"]
      152 JUMPIFNOT                        R2 ; [+24]
      153 GETUPVAL                         R2 5
      154 GETUPVAL                         R4 6
      155 DUPTABLE                         R5 K31 [{["userId"], ["telemetryType"] = "load", ["upsellEntrySurface"] = "manage_collaborators_outside_age_bucket_banner", ["placeId"], ["universeId"]}]
      156 GETUPVAL                         R6 7
      157 NAMECALL                         R6 R6 K32 ["GetUserId"]
      159 CALL                             R6 1 1
      160 SETTABLEKS                       R6 R5 K24 ["userId"]
      162 GETIMPORT                        R6 K34 [game]
      164 GETTABLEKS                       R6 R6 K35 ["PlaceId"]
      166 SETTABLEKS                       R6 R5 K29 ["placeId"]
      168 GETIMPORT                        R6 K34 [game]
      170 GETTABLEKS                       R6 R6 K36 ["GameId"]
      172 SETTABLEKS                       R6 R5 K30 ["universeId"]
      174 NAMECALL                         R2 R2 K37 ["logRobloxTelemetryEvent"]
      176 CALL                             R2 3 0
      177 DUPTABLE                         R4 K39 [{"ShowOutsideAgeBucketBanner"}]
      178 GETTABLEKS                       R5 R0 K2 ["props"]
      180 GETTABLEKS                       R5 R5 K21 ["HasOutsideAgeBucketEditCollaborators"]
      182 SETTABLEKS                       R5 R4 K38 ["ShowOutsideAgeBucketBanner"]
      184 NAMECALL                         R2 R0 K10 ["setState"]
      186 CALL                             R2 2 0
      187 GETUPVAL                         R2 8
      188 GETTABLEKS                       R2 R2 K40 ["fflagManageCollaboratorsEditorBlockingBanner"]
      190 JUMPIFNOT                        R2 ; [+55]
      191 GETTABLEKS                       R2 R0 K2 ["props"]
      193 GETTABLEKS                       R2 R2 K41 ["HasCurrentUserBlockingCollaborators"]
      195 GETTABLEKS                       R3 R1 K41 ["HasCurrentUserBlockingCollaborators"]
      197 JUMPIFEQ                         R2 R3 ; [+48]
      199 GETUPVAL                         R2 8
      200 GETTABLEKS                       R2 R2 K22 ["fflagManageCollaboratorsAgeGatingTelemetry"]
      202 JUMPIFNOT                        R2 ; [+33]
      203 NAMECALL                         R2 R0 K23 ["isLoggedInUserGameOwner"]
      205 CALL                             R2 1 1
      206 JUMPIF                           R2 ; [+29]
      207 GETTABLEKS                       R2 R0 K2 ["props"]
      209 GETTABLEKS                       R2 R2 K41 ["HasCurrentUserBlockingCollaborators"]
      211 JUMPIFNOT                        R2 ; [+24]
      212 GETUPVAL                         R2 5
      213 GETUPVAL                         R4 6
      214 DUPTABLE                         R5 K43 [{["userId"], ["telemetryType"] = "load", ["upsellEntrySurface"] = "manage_collaborators_editor_blocking_banner", ["placeId"], ["universeId"]}]
      215 GETUPVAL                         R6 7
      216 NAMECALL                         R6 R6 K32 ["GetUserId"]
      218 CALL                             R6 1 1
      219 SETTABLEKS                       R6 R5 K24 ["userId"]
      221 GETIMPORT                        R6 K34 [game]
      223 GETTABLEKS                       R6 R6 K35 ["PlaceId"]
      225 SETTABLEKS                       R6 R5 K29 ["placeId"]
      227 GETIMPORT                        R6 K34 [game]
      229 GETTABLEKS                       R6 R6 K36 ["GameId"]
      231 SETTABLEKS                       R6 R5 K30 ["universeId"]
      233 NAMECALL                         R2 R2 K37 ["logRobloxTelemetryEvent"]
      235 CALL                             R2 3 0
      236 DUPTABLE                         R4 K45 [{"ShowEditorBlockingBanner"}]
      237 GETTABLEKS                       R5 R0 K2 ["props"]
      239 GETTABLEKS                       R5 R5 K41 ["HasCurrentUserBlockingCollaborators"]
      241 SETTABLEKS                       R5 R4 K44 ["ShowEditorBlockingBanner"]
      243 NAMECALL                         R2 R0 K10 ["setState"]
      245 CALL                             R2 2 0
      246 GETUPVAL                         R2 8
      247 GETTABLEKS                       R2 R2 K46 ["fflagManageCollaboratorsOwnerAgeVerificationBanner"]
      249 JUMPIFNOT                        R2 ; [+51]
      250 GETTABLEKS                       R2 R0 K2 ["props"]
      252 GETTABLEKS                       R2 R2 K47 ["OwnerIsNotAgeVerified"]
      254 GETTABLEKS                       R3 R1 K47 ["OwnerIsNotAgeVerified"]
      256 JUMPIFEQ                         R2 R3 ; [+44]
      258 GETUPVAL                         R2 8
      259 GETTABLEKS                       R2 R2 K22 ["fflagManageCollaboratorsAgeGatingTelemetry"]
      261 JUMPIFNOT                        R2 ; [+29]
      262 GETTABLEKS                       R2 R0 K2 ["props"]
      264 GETTABLEKS                       R2 R2 K47 ["OwnerIsNotAgeVerified"]
      266 JUMPIFNOT                        R2 ; [+24]
      267 GETUPVAL                         R2 5
      268 GETUPVAL                         R4 6
      269 DUPTABLE                         R5 K49 [{["userId"], ["telemetryType"] = "load", ["upsellEntrySurface"] = "manage_collaborators_owner_not_age_verified_banner", ["placeId"], ["universeId"]}]
      270 GETUPVAL                         R6 7
      271 NAMECALL                         R6 R6 K32 ["GetUserId"]
      273 CALL                             R6 1 1
      274 SETTABLEKS                       R6 R5 K24 ["userId"]
      276 GETIMPORT                        R6 K34 [game]
      278 GETTABLEKS                       R6 R6 K35 ["PlaceId"]
      280 SETTABLEKS                       R6 R5 K29 ["placeId"]
      282 GETIMPORT                        R6 K34 [game]
      284 GETTABLEKS                       R6 R6 K36 ["GameId"]
      286 SETTABLEKS                       R6 R5 K30 ["universeId"]
      288 NAMECALL                         R2 R2 K37 ["logRobloxTelemetryEvent"]
      290 CALL                             R2 3 0
      291 DUPTABLE                         R4 K51 [{"ShowOwnerNotAgeVerifiedBanner"}]
      292 GETTABLEKS                       R5 R0 K2 ["props"]
      294 GETTABLEKS                       R5 R5 K47 ["OwnerIsNotAgeVerified"]
      296 SETTABLEKS                       R5 R4 K50 ["ShowOwnerNotAgeVerifiedBanner"]
      298 NAMECALL                         R2 R0 K10 ["setState"]
      300 CALL                             R2 2 0
      301 GETUPVAL                         R2 8
      302 GETTABLEKS                       R2 R2 K52 ["fflagManageCollaboratorsOwnerCountryBlocked"]
      304 JUMPIFNOT                        R2 ; [+51]
      305 GETTABLEKS                       R2 R0 K2 ["props"]
      307 GETTABLEKS                       R2 R2 K53 ["OwnerIsCountryBlocked"]
      309 GETTABLEKS                       R3 R1 K53 ["OwnerIsCountryBlocked"]
      311 JUMPIFEQ                         R2 R3 ; [+44]
      313 GETUPVAL                         R2 8
      314 GETTABLEKS                       R2 R2 K22 ["fflagManageCollaboratorsAgeGatingTelemetry"]
      316 JUMPIFNOT                        R2 ; [+29]
      317 GETTABLEKS                       R2 R0 K2 ["props"]
      319 GETTABLEKS                       R2 R2 K53 ["OwnerIsCountryBlocked"]
      321 JUMPIFNOT                        R2 ; [+24]
      322 GETUPVAL                         R2 5
      323 GETUPVAL                         R4 6
      324 DUPTABLE                         R5 K55 [{["userId"], ["telemetryType"] = "load", ["upsellEntrySurface"] = "manage_collaborators_owner_country_blocked_banner", ["placeId"], ["universeId"]}]
      325 GETUPVAL                         R6 7
      326 NAMECALL                         R6 R6 K32 ["GetUserId"]
      328 CALL                             R6 1 1
      329 SETTABLEKS                       R6 R5 K24 ["userId"]
      331 GETIMPORT                        R6 K34 [game]
      333 GETTABLEKS                       R6 R6 K35 ["PlaceId"]
      335 SETTABLEKS                       R6 R5 K29 ["placeId"]
      337 GETIMPORT                        R6 K34 [game]
      339 GETTABLEKS                       R6 R6 K36 ["GameId"]
      341 SETTABLEKS                       R6 R5 K30 ["universeId"]
      343 NAMECALL                         R2 R2 K37 ["logRobloxTelemetryEvent"]
      345 CALL                             R2 3 0
      346 DUPTABLE                         R4 K57 [{"ShowOwnerCountryBlockedBanner"}]
      347 GETTABLEKS                       R5 R0 K2 ["props"]
      349 GETTABLEKS                       R5 R5 K53 ["OwnerIsCountryBlocked"]
      351 SETTABLEKS                       R5 R4 K56 ["ShowOwnerCountryBlockedBanner"]
      353 NAMECALL                         R2 R0 K10 ["setState"]
      355 CALL                             R2 2 0
      356 RETURN                           R0 0

PROTO_30:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["SavePermissions"]
        4 GETTABLEKS                       R3 R1 K2 ["SendAllSearchItemLogs"]
        6 MOVE                             R4 R2
        7 NAMECALL                         R5 R0 K3 ["isGroupGame"]
        9 CALL                             R5 1 1
       10 GETTABLEKS                       R6 R1 K4 ["OwnerId"]
       12 CALL                             R4 2 0
       13 MOVE                             R4 R3
       14 DUPTABLE                         R5 K10 [{["isAdded"] = True, ["isCanceled"] = False, ["isRemoved"] = False}]
       15 CALL                             R4 1 0
       16 GETUPVAL                         R4 0
       17 CALL                             R4 0 1
       18 JUMPIF                           R4 ; [+4]
       19 GETUPVAL                         R4 1
       20 NAMECALL                         R4 R4 K11 ["PublishThenTurnOnTeamCreate"]
       22 CALL                             R4 1 0
       23 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K5 [{[1] = False, ["isCanceled"] = True, ["isRemoved"] = False}]
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 0
        5 RETURN                           R0 0

PROTO_32:
        0 JUMPIFNOTEQKS                    R0 K0 ["YES"] ; [+6]
        2 GETUPVAL                         R1 0
        3 DUPTABLE                         R2 K6 [{["isAdded"] = False, ["isCanceled"] = True, ["isRemoved"] = False}]
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 1
        6 CALL                             R1 0 0
        7 RETURN                           R0 0

PROTO_33:
        0 RETURN                           R0 0

PROTO_34:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETTABLEKS                       R3 R2 K1 ["Plugin"]
        4 GETTABLEKS                       R4 R2 K2 ["Localization"]
        6 GETTABLEKS                       R5 R2 K3 ["Stylizer"]
        8 GETTABLEKS                       R6 R2 K4 ["CloseWidget"]
       10 GETTABLEKS                       R7 R2 K5 ["SendAllSearchItemLogs"]
       12 GETUPVAL                         R8 0
       13 GETTABLEKS                       R8 R8 K6 ["reportCancelPressed"]
       15 NAMECALL                         R9 R0 K7 ["isGroupGame"]
       17 CALL                             R9 1 -1
       18 CALL                             R8 -1 0
       19 JUMPIF                           R1 ; [+3]
       20 MOVE                             R8 R6
       21 CALL                             R8 0 0
       22 RETURN                           R0 0
       23 GETUPVAL                         R8 1
       24 JUMPIFNOT                        R8 ; [+50]
       25 GETUPVAL                         R8 2
       26 MOVE                             R9 R3
       27 MOVE                             R10 R4
       28 GETUPVAL                         R11 3
       29 DUPTABLE                         R12 K16 [{["title"] = , ["windowTitle"], ["description"], ["confirmText"], ["cancelText"], ["width"], ["onConfirm"]}]
       30 LOADK                            R15 K17 ["Title"]
       31 LOADK                            R16 K18 ["DiscardChanges"]
       32 NAMECALL                         R13 R4 K19 ["getText"]
       34 CALL                             R13 3 1
       35 SETTABLEKS                       R13 R12 K10 ["windowTitle"]
       37 LOADK                            R15 K20 ["Description"]
       38 LOADK                            R16 K18 ["DiscardChanges"]
       39 NAMECALL                         R13 R4 K19 ["getText"]
       41 CALL                             R13 3 1
       42 SETTABLEKS                       R13 R12 K11 ["description"]
       44 LOADK                            R15 K21 ["Buttons"]
       45 LOADK                            R16 K22 ["Yes"]
       46 NAMECALL                         R13 R4 K19 ["getText"]
       48 CALL                             R13 3 1
       49 SETTABLEKS                       R13 R12 K12 ["confirmText"]
       51 LOADK                            R15 K21 ["Buttons"]
       52 LOADK                            R16 K23 ["No"]
       53 NAMECALL                         R13 R4 K19 ["getText"]
       55 CALL                             R13 3 1
       56 SETTABLEKS                       R13 R12 K13 ["cancelText"]
       58 GETTABLEKS                       R13 R5 K24 ["cancelDialog"]
       60 GETTABLEKS                       R13 R13 K25 ["Size"]
       62 GETTABLEKS                       R13 R13 K26 ["X"]
       64 SETTABLEKS                       R13 R12 K14 ["width"]
       66 NEWCLOSURE                       R13 P0
       67 CAPTURE                          VAL R7
       68 CAPTURE                          VAL R6
       69 SETTABLEKS                       R13 R12 K15 ["onConfirm"]
       71 LOADNIL                          R13
       72 LOADK                            R14 K18 ["DiscardChanges"]
       73 CALL                             R8 6 0
       74 RETURN                           R0 0
       75 NEWTABLE                         R8 0 2
       77 DUPTABLE                         R9 K30 [{["Key"] = "NO", ["Text"]}]
       78 LOADK                            R12 K21 ["Buttons"]
       79 LOADK                            R13 K23 ["No"]
       80 NAMECALL                         R10 R4 K19 ["getText"]
       82 CALL                             R10 3 1
       83 SETTABLEKS                       R10 R9 K29 ["Text"]
       85 DUPTABLE                         R10 K34 [{["Key"] = "YES", ["Text"], ["Style"] = "RoundPrimary"}]
       86 LOADK                            R13 K21 ["Buttons"]
       87 LOADK                            R14 K22 ["Yes"]
       88 NAMECALL                         R11 R4 K19 ["getText"]
       90 CALL                             R11 3 1
       91 SETTABLEKS                       R11 R10 K29 ["Text"]
       93 SETLIST                          R8 R9 2 [1]
       95 GETUPVAL                         R9 2
       96 MOVE                             R10 R3
       97 MOVE                             R11 R4
       98 GETUPVAL                         R12 4
       99 DUPTABLE                         R13 K41 [{["Buttons"], ["MinContentSize"], ["Style"] = "CancelDialog", ["OnButtonPressed"], ["OnClose"], ["Title"], ["Modal"] = True}]
      100 SETTABLEKS                       R8 R13 K21 ["Buttons"]
      102 GETTABLEKS                       R14 R5 K24 ["cancelDialog"]
      104 GETTABLEKS                       R14 R14 K25 ["Size"]
      106 SETTABLEKS                       R14 R13 K35 ["MinContentSize"]
      108 NEWCLOSURE                       R14 P1
      109 CAPTURE                          VAL R7
      110 CAPTURE                          VAL R6
      111 SETTABLEKS                       R14 R13 K37 ["OnButtonPressed"]
      113 DUPCLOSURE                       R14 K42 [PROTO_33]
      114 SETTABLEKS                       R14 R13 K38 ["OnClose"]
      116 LOADK                            R16 K17 ["Title"]
      117 LOADK                            R17 K18 ["DiscardChanges"]
      118 NAMECALL                         R14 R4 K19 ["getText"]
      120 CALL                             R14 3 1
      121 SETTABLEKS                       R14 R13 K17 ["Title"]
      123 DUPTABLE                         R14 K44 [{"Contents"}]
      124 GETUPVAL                         R15 5
      125 GETTABLEKS                       R15 R15 K45 ["createElement"]
      127 LOADK                            R16 K46 ["TextLabel"]
      128 DUPTABLE                         R17 K54 [{["BackgroundTransparency"] = 1, ["TextSize"], ["Text"], ["TextColor3"], ["Font"], ["Size"], ["AnchorPoint"], ["Position"]}]
      129 GETTABLEKS                       R18 R5 K24 ["cancelDialog"]
      131 GETTABLEKS                       R18 R18 K29 ["Text"]
      133 GETTABLEKS                       R18 R18 K49 ["TextSize"]
      135 SETTABLEKS                       R18 R17 K49 ["TextSize"]
      137 LOADK                            R20 K20 ["Description"]
      138 LOADK                            R21 K18 ["DiscardChanges"]
      139 NAMECALL                         R18 R4 K19 ["getText"]
      141 CALL                             R18 3 1
      142 SETTABLEKS                       R18 R17 K29 ["Text"]
      144 GETTABLEKS                       R18 R5 K24 ["cancelDialog"]
      146 GETTABLEKS                       R18 R18 K29 ["Text"]
      148 GETTABLEKS                       R18 R18 K50 ["TextColor3"]
      150 SETTABLEKS                       R18 R17 K50 ["TextColor3"]
      152 GETTABLEKS                       R18 R5 K24 ["cancelDialog"]
      154 GETTABLEKS                       R18 R18 K29 ["Text"]
      156 GETTABLEKS                       R18 R18 K51 ["Font"]
      158 SETTABLEKS                       R18 R17 K51 ["Font"]
      160 GETIMPORT                        R18 K57 [UDim2.fromScale]
      162 LOADN                            R19 1
      163 LOADN                            R20 1
      164 CALL                             R18 2 1
      165 SETTABLEKS                       R18 R17 K25 ["Size"]
      167 GETIMPORT                        R18 K60 [Vector2.new]
      169 LOADK                            R19 K61 [0.5]
      170 LOADK                            R20 K61 [0.5]
      171 CALL                             R18 2 1
      172 SETTABLEKS                       R18 R17 K52 ["AnchorPoint"]
      174 GETTABLEKS                       R18 R5 K24 ["cancelDialog"]
      176 GETTABLEKS                       R18 R18 K53 ["Position"]
      178 SETTABLEKS                       R18 R17 K53 ["Position"]
      180 CALL                             R15 2 1
      181 SETTABLEKS                       R15 R14 K43 ["Contents"]
      183 LOADK                            R15 K18 ["DiscardChanges"]
      184 CALL                             R9 6 0
      185 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+12]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R2 2
        4 DUPTABLE                         R3 K5 [{[1], ["action"] = "reverify_start", ["upsellEntrySurface"] = "manage_collaborators"}]
        5 GETUPVAL                         R4 3
        6 NAMECALL                         R4 R4 K6 ["GetUserId"]
        8 CALL                             R4 1 1
        9 SETTABLEKS                       R4 R3 K0 ["userid"]
       11 NAMECALL                         R0 R0 K7 ["logRobloxTelemetryEvent"]
       13 CALL                             R0 3 0
       14 GETUPVAL                         R0 4
       15 NEWCLOSURE                       R2 P0
       16 CAPTURE                          UPVAL U5
       17 CAPTURE                          VAL R0
       18 FASTPCALL                        pcall 1 ; [+2]
       19 GETIMPORT                        R1 K9 [pcall]
       21 CALL                             R1 1 2
       22 JUMPIF                           R1 ; [+10]
       23 GETIMPORT                        R3 K11 [warn]
       25 LOADK                            R5 K12 ["OpenUrl failed: "]
       26 FASTCALL1                        TOSTRING R2 ; [+3]
       27 MOVE                             R7 R2
       28 GETIMPORT                        R6 K14 [tostring]
       30 CALL                             R6 1 1
       31 CONCAT                           R4 R5 R6
       32 CALL                             R3 1 0
       33 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fflagManageCollaboratorsAgeGatingTelemetry"]
        3 JUMPIFNOT                        R0 ; [+10]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["launchCreatorHubUniverseSafetyView"]
        7 GETIMPORT                        R1 K3 [game]
        9 GETTABLEKS                       R1 R1 K4 ["GameId"]
       11 LOADK                            R2 K5 ["owners_view_outside_age_bucket"]
       12 CALL                             R0 2 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 1
       15 GETTABLEKS                       R0 R0 K1 ["launchCreatorHubUniverseSafetyView"]
       17 GETIMPORT                        R1 K3 [game]
       19 GETTABLEKS                       R1 R1 K4 ["GameId"]
       21 CALL                             R0 1 0
       22 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fflagManageCollaboratorsAgeGatingTelemetry"]
        3 JUMPIFNOT                        R0 ; [+10]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["launchCreatorHubUniverseSafetyView"]
        7 GETIMPORT                        R1 K3 [game]
        9 GETTABLEKS                       R1 R1 K4 ["GameId"]
       11 LOADK                            R2 K5 ["owners_view_editor_blocking"]
       12 CALL                             R0 2 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 1
       15 GETTABLEKS                       R0 R0 K1 ["launchCreatorHubUniverseSafetyView"]
       17 GETIMPORT                        R1 K3 [game]
       19 GETTABLEKS                       R1 R1 K4 ["GameId"]
       21 CALL                             R0 1 0
       22 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fflagManageCollaboratorsAgeGatingTelemetry"]
        3 JUMPIFNOT                        R0 ; [+14]
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+12]
        6 GETUPVAL                         R0 2
        7 GETUPVAL                         R2 3
        8 DUPTABLE                         R3 K6 [{["userid"], ["action"] = "owner_not_age_verified_cta", ["upsellEntrySurface"] = "manage_collaborators"}]
        9 GETUPVAL                         R4 4
       10 NAMECALL                         R4 R4 K7 ["GetUserId"]
       12 CALL                             R4 1 1
       13 SETTABLEKS                       R4 R3 K1 ["userid"]
       15 NAMECALL                         R0 R0 K8 ["logRobloxTelemetryEvent"]
       17 CALL                             R0 3 0
       18 GETUPVAL                         R0 5
       19 NEWCLOSURE                       R2 P0
       20 CAPTURE                          UPVAL U6
       21 CAPTURE                          VAL R0
       22 FASTPCALL                        pcall 1 ; [+2]
       23 GETIMPORT                        R1 K10 [pcall]
       25 CALL                             R1 1 2
       26 JUMPIF                           R1 ; [+10]
       27 GETIMPORT                        R3 K12 [warn]
       29 LOADK                            R5 K13 ["OpenUrl failed: "]
       30 FASTCALL1                        TOSTRING R2 ; [+3]
       31 MOVE                             R7 R2
       32 GETIMPORT                        R6 K15 [tostring]
       34 CALL                             R6 1 1
       35 CONCAT                           R4 R5 R6
       36 CALL                             R3 1 0
       37 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["onSavePressed"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["onCancelPressed"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["launchCreatorHubExperiencePermissionsView"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_49:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Enabled"]
        4 JUMPIF                           R2 ; [+1]
        5 RETURN                           R0 0
        6 GETTABLEKS                       R2 R1 K2 ["Stylizer"]
        8 GETTABLEKS                       R3 R1 K3 ["Localization"]
       10 GETTABLEKS                       R4 R1 K4 ["SaveState"]
       12 GETTABLEKS                       R5 R1 K5 ["LoadState"]
       14 GETTABLEKS                       R6 R1 K6 ["HasCollaborators"]
       16 GETUPVAL                         R8 0
       17 JUMPIFNOT                        R8 ; [+5]
       18 GETTABLEKS                       R7 R0 K7 ["state"]
       20 GETTABLEKS                       R7 R7 K8 ["ShowSafetyBanner"]
       22 JUMP                             ; [+2]
       23 GETTABLEKS                       R7 R1 K8 ["ShowSafetyBanner"]
       25 GETUPVAL                         R8 1
       26 GETTABLEKS                       R8 R8 K9 ["fflagManageCollaboratorsOwnerAgeVerificationBanner"]
       28 JUMPIFNOT                        R8 ; [+4]
       29 GETTABLEKS                       R8 R0 K7 ["state"]
       31 GETTABLEKS                       R8 R8 K10 ["ShowOwnerNotAgeVerifiedBanner"]
       33 GETUPVAL                         R9 1
       34 GETTABLEKS                       R9 R9 K11 ["fflagManageCollaboratorsOutsideAgeBucketAlert"]
       36 JUMPIFNOT                        R9 ; [+6]
       37 GETTABLEKS                       R9 R0 K7 ["state"]
       39 GETTABLEKS                       R9 R9 K12 ["ShowOutsideAgeBucketBanner"]
       41 JUMPIFNOT                        R9 ; [+1]
       42 NOT                              R9 R8
       43 GETUPVAL                         R10 1
       44 GETTABLEKS                       R10 R10 K13 ["fflagManageCollaboratorsEditorBlockingBanner"]
       46 JUMPIFNOT                        R10 ; [+4]
       47 GETTABLEKS                       R10 R0 K7 ["state"]
       49 GETTABLEKS                       R10 R10 K14 ["ShowEditorBlockingBanner"]
       51 GETUPVAL                         R11 1
       52 GETTABLEKS                       R11 R11 K15 ["fflagManageCollaboratorsOwnerCountryBlocked"]
       54 JUMPIFNOT                        R11 ; [+4]
       55 GETTABLEKS                       R11 R0 K7 ["state"]
       57 GETTABLEKS                       R11 R11 K16 ["ShowOwnerCountryBlockedBanner"]
       59 GETTABLEKS                       R12 R0 K7 ["state"]
       61 GETTABLEKS                       R12 R12 K17 ["ShowTrustedConnectionsBanner"]
       63 GETUPVAL                         R14 1
       64 GETTABLEKS                       R14 R14 K18 ["fflagUpsellCollabTrustedConnectionShowUpsellDialog"]
       66 JUMPIFNOT                        R14 ; [+5]
       67 GETTABLEKS                       R13 R0 K7 ["state"]
       69 GETTABLEKS                       R13 R13 K19 ["ShowTrustedConnectionsOption"]
       71 JUMP                             ; [+1]
       72 LOADB                            R13 0
       73 GETUPVAL                         R14 1
       74 GETTABLEKS                       R14 R14 K20 ["fflagUpsellMCCollabReverification"]
       76 JUMPIFNOT                        R14 ; [+4]
       77 GETTABLEKS                       R14 R0 K7 ["state"]
       79 GETTABLEKS                       R14 R14 K21 ["ShowReverificationBanner"]
       81 GETTABLEKS                       R15 R1 K22 ["HasCurrentEditCollaborators"]
       83 GETUPVAL                         R16 2
       84 GETTABLEKS                       R16 R16 K23 ["Saved"]
       86 JUMPIFNOTEQ                      R4 R16 ; [+5]
       88 GETTABLEKS                       R16 R1 K24 ["CloseWidget"]
       90 CALL                             R16 0 0
       91 RETURN                           R0 0
       92 GETUPVAL                         R17 3
       93 GETTABLEKS                       R17 R17 K25 ["Loaded"]
       95 JUMPIFEQ                         R5 R17 ; [+2]
       97 LOADB                            R16 0 +1
       98 LOADB                            R16 1
       99 LOADB                            R17 0
      100 LOADNIL                          R18
      101 GETUPVAL                         R19 3
      102 GETTABLEKS                       R19 R19 K26 ["Unloaded"]
      104 JUMPIFNOTEQ                      R5 R19 ; [+4]
      106 GETTABLEKS                       R19 R1 K27 ["LoadPermissions"]
      108 CALL                             R19 0 0
      109 GETUPVAL                         R19 3
      110 GETTABLEKS                       R19 R19 K28 ["LoadFailed"]
      112 JUMPIFEQ                         R5 R19 ; [+6]
      114 GETUPVAL                         R19 2
      115 GETTABLEKS                       R19 R19 K29 ["SaveFailed"]
      117 JUMPIFNOTEQ                      R4 R19 ; [+20]
      119 LOADB                            R17 1
      120 GETUPVAL                         R19 3
      121 GETTABLEKS                       R19 R19 K28 ["LoadFailed"]
      123 JUMPIFNOTEQ                      R5 R19 ; [+8]
      125 LOADK                            R21 K30 ["FailureMessage"]
      126 LOADK                            R22 K31 ["LoadFailure"]
      127 NAMECALL                         R19 R3 K32 ["getText"]
      129 CALL                             R19 3 1
      130 MOVE                             R18 R19
      131 JUMP                             ; [+6]
      132 LOADK                            R21 K30 ["FailureMessage"]
      133 LOADK                            R22 K33 ["SaveFailure"]
      134 NAMECALL                         R19 R3 K32 ["getText"]
      136 CALL                             R19 3 1
      137 MOVE                             R18 R19
      138 NAMECALL                         R19 R0 K34 ["isLoggedInUserGameOwner"]
      140 CALL                             R19 1 1
      141 GETUPVAL                         R20 1
      142 GETTABLEKS                       R20 R20 K15 ["fflagManageCollaboratorsOwnerCountryBlocked"]
      144 JUMPIFNOT                        R20 ; [+2]
      145 GETTABLEKS                       R20 R1 K35 ["OwnerIsCountryBlocked"]
      147 GETUPVAL                         R21 1
      148 GETTABLEKS                       R21 R21 K9 ["fflagManageCollaboratorsOwnerAgeVerificationBanner"]
      150 JUMPIFNOT                        R21 ; [+2]
      151 GETTABLEKS                       R21 R1 K36 ["OwnerIsNotAgeVerified"]
      153 OR                               R22 R20 R21
      154 MOVE                             R23 R16
      155 JUMPIFNOT                        R23 ; [+1]
      156 NOT                              R23 R17
      157 GETUPVAL                         R24 4
      158 CALL                             R24 0 1
      159 MOVE                             R25 R23
      160 JUMPIFNOT                        R25 ; [+3]
      161 NOT                              R25 R24
      162 JUMPIFNOT                        R25 ; [+1]
      163 OR                               R25 R6 R15
      164 JUMPIFNOT                        R15 ; [+2]
      165 LOADK                            R26 K37 ["SaveEnableTcCurrentEditors"]
      166 JUMP                             ; [+1]
      167 LOADK                            R26 K38 ["SaveEnableTC"]
      168 LOADK                            R29 K39 ["Description"]
      169 MOVE                             R30 R26
      170 NAMECALL                         R27 R3 K32 ["getText"]
      172 CALL                             R27 3 1
      173 GETTABLEKS                       R28 R2 K40 ["header"]
      175 GETTABLEKS                       R28 R28 K41 ["height"]
      177 GETTABLEKS                       R29 R2 K42 ["footer"]
      179 GETTABLEKS                       R29 R29 K41 ["height"]
      181 JUMPIFNOT                        R25 ; [+5]
      182 GETTABLEKS                       R30 R2 K43 ["saveMessage"]
      184 GETTABLEKS                       R30 R30 K44 ["boxHeight"]
      186 ADD                              R29 R29 R30
      187 GETUPVAL                         R30 5
      188 JUMPIFNOT                        R30 ; [+1]
      189 ADD                              R29 R29 R28
      190 GETUPVAL                         R30 6
      191 GETTABLEKS                       R30 R30 K45 ["new"]
      193 CALL                             R30 0 1
      194 GETUPVAL                         R31 6
      195 GETTABLEKS                       R31 R31 K45 ["new"]
      197 CALL                             R31 0 1
      198 NAMECALL                         R32 R0 K46 ["shouldUseEarlyTesterChipLayout"]
      200 CALL                             R32 1 1
      201 GETTABLEKS                       R33 R1 K47 ["SelectedPill"]
      203 MOVE                             R34 R19
      204 JUMPIFNOT                        R34 ; [+11]
      205 NOT                              R34 R32
      206 JUMPIF                           R34 ; [+9]
      207 LOADB                            R34 0
      208 JUMPIFEQKNIL                     R33 ; [+7]
      210 GETTABLEKS                       R35 R33 K48 ["key"]
      212 JUMPIFEQKS                       R35 K49 ["Creators"] ; [+2]
      214 LOADB                            R34 0 +1
      215 LOADB                            R34 1
      216 LOADNIL                          R35
      217 LOADNIL                          R36
      218 JUMPIFNOT                        R32 ; [+8]
      219 NAMECALL                         R37 R31 K50 ["getNextOrder"]
      221 CALL                             R37 1 1
      222 MOVE                             R36 R37
      223 NAMECALL                         R37 R31 K50 ["getNextOrder"]
      225 CALL                             R37 1 1
      226 MOVE                             R35 R37
      227 GETUPVAL                         R38 7
      228 JUMPIFNOT                        R38 ; [+5]
      229 GETUPVAL                         R37 6
      230 GETTABLEKS                       R37 R37 K45 ["new"]
      232 CALL                             R37 0 1
      233 JUMP                             ; [+1]
      234 LOADNIL                          R37
      235 GETUPVAL                         R38 7
      236 JUMPIFNOT                        R38 ; [+8]
      237 MOVE                             R38 R7
      238 JUMPIF                           R38 ; [+6]
      239 MOVE                             R38 R12
      240 JUMPIF                           R38 ; [+4]
      241 GETUPVAL                         R39 1
      242 GETTABLEKS                       R39 R39 K20 ["fflagUpsellMCCollabReverification"]
      244 AND                              R38 R39 R14
      245 LOADK                            R41 K51 ["UpsellBanner"]
      246 LOADK                            R42 K52 ["RecheckAge"]
      247 NAMECALL                         R39 R3 K32 ["getText"]
      249 CALL                             R39 3 1
      250 LOADK                            R42 K51 ["UpsellBanner"]
      251 LOADK                            R43 K53 ["AgeCheckNotValid"]
      252 NAMECALL                         R40 R3 K32 ["getText"]
      254 CALL                             R40 3 1
      255 LOADK                            R43 K54 ["Buttons"]
      256 LOADK                            R44 K55 ["Continue"]
      257 NAMECALL                         R41 R3 K32 ["getText"]
      259 CALL                             R41 3 1
      260 GETUPVAL                         R42 8
      261 GETTABLEKS                       R42 R42 K56 ["createElement"]
      263 LOADK                            R43 K57 ["Frame"]
      264 DUPTABLE                         R44 K60 [{"Size", "BackgroundColor3"}]
      265 GETIMPORT                        R45 K63 [UDim2.fromScale]
      267 LOADN                            R46 1
      268 LOADN                            R47 1
      269 CALL                             R45 2 1
      270 SETTABLEKS                       R45 R44 K58 ["Size"]
      272 GETTABLEKS                       R45 R2 K64 ["backgroundColor"]
      274 SETTABLEKS                       R45 R44 K59 ["BackgroundColor3"]
      276 DUPTABLE                         R45 K82 [{"Layout", "HeaderContent", "Spacer", "UpsellBanner", "TrustedConnectionsBanner", "ReverificationBanner", "OutsideAgeBucketBanner", "EditorBlockingBanner", "OwnerNotAgeVerifiedBanner", "OwnerCountryBlockedBanner", "CollaborationSubtitleTitleView", "ScrollingFrameNew", "ScrollingFrame", "TextFrame", "upsellDialog", "FooterContent", "LoadingIndicator", "FailureText"}]
      277 MOVE                             R46 R23
      278 JUMPIFNOT                        R46 ; [+28]
      279 GETUPVAL                         R46 8
      280 GETTABLEKS                       R46 R46 K56 ["createElement"]
      282 LOADK                            R47 K83 ["UIListLayout"]
      283 DUPTABLE                         R48 K88 [{"FillDirection", "SortOrder", "HorizontalAlignment", "Padding"}]
      284 GETIMPORT                        R49 K91 [Enum.FillDirection.Vertical]
      286 SETTABLEKS                       R49 R48 K84 ["FillDirection"]
      288 GETIMPORT                        R49 K93 [Enum.SortOrder.LayoutOrder]
      290 SETTABLEKS                       R49 R48 K85 ["SortOrder"]
      292 GETIMPORT                        R49 K95 [Enum.HorizontalAlignment.Center]
      294 SETTABLEKS                       R49 R48 K86 ["HorizontalAlignment"]
      296 GETIMPORT                        R49 K97 [UDim.new]
      298 LOADN                            R50 0
      299 GETTABLEKS                       R51 R2 K98 ["permissionsView"]
      301 GETTABLEKS                       R51 R51 K87 ["Padding"]
      303 CALL                             R49 2 1
      304 SETTABLEKS                       R49 R48 K87 ["Padding"]
      306 CALL                             R46 2 1
      307 SETTABLEKS                       R46 R45 K65 ["Layout"]
      309 GETUPVAL                         R47 1
      310 GETTABLEKS                       R47 R47 K99 ["fflagRemoveHeaderWithUpsellBanner2"]
      312 NOT                              R46 R47
      313 JUMPIFNOT                        R46 ; [+40]
      314 NOT                              R46 R38
      315 JUMPIFNOT                        R46 ; [+38]
      316 GETUPVAL                         R46 5
      317 JUMPIFNOT                        R46 ; [+36]
      318 MOVE                             R46 R23
      319 JUMPIFNOT                        R46 ; [+34]
      320 GETUPVAL                         R46 8
      321 GETTABLEKS                       R46 R46 K56 ["createElement"]
      323 GETUPVAL                         R47 9
      324 DUPTABLE                         R48 K100 [{"LayoutOrder", "Size"}]
      325 NAMECALL                         R49 R30 K50 ["getNextOrder"]
      327 CALL                             R49 1 1
      328 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
      330 GETIMPORT                        R49 K101 [UDim2.new]
      332 LOADN                            R50 1
      333 LOADN                            R51 0
      334 LOADN                            R52 0
      335 GETTABLEKS                       R53 R2 K40 ["header"]
      337 GETTABLEKS                       R53 R53 K41 ["height"]
      339 CALL                             R49 4 1
      340 SETTABLEKS                       R49 R48 K58 ["Size"]
      342 DUPTABLE                         R49 K103 [{"Header"}]
      343 GETUPVAL                         R50 10
      344 GETTABLEKS                       R50 R50 K56 ["createElement"]
      346 GETUPVAL                         R51 11
      347 DUPTABLE                         R52 K104 [{"Stylizer"}]
      348 SETTABLEKS                       R2 R52 K2 ["Stylizer"]
      350 CALL                             R50 2 1
      351 SETTABLEKS                       R50 R49 K102 ["Header"]
      353 CALL                             R46 3 1
      354 SETTABLEKS                       R46 R45 K66 ["HeaderContent"]
      356 GETUPVAL                         R46 1
      357 GETTABLEKS                       R46 R46 K99 ["fflagRemoveHeaderWithUpsellBanner2"]
      359 JUMPIFNOT                        R46 ; [+40]
      360 MOVE                             R46 R38
      361 JUMPIFNOT                        R46 ; [+38]
      362 GETUPVAL                         R47 1
      363 GETTABLEKS                       R47 R47 K11 ["fflagManageCollaboratorsOutsideAgeBucketAlert"]
      365 JUMPIF                           R47 ; [+3]
      366 GETUPVAL                         R47 1
      367 GETTABLEKS                       R47 R47 K13 ["fflagManageCollaboratorsEditorBlockingBanner"]
      369 NOT                              R46 R47
      370 JUMPIFNOT                        R46 ; [+29]
      371 GETUPVAL                         R47 1
      372 GETTABLEKS                       R47 R47 K9 ["fflagManageCollaboratorsOwnerAgeVerificationBanner"]
      374 JUMPIF                           R47 ; [+3]
      375 GETUPVAL                         R47 1
      376 GETTABLEKS                       R47 R47 K15 ["fflagManageCollaboratorsOwnerCountryBlocked"]
      378 NOT                              R46 R47
      379 JUMPIFNOT                        R46 ; [+20]
      380 GETUPVAL                         R46 10
      381 GETTABLEKS                       R46 R46 K56 ["createElement"]
      383 GETUPVAL                         R47 12
      384 DUPTABLE                         R48 K100 [{"LayoutOrder", "Size"}]
      385 NAMECALL                         R49 R30 K50 ["getNextOrder"]
      387 CALL                             R49 1 1
      388 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
      390 GETIMPORT                        R49 K101 [UDim2.new]
      392 LOADN                            R50 1
      393 LOADN                            R51 0
      394 LOADN                            R52 0
      395 LOADN                            R53 10
      396 CALL                             R49 4 1
      397 SETTABLEKS                       R49 R48 K58 ["Size"]
      399 CALL                             R46 2 1
      400 SETTABLEKS                       R46 R45 K67 ["Spacer"]
      402 GETUPVAL                         R46 7
      403 JUMPIFNOT                        R46 ; [+146]
      404 MOVE                             R46 R7
      405 JUMPIFNOT                        R46 ; [+144]
      406 GETUPVAL                         R47 1
      407 GETTABLEKS                       R47 R47 K9 ["fflagManageCollaboratorsOwnerAgeVerificationBanner"]
      409 NOT                              R46 R47
      410 JUMPIFNOT                        R46 ; [+139]
      411 GETUPVAL                         R46 8
      412 GETTABLEKS                       R46 R46 K56 ["createElement"]
      414 GETUPVAL                         R47 12
      415 DUPTABLE                         R48 K108 [{["LayoutOrder"], ["Size"], ["tag"] = "auto-xy padding-left-large stroke-system-emphasis radius-small bg-over-media-300", ["onActivated"]}]
      416 NAMECALL                         R49 R30 K50 ["getNextOrder"]
      418 CALL                             R49 1 1
      419 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
      421 GETIMPORT                        R49 K110 [UDim2.fromOffset]
      423 LOADN                            R50 770
      424 LOADN                            R51 50
      425 CALL                             R49 2 1
      426 SETTABLEKS                       R49 R48 K58 ["Size"]
      428 GETTABLEKS                       R49 R0 K111 ["launchFAEPlusVPC"]
      430 SETTABLEKS                       R49 R48 K107 ["onActivated"]
      432 NEWTABLE                         R49 4 1
      434 MOVE                             R51 R23
      435 JUMPIFNOT                        R51 ; [+28]
      436 GETUPVAL                         R51 8
      437 GETTABLEKS                       R51 R51 K56 ["createElement"]
      439 LOADK                            R52 K83 ["UIListLayout"]
      440 DUPTABLE                         R53 K113 [{"FillDirection", "VerticalAlignment", "SortOrder", "Padding"}]
      441 GETIMPORT                        R54 K115 [Enum.FillDirection.Horizontal]
      443 SETTABLEKS                       R54 R53 K84 ["FillDirection"]
      445 GETIMPORT                        R54 K116 [Enum.VerticalAlignment.Center]
      447 SETTABLEKS                       R54 R53 K112 ["VerticalAlignment"]
      449 GETIMPORT                        R54 K93 [Enum.SortOrder.LayoutOrder]
      451 SETTABLEKS                       R54 R53 K85 ["SortOrder"]
      453 GETIMPORT                        R54 K97 [UDim.new]
      455 LOADN                            R55 0
      456 GETTABLEKS                       R56 R2 K98 ["permissionsView"]
      458 GETTABLEKS                       R56 R56 K87 ["Padding"]
      460 CALL                             R54 2 1
      461 SETTABLEKS                       R54 R53 K87 ["Padding"]
      463 CALL                             R51 2 1
      464 SETTABLEKS                       R51 R49 K117 ["UpsellLayout"]
      466 GETUPVAL                         R50 10
      467 GETTABLEKS                       R50 R50 K56 ["createElement"]
      469 GETUPVAL                         R51 13
      470 DUPTABLE                         R52 K122 [{"name", "style", "LayoutOrder", "size", "variant"}]
      471 GETUPVAL                         R53 14
      472 GETTABLEKS                       R53 R53 K123 ["IconName"]
      474 GETTABLEKS                       R53 R53 K124 ["TriangleExclamation"]
      476 SETTABLEKS                       R53 R52 K118 ["name"]
      478 DUPTABLE                         R53 K128 [{["Color3"], ["Transparency"] = 0}]
      479 GETIMPORT                        R54 K130 [Color3.fromRGB]
      481 LOADN                            R55 51
      482 LOADN                            R56 95
      483 LOADN                            R57 255
      484 CALL                             R54 3 1
      485 SETTABLEKS                       R54 R53 K125 ["Color3"]
      487 SETTABLEKS                       R53 R52 K119 ["style"]
      489 NAMECALL                         R53 R37 K50 ["getNextOrder"]
      491 CALL                             R53 1 1
      492 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
      494 GETUPVAL                         R53 14
      495 GETTABLEKS                       R53 R53 K131 ["IconSize"]
      497 GETTABLEKS                       R53 R53 K132 ["Large"]
      499 SETTABLEKS                       R53 R52 K120 ["size"]
      501 GETUPVAL                         R53 15
      502 GETTABLEKS                       R53 R53 K133 ["Filled"]
      504 SETTABLEKS                       R53 R52 K121 ["variant"]
      506 CALL                             R50 2 1
      507 SETLIST                          R49 R50 1 [1]
      509 GETUPVAL                         R51 8
      510 GETTABLEKS                       R51 R51 K56 ["createElement"]
      512 GETUPVAL                         R52 16
      513 DUPTABLE                         R53 K136 [{["tag"] = "fill auto-y padding-left-large text-title-medium text-align-x-left text-align-y-center", ["LayoutOrder"], ["Text"]}]
      514 NAMECALL                         R54 R37 K50 ["getNextOrder"]
      516 CALL                             R54 1 1
      517 SETTABLEKS                       R54 R53 K92 ["LayoutOrder"]
      519 LOADK                            R56 K51 ["UpsellBanner"]
      520 LOADK                            R57 K137 ["description"]
      521 NAMECALL                         R54 R3 K32 ["getText"]
      523 CALL                             R54 3 1
      524 SETTABLEKS                       R54 R53 K135 ["Text"]
      526 CALL                             R51 2 1
      527 SETTABLEKS                       R51 R49 K138 ["WarningText"]
      529 GETUPVAL                         R51 8
      530 GETTABLEKS                       R51 R51 K56 ["createElement"]
      532 GETUPVAL                         R52 16
      533 DUPTABLE                         R53 K140 [{["tag"] = "auto-xy padding-right-large text-label-medium text-align-x-center text-align-y-center", ["LayoutOrder"], ["Text"]}]
      534 NAMECALL                         R54 R37 K50 ["getNextOrder"]
      536 CALL                             R54 1 1
      537 SETTABLEKS                       R54 R53 K92 ["LayoutOrder"]
      539 LOADK                            R56 K51 ["UpsellBanner"]
      540 LOADK                            R57 K141 ["CTA"]
      541 NAMECALL                         R54 R3 K32 ["getText"]
      543 CALL                             R54 3 1
      544 SETTABLEKS                       R54 R53 K135 ["Text"]
      546 CALL                             R51 2 1
      547 SETTABLEKS                       R51 R49 K142 ["GetStarted"]
      549 CALL                             R46 3 1
      550 SETTABLEKS                       R46 R45 K51 ["UpsellBanner"]
      552 GETUPVAL                         R46 0
      553 JUMPIFNOT                        R46 ; [+76]
      554 GETUPVAL                         R47 1
      555 GETTABLEKS                       R47 R47 K11 ["fflagManageCollaboratorsOutsideAgeBucketAlert"]
      557 NOT                              R46 R47
      558 JUMPIFNOT                        R46 ; [+71]
      559 GETUPVAL                         R47 1
      560 GETTABLEKS                       R47 R47 K9 ["fflagManageCollaboratorsOwnerAgeVerificationBanner"]
      562 NOT                              R46 R47
      563 JUMPIFNOT                        R46 ; [+66]
      564 MOVE                             R46 R12
      565 JUMPIFNOT                        R46 ; [+64]
      566 GETUPVAL                         R46 10
      567 GETTABLEKS                       R46 R46 K56 ["createElement"]
      569 GETUPVAL                         R47 12
      570 DUPTABLE                         R48 K144 [{["tag"] = "size-full-0 auto-y padding-x-large padding-top-large"}]
      571 GETUPVAL                         R49 10
      572 GETTABLEKS                       R49 R49 K56 ["createElement"]
      574 GETUPVAL                         R50 17
      575 DUPTABLE                         R51 K149 [{"variant", "severity", "title", "actions", "onClose"}]
      576 GETUPVAL                         R52 18
      577 GETTABLEKS                       R52 R52 K150 ["Standard"]
      579 SETTABLEKS                       R52 R51 K121 ["variant"]
      581 GETUPVAL                         R52 19
      582 GETTABLEKS                       R52 R52 K151 ["Info"]
      584 SETTABLEKS                       R52 R51 K145 ["severity"]
      586 LOADK                            R54 K51 ["UpsellBanner"]
      587 LOADK                            R55 K152 ["nextStepDescription"]
      588 NAMECALL                         R52 R3 K32 ["getText"]
      590 CALL                             R52 3 1
      591 SETTABLEKS                       R52 R51 K146 ["title"]
      593 NEWTABLE                         R52 0 1
      595 DUPTABLE                         R53 K154 [{"text", "variant", "onActivated"}]
      596 LOADK                            R56 K51 ["UpsellBanner"]
      597 LOADK                            R57 K141 ["CTA"]
      598 NAMECALL                         R54 R3 K32 ["getText"]
      600 CALL                             R54 3 1
      601 SETTABLEKS                       R54 R53 K153 ["text"]
      603 GETUPVAL                         R54 20
      604 GETTABLEKS                       R54 R54 K150 ["Standard"]
      606 SETTABLEKS                       R54 R53 K121 ["variant"]
      608 GETUPVAL                         R55 1
      609 GETTABLEKS                       R55 R55 K18 ["fflagUpsellCollabTrustedConnectionShowUpsellDialog"]
      611 JUMPIFNOT                        R55 ; [+4]
      612 JUMPIFNOT                        R13 ; [+3]
      613 GETTABLEKS                       R54 R0 K155 ["launchModal"]
      615 JUMP                             ; [+2]
      616 GETTABLEKS                       R54 R0 K156 ["launchCreatorHub"]
      618 SETTABLEKS                       R54 R53 K107 ["onActivated"]
      620 SETLIST                          R52 R53 1 [1]
      622 SETTABLEKS                       R52 R51 K147 ["actions"]
      624 NEWCLOSURE                       R52 P0
      625 CAPTURE                          VAL R0
      626 SETTABLEKS                       R52 R51 K148 ["onClose"]
      628 CALL                             R49 2 -1
      629 CALL                             R46 -1 1
      630 SETTABLEKS                       R46 R45 K68 ["TrustedConnectionsBanner"]
      632 GETUPVAL                         R46 1
      633 GETTABLEKS                       R46 R46 K20 ["fflagUpsellMCCollabReverification"]
      635 JUMPIFNOT                        R46 ; [+147]
      636 MOVE                             R46 R14
      637 JUMPIFNOT                        R46 ; [+145]
      638 GETUPVAL                         R46 10
      639 GETTABLEKS                       R46 R46 K56 ["createElement"]
      641 GETUPVAL                         R47 12
      642 DUPTABLE                         R48 K158 [{["LayoutOrder"], ["Size"], ["tag"] = "row align-y-center gap-medium padding-left-large padding-right-medium stroke-system-emphasis radius-small bg-over-media-300", ["onActivated"]}]
      643 NAMECALL                         R49 R30 K50 ["getNextOrder"]
      645 CALL                             R49 1 1
      646 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
      648 GETIMPORT                        R49 K110 [UDim2.fromOffset]
      650 LOADN                            R50 770
      651 LOADN                            R51 50
      652 CALL                             R49 2 1
      653 SETTABLEKS                       R49 R48 K58 ["Size"]
      655 DUPCLOSURE                       R49 K159 [PROTO_36]
      656 CAPTURE                          UPVAL U7
      657 CAPTURE                          UPVAL U21
      658 CAPTURE                          UPVAL U22
      659 CAPTURE                          UPVAL U23
      660 CAPTURE                          UPVAL U24
      661 CAPTURE                          UPVAL U25
      662 SETTABLEKS                       R49 R48 K107 ["onActivated"]
      664 DUPTABLE                         R49 K162 [{"Icon", "WarningText", "CloseButton"}]
      665 GETUPVAL                         R50 10
      666 GETTABLEKS                       R50 R50 K56 ["createElement"]
      668 GETUPVAL                         R51 12
      669 DUPTABLE                         R52 K164 [{["LayoutOrder"], ["tag"] = "size-600-600 auto-xy"}]
      670 NAMECALL                         R53 R37 K50 ["getNextOrder"]
      672 CALL                             R53 1 1
      673 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
      675 DUPTABLE                         R53 K166 [{"BackgroundCircle", "Icon"}]
      676 GETUPVAL                         R54 10
      677 GETTABLEKS                       R54 R54 K56 ["createElement"]
      679 GETUPVAL                         R55 12
      680 DUPTABLE                         R56 K169 [{["tag"] = "position-center-center anchor-center-center size-500-500 radius-circle", ["backgroundStyle"]}]
      681 DUPTABLE                         R57 K170 [{"Color3"}]
      682 GETIMPORT                        R58 K172 [Color3.fromHex]
      684 LOADK                            R59 K173 ["#FFFFFF"]
      685 CALL                             R58 1 1
      686 SETTABLEKS                       R58 R57 K125 ["Color3"]
      688 SETTABLEKS                       R57 R56 K168 ["backgroundStyle"]
      690 CALL                             R54 2 1
      691 SETTABLEKS                       R54 R53 K165 ["BackgroundCircle"]
      693 GETUPVAL                         R54 10
      694 GETTABLEKS                       R54 R54 K56 ["createElement"]
      696 GETUPVAL                         R55 13
      697 DUPTABLE                         R56 K175 [{["name"], ["style"], ["tag"] = "align-x-center align-y-center", ["size"], ["variant"]}]
      698 GETUPVAL                         R57 14
      699 GETTABLEKS                       R57 R57 K123 ["IconName"]
      701 GETTABLEKS                       R57 R57 K176 ["CircleI"]
      703 SETTABLEKS                       R57 R56 K118 ["name"]
      705 DUPTABLE                         R57 K128 [{["Color3"], ["Transparency"] = 0}]
      706 GETIMPORT                        R58 K130 [Color3.fromRGB]
      708 LOADN                            R59 51
      709 LOADN                            R60 95
      710 LOADN                            R61 255
      711 CALL                             R58 3 1
      712 SETTABLEKS                       R58 R57 K125 ["Color3"]
      714 SETTABLEKS                       R57 R56 K119 ["style"]
      716 GETUPVAL                         R57 14
      717 GETTABLEKS                       R57 R57 K131 ["IconSize"]
      719 GETTABLEKS                       R57 R57 K132 ["Large"]
      721 SETTABLEKS                       R57 R56 K120 ["size"]
      723 GETUPVAL                         R57 15
      724 GETTABLEKS                       R57 R57 K133 ["Filled"]
      726 SETTABLEKS                       R57 R56 K121 ["variant"]
      728 CALL                             R54 2 1
      729 SETTABLEKS                       R54 R53 K160 ["Icon"]
      731 CALL                             R50 3 1
      732 SETTABLEKS                       R50 R49 K160 ["Icon"]
      734 GETUPVAL                         R50 8
      735 GETTABLEKS                       R50 R50 K56 ["createElement"]
      737 GETUPVAL                         R51 16
      738 DUPTABLE                         R52 K180 [{["tag"] = "fill text-body-medium text-align-x-left text-align-y-center", ["LayoutOrder"], ["Text"], ["RichText"] = True}]
      739 NAMECALL                         R53 R37 K50 ["getNextOrder"]
      741 CALL                             R53 1 1
      742 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
      744 LOADK                            R53 K181 ["<b>%*</b> %* • %*"]
      745 MOVE                             R55 R39
      746 MOVE                             R56 R40
      747 MOVE                             R57 R41
      748 NAMECALL                         R53 R53 K182 ["format"]
      750 CALL                             R53 4 1
      751 SETTABLEKS                       R53 R52 K135 ["Text"]
      753 CALL                             R50 2 1
      754 SETTABLEKS                       R50 R49 K138 ["WarningText"]
      756 GETUPVAL                         R50 10
      757 GETTABLEKS                       R50 R50 K56 ["createElement"]
      759 GETUPVAL                         R51 26
      760 DUPTABLE                         R52 K185 [{["LayoutOrder"], ["icon"] = "icons/navigation/close", ["size"], ["onActivated"]}]
      761 NAMECALL                         R53 R37 K50 ["getNextOrder"]
      763 CALL                             R53 1 1
      764 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
      766 GETUPVAL                         R53 27
      767 GETTABLEKS                       R53 R53 K186 ["Enums"]
      769 GETTABLEKS                       R53 R53 K131 ["IconSize"]
      771 GETTABLEKS                       R53 R53 K187 ["Small"]
      773 SETTABLEKS                       R53 R52 K120 ["size"]
      775 NEWCLOSURE                       R53 P2
      776 CAPTURE                          VAL R0
      777 SETTABLEKS                       R53 R52 K107 ["onActivated"]
      779 CALL                             R50 2 1
      780 SETTABLEKS                       R50 R49 K161 ["CloseButton"]
      782 CALL                             R46 3 1
      783 SETTABLEKS                       R46 R45 K69 ["ReverificationBanner"]
      785 GETUPVAL                         R46 1
      786 GETTABLEKS                       R46 R46 K11 ["fflagManageCollaboratorsOutsideAgeBucketAlert"]
      788 JUMPIFNOT                        R46 ; [+56]
      789 MOVE                             R46 R19
      790 JUMPIFNOT                        R46 ; [+54]
      791 MOVE                             R46 R9
      792 JUMPIFNOT                        R46 ; [+52]
      793 GETUPVAL                         R46 10
      794 GETTABLEKS                       R46 R46 K56 ["createElement"]
      796 GETUPVAL                         R47 12
      797 DUPTABLE                         R48 K189 [{["LayoutOrder"], ["tag"] = "size-full-0 auto-y margin-top-small padding-x-large"}]
      798 NAMECALL                         R49 R30 K50 ["getNextOrder"]
      800 CALL                             R49 1 1
      801 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
      803 NEWTABLE                         R49 0 1
      805 GETUPVAL                         R50 10
      806 GETTABLEKS                       R50 R50 K56 ["createElement"]
      808 GETUPVAL                         R51 28
      809 DUPTABLE                         R52 K191 [{"severity", "title", "link", "onClose"}]
      810 GETUPVAL                         R53 19
      811 GETTABLEKS                       R53 R53 K192 ["Warning"]
      813 SETTABLEKS                       R53 R52 K145 ["severity"]
      815 LOADK                            R55 K193 ["FeedbackAlert"]
      816 LOADK                            R56 K194 ["OutsideAgeGroupWarning"]
      817 NAMECALL                         R53 R3 K32 ["getText"]
      819 CALL                             R53 3 1
      820 SETTABLEKS                       R53 R52 K146 ["title"]
      822 DUPTABLE                         R53 K195 [{"text", "onActivated"}]
      823 LOADK                            R56 K193 ["FeedbackAlert"]
      824 LOADK                            R57 K196 ["ViewDetails"]
      825 NAMECALL                         R54 R3 K32 ["getText"]
      827 CALL                             R54 3 1
      828 SETTABLEKS                       R54 R53 K153 ["text"]
      830 NEWCLOSURE                       R54 P3
      831 CAPTURE                          UPVAL U1
      832 CAPTURE                          VAL R0
      833 SETTABLEKS                       R54 R53 K107 ["onActivated"]
      835 SETTABLEKS                       R53 R52 K190 ["link"]
      837 NEWCLOSURE                       R53 P4
      838 CAPTURE                          VAL R0
      839 SETTABLEKS                       R53 R52 K148 ["onClose"]
      841 CALL                             R50 2 -1
      842 SETLIST                          R49 R50 -1 [1]
      844 CALL                             R46 3 1
      845 SETTABLEKS                       R46 R45 K70 ["OutsideAgeBucketBanner"]
      847 GETUPVAL                         R46 1
      848 GETTABLEKS                       R46 R46 K13 ["fflagManageCollaboratorsEditorBlockingBanner"]
      850 JUMPIFNOT                        R46 ; [+56]
      851 NOT                              R46 R19
      852 JUMPIFNOT                        R46 ; [+54]
      853 MOVE                             R46 R10
      854 JUMPIFNOT                        R46 ; [+52]
      855 GETUPVAL                         R46 10
      856 GETTABLEKS                       R46 R46 K56 ["createElement"]
      858 GETUPVAL                         R47 12
      859 DUPTABLE                         R48 K189 [{["LayoutOrder"], ["tag"] = "size-full-0 auto-y margin-top-small padding-x-large"}]
      860 NAMECALL                         R49 R30 K50 ["getNextOrder"]
      862 CALL                             R49 1 1
      863 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
      865 NEWTABLE                         R49 0 1
      867 GETUPVAL                         R50 10
      868 GETTABLEKS                       R50 R50 K56 ["createElement"]
      870 GETUPVAL                         R51 28
      871 DUPTABLE                         R52 K191 [{"severity", "title", "link", "onClose"}]
      872 GETUPVAL                         R53 19
      873 GETTABLEKS                       R53 R53 K192 ["Warning"]
      875 SETTABLEKS                       R53 R52 K145 ["severity"]
      877 LOADK                            R55 K193 ["FeedbackAlert"]
      878 LOADK                            R56 K197 ["EditorBlockingWarning"]
      879 NAMECALL                         R53 R3 K32 ["getText"]
      881 CALL                             R53 3 1
      882 SETTABLEKS                       R53 R52 K146 ["title"]
      884 DUPTABLE                         R53 K195 [{"text", "onActivated"}]
      885 LOADK                            R56 K193 ["FeedbackAlert"]
      886 LOADK                            R57 K196 ["ViewDetails"]
      887 NAMECALL                         R54 R3 K32 ["getText"]
      889 CALL                             R54 3 1
      890 SETTABLEKS                       R54 R53 K153 ["text"]
      892 NEWCLOSURE                       R54 P5
      893 CAPTURE                          UPVAL U1
      894 CAPTURE                          VAL R0
      895 SETTABLEKS                       R54 R53 K107 ["onActivated"]
      897 SETTABLEKS                       R53 R52 K190 ["link"]
      899 NEWCLOSURE                       R53 P6
      900 CAPTURE                          VAL R0
      901 SETTABLEKS                       R53 R52 K148 ["onClose"]
      903 CALL                             R50 2 -1
      904 SETLIST                          R49 R50 -1 [1]
      906 CALL                             R46 3 1
      907 SETTABLEKS                       R46 R45 K71 ["EditorBlockingBanner"]
      909 GETUPVAL                         R46 1
      910 GETTABLEKS                       R46 R46 K9 ["fflagManageCollaboratorsOwnerAgeVerificationBanner"]
      912 JUMPIFNOT                        R46 ; [+84]
      913 MOVE                             R46 R19
      914 JUMPIFNOT                        R46 ; [+82]
      915 MOVE                             R46 R8
      916 JUMPIFNOT                        R46 ; [+80]
      917 GETUPVAL                         R46 10
      918 GETTABLEKS                       R46 R46 K56 ["createElement"]
      920 GETUPVAL                         R47 12
      921 DUPTABLE                         R48 K189 [{["LayoutOrder"], ["tag"] = "size-full-0 auto-y margin-top-small padding-x-large"}]
      922 NAMECALL                         R49 R30 K50 ["getNextOrder"]
      924 CALL                             R49 1 1
      925 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
      927 NEWTABLE                         R49 0 1
      929 GETUPVAL                         R50 10
      930 GETTABLEKS                       R50 R50 K56 ["createElement"]
      932 GETUPVAL                         R51 28
      933 DUPTABLE                         R52 K199 [{"severity", "title", "subtitle", "link", "onClose"}]
      934 GETUPVAL                         R53 19
      935 GETTABLEKS                       R53 R53 K192 ["Warning"]
      937 SETTABLEKS                       R53 R52 K145 ["severity"]
      939 NAMECALL                         R54 R0 K200 ["isGroupGame"]
      941 CALL                             R54 1 1
      942 JUMPIFNOT                        R54 ; [+6]
      943 LOADK                            R55 K193 ["FeedbackAlert"]
      944 LOADK                            R56 K201 ["VerifyYourAge"]
      945 NAMECALL                         R53 R3 K32 ["getText"]
      947 CALL                             R53 3 1
      948 JUMP                             ; [+5]
      949 LOADK                            R55 K193 ["FeedbackAlert"]
      950 LOADK                            R56 K202 ["OwnerNotAgeVerifiedTitle"]
      951 NAMECALL                         R53 R3 K32 ["getText"]
      953 CALL                             R53 3 1
      954 SETTABLEKS                       R53 R52 K146 ["title"]
      956 NAMECALL                         R54 R0 K200 ["isGroupGame"]
      958 CALL                             R54 1 1
      959 JUMPIFNOT                        R54 ; [+6]
      960 LOADK                            R55 K193 ["FeedbackAlert"]
      961 LOADK                            R56 K203 ["OwnerNotAgeVerifiedSubtitle"]
      962 NAMECALL                         R53 R3 K32 ["getText"]
      964 CALL                             R53 3 1
      965 JUMP                             ; [+1]
      966 LOADNIL                          R53
      967 SETTABLEKS                       R53 R52 K198 ["subtitle"]
      969 DUPTABLE                         R53 K195 [{"text", "onActivated"}]
      970 LOADK                            R56 K51 ["UpsellBanner"]
      971 LOADK                            R57 K141 ["CTA"]
      972 NAMECALL                         R54 R3 K32 ["getText"]
      974 CALL                             R54 3 1
      975 SETTABLEKS                       R54 R53 K153 ["text"]
      977 DUPCLOSURE                       R54 K204 [PROTO_42]
      978 CAPTURE                          UPVAL U1
      979 CAPTURE                          UPVAL U7
      980 CAPTURE                          UPVAL U21
      981 CAPTURE                          UPVAL U22
      982 CAPTURE                          UPVAL U23
      983 CAPTURE                          UPVAL U24
      984 CAPTURE                          UPVAL U25
      985 SETTABLEKS                       R54 R53 K107 ["onActivated"]
      987 SETTABLEKS                       R53 R52 K190 ["link"]
      989 NEWCLOSURE                       R53 P8
      990 CAPTURE                          VAL R0
      991 SETTABLEKS                       R53 R52 K148 ["onClose"]
      993 CALL                             R50 2 -1
      994 SETLIST                          R49 R50 -1 [1]
      996 CALL                             R46 3 1
      997 SETTABLEKS                       R46 R45 K72 ["OwnerNotAgeVerifiedBanner"]
      999 GETUPVAL                         R46 1
     1000 GETTABLEKS                       R46 R46 K15 ["fflagManageCollaboratorsOwnerCountryBlocked"]
     1002 JUMPIFNOT                        R46 ; [+41]
     1003 MOVE                             R46 R19
     1004 JUMPIFNOT                        R46 ; [+39]
     1005 MOVE                             R46 R11
     1006 JUMPIFNOT                        R46 ; [+37]
     1007 GETUPVAL                         R46 10
     1008 GETTABLEKS                       R46 R46 K56 ["createElement"]
     1010 GETUPVAL                         R47 12
     1011 DUPTABLE                         R48 K189 [{["LayoutOrder"], ["tag"] = "size-full-0 auto-y margin-top-small padding-x-large"}]
     1012 NAMECALL                         R49 R30 K50 ["getNextOrder"]
     1014 CALL                             R49 1 1
     1015 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
     1017 NEWTABLE                         R49 0 1
     1019 GETUPVAL                         R50 10
     1020 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1022 GETUPVAL                         R51 28
     1023 DUPTABLE                         R52 K205 [{"severity", "title", "onClose"}]
     1024 GETUPVAL                         R53 19
     1025 GETTABLEKS                       R53 R53 K192 ["Warning"]
     1027 SETTABLEKS                       R53 R52 K145 ["severity"]
     1029 LOADK                            R55 K193 ["FeedbackAlert"]
     1030 LOADK                            R56 K206 ["OwnerCountryBlockedTitle"]
     1031 NAMECALL                         R53 R3 K32 ["getText"]
     1033 CALL                             R53 3 1
     1034 SETTABLEKS                       R53 R52 K146 ["title"]
     1036 NEWCLOSURE                       R53 P9
     1037 CAPTURE                          VAL R0
     1038 SETTABLEKS                       R53 R52 K148 ["onClose"]
     1040 CALL                             R50 2 -1
     1041 SETLIST                          R49 R50 -1 [1]
     1043 CALL                             R46 3 1
     1044 SETTABLEKS                       R46 R45 K73 ["OwnerCountryBlockedBanner"]
     1046 GETUPVAL                         R46 7
     1047 JUMPIFNOT                        R46 ; [+54]
     1048 NAMECALL                         R47 R0 K207 ["shouldShowAudienceTabs"]
     1050 CALL                             R47 1 1
     1051 NOT                              R46 R47
     1052 JUMPIFNOT                        R46 ; [+49]
     1053 GETUPVAL                         R47 4
     1054 CALL                             R47 0 1
     1055 JUMPIF                           R47 ; [+3]
     1056 GETUPVAL                         R47 0
     1057 NOT                              R46 R47
     1058 JUMPIFNOT                        R46 ; [+43]
     1059 NOT                              R46 R32
     1060 JUMPIFNOT                        R46 ; [+41]
     1061 GETUPVAL                         R46 8
     1062 GETTABLEKS                       R46 R46 K56 ["createElement"]
     1064 GETUPVAL                         R47 12
     1065 DUPTABLE                         R48 K209 [{["LayoutOrder"], ["Size"], ["tag"] = "auto-xy padding-top-medium"}]
     1066 NAMECALL                         R49 R30 K50 ["getNextOrder"]
     1068 CALL                             R49 1 1
     1069 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
     1071 GETIMPORT                        R49 K110 [UDim2.fromOffset]
     1073 LOADN                            R50 770
     1074 LOADN                            R51 10
     1075 CALL                             R49 2 1
     1076 SETTABLEKS                       R49 R48 K58 ["Size"]
     1078 DUPTABLE                         R49 K211 [{"CollaborationTitle"}]
     1079 GETUPVAL                         R50 29
     1080 JUMPIFNOT                        R50 ; [+18]
     1081 GETUPVAL                         R50 10
     1082 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1084 GETUPVAL                         R51 16
     1085 DUPTABLE                         R52 K213 [{["LayoutOrder"], ["tag"] = "auto-xy text-label-small text-align-x-left", ["Text"]}]
     1086 NAMECALL                         R53 R30 K50 ["getNextOrder"]
     1088 CALL                             R53 1 1
     1089 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
     1091 LOADK                            R55 K214 ["Subtitle"]
     1092 LOADK                            R56 K215 ["SearchCollaborators"]
     1093 NAMECALL                         R53 R3 K32 ["getText"]
     1095 CALL                             R53 3 1
     1096 SETTABLEKS                       R53 R52 K135 ["Text"]
     1098 CALL                             R50 2 1
     1099 SETTABLEKS                       R50 R49 K210 ["CollaborationTitle"]
     1101 CALL                             R46 3 1
     1102 SETTABLEKS                       R46 R45 K74 ["CollaborationSubtitleTitleView"]
     1104 GETUPVAL                         R46 7
     1105 JUMPIFNOT                        R46 ; [+211]
     1106 MOVE                             R46 R23
     1107 JUMPIFNOT                        R46 ; [+209]
     1108 GETUPVAL                         R46 8
     1109 GETTABLEKS                       R46 R46 K56 ["createElement"]
     1111 GETUPVAL                         R47 30
     1112 DUPTABLE                         R48 K219 [{["scroll"], ["layout"], ["tag"] = "col align-y-top fill gap-small size-full", ["LayoutOrder"]}]
     1113 DUPTABLE                         R49 K224 [{"scrollBarVisibility", "ScrollingDirection", "AutomaticCanvasSize", "CanvasSize"}]
     1114 GETUPVAL                         R50 31
     1115 GETTABLEKS                       R50 R50 K225 ["Always"]
     1117 SETTABLEKS                       R50 R49 K220 ["scrollBarVisibility"]
     1119 GETIMPORT                        R50 K227 [Enum.ScrollingDirection.Y]
     1121 SETTABLEKS                       R50 R49 K221 ["ScrollingDirection"]
     1123 GETIMPORT                        R50 K229 [Enum.AutomaticSize.Y]
     1125 SETTABLEKS                       R50 R49 K222 ["AutomaticCanvasSize"]
     1127 GETIMPORT                        R50 K101 [UDim2.new]
     1129 CALL                             R50 0 1
     1130 SETTABLEKS                       R50 R49 K223 ["CanvasSize"]
     1132 SETTABLEKS                       R49 R48 K216 ["scroll"]
     1134 DUPTABLE                         R49 K231 [{"HorizontalAlignment", "FillDirection", "SortOrder", "HorizontalFlex"}]
     1135 GETIMPORT                        R50 K233 [Enum.HorizontalAlignment.Left]
     1137 SETTABLEKS                       R50 R49 K86 ["HorizontalAlignment"]
     1139 GETIMPORT                        R50 K91 [Enum.FillDirection.Vertical]
     1141 SETTABLEKS                       R50 R49 K84 ["FillDirection"]
     1143 GETIMPORT                        R50 K93 [Enum.SortOrder.LayoutOrder]
     1145 SETTABLEKS                       R50 R49 K85 ["SortOrder"]
     1147 GETIMPORT                        R50 K236 [Enum.UIFlexAlignment.Fill]
     1149 SETTABLEKS                       R50 R49 K230 ["HorizontalFlex"]
     1151 SETTABLEKS                       R49 R48 K217 ["layout"]
     1153 NAMECALL                         R49 R30 K50 ["getNextOrder"]
     1155 CALL                             R49 1 1
     1156 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
     1158 DUPTABLE                         R49 K241 [{"AudienceTabs", "SearchBarWidget", "CollaboratorFilterWidget", "Frame", "CollaboratorsWidget"}]
     1159 NAMECALL                         R50 R0 K207 ["shouldShowAudienceTabs"]
     1161 CALL                             R50 1 1
     1162 JUMPIFNOT                        R50 ; [+27]
     1163 GETUPVAL                         R50 10
     1164 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1166 GETUPVAL                         R51 32
     1167 DUPTABLE                         R52 K245 [{"LayoutOrder", "ActiveTabId", "Tabs", "OnActivated"}]
     1168 NAMECALL                         R53 R31 K50 ["getNextOrder"]
     1170 CALL                             R53 1 1
     1171 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
     1173 GETTABLEKS                       R53 R0 K7 ["state"]
     1175 GETTABLEKS                       R53 R53 K246 ["ActiveAudienceTab"]
     1177 SETTABLEKS                       R53 R52 K242 ["ActiveTabId"]
     1179 MOVE                             R55 R3
     1180 NAMECALL                         R53 R0 K247 ["getAudienceTabs"]
     1182 CALL                             R53 2 1
     1183 SETTABLEKS                       R53 R52 K243 ["Tabs"]
     1185 GETTABLEKS                       R53 R0 K248 ["onAudienceTabActivated"]
     1187 SETTABLEKS                       R53 R52 K244 ["OnActivated"]
     1189 CALL                             R50 2 1
     1190 SETTABLEKS                       R50 R49 K237 ["AudienceTabs"]
     1192 MOVE                             R50 R34
     1193 JUMPIFNOT                        R50 ; [+52]
     1194 GETUPVAL                         R50 8
     1195 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1197 GETUPVAL                         R51 33
     1198 DUPTABLE                         R52 K255 [{["LayoutOrder"], ["Writable"] = True, ["IsGroupGame"], ["SearchDisabled"], ["ActiveTab"], ["HeaderText"], ["DefaultText"]}]
     1199 MOVE                             R53 R35
     1200 JUMPIF                           R53 ; [+3]
     1201 NAMECALL                         R53 R31 K50 ["getNextOrder"]
     1203 CALL                             R53 1 1
     1204 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
     1206 NAMECALL                         R53 R0 K200 ["isGroupGame"]
     1208 CALL                             R53 1 1
     1209 SETTABLEKS                       R53 R52 K250 ["IsGroupGame"]
     1211 SETTABLEKS                       R22 R52 K251 ["SearchDisabled"]
     1213 NAMECALL                         R54 R0 K207 ["shouldShowAudienceTabs"]
     1215 CALL                             R54 1 1
     1216 JUMPIFNOT                        R54 ; [+5]
     1217 GETTABLEKS                       R53 R0 K7 ["state"]
     1219 GETTABLEKS                       R53 R53 K246 ["ActiveAudienceTab"]
     1221 JUMP                             ; [+1]
     1222 LOADNIL                          R53
     1223 SETTABLEKS                       R53 R52 K252 ["ActiveTab"]
     1225 JUMPIFNOT                        R32 ; [+6]
     1226 LOADK                            R55 K214 ["Subtitle"]
     1227 LOADK                            R56 K256 ["Search"]
     1228 NAMECALL                         R53 R3 K32 ["getText"]
     1230 CALL                             R53 3 1
     1231 JUMP                             ; [+1]
     1232 LOADNIL                          R53
     1233 SETTABLEKS                       R53 R52 K253 ["HeaderText"]
     1235 JUMPIFNOT                        R32 ; [+6]
     1236 LOADK                            R55 K257 ["SearchBar"]
     1237 LOADK                            R56 K258 ["SearchUsers"]
     1238 NAMECALL                         R53 R3 K32 ["getText"]
     1240 CALL                             R53 3 1
     1241 JUMP                             ; [+1]
     1242 LOADNIL                          R53
     1243 SETTABLEKS                       R53 R52 K254 ["DefaultText"]
     1245 CALL                             R50 2 1
     1246 SETTABLEKS                       R50 R49 K238 ["SearchBarWidget"]
     1248 NAMECALL                         R51 R0 K207 ["shouldShowAudienceTabs"]
     1250 CALL                             R51 1 1
     1251 NOT                              R50 R51
     1252 JUMPIFNOT                        R50 ; [+13]
     1253 GETUPVAL                         R50 8
     1254 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1256 GETUPVAL                         R51 34
     1257 DUPTABLE                         R52 K259 [{"LayoutOrder"}]
     1258 MOVE                             R53 R36
     1259 JUMPIF                           R53 ; [+3]
     1260 NAMECALL                         R53 R31 K50 ["getNextOrder"]
     1262 CALL                             R53 1 1
     1263 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
     1265 CALL                             R50 2 1
     1266 SETTABLEKS                       R50 R49 K239 ["CollaboratorFilterWidget"]
     1268 NOT                              R50 R19
     1269 JUMPIFNOT                        R50 ; [+6]
     1270 GETUPVAL                         R50 8
     1271 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1273 LOADK                            R51 K57 ["Frame"]
     1274 DUPTABLE                         R52 K262 [{["BackgroundTransparency"] = 1}]
     1275 CALL                             R50 2 1
     1276 SETTABLEKS                       R50 R49 K57 ["Frame"]
     1278 GETUPVAL                         R50 8
     1279 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1281 GETUPVAL                         R51 35
     1282 DUPTABLE                         R52 K264 [{"LayoutOrder", "Writable", "IsGroupGame", "DisableEditPermission", "ActiveTab"}]
     1283 NAMECALL                         R53 R31 K50 ["getNextOrder"]
     1285 CALL                             R53 1 1
     1286 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
     1288 SETTABLEKS                       R19 R52 K249 ["Writable"]
     1290 GETUPVAL                         R54 36
     1291 JUMPIFNOT                        R54 ; [+4]
     1292 NAMECALL                         R53 R0 K200 ["isGroupGame"]
     1294 CALL                             R53 1 1
     1295 JUMP                             ; [+1]
     1296 LOADNIL                          R53
     1297 SETTABLEKS                       R53 R52 K250 ["IsGroupGame"]
     1299 SETTABLEKS                       R22 R52 K263 ["DisableEditPermission"]
     1301 NAMECALL                         R54 R0 K207 ["shouldShowAudienceTabs"]
     1303 CALL                             R54 1 1
     1304 JUMPIFNOT                        R54 ; [+5]
     1305 GETTABLEKS                       R53 R0 K7 ["state"]
     1307 GETTABLEKS                       R53 R53 K246 ["ActiveAudienceTab"]
     1309 JUMP                             ; [+1]
     1310 LOADNIL                          R53
     1311 SETTABLEKS                       R53 R52 K252 ["ActiveTab"]
     1313 CALL                             R50 2 1
     1314 SETTABLEKS                       R50 R49 K240 ["CollaboratorsWidget"]
     1316 CALL                             R46 3 1
     1317 SETTABLEKS                       R46 R45 K75 ["ScrollingFrameNew"]
     1319 GETUPVAL                         R47 7
     1320 NOT                              R46 R47
     1321 JUMPIFNOT                        R46 ; [+204]
     1322 MOVE                             R46 R23
     1323 JUMPIFNOT                        R46 ; [+202]
     1324 GETUPVAL                         R46 8
     1325 GETTABLEKS                       R46 R46 K56 ["createElement"]
     1327 GETUPVAL                         R47 37
     1328 DUPTABLE                         R48 K266 [{"LayoutOrder", "Size", "Layout", "AutomaticCanvasSize", "Spacing"}]
     1329 NAMECALL                         R49 R30 K50 ["getNextOrder"]
     1331 CALL                             R49 1 1
     1332 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
     1334 GETIMPORT                        R49 K101 [UDim2.new]
     1336 LOADN                            R50 1
     1337 LOADN                            R51 0
     1338 LOADN                            R52 1
     1339 MINUS                            R53 R29
     1340 CALL                             R49 4 1
     1341 SETTABLEKS                       R49 R48 K58 ["Size"]
     1343 GETIMPORT                        R49 K91 [Enum.FillDirection.Vertical]
     1345 SETTABLEKS                       R49 R48 K65 ["Layout"]
     1347 GETIMPORT                        R49 K229 [Enum.AutomaticSize.Y]
     1349 SETTABLEKS                       R49 R48 K222 ["AutomaticCanvasSize"]
     1351 GETIMPORT                        R49 K97 [UDim.new]
     1353 LOADN                            R50 0
     1354 JUMPIFNOT                        R19 ; [+5]
     1355 GETTABLEKS                       R51 R2 K267 ["scrollingFrame"]
     1357 GETTABLEKS                       R51 R51 K268 ["yPadding"]
     1359 JUMP                             ; [+4]
     1360 GETTABLEKS                       R51 R2 K267 ["scrollingFrame"]
     1362 GETTABLEKS                       R51 R51 K269 ["yPaddingNonOwner"]
     1364 CALL                             R49 2 1
     1365 SETTABLEKS                       R49 R48 K265 ["Spacing"]
     1367 DUPTABLE                         R49 K241 [{"AudienceTabs", "SearchBarWidget", "CollaboratorFilterWidget", "Frame", "CollaboratorsWidget"}]
     1368 NAMECALL                         R50 R0 K207 ["shouldShowAudienceTabs"]
     1370 CALL                             R50 1 1
     1371 JUMPIFNOT                        R50 ; [+27]
     1372 GETUPVAL                         R50 10
     1373 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1375 GETUPVAL                         R51 32
     1376 DUPTABLE                         R52 K245 [{"LayoutOrder", "ActiveTabId", "Tabs", "OnActivated"}]
     1377 NAMECALL                         R53 R31 K50 ["getNextOrder"]
     1379 CALL                             R53 1 1
     1380 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
     1382 GETTABLEKS                       R53 R0 K7 ["state"]
     1384 GETTABLEKS                       R53 R53 K246 ["ActiveAudienceTab"]
     1386 SETTABLEKS                       R53 R52 K242 ["ActiveTabId"]
     1388 MOVE                             R55 R3
     1389 NAMECALL                         R53 R0 K247 ["getAudienceTabs"]
     1391 CALL                             R53 2 1
     1392 SETTABLEKS                       R53 R52 K243 ["Tabs"]
     1394 GETTABLEKS                       R53 R0 K248 ["onAudienceTabActivated"]
     1396 SETTABLEKS                       R53 R52 K244 ["OnActivated"]
     1398 CALL                             R50 2 1
     1399 SETTABLEKS                       R50 R49 K237 ["AudienceTabs"]
     1401 MOVE                             R50 R34
     1402 JUMPIFNOT                        R50 ; [+52]
     1403 GETUPVAL                         R50 8
     1404 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1406 GETUPVAL                         R51 33
     1407 DUPTABLE                         R52 K255 [{["LayoutOrder"], ["Writable"] = True, ["IsGroupGame"], ["SearchDisabled"], ["ActiveTab"], ["HeaderText"], ["DefaultText"]}]
     1408 MOVE                             R53 R35
     1409 JUMPIF                           R53 ; [+3]
     1410 NAMECALL                         R53 R31 K50 ["getNextOrder"]
     1412 CALL                             R53 1 1
     1413 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
     1415 NAMECALL                         R53 R0 K200 ["isGroupGame"]
     1417 CALL                             R53 1 1
     1418 SETTABLEKS                       R53 R52 K250 ["IsGroupGame"]
     1420 SETTABLEKS                       R22 R52 K251 ["SearchDisabled"]
     1422 NAMECALL                         R54 R0 K207 ["shouldShowAudienceTabs"]
     1424 CALL                             R54 1 1
     1425 JUMPIFNOT                        R54 ; [+5]
     1426 GETTABLEKS                       R53 R0 K7 ["state"]
     1428 GETTABLEKS                       R53 R53 K246 ["ActiveAudienceTab"]
     1430 JUMP                             ; [+1]
     1431 LOADNIL                          R53
     1432 SETTABLEKS                       R53 R52 K252 ["ActiveTab"]
     1434 JUMPIFNOT                        R32 ; [+6]
     1435 LOADK                            R55 K214 ["Subtitle"]
     1436 LOADK                            R56 K256 ["Search"]
     1437 NAMECALL                         R53 R3 K32 ["getText"]
     1439 CALL                             R53 3 1
     1440 JUMP                             ; [+1]
     1441 LOADNIL                          R53
     1442 SETTABLEKS                       R53 R52 K253 ["HeaderText"]
     1444 JUMPIFNOT                        R32 ; [+6]
     1445 LOADK                            R55 K257 ["SearchBar"]
     1446 LOADK                            R56 K258 ["SearchUsers"]
     1447 NAMECALL                         R53 R3 K32 ["getText"]
     1449 CALL                             R53 3 1
     1450 JUMP                             ; [+1]
     1451 LOADNIL                          R53
     1452 SETTABLEKS                       R53 R52 K254 ["DefaultText"]
     1454 CALL                             R50 2 1
     1455 SETTABLEKS                       R50 R49 K238 ["SearchBarWidget"]
     1457 NAMECALL                         R51 R0 K207 ["shouldShowAudienceTabs"]
     1459 CALL                             R51 1 1
     1460 NOT                              R50 R51
     1461 JUMPIFNOT                        R50 ; [+13]
     1462 GETUPVAL                         R50 8
     1463 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1465 GETUPVAL                         R51 34
     1466 DUPTABLE                         R52 K259 [{"LayoutOrder"}]
     1467 MOVE                             R53 R36
     1468 JUMPIF                           R53 ; [+3]
     1469 NAMECALL                         R53 R31 K50 ["getNextOrder"]
     1471 CALL                             R53 1 1
     1472 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
     1474 CALL                             R50 2 1
     1475 SETTABLEKS                       R50 R49 K239 ["CollaboratorFilterWidget"]
     1477 NOT                              R50 R19
     1478 JUMPIFNOT                        R50 ; [+6]
     1479 GETUPVAL                         R50 8
     1480 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1482 LOADK                            R51 K57 ["Frame"]
     1483 DUPTABLE                         R52 K262 [{["BackgroundTransparency"] = 1}]
     1484 CALL                             R50 2 1
     1485 SETTABLEKS                       R50 R49 K57 ["Frame"]
     1487 GETUPVAL                         R50 8
     1488 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1490 GETUPVAL                         R51 35
     1491 DUPTABLE                         R52 K264 [{"LayoutOrder", "Writable", "IsGroupGame", "DisableEditPermission", "ActiveTab"}]
     1492 NAMECALL                         R53 R31 K50 ["getNextOrder"]
     1494 CALL                             R53 1 1
     1495 SETTABLEKS                       R53 R52 K92 ["LayoutOrder"]
     1497 SETTABLEKS                       R19 R52 K249 ["Writable"]
     1499 GETUPVAL                         R54 36
     1500 JUMPIFNOT                        R54 ; [+4]
     1501 NAMECALL                         R53 R0 K200 ["isGroupGame"]
     1503 CALL                             R53 1 1
     1504 JUMP                             ; [+1]
     1505 LOADNIL                          R53
     1506 SETTABLEKS                       R53 R52 K250 ["IsGroupGame"]
     1508 SETTABLEKS                       R22 R52 K263 ["DisableEditPermission"]
     1510 NAMECALL                         R54 R0 K207 ["shouldShowAudienceTabs"]
     1512 CALL                             R54 1 1
     1513 JUMPIFNOT                        R54 ; [+5]
     1514 GETTABLEKS                       R53 R0 K7 ["state"]
     1516 GETTABLEKS                       R53 R53 K246 ["ActiveAudienceTab"]
     1518 JUMP                             ; [+1]
     1519 LOADNIL                          R53
     1520 SETTABLEKS                       R53 R52 K252 ["ActiveTab"]
     1522 CALL                             R50 2 1
     1523 SETTABLEKS                       R50 R49 K240 ["CollaboratorsWidget"]
     1525 CALL                             R46 3 1
     1526 SETTABLEKS                       R46 R45 K76 ["ScrollingFrame"]
     1528 JUMPIFNOT                        R25 ; [+73]
     1529 GETUPVAL                         R46 8
     1530 GETTABLEKS                       R46 R46 K56 ["createElement"]
     1532 LOADK                            R47 K57 ["Frame"]
     1533 DUPTABLE                         R48 K271 [{["BackgroundTransparency"] = 1, ["BackgroundColor3"], ["LayoutOrder"], ["Size"], ["BorderSizePixel"] = 0}]
     1534 GETTABLEKS                       R49 R2 K64 ["backgroundColor"]
     1536 SETTABLEKS                       R49 R48 K59 ["BackgroundColor3"]
     1538 NAMECALL                         R49 R30 K50 ["getNextOrder"]
     1540 CALL                             R49 1 1
     1541 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
     1543 GETIMPORT                        R49 K101 [UDim2.new]
     1545 LOADN                            R50 1
     1546 LOADN                            R51 0
     1547 LOADN                            R52 0
     1548 GETTABLEKS                       R53 R2 K43 ["saveMessage"]
     1550 GETTABLEKS                       R53 R53 K44 ["boxHeight"]
     1552 CALL                             R49 4 1
     1553 SETTABLEKS                       R49 R48 K58 ["Size"]
     1555 DUPTABLE                         R49 K272 [{"Text"}]
     1556 GETUPVAL                         R50 8
     1557 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1559 LOADK                            R51 K273 ["TextLabel"]
     1560 GETUPVAL                         R52 38
     1561 GETTABLEKS                       R52 R52 K274 ["Dictionary"]
     1563 GETTABLEKS                       R52 R52 K275 ["join"]
     1565 GETTABLEKS                       R53 R2 K43 ["saveMessage"]
     1567 GETTABLEKS                       R53 R53 K276 ["textStyle"]
     1569 DUPTABLE                         R54 K281 [{["AnchorPoint"], ["Position"], ["Text"], ["TextXAlignment"], ["BorderSizePixel"] = 0, ["TextWrapped"] = True, ["Size"], ["BackgroundTransparency"] = 1}]
     1570 GETIMPORT                        R55 K283 [Vector2.new]
     1572 LOADN                            R56 0
     1573 LOADK                            R57 K284 [0.5]
     1574 CALL                             R55 2 1
     1575 SETTABLEKS                       R55 R54 K277 ["AnchorPoint"]
     1577 GETTABLEKS                       R55 R2 K43 ["saveMessage"]
     1579 GETTABLEKS                       R55 R55 K285 ["InnerTextPosition"]
     1581 SETTABLEKS                       R55 R54 K278 ["Position"]
     1583 SETTABLEKS                       R27 R54 K135 ["Text"]
     1585 GETIMPORT                        R55 K286 [Enum.TextXAlignment.Left]
     1587 SETTABLEKS                       R55 R54 K279 ["TextXAlignment"]
     1589 GETIMPORT                        R55 K63 [UDim2.fromScale]
     1591 LOADK                            R56 K287 [0.55]
     1592 LOADN                            R57 1
     1593 CALL                             R55 2 1
     1594 SETTABLEKS                       R55 R54 K58 ["Size"]
     1596 CALL                             R52 2 -1
     1597 CALL                             R50 -1 1
     1598 SETTABLEKS                       R50 R49 K135 ["Text"]
     1600 CALL                             R46 3 1
     1601 JUMP                             ; [+1]
     1602 LOADNIL                          R46
     1603 SETTABLEKS                       R46 R45 K77 ["TextFrame"]
     1605 GETUPVAL                         R46 0
     1606 JUMPIFNOT                        R46 ; [+15]
     1607 GETTABLEKS                       R46 R0 K7 ["state"]
     1609 GETTABLEKS                       R46 R46 K288 ["upsellDialogEnabled"]
     1611 JUMPIFNOT                        R46 ; [+10]
     1612 GETUPVAL                         R46 10
     1613 GETTABLEKS                       R46 R46 K56 ["createElement"]
     1615 GETUPVAL                         R47 39
     1616 DUPTABLE                         R48 K289 [{"onClose"}]
     1617 NEWCLOSURE                       R49 P10
     1618 CAPTURE                          VAL R0
     1619 SETTABLEKS                       R49 R48 K148 ["onClose"]
     1621 CALL                             R46 2 1
     1622 SETTABLEKS                       R46 R45 K78 ["upsellDialog"]
     1624 MOVE                             R46 R23
     1625 JUMPIFNOT                        R46 ; [+74]
     1626 GETUPVAL                         R46 8
     1627 GETTABLEKS                       R46 R46 K56 ["createElement"]
     1629 GETUPVAL                         R47 9
     1630 DUPTABLE                         R48 K100 [{"LayoutOrder", "Size"}]
     1631 NAMECALL                         R49 R30 K50 ["getNextOrder"]
     1633 CALL                             R49 1 1
     1634 SETTABLEKS                       R49 R48 K92 ["LayoutOrder"]
     1636 GETIMPORT                        R49 K101 [UDim2.new]
     1638 LOADN                            R50 1
     1639 LOADN                            R51 0
     1640 LOADN                            R52 0
     1641 GETTABLEKS                       R53 R2 K42 ["footer"]
     1643 GETTABLEKS                       R53 R53 K41 ["height"]
     1645 CALL                             R49 4 1
     1646 SETTABLEKS                       R49 R48 K58 ["Size"]
     1648 DUPTABLE                         R49 K291 [{"Footer"}]
     1649 GETUPVAL                         R50 8
     1650 GETTABLEKS                       R50 R50 K56 ["createElement"]
     1652 GETUPVAL                         R51 40
     1653 DUPTABLE                         R52 K297 [{"IsTeamCreateEnabled", "OnSavePressed", "OnCancelPressed", "OnViewAllPermissionsPressed", "FetchGameLink", "ActiveTab"}]
     1654 SETTABLEKS                       R24 R52 K292 ["IsTeamCreateEnabled"]
     1656 NEWCLOSURE                       R53 P11
     1657 CAPTURE                          VAL R0
     1658 SETTABLEKS                       R53 R52 K293 ["OnSavePressed"]
     1660 NEWCLOSURE                       R53 P12
     1661 CAPTURE                          VAL R0
     1662 SETTABLEKS                       R53 R52 K294 ["OnCancelPressed"]
     1664 GETUPVAL                         R54 1
     1665 GETTABLEKS                       R54 R54 K298 ["fflagViewAllPermissionsInCreatorHub"]
     1667 JUMPIFNOT                        R54 ; [+7]
     1668 NAMECALL                         R54 R0 K200 ["isGroupGame"]
     1670 CALL                             R54 1 1
     1671 JUMPIFNOT                        R54 ; [+3]
     1672 NEWCLOSURE                       R53 P13
     1673 CAPTURE                          VAL R0
     1674 JUMP                             ; [+1]
     1675 LOADNIL                          R53
     1676 SETTABLEKS                       R53 R52 K295 ["OnViewAllPermissionsPressed"]
     1678 GETTABLEKS                       R53 R0 K0 ["props"]
     1680 GETTABLEKS                       R53 R53 K296 ["FetchGameLink"]
     1682 SETTABLEKS                       R53 R52 K296 ["FetchGameLink"]
     1684 NAMECALL                         R54 R0 K207 ["shouldShowAudienceTabs"]
     1686 CALL                             R54 1 1
     1687 JUMPIFNOT                        R54 ; [+5]
     1688 GETTABLEKS                       R53 R0 K7 ["state"]
     1690 GETTABLEKS                       R53 R53 K246 ["ActiveAudienceTab"]
     1692 JUMP                             ; [+1]
     1693 LOADNIL                          R53
     1694 SETTABLEKS                       R53 R52 K252 ["ActiveTab"]
     1696 CALL                             R50 2 1
     1697 SETTABLEKS                       R50 R49 K290 ["Footer"]
     1699 CALL                             R46 3 1
     1700 SETTABLEKS                       R46 R45 K79 ["FooterContent"]
     1702 NOT                              R46 R16
     1703 JUMPIFNOT                        R46 ; [+22]
     1704 NOT                              R46 R17
     1705 JUMPIFNOT                        R46 ; [+20]
     1706 GETUPVAL                         R46 8
     1707 GETTABLEKS                       R46 R46 K56 ["createElement"]
     1709 GETUPVAL                         R47 41
     1710 DUPTABLE                         R48 K299 [{"AnchorPoint", "Position"}]
     1711 GETIMPORT                        R49 K283 [Vector2.new]
     1713 LOADK                            R50 K284 [0.5]
     1714 LOADK                            R51 K284 [0.5]
     1715 CALL                             R49 2 1
     1716 SETTABLEKS                       R49 R48 K277 ["AnchorPoint"]
     1718 GETIMPORT                        R49 K63 [UDim2.fromScale]
     1720 LOADK                            R50 K284 [0.5]
     1721 LOADK                            R51 K284 [0.5]
     1722 CALL                             R49 2 1
     1723 SETTABLEKS                       R49 R48 K278 ["Position"]
     1725 CALL                             R46 2 1
     1726 SETTABLEKS                       R46 R45 K80 ["LoadingIndicator"]
     1728 MOVE                             R46 R17
     1729 JUMPIFNOT                        R46 ; [+46]
     1730 GETUPVAL                         R46 8
     1731 GETTABLEKS                       R46 R46 K56 ["createElement"]
     1733 LOADK                            R47 K273 ["TextLabel"]
     1734 DUPTABLE                         R48 K303 [{"Text", "AnchorPoint", "Position", "TextColor3", "TextSize", "Font"}]
     1735 SETTABLEKS                       R18 R48 K135 ["Text"]
     1737 GETIMPORT                        R49 K283 [Vector2.new]
     1739 LOADK                            R50 K284 [0.5]
     1740 LOADK                            R51 K284 [0.5]
     1741 CALL                             R49 2 1
     1742 SETTABLEKS                       R49 R48 K277 ["AnchorPoint"]
     1744 GETIMPORT                        R49 K63 [UDim2.fromScale]
     1746 LOADK                            R50 K284 [0.5]
     1747 LOADK                            R51 K304 [0.25]
     1748 CALL                             R49 2 1
     1749 SETTABLEKS                       R49 R48 K278 ["Position"]
     1751 GETTABLEKS                       R49 R2 K305 ["fontStyle"]
     1753 GETTABLEKS                       R49 R49 K306 ["Normal"]
     1755 GETTABLEKS                       R49 R49 K300 ["TextColor3"]
     1757 SETTABLEKS                       R49 R48 K300 ["TextColor3"]
     1759 GETTABLEKS                       R49 R2 K305 ["fontStyle"]
     1761 GETTABLEKS                       R49 R49 K306 ["Normal"]
     1763 GETTABLEKS                       R49 R49 K301 ["TextSize"]
     1765 SETTABLEKS                       R49 R48 K301 ["TextSize"]
     1767 GETTABLEKS                       R49 R2 K305 ["fontStyle"]
     1769 GETTABLEKS                       R49 R49 K306 ["Normal"]
     1771 GETTABLEKS                       R49 R49 K302 ["Font"]
     1773 SETTABLEKS                       R49 R48 K302 ["Font"]
     1775 CALL                             R46 2 1
     1776 SETTABLEKS                       R46 R45 K81 ["FailureText"]
     1778 CALL                             R42 3 -1
     1779 RETURN                           R42 -1

PROTO_50:
        0 DUPTABLE                         R2 K15 [{"LoadState", "SaveState", "OwnerId", "OwnerType", "GroupOwnerUserId", "HasCollaborators", "HasCurrentEditCollaborators", "HasOutsideAgeBucketEditCollaborators", "HasCurrentUserBlockingCollaborators", "OwnerIsNotAgeVerified", "OwnerIsCountryBlocked", "GroupRolePermissions", "Is17PlusGame", "SelectedPill", "CanManageEarlyTesters"}]
        1 GETTABLEKS                       R3 R0 K0 ["LoadState"]
        3 GETTABLEKS                       R3 R3 K16 ["CurrentLoadState"]
        5 JUMPIF                           R3 ; [+3]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K17 ["Unloaded"]
        9 SETTABLEKS                       R3 R2 K0 ["LoadState"]
       11 GETTABLEKS                       R3 R0 K1 ["SaveState"]
       13 GETTABLEKS                       R3 R3 K18 ["CurrentSaveState"]
       15 JUMPIF                           R3 ; [+3]
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K19 ["Unsaved"]
       19 SETTABLEKS                       R3 R2 K1 ["SaveState"]
       21 GETTABLEKS                       R3 R0 K20 ["GameOwnerMetadata"]
       23 GETTABLEKS                       R3 R3 K21 ["creatorId"]
       25 SETTABLEKS                       R3 R2 K2 ["OwnerId"]
       27 GETTABLEKS                       R3 R0 K20 ["GameOwnerMetadata"]
       29 GETTABLEKS                       R3 R3 K22 ["creatorType"]
       31 SETTABLEKS                       R3 R2 K3 ["OwnerType"]
       33 GETTABLEKS                       R3 R0 K20 ["GameOwnerMetadata"]
       35 GETTABLEKS                       R3 R3 K23 ["groupOwnerId"]
       37 SETTABLEKS                       R3 R2 K4 ["GroupOwnerUserId"]
       39 GETUPVAL                         R3 2
       40 MOVE                             R4 R0
       41 CALL                             R3 1 1
       42 SETTABLEKS                       R3 R2 K5 ["HasCollaborators"]
       44 GETUPVAL                         R3 3
       45 MOVE                             R4 R0
       46 CALL                             R3 1 1
       47 SETTABLEKS                       R3 R2 K6 ["HasCurrentEditCollaborators"]
       49 GETUPVAL                         R4 4
       50 GETTABLEKS                       R4 R4 K24 ["fflagManageCollaboratorsOutsideAgeBucketAlert"]
       52 JUMPIFNOT                        R4 ; [+4]
       53 GETUPVAL                         R3 5
       54 MOVE                             R4 R0
       55 CALL                             R3 1 1
       56 JUMP                             ; [+1]
       57 LOADNIL                          R3
       58 SETTABLEKS                       R3 R2 K7 ["HasOutsideAgeBucketEditCollaborators"]
       60 GETUPVAL                         R4 4
       61 GETTABLEKS                       R4 R4 K25 ["fflagManageCollaboratorsEditorBlockingBanner"]
       63 JUMPIFNOT                        R4 ; [+4]
       64 GETUPVAL                         R3 6
       65 MOVE                             R4 R0
       66 CALL                             R3 1 1
       67 JUMP                             ; [+1]
       68 LOADNIL                          R3
       69 SETTABLEKS                       R3 R2 K8 ["HasCurrentUserBlockingCollaborators"]
       71 GETUPVAL                         R4 4
       72 GETTABLEKS                       R4 R4 K26 ["fflagManageCollaboratorsOwnerAgeVerificationBanner"]
       74 JUMPIFNOT                        R4 ; [+4]
       75 GETUPVAL                         R3 7
       76 MOVE                             R4 R0
       77 CALL                             R3 1 1
       78 JUMP                             ; [+1]
       79 LOADNIL                          R3
       80 SETTABLEKS                       R3 R2 K9 ["OwnerIsNotAgeVerified"]
       82 GETUPVAL                         R4 4
       83 GETTABLEKS                       R4 R4 K27 ["fflagManageCollaboratorsOwnerCountryBlocked"]
       85 JUMPIFNOT                        R4 ; [+4]
       86 GETUPVAL                         R3 8
       87 MOVE                             R4 R0
       88 CALL                             R3 1 1
       89 JUMP                             ; [+1]
       90 LOADNIL                          R3
       91 SETTABLEKS                       R3 R2 K10 ["OwnerIsCountryBlocked"]
       93 GETTABLEKS                       R3 R0 K11 ["GroupRolePermissions"]
       95 GETTABLEKS                       R3 R3 K28 ["PermissionsByRole"]
       97 SETTABLEKS                       R3 R2 K11 ["GroupRolePermissions"]
       99 GETUPVAL                         R4 9
      100 JUMPIFNOT                        R4 ; [+4]
      101 GETUPVAL                         R3 10
      102 MOVE                             R4 R0
      103 CALL                             R3 1 1
      104 JUMP                             ; [+1]
      105 LOADNIL                          R3
      106 SETTABLEKS                       R3 R2 K12 ["Is17PlusGame"]
      108 GETUPVAL                         R3 11
      109 MOVE                             R4 R0
      110 CALL                             R3 1 1
      111 SETTABLEKS                       R3 R2 K13 ["SelectedPill"]
      113 GETUPVAL                         R3 12
      114 MOVE                             R4 R0
      115 CALL                             R3 1 1
      116 SETTABLEKS                       R3 R2 K14 ["CanManageEarlyTesters"]
      118 RETURN                           R2 1

PROTO_51:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NAMECALL                         R1 R1 K0 ["LoadPermissions"]
        4 CALL                             R1 1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_52:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R1 -1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_53:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R1 -1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_54:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 0
        5 RETURN                           R0 0

PROTO_55:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R1 -1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_56:
        0 DUPTABLE                         R1 K5 [{"LoadPermissions", "SavePermissions", "SendAllSearchItemLogs", "LogEarlyTestersTabOpened", "PrefetchLikelyCollaborators"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["LoadPermissions"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["SavePermissions"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 SETTABLEKS                       R2 R1 K2 ["SendAllSearchItemLogs"]
       16 NEWCLOSURE                       R2 P3
       17 CAPTURE                          VAL R0
       18 CAPTURE                          UPVAL U3
       19 CAPTURE                          UPVAL U4
       20 SETTABLEKS                       R2 R1 K3 ["LogEarlyTestersTabOpened"]
       22 GETUPVAL                         R3 5
       23 JUMPIFNOT                        R3 ; [+4]
       24 NEWCLOSURE                       R2 P4
       25 CAPTURE                          VAL R0
       26 CAPTURE                          UPVAL U6
       27 JUMP                             ; [+1]
       28 LOADNIL                          R2
       29 SETTABLEKS                       R2 R1 K4 ["PrefetchLikelyCollaborators"]
       31 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["COLLAB2850_FixMcTooltips"]
        4 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["Collab9031_ManageCollaboratorsEarlyFoundationMigration1"]
       10 NAMECALL                         R1 R1 K3 ["GetFastFlag"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["StudioPublishService"]
       16 NAMECALL                         R2 R2 K6 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K1 [game]
       21 LOADK                            R5 K7 ["StudioService"]
       22 NAMECALL                         R3 R3 K6 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K1 [game]
       27 LOADK                            R6 K8 ["BrowserService"]
       28 NAMECALL                         R4 R4 K6 ["GetService"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K1 [game]
       33 LOADK                            R7 K9 ["StartAuthorizationLink"]
       34 LOADK                            R8 K10 ["https://www.roblox.com/my/account?creatorCollaboration"]
       35 NAMECALL                         R5 R5 K11 ["DefineFastString"]
       37 CALL                             R5 3 1
       38 GETIMPORT                        R6 K13 [script]
       40 GETTABLEKS                       R6 R6 K14 ["Parent"]
       42 GETTABLEKS                       R6 R6 K14 ["Parent"]
       44 GETTABLEKS                       R6 R6 K14 ["Parent"]
       46 GETIMPORT                        R7 K16 [require]
       48 GETTABLEKS                       R8 R6 K17 ["Packages"]
       50 GETTABLEKS                       R8 R8 K18 ["Roact"]
       52 CALL                             R7 1 1
       53 GETIMPORT                        R8 K16 [require]
       55 GETTABLEKS                       R9 R6 K17 ["Packages"]
       57 GETTABLEKS                       R9 R9 K19 ["RoactRodux"]
       59 CALL                             R8 1 1
       60 GETIMPORT                        R9 K16 [require]
       62 GETTABLEKS                       R10 R6 K17 ["Packages"]
       64 GETTABLEKS                       R10 R10 K20 ["Cryo"]
       66 CALL                             R9 1 1
       67 GETIMPORT                        R10 K16 [require]
       69 GETTABLEKS                       R11 R6 K21 ["Bin"]
       71 GETTABLEKS                       R11 R11 K22 ["defineLuaFlags"]
       73 CALL                             R10 1 1
       74 GETIMPORT                        R11 K16 [require]
       76 GETTABLEKS                       R12 R6 K17 ["Packages"]
       78 GETTABLEKS                       R12 R12 K23 ["Framework"]
       80 CALL                             R11 1 1
       81 GETTABLEKS                       R12 R11 K24 ["ContextServices"]
       83 GETTABLEKS                       R13 R12 K25 ["withContext"]
       85 GETTABLEKS                       R14 R11 K26 ["Style"]
       87 GETTABLEKS                       R14 R14 K27 ["Stylizer"]
       89 GETTABLEKS                       R15 R12 K28 ["Localization"]
       91 GETTABLEKS                       R16 R11 K29 ["UI"]
       93 GETTABLEKS                       R17 R16 K30 ["ScrollingFrame"]
       95 GETTABLEKS                       R18 R16 K31 ["Container"]
       97 GETTABLEKS                       R19 R16 K32 ["LoadingIndicator"]
       99 GETTABLEKS                       R20 R16 K33 ["StyledDialog"]
      101 GETIMPORT                        R21 K16 [require]
      103 GETTABLEKS                       R22 R6 K17 ["Packages"]
      105 GETTABLEKS                       R22 R22 K34 ["Foundation"]
      107 CALL                             R21 1 1
      108 GETTABLEKS                       R22 R21 K35 ["Text"]
      110 GETTABLEKS                       R23 R21 K36 ["ScrollView"]
      112 GETTABLEKS                       R24 R21 K37 ["Enums"]
      114 GETTABLEKS                       R24 R24 K38 ["ScrollBarVisibility"]
      116 GETTABLEKS                       R25 R21 K37 ["Enums"]
      118 GETTABLEKS                       R26 R21 K39 ["Icon"]
      120 GETTABLEKS                       R27 R21 K40 ["IconButton"]
      122 GETTABLEKS                       R28 R21 K37 ["Enums"]
      124 GETTABLEKS                       R28 R28 K41 ["IconVariant"]
      126 GETTABLEKS                       R29 R21 K42 ["SystemBanner"]
      128 GETTABLEKS                       R30 R21 K43 ["FeedbackAlert"]
      130 GETTABLEKS                       R31 R21 K37 ["Enums"]
      132 GETTABLEKS                       R31 R31 K44 ["AlertVariant"]
      134 GETTABLEKS                       R32 R21 K37 ["Enums"]
      136 GETTABLEKS                       R32 R32 K45 ["AlertSeverity"]
      138 GETTABLEKS                       R33 R21 K37 ["Enums"]
      140 GETTABLEKS                       R33 R33 K46 ["ButtonVariant"]
      142 GETIMPORT                        R34 K16 [require]
      144 GETTABLEKS                       R35 R6 K47 ["Src"]
      146 GETTABLEKS                       R35 R35 K48 ["Util"]
      148 GETTABLEKS                       R35 R35 K49 ["ShowDialog"]
      150 CALL                             R34 1 1
      151 GETIMPORT                        R35 K16 [require]
      153 GETTABLEKS                       R36 R6 K17 ["Packages"]
      155 GETTABLEKS                       R36 R36 K50 ["StudioFoundation"]
      157 CALL                             R35 1 1
      158 GETTABLEKS                       R36 R35 K51 ["Components"]
      160 GETTABLEKS                       R36 R36 K52 ["ConfirmDialog"]
      162 GETIMPORT                        R37 K16 [require]
      164 GETTABLEKS                       R38 R6 K47 ["Src"]
      166 GETTABLEKS                       R38 R38 K53 ["Flags"]
      168 GETTABLEKS                       R38 R38 K54 ["getFFlagManageCollaboratorsMigrateStyledDialog"]
      170 CALL                             R37 1 1
      171 CALL                             R37 0 1
      172 GETIMPORT                        R38 K16 [require]
      174 GETTABLEKS                       R39 R6 K47 ["Src"]
      176 GETTABLEKS                       R39 R39 K51 ["Components"]
      178 GETTABLEKS                       R39 R39 K55 ["CollaboratorsWidget"]
      180 CALL                             R38 1 1
      181 GETIMPORT                        R39 K16 [require]
      183 GETTABLEKS                       R40 R6 K47 ["Src"]
      185 GETTABLEKS                       R40 R40 K51 ["Components"]
      187 GETTABLEKS                       R40 R40 K56 ["CollaboratorSearchWidget"]
      189 CALL                             R39 1 1
      190 GETIMPORT                        R40 K16 [require]
      192 GETTABLEKS                       R41 R6 K47 ["Src"]
      194 GETTABLEKS                       R41 R41 K51 ["Components"]
      196 GETTABLEKS                       R41 R41 K57 ["CollaboratorFilterWidget"]
      198 CALL                             R40 1 1
      199 GETIMPORT                        R41 K16 [require]
      201 GETTABLEKS                       R42 R6 K47 ["Src"]
      203 GETTABLEKS                       R42 R42 K51 ["Components"]
      205 GETTABLEKS                       R42 R42 K58 ["CollaboratorAudienceTabs"]
      207 CALL                             R41 1 1
      208 GETIMPORT                        R42 K16 [require]
      210 GETTABLEKS                       R43 R6 K47 ["Src"]
      212 GETTABLEKS                       R43 R43 K51 ["Components"]
      214 GETTABLEKS                       R43 R43 K59 ["Footer"]
      216 CALL                             R42 1 1
      217 GETIMPORT                        R43 K16 [require]
      219 GETTABLEKS                       R44 R6 K47 ["Src"]
      221 GETTABLEKS                       R44 R44 K48 ["Util"]
      223 GETTABLEKS                       R44 R44 K60 ["Constants"]
      225 CALL                             R43 1 1
      226 GETIMPORT                        R44 K16 [require]
      228 GETTABLEKS                       R45 R6 K47 ["Src"]
      230 GETTABLEKS                       R45 R45 K48 ["Util"]
      232 GETTABLEKS                       R45 R45 K61 ["ShouldShowAudienceTabs"]
      234 CALL                             R44 1 1
      235 GETIMPORT                        R45 K16 [require]
      237 GETTABLEKS                       R46 R6 K47 ["Src"]
      239 GETTABLEKS                       R46 R46 K62 ["Thunks"]
      241 GETTABLEKS                       R46 R46 K63 ["SavePermissions"]
      243 CALL                             R45 1 1
      244 GETIMPORT                        R46 K16 [require]
      246 GETTABLEKS                       R47 R6 K47 ["Src"]
      248 GETTABLEKS                       R47 R47 K62 ["Thunks"]
      250 GETTABLEKS                       R47 R47 K64 ["PermissionsLoader"]
      252 CALL                             R46 1 1
      253 GETIMPORT                        R47 K16 [require]
      255 GETTABLEKS                       R48 R6 K47 ["Src"]
      257 GETTABLEKS                       R48 R48 K62 ["Thunks"]
      259 GETTABLEKS                       R48 R48 K65 ["SendAllSearchItemLogs"]
      261 CALL                             R47 1 1
      262 GETIMPORT                        R48 K16 [require]
      264 GETTABLEKS                       R49 R6 K47 ["Src"]
      266 GETTABLEKS                       R49 R49 K62 ["Thunks"]
      268 GETTABLEKS                       R49 R49 K66 ["LogEarlyTesterTelemetry"]
      270 CALL                             R48 1 1
      271 GETIMPORT                        R49 K16 [require]
      273 GETTABLEKS                       R50 R6 K47 ["Src"]
      275 GETTABLEKS                       R50 R50 K48 ["Util"]
      277 GETTABLEKS                       R50 R50 K67 ["Telemetry"]
      279 GETTABLEKS                       R50 R50 K68 ["EarlyTestersTabOpenedEvent"]
      281 CALL                             R49 1 1
      282 GETIMPORT                        R50 K1 [game]
      284 LOADK                            R52 K69 ["UpsellCollabSafety2"]
      285 NAMECALL                         R50 R50 K3 ["GetFastFlag"]
      287 CALL                             R50 2 1
      288 GETIMPORT                        R51 K1 [game]
      290 LOADK                            R53 K70 ["UpsellCollabTrustedConnection2"]
      291 NAMECALL                         R51 R51 K3 ["GetFastFlag"]
      293 CALL                             R51 2 1
      294 GETIMPORT                        R52 K16 [require]
      296 GETTABLEKS                       R53 R6 K47 ["Src"]
      298 GETTABLEKS                       R53 R53 K71 ["Networking"]
      300 GETTABLEKS                       R53 R53 K72 ["Requests"]
      302 GETTABLEKS                       R53 R53 K73 ["GetAMPRequest"]
      304 CALL                             R52 1 1
      305 GETIMPORT                        R53 K16 [require]
      307 GETTABLEKS                       R54 R6 K47 ["Src"]
      309 GETTABLEKS                       R54 R54 K48 ["Util"]
      311 GETTABLEKS                       R54 R54 K74 ["IsLikelyCollaboratorPrefetchEnabled"]
      313 CALL                             R53 1 1
      314 MOVE                             R54 R53
      315 CALL                             R54 0 1
      316 LOADNIL                          R55
      317 LOADNIL                          R56
      318 JUMPIFNOT                        R54 ; [+20]
      319 GETIMPORT                        R57 K16 [require]
      321 GETTABLEKS                       R58 R6 K47 ["Src"]
      323 GETTABLEKS                       R58 R58 K62 ["Thunks"]
      325 GETTABLEKS                       R58 R58 K75 ["PrefetchLikelyCollaborators"]
      327 CALL                             R57 1 1
      328 MOVE                             R55 R57
      329 GETIMPORT                        R57 K16 [require]
      331 GETTABLEKS                       R58 R6 K47 ["Src"]
      333 GETTABLEKS                       R58 R58 K76 ["Selectors"]
      335 GETTABLEKS                       R58 R58 K77 ["IsGame17Plus"]
      337 CALL                             R57 1 1
      338 MOVE                             R56 R57
      339 GETIMPORT                        R57 K16 [require]
      341 GETTABLEKS                       R58 R6 K47 ["Src"]
      343 GETTABLEKS                       R58 R58 K48 ["Util"]
      345 GETTABLEKS                       R58 R58 K78 ["LoadState"]
      347 CALL                             R57 1 1
      348 GETIMPORT                        R58 K16 [require]
      350 GETTABLEKS                       R59 R6 K47 ["Src"]
      352 GETTABLEKS                       R59 R59 K48 ["Util"]
      354 GETTABLEKS                       R59 R59 K79 ["SaveState"]
      356 CALL                             R58 1 1
      357 GETIMPORT                        R59 K16 [require]
      359 GETTABLEKS                       R60 R6 K47 ["Src"]
      361 GETTABLEKS                       R60 R60 K76 ["Selectors"]
      363 GETTABLEKS                       R60 R60 K80 ["GetHasCollaborators"]
      365 CALL                             R59 1 1
      366 GETIMPORT                        R60 K16 [require]
      368 GETTABLEKS                       R61 R6 K47 ["Src"]
      370 GETTABLEKS                       R61 R61 K76 ["Selectors"]
      372 GETTABLEKS                       R61 R61 K81 ["GetHasCurrentEditCollaborators"]
      374 CALL                             R60 1 1
      375 GETIMPORT                        R61 K16 [require]
      377 GETTABLEKS                       R62 R6 K47 ["Src"]
      379 GETTABLEKS                       R62 R62 K76 ["Selectors"]
      381 GETTABLEKS                       R62 R62 K82 ["GetHasOutsideAgeBucketEditCollaborators"]
      383 CALL                             R61 1 1
      384 GETIMPORT                        R62 K16 [require]
      386 GETTABLEKS                       R63 R6 K47 ["Src"]
      388 GETTABLEKS                       R63 R63 K76 ["Selectors"]
      390 GETTABLEKS                       R63 R63 K83 ["GetCurrentUserIsBlockingCollaborators"]
      392 CALL                             R62 1 1
      393 GETIMPORT                        R63 K16 [require]
      395 GETTABLEKS                       R64 R6 K47 ["Src"]
      397 GETTABLEKS                       R64 R64 K76 ["Selectors"]
      399 GETTABLEKS                       R64 R64 K84 ["GetOwnerIsNotAgeVerified"]
      401 CALL                             R63 1 1
      402 GETIMPORT                        R64 K16 [require]
      404 GETTABLEKS                       R65 R6 K47 ["Src"]
      406 GETTABLEKS                       R65 R65 K76 ["Selectors"]
      408 GETTABLEKS                       R65 R65 K85 ["GetSelectedFilterPill"]
      410 CALL                             R64 1 1
      411 GETIMPORT                        R65 K16 [require]
      413 GETTABLEKS                       R66 R6 K47 ["Src"]
      415 GETTABLEKS                       R66 R66 K76 ["Selectors"]
      417 GETTABLEKS                       R66 R66 K86 ["CanManageEarlyTesters"]
      419 CALL                             R65 1 1
      420 GETIMPORT                        R66 K16 [require]
      422 GETTABLEKS                       R67 R6 K47 ["Src"]
      424 GETTABLEKS                       R67 R67 K76 ["Selectors"]
      426 GETTABLEKS                       R67 R67 K87 ["GetOwnerIsCountryBlocked"]
      428 CALL                             R66 1 1
      429 GETIMPORT                        R67 K16 [require]
      431 GETTABLEKS                       R68 R6 K47 ["Src"]
      433 GETTABLEKS                       R68 R68 K48 ["Util"]
      435 GETTABLEKS                       R68 R68 K88 ["IsTeamCreateEnabled"]
      437 CALL                             R67 1 1
      438 GETTABLEKS                       R68 R11 K48 ["Util"]
      440 GETTABLEKS                       R69 R68 K89 ["LayoutOrderIterator"]
      442 GETIMPORT                        R70 K16 [require]
      444 GETTABLEKS                       R71 R6 K47 ["Src"]
      446 GETTABLEKS                       R71 R71 K48 ["Util"]
      448 GETTABLEKS                       R71 R71 K90 ["Analytics"]
      450 CALL                             R70 1 1
      451 GETTABLEKS                       R71 R21 K91 ["View"]
      453 GETIMPORT                        R72 K16 [require]
      455 GETTABLEKS                       R73 R6 K17 ["Packages"]
      457 GETTABLEKS                       R73 R73 K92 ["React"]
      459 CALL                             R72 1 1
      460 GETIMPORT                        R73 K16 [require]
      462 GETTABLEKS                       R74 R6 K47 ["Src"]
      464 GETTABLEKS                       R74 R74 K51 ["Components"]
      466 GETTABLEKS                       R74 R74 K93 ["Header"]
      468 CALL                             R73 1 1
      469 GETTABLEKS                       R74 R7 K94 ["PureComponent"]
      471 LOADK                            R76 K95 ["PermissionsView"]
      472 NAMECALL                         R74 R74 K96 ["extend"]
      474 CALL                             R74 2 1
      475 GETIMPORT                        R75 K16 [require]
      477 GETTABLEKS                       R76 R6 K47 ["Src"]
      479 GETTABLEKS                       R76 R76 K48 ["Util"]
      481 GETTABLEKS                       R76 R76 K67 ["Telemetry"]
      483 GETTABLEKS                       R76 R76 K97 ["CTAClickedEvent"]
      485 CALL                             R75 1 1
      486 GETIMPORT                        R76 K16 [require]
      488 GETTABLEKS                       R77 R6 K47 ["Src"]
      490 GETTABLEKS                       R77 R77 K48 ["Util"]
      492 GETTABLEKS                       R77 R77 K67 ["Telemetry"]
      494 GETTABLEKS                       R77 R77 K98 ["SafetyUpsellBannerShownEvent"]
      496 CALL                             R76 1 1
      497 GETIMPORT                        R77 K16 [require]
      499 GETTABLEKS                       R78 R6 K17 ["Packages"]
      501 GETTABLEKS                       R78 R78 K99 ["TelemetryProtocol"]
      503 CALL                             R77 1 1
      504 GETTABLEKS                       R78 R77 K100 ["new"]
      506 CALL                             R78 0 1
      507 GETIMPORT                        R79 K16 [require]
      509 GETTABLEKS                       R80 R6 K47 ["Src"]
      511 GETTABLEKS                       R80 R80 K51 ["Components"]
      513 GETTABLEKS                       R80 R80 K101 ["UpsellDialog"]
      515 CALL                             R79 1 1
      516 DUPCLOSURE                       R80 K102 [PROTO_0]
      517 CAPTURE                          VAL R50
      518 CAPTURE                          VAL R78
      519 CAPTURE                          VAL R75
      520 CAPTURE                          VAL R3
      521 DUPCLOSURE                       R81 K103 [PROTO_2]
      522 CAPTURE                          VAL R4
      523 DUPCLOSURE                       R82 K104 [PROTO_3]
      524 SETTABLEKS                       R82 R74 K105 ["isGroupGame"]
      526 DUPCLOSURE                       R82 K106 [PROTO_4]
      527 CAPTURE                          VAL R3
      528 SETTABLEKS                       R82 R74 K107 ["isLoggedInUserGameOwner"]
      530 DUPCLOSURE                       R82 K108 [PROTO_5]
      531 CAPTURE                          VAL R44
      532 SETTABLEKS                       R82 R74 K109 ["shouldShowAudienceTabs"]
      534 DUPCLOSURE                       R82 K110 [PROTO_6]
      535 CAPTURE                          VAL R10
      536 SETTABLEKS                       R82 R74 K111 ["shouldUseEarlyTesterChipLayout"]
      538 DUPCLOSURE                       R82 K112 [PROTO_7]
      539 CAPTURE                          VAL R43
      540 SETTABLEKS                       R82 R74 K113 ["getAudienceTabs"]
      542 DUPCLOSURE                       R82 K114 [PROTO_16]
      543 CAPTURE                          VAL R43
      544 CAPTURE                          VAL R7
      545 CAPTURE                          VAL R50
      546 CAPTURE                          VAL R78
      547 CAPTURE                          VAL R75
      548 CAPTURE                          VAL R3
      549 CAPTURE                          VAL R5
      550 CAPTURE                          VAL R4
      551 CAPTURE                          VAL R10
      552 CAPTURE                          VAL R76
      553 SETTABLEKS                       R82 R74 K115 ["init"]
      555 DUPCLOSURE                       R82 K116 [PROTO_29]
      556 CAPTURE                          VAL R54
      557 CAPTURE                          VAL R57
      558 CAPTURE                          VAL R43
      559 CAPTURE                          VAL R51
      560 CAPTURE                          VAL R52
      561 CAPTURE                          VAL R78
      562 CAPTURE                          VAL R76
      563 CAPTURE                          VAL R3
      564 CAPTURE                          VAL R10
      565 SETTABLEKS                       R82 R74 K117 ["didUpdate"]
      567 DUPCLOSURE                       R82 K118 [PROTO_30]
      568 CAPTURE                          VAL R67
      569 CAPTURE                          VAL R2
      570 SETTABLEKS                       R82 R74 K119 ["onSavePressed"]
      572 DUPCLOSURE                       R82 K120 [PROTO_34]
      573 CAPTURE                          VAL R70
      574 CAPTURE                          VAL R37
      575 CAPTURE                          VAL R34
      576 CAPTURE                          VAL R36
      577 CAPTURE                          VAL R20
      578 CAPTURE                          VAL R7
      579 SETTABLEKS                       R82 R74 K121 ["onCancelPressed"]
      581 DUPCLOSURE                       R82 K122 [PROTO_49]
      582 CAPTURE                          VAL R51
      583 CAPTURE                          VAL R10
      584 CAPTURE                          VAL R58
      585 CAPTURE                          VAL R57
      586 CAPTURE                          VAL R67
      587 CAPTURE                          VAL R1
      588 CAPTURE                          VAL R69
      589 CAPTURE                          VAL R50
      590 CAPTURE                          VAL R7
      591 CAPTURE                          VAL R18
      592 CAPTURE                          VAL R72
      593 CAPTURE                          VAL R73
      594 CAPTURE                          VAL R71
      595 CAPTURE                          VAL R26
      596 CAPTURE                          VAL R25
      597 CAPTURE                          VAL R28
      598 CAPTURE                          VAL R22
      599 CAPTURE                          VAL R29
      600 CAPTURE                          VAL R31
      601 CAPTURE                          VAL R32
      602 CAPTURE                          VAL R33
      603 CAPTURE                          VAL R78
      604 CAPTURE                          VAL R75
      605 CAPTURE                          VAL R3
      606 CAPTURE                          VAL R5
      607 CAPTURE                          VAL R4
      608 CAPTURE                          VAL R27
      609 CAPTURE                          VAL R21
      610 CAPTURE                          VAL R30
      611 CAPTURE                          VAL R1
      612 CAPTURE                          VAL R23
      613 CAPTURE                          VAL R24
      614 CAPTURE                          VAL R41
      615 CAPTURE                          VAL R39
      616 CAPTURE                          VAL R40
      617 CAPTURE                          VAL R38
      618 CAPTURE                          VAL R0
      619 CAPTURE                          VAL R17
      620 CAPTURE                          VAL R9
      621 CAPTURE                          VAL R79
      622 CAPTURE                          VAL R42
      623 CAPTURE                          VAL R19
      624 SETTABLEKS                       R82 R74 K123 ["render"]
      626 MOVE                             R82 R13
      627 DUPTABLE                         R83 K124 [{"Stylizer", "Localization"}]
      628 SETTABLEKS                       R14 R83 K27 ["Stylizer"]
      630 SETTABLEKS                       R15 R83 K28 ["Localization"]
      632 CALL                             R82 1 1
      633 MOVE                             R83 R74
      634 CALL                             R82 1 1
      635 MOVE                             R74 R82
      636 GETTABLEKS                       R82 R8 K125 ["connect"]
      638 NEWCLOSURE                       R83 P12
      639 CAPTURE                          VAL R57
      640 CAPTURE                          VAL R58
      641 CAPTURE                          VAL R59
      642 CAPTURE                          VAL R60
      643 CAPTURE                          VAL R10
      644 CAPTURE                          VAL R61
      645 CAPTURE                          VAL R62
      646 CAPTURE                          VAL R63
      647 CAPTURE                          VAL R66
      648 CAPTURE                          VAL R54
      649 CAPTURE                          REF R56
      650 CAPTURE                          VAL R64
      651 CAPTURE                          VAL R65
      652 NEWCLOSURE                       R84 P13
      653 CAPTURE                          VAL R46
      654 CAPTURE                          VAL R45
      655 CAPTURE                          VAL R47
      656 CAPTURE                          VAL R48
      657 CAPTURE                          VAL R49
      658 CAPTURE                          VAL R54
      659 CAPTURE                          REF R55
      660 CALL                             R82 2 1
      661 MOVE                             R83 R74
      662 CALL                             R82 1 1
      663 MOVE                             R74 R82
      664 CLOSEUPVALS                      R55
      665 RETURN                           R74 1
