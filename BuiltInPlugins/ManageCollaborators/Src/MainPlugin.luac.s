PROTO_0:
        0 DUPTABLE                         R1 K1 [{"enabled"}]
        1 GETTABLEKS                       R3 R0 K0 ["enabled"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["enabled"]
        6 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_0]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["store"]
        3 GETUPVAL                         R2 1
        4 CALL                             R2 0 -1
        5 NAMECALL                         R0 R0 K1 ["dispatch"]
        7 CALL                             R0 -1 0
        8 GETUPVAL                         R0 0
        9 DUPTABLE                         R2 K4 [{["enabled"] = False}]
       10 NAMECALL                         R0 R0 K5 ["setState"]
       12 CALL                             R0 2 0
       13 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"enabled"}]
        2 SETTABLEKS                       R0 R3 K0 ["enabled"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"enabled"}]
        2 GETTABLEKS                       R4 R0 K2 ["Enabled"]
        4 SETTABLEKS                       R4 R3 K0 ["enabled"]
        6 NAMECALL                         R1 R1 K3 ["setState"]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["foundationOverlay"]
        5 JUMPIFEQ                         R0 R1 ; [+13]
        7 GETUPVAL                         R1 0
        8 DUPTABLE                         R3 K2 [{"foundationOverlay"}]
        9 MOVE                             R4 R0
       10 JUMPIF                           R4 ; [+3]
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K3 ["None"]
       14 SETTABLEKS                       R4 R3 K1 ["foundationOverlay"]
       16 NAMECALL                         R1 R1 K4 ["setState"]
       18 CALL                             R1 2 0
       19 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 SETTABLEKS                       R2 R1 K0 ["pendingGameLinkFetch"]
        4 GETUPVAL                         R1 0
        5 SETTABLEKS                       R0 R1 K1 ["gameLink"]
        7 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 SETTABLEKS                       R2 R1 K0 ["pendingGameLinkFetch"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["reject"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["gameLink"]
        3 JUMPIFNOT                        R0 ; [+8]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["resolve"]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["gameLink"]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K2 ["pendingGameLinkFetch"]
       15 JUMPIFNOT                        R0 ; [+4]
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K2 ["pendingGameLinkFetch"]
       19 RETURN                           R0 1
       20 GETUPVAL                         R0 2
       21 GETIMPORT                        R2 K4 [game]
       23 GETTABLEKS                       R2 R2 K5 ["GameId"]
       25 NAMECALL                         R0 R0 K6 ["createPrivateShareLink"]
       27 CALL                             R0 2 1
       28 NEWCLOSURE                       R2 P0
       29 CAPTURE                          UPVAL U0
       30 NEWCLOSURE                       R3 P1
       31 CAPTURE                          UPVAL U0
       32 CAPTURE                          UPVAL U1
       33 NAMECALL                         R0 R0 K7 ["andThen"]
       35 CALL                             R0 3 1
       36 GETUPVAL                         R1 0
       37 SETTABLEKS                       R0 R1 K2 ["pendingGameLinkFetch"]
       39 RETURN                           R0 1

PROTO_9:
        0 NEWTABLE                         R0 0 0
        2 RETURN                           R0 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["toggleEnabled"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R2 0 1
        3 GETUPVAL                         R3 1
        4 SETLIST                          R2 R3 1 [1]
        6 NAMECALL                         R0 R0 K0 ["UpdateAsync"]
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_12:
        0 JUMPIFNOT                        R0 ; [+10]
        1 GETTABLEKS                       R2 R1 K0 ["StatusCode"]
        3 LOADN                            R3 200
        4 JUMPIFLT                         R2 R3 ; [+6]
        6 GETTABLEKS                       R2 R1 K0 ["StatusCode"]
        8 LOADN                            R3 300
        9 JUMPIFNOTLE                      R3 R2 ; [+30]
       11 GETUPVAL                         R2 0
       12 GETUPVAL                         R4 1
       13 DUPTABLE                         R5 K7 [{["url"], ["statusCode"], ["errorDetails"], ["user"], ["ampresponse"] = ""}]
       14 GETUPVAL                         R6 2
       15 GETTABLEKS                       R6 R6 K8 ["Url"]
       17 SETTABLEKS                       R6 R5 K1 ["url"]
       19 GETTABLEKS                       R6 R1 K0 ["StatusCode"]
       21 SETTABLEKS                       R6 R5 K2 ["statusCode"]
       23 GETTABLEKS                       R6 R1 K9 ["Body"]
       25 SETTABLEKS                       R6 R5 K3 ["errorDetails"]
       27 GETUPVAL                         R6 3
       28 NAMECALL                         R6 R6 K10 ["GetUserId"]
       30 CALL                             R6 1 1
       31 SETTABLEKS                       R6 R5 K4 ["user"]
       33 NAMECALL                         R2 R2 K11 ["logRobloxTelemetryEvent"]
       35 CALL                             R2 3 0
       36 GETUPVAL                         R2 4
       37 LOADK                            R3 K12 ["Failed to fetch AMP collab auth status"]
       38 CALL                             R2 1 -1
       39 RETURN                           R2 -1
       40 GETUPVAL                         R2 5
       41 GETTABLEKS                       R4 R1 K9 ["Body"]
       43 NAMECALL                         R2 R2 K13 ["JSONDecode"]
       45 CALL                             R2 2 1
       46 GETTABLEKS                       R3 R2 K14 ["access"]
       48 JUMPIFNOTEQKS                    R3 K15 ["Granted"] ; [+3]
       50 LOADB                            R4 1
       51 JUMP                             ; [+1]
       52 LOADB                            R4 0
       53 JUMPIFEQKS                       R3 K15 ["Granted"] ; [+30]
       55 JUMPIFEQKS                       R3 K16 ["Denied"] ; [+28]
       57 GETUPVAL                         R5 0
       58 GETUPVAL                         R7 1
       59 DUPTABLE                         R8 K17 [{"url", "statusCode", "errorDetails", "user", "ampresponse"}]
       60 GETUPVAL                         R9 2
       61 GETTABLEKS                       R9 R9 K8 ["Url"]
       63 SETTABLEKS                       R9 R8 K1 ["url"]
       65 GETTABLEKS                       R9 R1 K0 ["StatusCode"]
       67 SETTABLEKS                       R9 R8 K2 ["statusCode"]
       69 GETTABLEKS                       R9 R1 K9 ["Body"]
       71 SETTABLEKS                       R9 R8 K3 ["errorDetails"]
       73 GETUPVAL                         R9 3
       74 NAMECALL                         R9 R9 K10 ["GetUserId"]
       76 CALL                             R9 1 1
       77 SETTABLEKS                       R9 R8 K4 ["user"]
       79 SETTABLEKS                       R3 R8 K5 ["ampresponse"]
       81 NAMECALL                         R5 R5 K11 ["logRobloxTelemetryEvent"]
       83 CALL                             R5 3 0
       84 JUMPIFNOTEQKS                    R3 K18 ["Error"] ; [+4]
       86 GETUPVAL                         R5 6
       87 JUMPIFNOT                        R5 ; [+1]
       88 LOADB                            R4 1
       89 JUMPIFNOTEQKS                    R3 K19 ["Actionable"] ; [+4]
       91 GETUPVAL                         R5 7
       92 JUMPIFNOT                        R5 ; [+1]
       93 LOADB                            R4 1
       94 GETUPVAL                         R5 8
       95 JUMPIFNOT                        R5 ; [+17]
       96 GETUPVAL                         R5 9
       97 GETTABLEKS                       R5 R5 K20 ["Plugin"]
       99 LOADK                            R7 K21 ["Settings"]
      100 NAMECALL                         R5 R5 K22 ["GetPluginComponent"]
      102 CALL                             R5 2 1
      103 GETUPVAL                         R6 10
      104 NOT                              R7 R4
      105 SETTABLEKS                       R7 R6 K23 ["Value"]
      107 GETIMPORT                        R6 K26 [task.spawn]
      109 NEWCLOSURE                       R7 P0
      110 CAPTURE                          VAL R5
      111 CAPTURE                          UPVAL U10
      112 CALL                             R6 1 0
      113 JUMPIFNOT                        R4 ; [+12]
      114 GETUPVAL                         R5 0
      115 GETUPVAL                         R7 11
      116 DUPTABLE                         R8 K32 [{["userid"], ["telemetryType"] = "load", ["upsellEntrySurface"] = "manage_collaborators"}]
      117 GETUPVAL                         R9 3
      118 NAMECALL                         R9 R9 K10 ["GetUserId"]
      120 CALL                             R9 1 1
      121 SETTABLEKS                       R9 R8 K27 ["userid"]
      123 NAMECALL                         R5 R5 K11 ["logRobloxTelemetryEvent"]
      125 CALL                             R5 3 0
      126 GETUPVAL                         R5 12
      127 MOVE                             R6 R4
      128 CALL                             R5 1 -1
      129 RETURN                           R5 -1

PROTO_13:
        0 DUPTABLE                         R2 K4 [{[1] = "GET", ["Url"], ["Headers"]}]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K5 ["BuildRobloxUrl"]
        4 LOADK                            R4 K6 ["apis"]
        5 LOADK                            R5 K7 ["access-management/v1/upsell-feature-access?featureName=ShouldShowCollabBanner&nameSpace=studio/CollaborationSettings"]
        6 CALL                             R3 2 1
        7 SETTABLEKS                       R3 R2 K2 ["Url"]
        9 NEWTABLE                         R3 1 0
       11 LOADK                            R4 K8 ["application/json"]
       12 SETTABLEKS                       R4 R3 K9 ["Content-Type"]
       14 SETTABLEKS                       R3 R2 K3 ["Headers"]
       16 GETUPVAL                         R3 1
       17 MOVE                             R5 R2
       18 NAMECALL                         R3 R3 K10 ["RequestInternal"]
       20 CALL                             R3 2 1
       21 NEWCLOSURE                       R5 P0
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          UPVAL U3
       24 CAPTURE                          VAL R2
       25 CAPTURE                          UPVAL U4
       26 CAPTURE                          VAL R1
       27 CAPTURE                          UPVAL U1
       28 CAPTURE                          UPVAL U5
       29 CAPTURE                          UPVAL U6
       30 CAPTURE                          UPVAL U7
       31 CAPTURE                          UPVAL U8
       32 CAPTURE                          UPVAL U9
       33 CAPTURE                          UPVAL U10
       34 CAPTURE                          VAL R0
       35 NAMECALL                         R3 R3 K11 ["Start"]
       37 CALL                             R3 2 -1
       38 RETURN                           R3 -1

PROTO_14:
        0 GETIMPORT                        R0 K1 [game]
        2 GETTABLEKS                       R0 R0 K2 ["PlaceId"]
        4 JUMPIFEQKN                       R0 K3 [0] ; [+4]
        6 GETUPVAL                         R0 0
        7 CALL                             R0 0 1
        8 JUMPIF                           R0 ; [+6]
        9 GETUPVAL                         R0 1
       10 GETTABLEKS                       R0 R0 K4 ["resolve"]
       12 LOADB                            R1 0
       13 CALL                             R0 1 -1
       14 RETURN                           R0 -1
       15 GETUPVAL                         R0 1
       16 GETTABLEKS                       R0 R0 K5 ["new"]
       18 NEWCLOSURE                       R1 P0
       19 CAPTURE                          UPVAL U2
       20 CAPTURE                          UPVAL U3
       21 CAPTURE                          UPVAL U4
       22 CAPTURE                          UPVAL U5
       23 CAPTURE                          UPVAL U6
       24 CAPTURE                          UPVAL U7
       25 CAPTURE                          UPVAL U8
       26 CAPTURE                          UPVAL U9
       27 CAPTURE                          UPVAL U10
       28 CAPTURE                          UPVAL U11
       29 CAPTURE                          UPVAL U12
       30 CALL                             R0 1 -1
       31 RETURN                           R0 -1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["new"]
        3 GETTABLEKS                       R3 R1 K1 ["Plugin"]
        5 CALL                             R2 1 1
        6 SETTABLEKS                       R2 R0 K2 ["plugin"]
        8 DUPTABLE                         R2 K6 [{["enabled"] = False, ["shouldPromptCollabAuth"] = False}]
        9 SETTABLEKS                       R2 R0 K7 ["state"]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          VAL R0
       13 SETTABLEKS                       R2 R0 K8 ["toggleEnabled"]
       15 NEWCLOSURE                       R2 P1
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U1
       18 SETTABLEKS                       R2 R0 K9 ["onClose"]
       20 NEWCLOSURE                       R2 P2
       21 CAPTURE                          VAL R0
       22 SETTABLEKS                       R2 R0 K10 ["onRestore"]
       24 NEWCLOSURE                       R2 P3
       25 CAPTURE                          VAL R0
       26 SETTABLEKS                       R2 R0 K11 ["onWidgetEnabledChanged"]
       28 NEWCLOSURE                       R2 P4
       29 CAPTURE                          VAL R0
       30 CAPTURE                          UPVAL U2
       31 SETTABLEKS                       R2 R0 K12 ["setFoundationOverlay"]
       33 NEWTABLE                         R2 16 0
       35 GETUPVAL                         R3 3
       36 GETTABLEKS                       R3 R3 K0 ["new"]
       38 CALL                             R3 0 1
       39 GETUPVAL                         R4 4
       40 GETTABLEKS                       R4 R4 K0 ["new"]
       42 NAMECALL                         R5 R3 K13 ["get"]
       44 CALL                             R5 1 -1
       45 CALL                             R4 -1 1
       46 LOADNIL                          R5
       47 SETTABLEKS                       R5 R0 K14 ["gameLink"]
       49 LOADNIL                          R5
       50 SETTABLEKS                       R5 R0 K15 ["pendingGameLinkFetch"]
       52 LOADB                            R5 0
       53 SETTABLEKS                       R5 R0 K16 ["hasPrefetchedGameLink"]
       55 NEWCLOSURE                       R5 P5
       56 CAPTURE                          VAL R0
       57 CAPTURE                          UPVAL U5
       58 CAPTURE                          VAL R4
       59 SETTABLEKS                       R5 R0 K17 ["fetchGameLink"]
       61 GETUPVAL                         R5 6
       62 GETTABLEKS                       R5 R5 K0 ["new"]
       64 NAMECALL                         R6 R3 K13 ["get"]
       66 CALL                             R6 1 -1
       67 CALL                             R5 -1 1
       68 GETUPVAL                         R6 7
       69 GETTABLEKS                       R6 R6 K0 ["new"]
       71 NAMECALL                         R7 R3 K13 ["get"]
       73 CALL                             R7 1 -1
       74 CALL                             R6 -1 1
       75 GETUPVAL                         R7 8
       76 GETTABLEKS                       R7 R7 K0 ["new"]
       78 NAMECALL                         R8 R3 K13 ["get"]
       80 CALL                             R8 1 -1
       81 CALL                             R7 -1 1
       82 GETUPVAL                         R8 9
       83 GETTABLEKS                       R8 R8 K0 ["new"]
       85 NAMECALL                         R9 R3 K13 ["get"]
       87 CALL                             R9 1 -1
       88 CALL                             R8 -1 1
       89 GETUPVAL                         R9 10
       90 GETTABLEKS                       R9 R9 K0 ["new"]
       92 NAMECALL                         R10 R3 K13 ["get"]
       94 CALL                             R10 1 -1
       95 CALL                             R9 -1 1
       96 GETUPVAL                         R10 11
       97 GETTABLEKS                       R10 R10 K0 ["new"]
       99 NAMECALL                         R11 R3 K13 ["get"]
      101 CALL                             R11 1 -1
      102 CALL                             R10 -1 1
      103 GETUPVAL                         R11 12
      104 GETTABLEKS                       R11 R11 K0 ["new"]
      106 NAMECALL                         R12 R3 K13 ["get"]
      108 CALL                             R12 1 -1
      109 CALL                             R11 -1 1
      110 LOADNIL                          R12
      111 GETUPVAL                         R13 13
      112 JUMPIFNOT                        R13 ; [+8]
      113 GETUPVAL                         R13 14
      114 GETTABLEKS                       R13 R13 K0 ["new"]
      116 NAMECALL                         R14 R3 K13 ["get"]
      118 CALL                             R14 1 -1
      119 CALL                             R13 -1 1
      120 MOVE                             R12 R13
      121 NAMECALL                         R13 R3 K13 ["get"]
      123 CALL                             R13 1 1
      124 SETTABLEKS                       R13 R2 K18 ["networking"]
      126 SETTABLEKS                       R5 R2 K19 ["groupMetadataController"]
      128 SETTABLEKS                       R6 R2 K20 ["groupRolePermisionsController"]
      130 SETTABLEKS                       R7 R2 K21 ["gamePermissionsController"]
      132 GETUPVAL                         R13 15
      133 GETTABLEKS                       R13 R13 K0 ["new"]
      135 NAMECALL                         R14 R3 K13 ["get"]
      137 CALL                             R14 1 -1
      138 CALL                             R13 -1 1
      139 SETTABLEKS                       R13 R2 K22 ["playTestersController"]
      141 SETTABLEKS                       R8 R2 K23 ["granularPermissionsController"]
      143 SETTABLEKS                       R9 R2 K24 ["earlyTesterController"]
      145 SETTABLEKS                       R10 R2 K25 ["gameMetadataController"]
      147 SETTABLEKS                       R11 R2 K26 ["socialController"]
      149 GETIMPORT                        R13 K28 [game]
      151 LOADK                            R15 K29 ["TelemetryService"]
      152 NAMECALL                         R13 R13 K30 ["GetService"]
      154 CALL                             R13 2 1
      155 SETTABLEKS                       R13 R2 K31 ["telemetryService"]
      157 GETUPVAL                         R13 13
      158 JUMPIFNOT                        R13 ; [+2]
      159 SETTABLEKS                       R12 R2 K32 ["likelyCollaboratorsController"]
      161 GETUPVAL                         R13 16
      162 GETTABLEKS                       R13 R13 K33 ["ThunkWithArgsMiddleware"]
      164 MOVE                             R14 R2
      165 CALL                             R13 1 1
      166 NEWTABLE                         R14 0 1
      168 MOVE                             R15 R13
      169 SETLIST                          R14 R15 1 [1]
      171 GETUPVAL                         R15 17
      172 GETTABLEKS                       R15 R15 K34 ["Store"]
      174 GETTABLEKS                       R15 R15 K0 ["new"]
      176 GETUPVAL                         R16 18
      177 LOADNIL                          R17
      178 MOVE                             R18 R14
      179 CALL                             R15 3 1
      180 SETTABLEKS                       R15 R0 K35 ["store"]
      182 GETUPVAL                         R15 19
      183 GETTABLEKS                       R15 R15 K36 ["Localization"]
      185 GETTABLEKS                       R15 R15 K0 ["new"]
      187 DUPTABLE                         R16 K41 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "ManageCollaborators"}]
      188 GETUPVAL                         R17 20
      189 SETTABLEKS                       R17 R16 K37 ["stringResourceTable"]
      191 GETUPVAL                         R17 21
      192 SETTABLEKS                       R17 R16 K38 ["translationResourceTable"]
      194 CALL                             R15 1 1
      195 SETTABLEKS                       R15 R0 K42 ["localization"]
      197 GETTABLEKS                       R15 R0 K42 ["localization"]
      199 SETTABLEKS                       R15 R2 K42 ["localization"]
      201 GETUPVAL                         R15 19
      202 GETTABLEKS                       R15 R15 K43 ["Analytics"]
      204 GETTABLEKS                       R15 R15 K0 ["new"]
      206 DUPCLOSURE                       R16 K44 [PROTO_9]
      207 NEWTABLE                         R17 0 0
      209 CALL                             R15 2 1
      210 SETTABLEKS                       R15 R0 K45 ["analytics"]
      212 GETTABLEKS                       R15 R1 K1 ["Plugin"]
      214 LOADK                            R17 K46 ["Actions"]
      215 NAMECALL                         R15 R15 K47 ["GetPluginComponent"]
      217 CALL                             R15 2 1
      218 DUPTABLE                         R18 K56 [{["DataModel"] = "Standalone", ["PluginId"] = "ManageCollaborators", ["PluginType"] = "Unknown", ["Category"] = "Actions", ["ItemId"] = "Open"}]
      219 NAMECALL                         R16 R15 K57 ["BindToActivatedAsync"]
      221 CALL                             R16 2 1
      222 NEWCLOSURE                       R18 P7
      223 CAPTURE                          VAL R0
      224 NAMECALL                         R16 R16 K58 ["Connect"]
      226 CALL                             R16 2 1
      227 SETTABLEKS                       R16 R0 K59 ["onActionActivated"]
      229 GETUPVAL                         R16 22
      230 GETTABLEKS                       R16 R16 K60 ["Util"]
      232 GETTABLEKS                       R16 R16 K61 ["createFoundationDesignBinding"]
      234 CALL                             R16 0 2
      235 SETTABLEKS                       R17 R0 K62 ["onFoundationStyleSheetChange"]
      237 GETUPVAL                         R18 23
      238 GETTABLEKS                       R18 R18 K0 ["new"]
      240 GETUPVAL                         R19 24
      241 GETTABLEKS                       R20 R1 K1 ["Plugin"]
      243 LOADNIL                          R21
      244 LOADNIL                          R22
      245 NEWTABLE                         R23 0 1
      247 MOVE                             R24 R16
      248 SETLIST                          R23 R24 1 [1]
      250 CALL                             R19 4 -1
      251 CALL                             R18 -1 1
      252 SETTABLEKS                       R18 R0 K63 ["design"]
      254 GETUPVAL                         R19 25
      255 NOT                              R18 R19
      256 JUMPIFNOT                        R18 ; [+14]
      257 NEWCLOSURE                       R18 P8
      258 CAPTURE                          UPVAL U26
      259 CAPTURE                          UPVAL U5
      260 CAPTURE                          UPVAL U27
      261 CAPTURE                          UPVAL U28
      262 CAPTURE                          UPVAL U29
      263 CAPTURE                          UPVAL U30
      264 CAPTURE                          UPVAL U31
      265 CAPTURE                          UPVAL U32
      266 CAPTURE                          UPVAL U33
      267 CAPTURE                          UPVAL U34
      268 CAPTURE                          VAL R1
      269 CAPTURE                          UPVAL U35
      270 CAPTURE                          UPVAL U36
      271 SETTABLEKS                       R18 R0 K64 ["getCollabAuthStatus"]
      273 RETURN                           R0 0

PROTO_16:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R3 K2 ["Failed to prefetch game link: "]
        3 FASTCALL1                        TOSTRING R0 ; [+3]
        4 MOVE                             R5 R0
        5 GETIMPORT                        R4 K4 [tostring]
        7 CALL                             R4 1 1
        8 CONCAT                           R2 R3 R4
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_17:
        0 DUPTABLE                         R1 K1 [{"shouldPromptCollabAuth"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["shouldPromptCollabAuth"]
        4 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R0
        3 NAMECALL                         R1 R1 K0 ["setState"]
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_19:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 DUPCLOSURE                       R3 K0 [PROTO_19]
        2 NAMECALL                         R1 R1 K1 ["setState"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_21:
        0 GETTABLEKS                       R3 R0 K0 ["hasPrefetchedGameLink"]
        2 JUMPIF                           R3 ; [+27]
        3 GETTABLEKS                       R3 R2 K1 ["enabled"]
        5 JUMPIF                           R3 ; [+24]
        6 GETTABLEKS                       R3 R0 K2 ["state"]
        8 GETTABLEKS                       R3 R3 K1 ["enabled"]
       10 JUMPIFNOT                        R3 ; [+19]
       11 GETIMPORT                        R3 K4 [game]
       13 GETTABLEKS                       R3 R3 K5 ["PlaceId"]
       15 JUMPIFEQKN                       R3 K6 [0] ; [+14]
       17 GETUPVAL                         R3 0
       18 CALL                             R3 0 1
       19 JUMPIFNOT                        R3 ; [+10]
       20 LOADB                            R3 1
       21 SETTABLEKS                       R3 R0 K0 ["hasPrefetchedGameLink"]
       23 GETTABLEKS                       R3 R0 K7 ["fetchGameLink"]
       25 CALL                             R3 0 1
       26 DUPCLOSURE                       R5 K8 [PROTO_16]
       27 NAMECALL                         R3 R3 K9 ["catch"]
       29 CALL                             R3 2 0
       30 GETUPVAL                         R3 1
       31 JUMPIFNOT                        R3 ; [+28]
       32 GETUPVAL                         R3 2
       33 JUMPIF                           R3 ; [+26]
       34 GETTABLEKS                       R3 R2 K1 ["enabled"]
       36 GETTABLEKS                       R4 R0 K2 ["state"]
       38 GETTABLEKS                       R4 R4 K1 ["enabled"]
       40 JUMPIFEQ                         R3 R4 ; [+19]
       42 GETTABLEKS                       R3 R0 K2 ["state"]
       44 GETTABLEKS                       R3 R3 K1 ["enabled"]
       46 JUMPIFNOT                        R3 ; [+13]
       47 NAMECALL                         R3 R0 K10 ["getCollabAuthStatus"]
       49 CALL                             R3 1 1
       50 NEWCLOSURE                       R5 P1
       51 CAPTURE                          VAL R0
       52 NAMECALL                         R3 R3 K11 ["andThen"]
       54 CALL                             R3 2 1
       55 NEWCLOSURE                       R5 P2
       56 CAPTURE                          VAL R0
       57 NAMECALL                         R3 R3 K9 ["catch"]
       59 CALL                             R3 2 0
       60 RETURN                           R0 0

PROTO_22:
        0 GETTABLEKS                       R1 R0 K0 ["onActionActivated"]
        2 NAMECALL                         R1 R1 K1 ["Disconnect"]
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_23:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R2 K2 ["enabled"]
        6 GETIMPORT                        R5 K4 [game]
        8 GETTABLEKS                       R5 R5 K5 ["GameId"]
       10 JUMPIFNOTEQKN                    R5 K6 [0] ; [+2]
       12 LOADB                            R4 0 +1
       13 LOADB                            R4 1
       14 GETUPVAL                         R5 0
       15 CALL                             R5 0 1
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K7 ["createElement"]
       19 GETUPVAL                         R7 2
       20 DUPTABLE                         R8 K10 [{"onStyleSheetChange", "overlayGui"}]
       21 GETTABLEKS                       R9 R0 K11 ["onFoundationStyleSheetChange"]
       23 SETTABLEKS                       R9 R8 K8 ["onStyleSheetChange"]
       25 GETTABLEKS                       R9 R2 K12 ["foundationOverlay"]
       27 SETTABLEKS                       R9 R8 K9 ["overlayGui"]
       29 DUPTABLE                         R9 K15 [{"PermissionsView", "SaveToRobloxView"}]
       30 JUMPIFNOT                        R4 ; [+32]
       31 GETUPVAL                         R10 3
       32 GETTABLEKS                       R10 R10 K7 ["createElement"]
       34 GETUPVAL                         R11 4
       35 DUPTABLE                         R12 K21 [{"CloseWidget", "Plugin", "Enabled", "FetchGameLink", "ShowSafetyBanner"}]
       36 GETTABLEKS                       R13 R0 K22 ["onClose"]
       38 SETTABLEKS                       R13 R12 K16 ["CloseWidget"]
       40 GETTABLEKS                       R13 R0 K23 ["plugin"]
       42 SETTABLEKS                       R13 R12 K17 ["Plugin"]
       44 SETTABLEKS                       R3 R12 K18 ["Enabled"]
       46 GETTABLEKS                       R13 R0 K24 ["fetchGameLink"]
       48 SETTABLEKS                       R13 R12 K19 ["FetchGameLink"]
       50 GETUPVAL                         R13 5
       51 JUMPIFNOT                        R13 ; [+7]
       52 GETUPVAL                         R14 6
       53 NOT                              R13 R14
       54 JUMPIFNOT                        R13 ; [+4]
       55 GETTABLEKS                       R13 R0 K1 ["state"]
       57 GETTABLEKS                       R13 R13 K25 ["shouldPromptCollabAuth"]
       59 SETTABLEKS                       R13 R12 K20 ["ShowSafetyBanner"]
       61 CALL                             R10 2 1
       62 JUMPIF                           R10 ; [+1]
       63 LOADNIL                          R10
       64 SETTABLEKS                       R10 R9 K13 ["PermissionsView"]
       66 NOT                              R10 R4
       67 JUMPIFNOT                        R10 ; [+10]
       68 GETUPVAL                         R10 3
       69 GETTABLEKS                       R10 R10 K7 ["createElement"]
       71 GETUPVAL                         R11 7
       72 DUPTABLE                         R12 K26 [{"CloseWidget"}]
       73 GETTABLEKS                       R13 R0 K22 ["onClose"]
       75 SETTABLEKS                       R13 R12 K16 ["CloseWidget"]
       77 CALL                             R10 2 1
       78 SETTABLEKS                       R10 R9 K14 ["SaveToRobloxView"]
       80 CALL                             R6 3 1
       81 GETUPVAL                         R7 8
       82 GETTABLEKS                       R7 R7 K27 ["provide"]
       84 NEWTABLE                         R8 0 7
       86 GETTABLEKS                       R9 R0 K23 ["plugin"]
       88 GETUPVAL                         R10 9
       89 GETTABLEKS                       R10 R10 K28 ["new"]
       91 GETTABLEKS                       R11 R0 K29 ["store"]
       93 CALL                             R10 1 1
       94 GETUPVAL                         R11 10
       95 GETTABLEKS                       R11 R11 K28 ["new"]
       97 GETTABLEKS                       R12 R1 K17 ["Plugin"]
       99 NAMECALL                         R12 R12 K30 ["getMouse"]
      101 CALL                             R12 1 -1
      102 CALL                             R11 -1 1
      103 MOVE                             R12 R5
      104 GETTABLEKS                       R13 R0 K31 ["localization"]
      106 GETTABLEKS                       R14 R0 K32 ["analytics"]
      108 GETTABLEKS                       R15 R0 K33 ["design"]
      110 SETLIST                          R8 R9 7 [1]
      112 DUPTABLE                         R9 K35 [{"Dialog"}]
      113 GETUPVAL                         R10 3
      114 GETTABLEKS                       R10 R10 K7 ["createElement"]
      116 GETUPVAL                         R11 11
      117 DUPTABLE                         R12 K42 [{["CreateWidgetImmediately"] = True, ["Enabled"], ["Modal"], ["Title"], ["Size"], ["OnClose"]}]
      118 SETTABLEKS                       R3 R12 K18 ["Enabled"]
      120 GETUPVAL                         R14 12
      121 NOT                              R13 R14
      122 SETTABLEKS                       R13 R12 K38 ["Modal"]
      124 GETTABLEKS                       R13 R0 K31 ["localization"]
      126 LOADK                            R15 K17 ["Plugin"]
      127 LOADK                            R16 K39 ["Title"]
      128 NAMECALL                         R13 R13 K43 ["getText"]
      130 CALL                             R13 3 1
      131 SETTABLEKS                       R13 R12 K39 ["Title"]
      133 GETIMPORT                        R13 K45 [Vector2.new]
      135 LOADN                            R14 800
      136 LOADN                            R15 571
      137 CALL                             R13 2 1
      138 SETTABLEKS                       R13 R12 K40 ["Size"]
      140 GETTABLEKS                       R13 R0 K22 ["onClose"]
      142 SETTABLEKS                       R13 R12 K41 ["OnClose"]
      144 DUPTABLE                         R13 K48 [{"Content", "FoundationOverlay"}]
      145 SETTABLEKS                       R6 R13 K46 ["Content"]
      147 GETUPVAL                         R14 3
      148 GETTABLEKS                       R14 R14 K7 ["createElement"]
      150 GETUPVAL                         R15 13
      151 DUPTABLE                         R16 K51 [{["Priority"] = 1}]
      152 DUPTABLE                         R17 K53 [{"Overlay"}]
      153 GETUPVAL                         R18 1
      154 GETTABLEKS                       R18 R18 K7 ["createElement"]
      156 LOADK                            R19 K54 ["Frame"]
      157 DUPTABLE                         R20 K57 [{["Size"], ["BackgroundTransparency"] = 1, ["ref"]}]
      158 GETIMPORT                        R21 K60 [UDim2.fromScale]
      160 LOADN                            R22 1
      161 LOADN                            R23 1
      162 CALL                             R21 2 1
      163 SETTABLEKS                       R21 R20 K40 ["Size"]
      165 GETTABLEKS                       R21 R0 K61 ["setFoundationOverlay"]
      167 SETTABLEKS                       R21 R20 K56 ["ref"]
      169 CALL                             R18 2 1
      170 SETTABLEKS                       R18 R17 K52 ["Overlay"]
      172 CALL                             R14 3 1
      173 SETTABLEKS                       R14 R13 K47 ["FoundationOverlay"]
      175 CALL                             R10 3 1
      176 SETTABLEKS                       R10 R9 K34 ["Dialog"]
      178 CALL                             R7 2 -1
      179 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [game]
        9 LOADK                            R3 K5 ["DebugBuiltInPluginModalsNotBlocking"]
       10 NAMECALL                         R1 R1 K6 ["GetFastFlag"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K8 [require]
       15 GETTABLEKS                       R3 R0 K9 ["Packages"]
       17 GETTABLEKS                       R3 R3 K10 ["Roact"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K8 [require]
       22 GETTABLEKS                       R4 R0 K9 ["Packages"]
       24 GETTABLEKS                       R4 R4 K11 ["Rodux"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K8 [require]
       29 GETTABLEKS                       R5 R0 K9 ["Packages"]
       31 GETTABLEKS                       R5 R5 K12 ["Framework"]
       33 CALL                             R4 1 1
       34 GETTABLEKS                       R5 R4 K13 ["Util"]
       36 GETTABLEKS                       R6 R5 K14 ["Promise"]
       38 GETIMPORT                        R7 K8 [require]
       40 GETTABLEKS                       R8 R0 K9 ["Packages"]
       42 GETTABLEKS                       R8 R8 K15 ["React"]
       44 CALL                             R7 1 1
       45 GETIMPORT                        R8 K8 [require]
       47 GETTABLEKS                       R9 R0 K9 ["Packages"]
       49 GETTABLEKS                       R9 R9 K16 ["StudioFoundation"]
       51 CALL                             R8 1 1
       52 GETTABLEKS                       R9 R8 K17 ["Components"]
       54 GETTABLEKS                       R9 R9 K18 ["FoundationProviderAdapter"]
       56 GETTABLEKS                       R10 R4 K19 ["Styling"]
       58 GETTABLEKS                       R10 R10 K20 ["registerPluginStyles"]
       60 GETTABLEKS                       R11 R4 K21 ["ContextServices"]
       62 GETTABLEKS                       R11 R11 K22 ["Design"]
       64 GETTABLEKS                       R12 R4 K23 ["UI"]
       66 GETTABLEKS                       R13 R12 K24 ["Dialog"]
       68 GETTABLEKS                       R14 R12 K25 ["ShowOnTop"]
       70 GETTABLEKS                       R15 R4 K21 ["ContextServices"]
       72 GETTABLEKS                       R16 R15 K26 ["Plugin"]
       74 GETTABLEKS                       R17 R15 K27 ["Mouse"]
       76 GETTABLEKS                       R18 R15 K28 ["Store"]
       78 GETIMPORT                        R19 K8 [require]
       80 GETTABLEKS                       R20 R0 K29 ["Src"]
       82 GETTABLEKS                       R20 R20 K30 ["Reducers"]
       84 GETTABLEKS                       R20 R20 K31 ["MainReducer"]
       86 CALL                             R19 1 1
       87 GETIMPORT                        R20 K8 [require]
       89 GETTABLEKS                       R21 R0 K29 ["Src"]
       91 GETTABLEKS                       R21 R21 K32 ["Resources"]
       93 GETTABLEKS                       R21 R21 K33 ["MakeTheme"]
       95 CALL                             R20 1 1
       96 GETTABLEKS                       R21 R0 K29 ["Src"]
       98 GETTABLEKS                       R21 R21 K32 ["Resources"]
      100 GETTABLEKS                       R21 R21 K34 ["Localization"]
      102 GETTABLEKS                       R21 R21 K35 ["SourceStrings"]
      104 GETTABLEKS                       R22 R0 K29 ["Src"]
      106 GETTABLEKS                       R22 R22 K32 ["Resources"]
      108 GETTABLEKS                       R22 R22 K34 ["Localization"]
      110 GETTABLEKS                       R22 R22 K36 ["LocalizedStrings"]
      112 GETTABLEKS                       R23 R0 K29 ["Src"]
      114 GETTABLEKS                       R23 R23 K17 ["Components"]
      116 GETIMPORT                        R24 K8 [require]
      118 GETTABLEKS                       R25 R23 K37 ["PermissionsView"]
      120 CALL                             R24 1 1
      121 GETIMPORT                        R25 K8 [require]
      123 GETTABLEKS                       R26 R23 K38 ["SaveToRobloxView"]
      125 CALL                             R25 1 1
      126 GETTABLEKS                       R26 R2 K39 ["PureComponent"]
      128 LOADK                            R28 K40 ["MainPlugin"]
      129 NAMECALL                         R26 R26 K41 ["extend"]
      131 CALL                             R26 2 1
      132 GETIMPORT                        R27 K8 [require]
      134 GETTABLEKS                       R28 R0 K29 ["Src"]
      136 GETTABLEKS                       R28 R28 K42 ["Networking"]
      138 GETTABLEKS                       R28 R28 K42 ["Networking"]
      140 CALL                             R27 1 1
      141 GETIMPORT                        R28 K8 [require]
      143 GETTABLEKS                       R29 R0 K29 ["Src"]
      145 GETTABLEKS                       R29 R29 K43 ["Controllers"]
      147 GETTABLEKS                       R29 R29 K44 ["GroupMetadataController"]
      149 CALL                             R28 1 1
      150 GETIMPORT                        R29 K8 [require]
      152 GETTABLEKS                       R30 R0 K29 ["Src"]
      154 GETTABLEKS                       R30 R30 K43 ["Controllers"]
      156 GETTABLEKS                       R30 R30 K45 ["GroupRolePermissionsController"]
      158 CALL                             R29 1 1
      159 GETIMPORT                        R30 K8 [require]
      161 GETTABLEKS                       R31 R0 K29 ["Src"]
      163 GETTABLEKS                       R31 R31 K43 ["Controllers"]
      165 GETTABLEKS                       R31 R31 K46 ["GamePermissionsController"]
      167 CALL                             R30 1 1
      168 GETIMPORT                        R31 K8 [require]
      170 GETTABLEKS                       R32 R0 K29 ["Src"]
      172 GETTABLEKS                       R32 R32 K43 ["Controllers"]
      174 GETTABLEKS                       R32 R32 K47 ["PlayTestersController"]
      176 CALL                             R31 1 1
      177 GETIMPORT                        R32 K8 [require]
      179 GETTABLEKS                       R33 R0 K29 ["Src"]
      181 GETTABLEKS                       R33 R33 K43 ["Controllers"]
      183 GETTABLEKS                       R33 R33 K48 ["ShareLinksController"]
      185 CALL                             R32 1 1
      186 GETIMPORT                        R33 K8 [require]
      188 GETTABLEKS                       R34 R0 K29 ["Src"]
      190 GETTABLEKS                       R34 R34 K43 ["Controllers"]
      192 GETTABLEKS                       R34 R34 K49 ["GranularPermissionsController"]
      194 CALL                             R33 1 1
      195 GETIMPORT                        R34 K8 [require]
      197 GETTABLEKS                       R35 R0 K29 ["Src"]
      199 GETTABLEKS                       R35 R35 K43 ["Controllers"]
      201 GETTABLEKS                       R35 R35 K50 ["EarlyTesterController"]
      203 CALL                             R34 1 1
      204 GETIMPORT                        R35 K8 [require]
      206 GETTABLEKS                       R36 R0 K29 ["Src"]
      208 GETTABLEKS                       R36 R36 K43 ["Controllers"]
      210 GETTABLEKS                       R36 R36 K51 ["GameMetadataController"]
      212 CALL                             R35 1 1
      213 GETIMPORT                        R36 K8 [require]
      215 GETTABLEKS                       R37 R0 K29 ["Src"]
      217 GETTABLEKS                       R37 R37 K43 ["Controllers"]
      219 GETTABLEKS                       R37 R37 K52 ["SocialController"]
      221 CALL                             R36 1 1
      222 GETIMPORT                        R37 K8 [require]
      224 GETTABLEKS                       R38 R0 K29 ["Src"]
      226 GETTABLEKS                       R38 R38 K13 ["Util"]
      228 GETTABLEKS                       R38 R38 K53 ["IsLikelyCollaboratorPrefetchEnabled"]
      230 CALL                             R37 1 1
      231 MOVE                             R38 R37
      232 CALL                             R38 0 1
      233 LOADNIL                          R39
      234 JUMPIFNOT                        R38 ; [+10]
      235 GETIMPORT                        R40 K8 [require]
      237 GETTABLEKS                       R41 R0 K29 ["Src"]
      239 GETTABLEKS                       R41 R41 K43 ["Controllers"]
      241 GETTABLEKS                       R41 R41 K54 ["LikelyCollaboratorsController"]
      243 CALL                             R40 1 1
      244 MOVE                             R39 R40
      245 GETIMPORT                        R40 K8 [require]
      247 GETTABLEKS                       R41 R0 K29 ["Src"]
      249 GETTABLEKS                       R41 R41 K55 ["Actions"]
      251 GETTABLEKS                       R41 R41 K56 ["ResetStore"]
      253 CALL                             R40 1 1
      254 GETIMPORT                        R41 K4 [game]
      256 LOADK                            R43 K57 ["StudioService"]
      257 NAMECALL                         R41 R41 K58 ["GetService"]
      259 CALL                             R41 2 1
      260 GETIMPORT                        R42 K8 [require]
      262 GETTABLEKS                       R43 R0 K29 ["Src"]
      264 GETTABLEKS                       R43 R43 K42 ["Networking"]
      266 GETTABLEKS                       R43 R43 K59 ["Http"]
      268 CALL                             R42 1 1
      269 GETIMPORT                        R43 K4 [game]
      271 LOADK                            R45 K60 ["HttpService"]
      272 NAMECALL                         R43 R43 K58 ["GetService"]
      274 CALL                             R43 2 1
      275 GETIMPORT                        R44 K8 [require]
      277 GETTABLEKS                       R45 R0 K29 ["Src"]
      279 GETTABLEKS                       R45 R45 K13 ["Util"]
      281 GETTABLEKS                       R45 R45 K61 ["IsTeamCreateEnabled"]
      283 CALL                             R44 1 1
      284 GETIMPORT                        R45 K8 [require]
      286 GETTABLEKS                       R46 R0 K9 ["Packages"]
      288 GETTABLEKS                       R46 R46 K62 ["TelemetryProtocol"]
      290 CALL                             R45 1 1
      291 GETTABLEKS                       R46 R45 K63 ["new"]
      293 CALL                             R46 0 1
      294 GETIMPORT                        R47 K4 [game]
      296 LOADK                            R49 K64 ["AddVerifyAgeActionToLogoutMenu"]
      297 NAMECALL                         R47 R47 K6 ["GetFastFlag"]
      299 CALL                             R47 2 1
      300 GETIMPORT                        R48 K4 [game]
      302 LOADK                            R50 K65 ["UpsellCollabSafety2"]
      303 NAMECALL                         R48 R48 K6 ["GetFastFlag"]
      305 CALL                             R48 2 1
      306 GETIMPORT                        R49 K8 [require]
      308 GETTABLEKS                       R50 R0 K29 ["Src"]
      310 GETTABLEKS                       R50 R50 K13 ["Util"]
      312 GETTABLEKS                       R50 R50 K66 ["Telemetry"]
      314 GETTABLEKS                       R50 R50 K67 ["FetchAMPStatusFailureEvent"]
      316 CALL                             R49 1 1
      317 GETIMPORT                        R50 K8 [require]
      319 GETTABLEKS                       R51 R0 K29 ["Src"]
      321 GETTABLEKS                       R51 R51 K13 ["Util"]
      323 GETTABLEKS                       R51 R51 K66 ["Telemetry"]
      325 GETTABLEKS                       R51 R51 K68 ["SafetyUpsellBannerShownEvent"]
      327 CALL                             R50 1 1
      328 DUPTABLE                         R51 K74 [{["Uri"], ["Text"] = "placeholder", ["Enabled"] = True}]
      329 DUPTABLE                         R52 K83 [{["DataModel"] = "Standalone", ["PluginId"] = "LogoutMenu", ["Category"] = "Settings", ["ItemId"] = "UserIsAMPAgeVerified"}]
      330 SETTABLEKS                       R52 R51 K69 ["Uri"]
      332 GETIMPORT                        R52 K4 [game]
      334 LOADK                            R54 K84 ["UpsellTreatAMPErrorAsShowBanner"]
      335 NAMECALL                         R52 R52 K6 ["GetFastFlag"]
      337 CALL                             R52 2 1
      338 GETIMPORT                        R53 K4 [game]
      340 LOADK                            R55 K85 ["UpsellTreatAMPActionableAsShowBanner"]
      341 NAMECALL                         R53 R53 K6 ["GetFastFlag"]
      343 CALL                             R53 2 1
      344 GETIMPORT                        R54 K4 [game]
      346 LOADK                            R56 K86 ["UpsellCollabTrustedConnection2"]
      347 NAMECALL                         R54 R54 K6 ["GetFastFlag"]
      349 CALL                             R54 2 1
      350 NEWCLOSURE                       R55 P0
      351 CAPTURE                          VAL R16
      352 CAPTURE                          VAL R40
      353 CAPTURE                          VAL R2
      354 CAPTURE                          VAL R27
      355 CAPTURE                          VAL R32
      356 CAPTURE                          VAL R6
      357 CAPTURE                          VAL R28
      358 CAPTURE                          VAL R29
      359 CAPTURE                          VAL R30
      360 CAPTURE                          VAL R33
      361 CAPTURE                          VAL R34
      362 CAPTURE                          VAL R35
      363 CAPTURE                          VAL R36
      364 CAPTURE                          VAL R38
      365 CAPTURE                          REF R39
      366 CAPTURE                          VAL R31
      367 CAPTURE                          VAL R5
      368 CAPTURE                          VAL R3
      369 CAPTURE                          VAL R19
      370 CAPTURE                          VAL R15
      371 CAPTURE                          VAL R21
      372 CAPTURE                          VAL R22
      373 CAPTURE                          VAL R8
      374 CAPTURE                          VAL R11
      375 CAPTURE                          VAL R10
      376 CAPTURE                          VAL R54
      377 CAPTURE                          VAL R44
      378 CAPTURE                          VAL R42
      379 CAPTURE                          VAL R43
      380 CAPTURE                          VAL R46
      381 CAPTURE                          VAL R49
      382 CAPTURE                          VAL R41
      383 CAPTURE                          VAL R52
      384 CAPTURE                          VAL R53
      385 CAPTURE                          VAL R47
      386 CAPTURE                          VAL R51
      387 CAPTURE                          VAL R50
      388 SETTABLEKS                       R55 R26 K87 ["init"]
      390 DUPCLOSURE                       R55 K88 [PROTO_21]
      391 CAPTURE                          VAL R44
      392 CAPTURE                          VAL R48
      393 CAPTURE                          VAL R54
      394 SETTABLEKS                       R55 R26 K89 ["didUpdate"]
      396 DUPCLOSURE                       R55 K90 [PROTO_22]
      397 SETTABLEKS                       R55 R26 K91 ["componentWillUnmount"]
      399 DUPCLOSURE                       R55 K92 [PROTO_23]
      400 CAPTURE                          VAL R20
      401 CAPTURE                          VAL R7
      402 CAPTURE                          VAL R9
      403 CAPTURE                          VAL R2
      404 CAPTURE                          VAL R24
      405 CAPTURE                          VAL R48
      406 CAPTURE                          VAL R54
      407 CAPTURE                          VAL R25
      408 CAPTURE                          VAL R15
      409 CAPTURE                          VAL R18
      410 CAPTURE                          VAL R17
      411 CAPTURE                          VAL R13
      412 CAPTURE                          VAL R1
      413 CAPTURE                          VAL R14
      414 SETTABLEKS                       R55 R26 K93 ["render"]
      416 CLOSEUPVALS                      R39
      417 RETURN                           R26 1
