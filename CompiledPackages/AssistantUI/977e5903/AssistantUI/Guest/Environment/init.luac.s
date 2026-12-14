PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+7]
        3 GETUPVAL                         R0 1
        4 LOADB                            R2 0
        5 NAMECALL                         R0 R0 K0 ["GenerateGUID"]
        7 CALL                             R0 2 1
        8 SETUPVAL                         R0 0
        9 GETUPVAL                         R1 0
       10 FASTCALL2K                       ASSERT R1 K1 ; [+4]
       12 LOADK                            R2 K1 ["Failed to generate studio session ID"]
       13 GETIMPORT                        R0 K3 [assert]
       15 CALL                             R0 2 0
       16 GETUPVAL                         R0 0
       17 RETURN                           R0 1

PROTO_1:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_2:
        0 LOADB                            R0 1
        1 RETURN                           R0 1

PROTO_3:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_4:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_5:
        0 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["LocalPlayer"]
        3 FASTCALL2K                       ASSERT R0 K1 ; [+5]
        5 MOVE                             R2 R0
        6 LOADK                            R3 K1 ["LocalPlayer is nil"]
        7 GETIMPORT                        R1 K3 [assert]
        9 CALL                             R1 2 0
       10 GETTABLEKS                       R1 R0 K4 ["UserId"]
       12 RETURN                           R1 1

PROTO_7:
        0 GETIMPORT                        R0 K1 [game]
        2 GETTABLEKS                       R0 R0 K2 ["GameId"]
        4 RETURN                           R0 1

PROTO_8:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_9:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_10:
        0 GETUPVAL                         R0 1
        1 SETUPVAL                         R0 0
        2 LOADNIL                          R0
        3 SETUPVAL                         R0 1
        4 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+7]
        3 GETUPVAL                         R0 1
        4 LOADB                            R2 0
        5 NAMECALL                         R0 R0 K0 ["GenerateGUID"]
        7 CALL                             R0 2 1
        8 SETUPVAL                         R0 0
        9 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+17]
        2 GETUPVAL                         R1 1
        3 JUMPIFNOTEQKNIL                  R1 ; [+7]
        5 GETUPVAL                         R1 2
        6 LOADB                            R3 0
        7 NAMECALL                         R1 R1 K0 ["GenerateGUID"]
        9 CALL                             R1 2 1
       10 SETUPVAL                         R1 1
       11 GETUPVAL                         R2 1
       12 FASTCALL2K                       ASSERT R2 K1 ; [+4]
       14 LOADK                            R3 K1 ["Failed to generate studio session ID"]
       15 GETIMPORT                        R1 K3 [assert]
       17 CALL                             R1 2 0
       18 GETUPVAL                         R0 1
       19 RETURN                           R0 1

PROTO_13:
        0 DUPTABLE                         R0 K4 [{[1] = "", ["ImageRectOffset"], ["ImageRectSize"]}]
        1 GETIMPORT                        R1 K7 [Vector2.new]
        3 LOADN                            R2 0
        4 LOADN                            R3 0
        5 CALL                             R1 2 1
        6 SETTABLEKS                       R1 R0 K2 ["ImageRectOffset"]
        8 GETIMPORT                        R1 K7 [Vector2.new]
       10 LOADN                            R2 16
       11 LOADN                            R3 16
       12 CALL                             R1 2 1
       13 SETTABLEKS                       R1 R0 K3 ["ImageRectSize"]
       15 RETURN                           R0 1

PROTO_14:
        0 GETTABLEKS                       R1 R0 K0 ["Source"]
        2 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["CreateWebStreamClient"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["RequestAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_17:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 NAMECALL                         R2 R2 K0 ["JSONEncode"]
        4 CALL                             R2 2 -1
        5 RETURN                           R2 -1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["JSONDecode"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_19:
        0 NEWTABLE                         R0 0 0
        2 RETURN                           R0 1

PROTO_20:
        0 RETURN                           R0 0

PROTO_21:
        0 GETTABLEKS                       R1 R0 K0 ["script"]
        2 GETTABLEKS                       R2 R0 K1 ["source"]
        4 SETTABLEKS                       R2 R1 K2 ["Source"]
        6 RETURN                           R0 0

PROTO_22:
        0 SETTABLEKS                       R1 R0 K0 ["Source"]
        2 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getEngineFeature"]
        3 LOADK                            R3 K1 ["AsyncRenamesUsedInLuaApps"]
        4 CALL                             R2 1 1
        5 JUMPIFNOT                        R2 ; [+7]
        6 GETUPVAL                         R2 1
        7 MOVE                             R4 R0
        8 MOVE                             R5 R1
        9 NAMECALL                         R2 R2 K2 ["GetFreeModelsAsync"]
       11 CALL                             R2 3 -1
       12 RETURN                           R2 -1
       13 GETUPVAL                         R2 1
       14 MOVE                             R4 R0
       15 MOVE                             R5 R1
       16 NAMECALL                         R2 R2 K3 ["GetFreeModels"]
       18 CALL                             R2 3 -1
       19 RETURN                           R2 -1

PROTO_24:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R0
        2 MOVE                             R6 R1
        3 MOVE                             R7 R2
        4 NAMECALL                         R3 R3 K0 ["GenerateModelAsync"]
        6 CALL                             R3 4 -1
        7 RETURN                           R3 -1

PROTO_25:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["CaptureScreenshot"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_26:
        0 RETURN                           R0 0

PROTO_27:
        0 DUPCLOSURE                       R0 K0 [PROTO_26]
        1 RETURN                           R0 1

PROTO_28:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["CreateMeshPartAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_29:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Decal"]
        3 CALL                             R1 1 1
        4 LOADK                            R3 K4 ["rbxassetid://"]
        5 MOVE                             R4 R0
        6 CONCAT                           R2 R3 R4
        7 SETTABLEKS                       R2 R1 K5 ["Texture"]
        9 RETURN                           R1 1

PROTO_30:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Decal"]
        3 CALL                             R1 1 1
        4 LOADK                            R3 K4 ["rbxassetid://"]
        5 MOVE                             R4 R0
        6 CONCAT                           R2 R3 R4
        7 SETTABLEKS                       R2 R1 K5 ["ColorMap"]
        9 RETURN                           R1 1

PROTO_31:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Sound"]
        3 CALL                             R1 1 1
        4 LOADK                            R3 K4 ["rbxassetid://"]
        5 MOVE                             R4 R0
        6 CONCAT                           R2 R3 R4
        7 SETTABLEKS                       R2 R1 K5 ["SoundId"]
        9 RETURN                           R1 1

PROTO_32:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["VideoFrame"]
        3 CALL                             R1 1 1
        4 LOADK                            R3 K4 ["rbxassetid://"]
        5 MOVE                             R4 R0
        6 CONCAT                           R2 R3 R4
        7 SETTABLEKS                       R2 R1 K5 ["Video"]
        9 GETIMPORT                        R2 K8 [UDim2.fromScale]
       11 LOADN                            R3 1
       12 LOADN                            R4 1
       13 CALL                             R2 2 1
       14 SETTABLEKS                       R2 R1 K9 ["Size"]
       16 RETURN                           R1 1

PROTO_33:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_34:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_35:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_36:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["BranchService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_37:
        0 GETIMPORT                        R0 K1 [game]
        2 GETTABLEKS                       R0 R0 K2 ["PlaceId"]
        4 RETURN                           R0 1

PROTO_38:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetLogHistory"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_39:
        0 RETURN                           R0 0

PROTO_40:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_41:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_42:
        0 GETIMPORT                        R0 K1 [require]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["Util"]
        5 GETTABLEKS                       R1 R1 K3 ["PrimitiveGen"]
        7 GETTABLEKS                       R1 R1 K4 ["PrimitiveGenMockData"]
        9 CALL                             R0 1 1
       10 GETTABLEKS                       R1 R0 K5 ["MockFerrisWheelResult"]
       12 RETURN                           R1 1

PROTO_43:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getStandardHandlers"]
        3 CALL                             R0 0 1
        4 LOADNIL                          R1
        5 LOADNIL                          R2
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          REF R1
        8 CAPTURE                          UPVAL U1
        9 LOADNIL                          R4
       10 NEWTABLE                         R5 128 0
       12 GETUPVAL                         R6 2
       13 SETTABLEKS                       R6 R5 K1 ["EventLogger"]
       15 GETUPVAL                         R6 3
       16 GETTABLEKS                       R6 R6 K2 ["new"]
       18 CALL                             R6 0 1
       19 SETTABLEKS                       R6 R5 K3 ["Destroying"]
       21 LOADK                            R6 K4 [""]
       22 SETTABLEKS                       R6 R5 K5 ["apisUrl"]
       24 DUPCLOSURE                       R6 K6 [PROTO_1]
       25 SETTABLEKS                       R6 R5 K7 ["isRobloxScriptSecurity"]
       27 DUPCLOSURE                       R6 K8 [PROTO_2]
       28 SETTABLEKS                       R6 R5 K9 ["isCompactionExperimentEnabled"]
       30 DUPCLOSURE                       R6 K10 [PROTO_3]
       31 SETTABLEKS                       R6 R5 K11 ["getEngineFeature"]
       33 DUPCLOSURE                       R6 K12 [PROTO_4]
       34 SETTABLEKS                       R6 R5 K13 ["hasUI"]
       36 DUPCLOSURE                       R6 K14 [PROTO_5]
       37 SETTABLEKS                       R6 R5 K15 ["getSystemPrompt"]
       39 DUPCLOSURE                       R6 K16 [PROTO_6]
       40 CAPTURE                          UPVAL U4
       41 SETTABLEKS                       R6 R5 K17 ["getUserId"]
       43 DUPCLOSURE                       R6 K18 [PROTO_7]
       44 SETTABLEKS                       R6 R5 K19 ["getGameId"]
       46 DUPCLOSURE                       R6 K20 [PROTO_8]
       47 SETTABLEKS                       R6 R5 K21 ["getPlaceSessionInfoAsync"]
       49 DUPCLOSURE                       R6 K22 [PROTO_9]
       50 SETTABLEKS                       R6 R5 K23 ["getSelectionAsync"]
       52 SETTABLEKS                       R3 R5 K24 ["getStudioSessionId"]
       54 NEWCLOSURE                       R6 P10
       55 CAPTURE                          REF R1
       56 CAPTURE                          REF R2
       57 SETTABLEKS                       R6 R5 K25 ["resetStudioSessionId"]
       59 NEWCLOSURE                       R6 P11
       60 CAPTURE                          REF R2
       61 CAPTURE                          UPVAL U1
       62 SETTABLEKS                       R6 R5 K26 ["reserveNextStudioSessionId"]
       64 NEWCLOSURE                       R6 P12
       65 CAPTURE                          REF R2
       66 CAPTURE                          REF R1
       67 CAPTURE                          UPVAL U1
       68 SETTABLEKS                       R6 R5 K27 ["getNextStudioSessionId"]
       70 GETUPVAL                         R6 5
       71 LOADK                            R7 K28 ["copyToClipboard"]
       72 CALL                             R6 1 1
       73 SETTABLEKS                       R6 R5 K28 ["copyToClipboard"]
       75 GETUPVAL                         R6 5
       76 LOADK                            R7 K29 ["openAssetManager"]
       77 CALL                             R6 1 1
       78 SETTABLEKS                       R6 R5 K29 ["openAssetManager"]
       80 GETUPVAL                         R6 5
       81 LOADK                            R7 K30 ["browseAssetsAsync"]
       82 CALL                             R6 1 1
       83 SETTABLEKS                       R6 R5 K30 ["browseAssetsAsync"]
       85 DUPCLOSURE                       R6 K31 [PROTO_13]
       86 SETTABLEKS                       R6 R5 K32 ["getClassIcon"]
       88 GETTABLEKS                       R6 R0 K33 ["startRecording"]
       90 SETTABLEKS                       R6 R5 K33 ["startRecording"]
       92 GETTABLEKS                       R6 R0 K34 ["endRecording"]
       94 SETTABLEKS                       R6 R5 K34 ["endRecording"]
       96 DUPCLOSURE                       R6 K35 [PROTO_14]
       97 SETTABLEKS                       R6 R5 K36 ["getScriptSource"]
       99 GETUPVAL                         R6 5
      100 LOADK                            R7 K37 ["openScriptAsync"]
      101 CALL                             R6 1 1
      102 SETTABLEKS                       R6 R5 K37 ["openScriptAsync"]
      104 DUPTABLE                         R6 K41 [{"createWebStreamClient", "requestAsync", "openUrl"}]
      105 DUPCLOSURE                       R7 K42 [PROTO_15]
      106 CAPTURE                          UPVAL U1
      107 SETTABLEKS                       R7 R6 K38 ["createWebStreamClient"]
      109 DUPCLOSURE                       R7 K43 [PROTO_16]
      110 CAPTURE                          UPVAL U1
      111 SETTABLEKS                       R7 R6 K39 ["requestAsync"]
      113 GETUPVAL                         R7 5
      114 LOADK                            R8 K40 ["openUrl"]
      115 CALL                             R7 1 1
      116 SETTABLEKS                       R7 R6 K40 ["openUrl"]
      118 SETTABLEKS                       R6 R5 K44 ["http"]
      120 DUPTABLE                         R6 K47 [{"encodeAsync", "decodeAsync"}]
      121 DUPCLOSURE                       R7 K48 [PROTO_17]
      122 CAPTURE                          UPVAL U1
      123 SETTABLEKS                       R7 R6 K45 ["encodeAsync"]
      125 DUPCLOSURE                       R7 K49 [PROTO_18]
      126 CAPTURE                          UPVAL U1
      127 SETTABLEKS                       R7 R6 K46 ["decodeAsync"]
      129 SETTABLEKS                       R6 R5 K50 ["json"]
      131 DUPTABLE                         R6 K53 [{"get", "set"}]
      132 DUPCLOSURE                       R7 K54 [PROTO_19]
      133 SETTABLEKS                       R7 R6 K51 ["get"]
      135 DUPCLOSURE                       R7 K55 [PROTO_20]
      136 SETTABLEKS                       R7 R6 K52 ["set"]
      138 SETTABLEKS                       R6 R5 K56 ["selection"]
      140 DUPTABLE                         R6 K61 [{"getUniqueId", "getInstanceFromUniqueId", "pickInstanceAsync", "resolveInstanceByPathAsync"}]
      141 GETUPVAL                         R7 5
      142 LOADK                            R8 K57 ["getUniqueId"]
      143 CALL                             R7 1 1
      144 SETTABLEKS                       R7 R6 K57 ["getUniqueId"]
      146 GETUPVAL                         R7 5
      147 LOADK                            R8 K58 ["getInstanceFromUniqueId"]
      148 CALL                             R7 1 1
      149 SETTABLEKS                       R7 R6 K58 ["getInstanceFromUniqueId"]
      151 GETUPVAL                         R7 5
      152 LOADK                            R8 K59 ["pickInstanceAsync"]
      153 CALL                             R7 1 1
      154 SETTABLEKS                       R7 R6 K59 ["pickInstanceAsync"]
      156 GETUPVAL                         R7 5
      157 LOADK                            R8 K60 ["resolveInstanceByPathAsync"]
      158 CALL                             R7 1 1
      159 SETTABLEKS                       R7 R6 K60 ["resolveInstanceByPathAsync"]
      161 SETTABLEKS                       R6 R5 K62 ["instances"]
      163 DUPTABLE                         R6 K81 [{"executeLuau", "multiEdit", "marketplaceInsertion", "materialGen", "meshGen", "layoutGen", "animationGen", "animationFromVideo", "avatarAutoSetup", "avatarGen", "screenCapture", "pluginCapture", "pluginActivation", "uploadImage", "assetSearch", "listPlace", "placeSession", "assetInsert"}]
      164 DUPTABLE                         R7 K84 [{"loadCode", "stopCode"}]
      165 GETUPVAL                         R8 5
      166 LOADK                            R9 K82 ["loadCode"]
      167 CALL                             R8 1 1
      168 SETTABLEKS                       R8 R7 K82 ["loadCode"]
      170 GETUPVAL                         R8 5
      171 LOADK                            R9 K83 ["stopCode"]
      172 CALL                             R8 1 1
      173 SETTABLEKS                       R8 R7 K83 ["stopCode"]
      175 SETTABLEKS                       R7 R6 K63 ["executeLuau"]
      177 DUPTABLE                         R7 K87 [{"updateScriptSourceAsync", "applyScriptSourceDirectly"}]
      178 DUPCLOSURE                       R8 K88 [PROTO_21]
      179 SETTABLEKS                       R8 R7 K85 ["updateScriptSourceAsync"]
      181 DUPCLOSURE                       R8 K89 [PROTO_22]
      182 SETTABLEKS                       R8 R7 K86 ["applyScriptSourceDirectly"]
      184 SETTABLEKS                       R7 R6 K64 ["multiEdit"]
      186 DUPTABLE                         R7 K92 [{"getFreeModelsAsync", "loadAssetAsync"}]
      187 NEWCLOSURE                       R8 P23
      188 CAPTURE                          REF R4
      189 CAPTURE                          UPVAL U6
      190 SETTABLEKS                       R8 R7 K90 ["getFreeModelsAsync"]
      192 GETUPVAL                         R8 7
      193 GETTABLEKS                       R8 R8 K93 ["getStandardHandler"]
      195 GETUPVAL                         R9 8
      196 CALL                             R8 1 1
      197 SETTABLEKS                       R8 R7 K91 ["loadAssetAsync"]
      199 SETTABLEKS                       R7 R6 K65 ["marketplaceInsertion"]
      201 DUPTABLE                         R7 K96 [{"generateMaterialVariantsAsync", "uploadMaterialsAsync"}]
      202 GETUPVAL                         R8 5
      203 LOADK                            R9 K94 ["generateMaterialVariantsAsync"]
      204 CALL                             R8 1 1
      205 SETTABLEKS                       R8 R7 K94 ["generateMaterialVariantsAsync"]
      207 GETUPVAL                         R8 5
      208 LOADK                            R9 K95 ["uploadMaterialsAsync"]
      209 CALL                             R8 1 1
      210 SETTABLEKS                       R8 R7 K95 ["uploadMaterialsAsync"]
      212 SETTABLEKS                       R7 R6 K66 ["materialGen"]
      214 DUPTABLE                         R7 K103 [{"generateModelAsync", "publishModelAsync", "loadAssetAsync", "activateScaleTool", "exportInstanceToGlbAsync", "exportMeshToGlbAsync", "loadModelFromUrlAsync"}]
      215 DUPCLOSURE                       R8 K104 [PROTO_24]
      216 CAPTURE                          UPVAL U9
      217 SETTABLEKS                       R8 R7 K97 ["generateModelAsync"]
      219 GETUPVAL                         R8 5
      220 LOADK                            R9 K98 ["publishModelAsync"]
      221 CALL                             R8 1 1
      222 SETTABLEKS                       R8 R7 K98 ["publishModelAsync"]
      224 GETUPVAL                         R8 7
      225 GETTABLEKS                       R8 R8 K93 ["getStandardHandler"]
      227 GETUPVAL                         R9 8
      228 CALL                             R8 1 1
      229 SETTABLEKS                       R8 R7 K91 ["loadAssetAsync"]
      231 GETUPVAL                         R8 5
      232 LOADK                            R9 K99 ["activateScaleTool"]
      233 CALL                             R8 1 1
      234 SETTABLEKS                       R8 R7 K99 ["activateScaleTool"]
      236 GETUPVAL                         R8 5
      237 LOADK                            R9 K100 ["exportInstanceToGlbAsync"]
      238 CALL                             R8 1 1
      239 SETTABLEKS                       R8 R7 K100 ["exportInstanceToGlbAsync"]
      241 GETUPVAL                         R8 5
      242 LOADK                            R9 K101 ["exportMeshToGlbAsync"]
      243 CALL                             R8 1 1
      244 SETTABLEKS                       R8 R7 K101 ["exportMeshToGlbAsync"]
      246 GETUPVAL                         R8 5
      247 LOADK                            R9 K102 ["loadModelFromUrlAsync"]
      248 CALL                             R8 1 1
      249 SETTABLEKS                       R8 R7 K102 ["loadModelFromUrlAsync"]
      251 SETTABLEKS                       R7 R6 K67 ["meshGen"]
      253 DUPTABLE                         R7 K105 [{"activateScaleTool"}]
      254 GETUPVAL                         R8 5
      255 LOADK                            R9 K99 ["activateScaleTool"]
      256 CALL                             R8 1 1
      257 SETTABLEKS                       R8 R7 K99 ["activateScaleTool"]
      259 SETTABLEKS                       R7 R6 K68 ["layoutGen"]
      261 GETUPVAL                         R8 10
      262 CALL                             R8 0 1
      263 JUMPIFNOT                        R8 ; [+7]
      264 DUPTABLE                         R7 K107 [{"generateAnimationAsync"}]
      265 GETUPVAL                         R8 5
      266 LOADK                            R9 K106 ["generateAnimationAsync"]
      267 CALL                             R8 1 1
      268 SETTABLEKS                       R8 R7 K106 ["generateAnimationAsync"]
      270 JUMP                             ; [+1]
      271 LOADNIL                          R7
      272 SETTABLEKS                       R7 R6 K69 ["animationGen"]
      274 GETUPVAL                         R8 11
      275 GETTABLEKS                       R8 R8 K108 ["FFlagAssistantAnimationFromVideoTool"]
      277 JUMPIF                           R8 ; [+4]
      278 GETUPVAL                         R8 11
      279 GETTABLEKS                       R8 R8 K109 ["FFlagAssistantAnimationFromVideoEnableExternalMCP"]
      281 JUMPIFNOT                        R8 ; [+42]
      282 DUPTABLE                         R7 K120 [{["statFileAsync"], ["fullProcessAsync"], ["createJobAsync"], ["getJobStatusAsync"], ["downloadJobResultAsync"], ["buildAssetAsync"], ["importKeyframeSequenceAsync"], ["loadKeyframeSequenceFromAssetIdAsync"], ["publishAnimationHeadlessAsync"] = }]
      283 GETUPVAL                         R8 5
      284 LOADK                            R9 K110 ["statFileAsync"]
      285 CALL                             R8 1 1
      286 SETTABLEKS                       R8 R7 K110 ["statFileAsync"]
      288 GETUPVAL                         R8 5
      289 LOADK                            R9 K111 ["fullProcessAsync"]
      290 CALL                             R8 1 1
      291 SETTABLEKS                       R8 R7 K111 ["fullProcessAsync"]
      293 GETUPVAL                         R8 5
      294 LOADK                            R9 K112 ["createJobAsync"]
      295 CALL                             R8 1 1
      296 SETTABLEKS                       R8 R7 K112 ["createJobAsync"]
      298 GETUPVAL                         R8 5
      299 LOADK                            R9 K113 ["getJobStatusAsync"]
      300 CALL                             R8 1 1
      301 SETTABLEKS                       R8 R7 K113 ["getJobStatusAsync"]
      303 GETUPVAL                         R8 5
      304 LOADK                            R9 K114 ["downloadJobResultAsync"]
      305 CALL                             R8 1 1
      306 SETTABLEKS                       R8 R7 K114 ["downloadJobResultAsync"]
      308 GETUPVAL                         R8 5
      309 LOADK                            R9 K115 ["buildAssetAsync"]
      310 CALL                             R8 1 1
      311 SETTABLEKS                       R8 R7 K115 ["buildAssetAsync"]
      313 GETUPVAL                         R8 5
      314 LOADK                            R9 K116 ["importKeyframeSequenceAsync"]
      315 CALL                             R8 1 1
      316 SETTABLEKS                       R8 R7 K116 ["importKeyframeSequenceAsync"]
      318 GETUPVAL                         R8 5
      319 LOADK                            R9 K117 ["loadKeyframeSequenceFromAssetIdAsync"]
      320 CALL                             R8 1 1
      321 SETTABLEKS                       R8 R7 K117 ["loadKeyframeSequenceFromAssetIdAsync"]
      323 JUMP                             ; [+1]
      324 LOADNIL                          R7
      325 SETTABLEKS                       R7 R6 K70 ["animationFromVideo"]
      327 GETUPVAL                         R8 11
      328 GETTABLEKS                       R8 R8 K121 ["FFlagAssistantAvatarAutoSetupTool"]
      330 JUMPIFNOT                        R8 ; [+22]
      331 DUPTABLE                         R7 K126 [{"autoSetupAsync", "cancelAutoSetup", "getClassificationPlan", "getMissingStageRequirements"}]
      332 GETUPVAL                         R8 5
      333 LOADK                            R9 K122 ["autoSetupAsync"]
      334 CALL                             R8 1 1
      335 SETTABLEKS                       R8 R7 K122 ["autoSetupAsync"]
      337 GETUPVAL                         R8 5
      338 LOADK                            R9 K123 ["cancelAutoSetup"]
      339 CALL                             R8 1 1
      340 SETTABLEKS                       R8 R7 K123 ["cancelAutoSetup"]
      342 GETUPVAL                         R8 5
      343 LOADK                            R9 K124 ["getClassificationPlan"]
      344 CALL                             R8 1 1
      345 SETTABLEKS                       R8 R7 K124 ["getClassificationPlan"]
      347 GETUPVAL                         R8 5
      348 LOADK                            R9 K125 ["getMissingStageRequirements"]
      349 CALL                             R8 1 1
      350 SETTABLEKS                       R8 R7 K125 ["getMissingStageRequirements"]
      352 JUMP                             ; [+1]
      353 LOADNIL                          R7
      354 SETTABLEKS                       R7 R6 K71 ["avatarAutoSetup"]
      356 GETUPVAL                         R8 11
      357 GETTABLEKS                       R8 R8 K127 ["FFlagAssistantAvatarGenTool"]
      359 JUMPIFNOT                        R8 ; [+7]
      360 DUPTABLE                         R7 K129 [{"generateAvatarAsync"}]
      361 GETUPVAL                         R8 5
      362 LOADK                            R9 K128 ["generateAvatarAsync"]
      363 CALL                             R8 1 1
      364 SETTABLEKS                       R8 R7 K128 ["generateAvatarAsync"]
      366 JUMP                             ; [+1]
      367 LOADNIL                          R7
      368 SETTABLEKS                       R7 R6 K72 ["avatarGen"]
      370 DUPTABLE                         R7 K132 [{"getImageDataBase64Async", "captureScreenshot"}]
      371 GETUPVAL                         R8 5
      372 LOADK                            R9 K130 ["getImageDataBase64Async"]
      373 CALL                             R8 1 1
      374 SETTABLEKS                       R8 R7 K130 ["getImageDataBase64Async"]
      376 DUPCLOSURE                       R8 K133 [PROTO_25]
      377 CAPTURE                          UPVAL U12
      378 SETTABLEKS                       R8 R7 K131 ["captureScreenshot"]
      380 SETTABLEKS                       R7 R6 K73 ["screenCapture"]
      382 DUPTABLE                         R7 K137 [{"listPluginGuisAsync", "capturePluginGuiByIdAsync", "focusPanelAsync"}]
      383 GETUPVAL                         R8 5
      384 LOADK                            R9 K138 ["pluginCapture.listPluginGuisAsync"]
      385 CALL                             R8 1 1
      386 SETTABLEKS                       R8 R7 K134 ["listPluginGuisAsync"]
      388 GETUPVAL                         R8 5
      389 LOADK                            R9 K139 ["pluginCapture.capturePluginGuiByIdAsync"]
      390 CALL                             R8 1 1
      391 SETTABLEKS                       R8 R7 K135 ["capturePluginGuiByIdAsync"]
      393 GETUPVAL                         R8 5
      394 LOADK                            R9 K140 ["pluginCapture.focusPanelAsync"]
      395 CALL                             R8 1 1
      396 SETTABLEKS                       R8 R7 K136 ["focusPanelAsync"]
      398 SETTABLEKS                       R7 R6 K74 ["pluginCapture"]
      400 DUPTABLE                         R7 K144 [{"listActionsAsync", "getActionStatesAsync", "activateActionAsync"}]
      401 GETUPVAL                         R8 5
      402 LOADK                            R9 K145 ["pluginActivation.listActionsAsync"]
      403 CALL                             R8 1 1
      404 SETTABLEKS                       R8 R7 K141 ["listActionsAsync"]
      406 GETUPVAL                         R8 5
      407 LOADK                            R9 K146 ["pluginActivation.getActionStatesAsync"]
      408 CALL                             R8 1 1
      409 SETTABLEKS                       R8 R7 K142 ["getActionStatesAsync"]
      411 GETUPVAL                         R8 5
      412 LOADK                            R9 K147 ["pluginActivation.activateActionAsync"]
      413 CALL                             R8 1 1
      414 SETTABLEKS                       R8 R7 K143 ["activateActionAsync"]
      416 SETTABLEKS                       R7 R6 K75 ["pluginActivation"]
      418 DUPTABLE                         R7 K151 [{"loadImageAsync", "publishAssetAsync", "searchAssetAsync"}]
      419 GETUPVAL                         R8 5
      420 LOADK                            R9 K148 ["loadImageAsync"]
      421 CALL                             R8 1 1
      422 SETTABLEKS                       R8 R7 K148 ["loadImageAsync"]
      424 GETUPVAL                         R8 5
      425 LOADK                            R9 K149 ["publishAssetAsync"]
      426 CALL                             R8 1 1
      427 SETTABLEKS                       R8 R7 K149 ["publishAssetAsync"]
      429 GETUPVAL                         R8 5
      430 LOADK                            R9 K150 ["searchAssetAsync"]
      431 CALL                             R8 1 1
      432 SETTABLEKS                       R8 R7 K150 ["searchAssetAsync"]
      434 SETTABLEKS                       R7 R6 K76 ["uploadImage"]
      436 DUPTABLE                         R7 K158 [{"getStudioIdentity", "searchCreatorInventoryAsync", "fetchUserGroupsAsync", "searchCreatorStoreAssetsAsync", "getThumbnailsUrl", "getCreatorHubUrl"}]
      437 GETUPVAL                         R8 5
      438 LOADK                            R9 K159 ["assetSearch.getStudioIdentity"]
      439 CALL                             R8 1 1
      440 SETTABLEKS                       R8 R7 K152 ["getStudioIdentity"]
      442 GETUPVAL                         R8 5
      443 LOADK                            R9 K160 ["assetSearch.searchCreatorInventoryAsync"]
      444 CALL                             R8 1 1
      445 SETTABLEKS                       R8 R7 K153 ["searchCreatorInventoryAsync"]
      447 GETUPVAL                         R8 5
      448 LOADK                            R9 K161 ["assetSearch.fetchUserGroupsAsync"]
      449 CALL                             R8 1 1
      450 SETTABLEKS                       R8 R7 K154 ["fetchUserGroupsAsync"]
      452 GETUPVAL                         R8 5
      453 LOADK                            R9 K162 ["assetSearch.searchCreatorStoreAssetsAsync"]
      454 CALL                             R8 1 1
      455 SETTABLEKS                       R8 R7 K155 ["searchCreatorStoreAssetsAsync"]
      457 GETUPVAL                         R8 5
      458 LOADK                            R9 K163 ["assetSearch.getThumbnailsUrl"]
      459 CALL                             R8 1 1
      460 SETTABLEKS                       R8 R7 K156 ["getThumbnailsUrl"]
      462 GETUPVAL                         R8 5
      463 LOADK                            R9 K164 ["assetSearch.getCreatorHubUrl"]
      464 CALL                             R8 1 1
      465 SETTABLEKS                       R8 R7 K157 ["getCreatorHubUrl"]
      467 SETTABLEKS                       R7 R6 K77 ["assetSearch"]
      469 DUPTABLE                         R7 K172 [{"getRecentPlaces", "getRecentLocalFiles", "getRootPlaceIdsAsync", "searchExperiencesAsync", "getGroupsAsync", "getTemplatesAsync", "getUniversePlacesAsync"}]
      470 GETUPVAL                         R8 5
      471 LOADK                            R9 K173 ["listPlace.getRecentPlaces"]
      472 CALL                             R8 1 1
      473 SETTABLEKS                       R8 R7 K165 ["getRecentPlaces"]
      475 GETUPVAL                         R8 5
      476 LOADK                            R9 K174 ["listPlace.getRecentLocalFiles"]
      477 CALL                             R8 1 1
      478 SETTABLEKS                       R8 R7 K166 ["getRecentLocalFiles"]
      480 GETUPVAL                         R8 5
      481 LOADK                            R9 K175 ["listPlace.getRootPlaceIdsAsync"]
      482 CALL                             R8 1 1
      483 SETTABLEKS                       R8 R7 K167 ["getRootPlaceIdsAsync"]
      485 GETUPVAL                         R8 5
      486 LOADK                            R9 K176 ["listPlace.searchExperiencesAsync"]
      487 CALL                             R8 1 1
      488 SETTABLEKS                       R8 R7 K168 ["searchExperiencesAsync"]
      490 GETUPVAL                         R8 5
      491 LOADK                            R9 K177 ["listPlace.getGroupsAsync"]
      492 CALL                             R8 1 1
      493 SETTABLEKS                       R8 R7 K169 ["getGroupsAsync"]
      495 GETUPVAL                         R8 5
      496 LOADK                            R9 K178 ["listPlace.getTemplatesAsync"]
      497 CALL                             R8 1 1
      498 SETTABLEKS                       R8 R7 K170 ["getTemplatesAsync"]
      500 GETUPVAL                         R8 5
      501 LOADK                            R9 K179 ["listPlace.getUniversePlacesAsync"]
      502 CALL                             R8 1 1
      503 SETTABLEKS                       R8 R7 K171 ["getUniversePlacesAsync"]
      505 SETTABLEKS                       R7 R6 K78 ["listPlace"]
      507 DUPTABLE                         R7 K186 [{"openPlaceAsync", "replacePlaceAsync", "openFileAsync", "getUniverseIdAsync", "closePlaceAsync", "connectPlaceSessions"}]
      508 GETUPVAL                         R8 5
      509 LOADK                            R9 K187 ["placeSession.openPlaceAsync"]
      510 CALL                             R8 1 1
      511 SETTABLEKS                       R8 R7 K180 ["openPlaceAsync"]
      513 GETUPVAL                         R8 5
      514 LOADK                            R9 K188 ["placeSession.replacePlaceAsync"]
      515 CALL                             R8 1 1
      516 SETTABLEKS                       R8 R7 K181 ["replacePlaceAsync"]
      518 GETUPVAL                         R8 5
      519 LOADK                            R9 K189 ["placeSession.openFileAsync"]
      520 CALL                             R8 1 1
      521 SETTABLEKS                       R8 R7 K182 ["openFileAsync"]
      523 GETUPVAL                         R8 5
      524 LOADK                            R9 K190 ["placeSession.getUniverseIdAsync"]
      525 CALL                             R8 1 1
      526 SETTABLEKS                       R8 R7 K183 ["getUniverseIdAsync"]
      528 GETUPVAL                         R8 5
      529 LOADK                            R9 K191 ["placeSession.closePlaceAsync"]
      530 CALL                             R8 1 1
      531 SETTABLEKS                       R8 R7 K184 ["closePlaceAsync"]
      533 DUPCLOSURE                       R8 K192 [PROTO_27]
      534 SETTABLEKS                       R8 R7 K185 ["connectPlaceSessions"]
      536 SETTABLEKS                       R7 R6 K79 ["placeSession"]
      538 DUPTABLE                         R7 K204 [{"getObjects", "getItemDetailsAsync", "loadPackageAssetAsync", "insertAudioAsset", "getAudioApiByDefault", "assignSourceAssetId", "createMeshPartAsync", "createDecal", "createDecalFromImage", "createSound", "createVideoFrame"}]
      539 GETUPVAL                         R8 5
      540 LOADK                            R9 K205 ["assetInsert.getObjects"]
      541 CALL                             R8 1 1
      542 SETTABLEKS                       R8 R7 K193 ["getObjects"]
      544 GETUPVAL                         R8 5
      545 LOADK                            R9 K206 ["assetInsert.getItemDetailsAsync"]
      546 CALL                             R8 1 1
      547 SETTABLEKS                       R8 R7 K194 ["getItemDetailsAsync"]
      549 GETUPVAL                         R8 5
      550 LOADK                            R9 K207 ["assetInsert.loadPackageAssetAsync"]
      551 CALL                             R8 1 1
      552 SETTABLEKS                       R8 R7 K195 ["loadPackageAssetAsync"]
      554 GETUPVAL                         R8 5
      555 LOADK                            R9 K208 ["assetInsert.insertAudioAsset"]
      556 CALL                             R8 1 1
      557 SETTABLEKS                       R8 R7 K196 ["insertAudioAsset"]
      559 GETUPVAL                         R8 5
      560 LOADK                            R9 K209 ["assetInsert.getAudioApiByDefault"]
      561 CALL                             R8 1 1
      562 SETTABLEKS                       R8 R7 K197 ["getAudioApiByDefault"]
      564 GETUPVAL                         R8 5
      565 LOADK                            R9 K210 ["assetInsert.assignSourceAssetId"]
      566 CALL                             R8 1 1
      567 SETTABLEKS                       R8 R7 K198 ["assignSourceAssetId"]
      569 DUPCLOSURE                       R8 K211 [PROTO_28]
      570 CAPTURE                          UPVAL U8
      571 SETTABLEKS                       R8 R7 K199 ["createMeshPartAsync"]
      573 DUPCLOSURE                       R8 K212 [PROTO_29]
      574 SETTABLEKS                       R8 R7 K200 ["createDecal"]
      576 DUPCLOSURE                       R8 K213 [PROTO_30]
      577 SETTABLEKS                       R8 R7 K201 ["createDecalFromImage"]
      579 DUPCLOSURE                       R8 K214 [PROTO_31]
      580 SETTABLEKS                       R8 R7 K202 ["createSound"]
      582 DUPCLOSURE                       R8 K215 [PROTO_32]
      583 SETTABLEKS                       R8 R7 K203 ["createVideoFrame"]
      585 SETTABLEKS                       R7 R6 K80 ["assetInsert"]
      587 SETTABLEKS                       R6 R5 K216 ["tools"]
      589 GETUPVAL                         R6 5
      590 LOADK                            R7 K217 ["convertImageDataToTempIdAsync"]
      591 CALL                             R6 1 1
      592 SETTABLEKS                       R6 R5 K217 ["convertImageDataToTempIdAsync"]
      594 GETUPVAL                         R6 5
      595 LOADK                            R7 K218 ["releaseTempIdAsync"]
      596 CALL                             R6 1 1
      597 SETTABLEKS                       R6 R5 K218 ["releaseTempIdAsync"]
      599 GETUPVAL                         R6 5
      600 LOADK                            R7 K219 ["getSettingsAsync"]
      601 CALL                             R6 1 1
      602 SETTABLEKS                       R6 R5 K219 ["getSettingsAsync"]
      604 GETUPVAL                         R6 5
      605 LOADK                            R7 K220 ["setSettingsAsync"]
      606 CALL                             R6 1 1
      607 SETTABLEKS                       R6 R5 K220 ["setSettingsAsync"]
      609 GETUPVAL                         R6 5
      610 LOADK                            R7 K221 ["getUserSettingsAsync"]
      611 CALL                             R6 1 1
      612 SETTABLEKS                       R6 R5 K221 ["getUserSettingsAsync"]
      614 GETUPVAL                         R6 5
      615 LOADK                            R7 K222 ["setUserSettingsAsync"]
      616 CALL                             R6 1 1
      617 SETTABLEKS                       R6 R5 K222 ["setUserSettingsAsync"]
      619 GETUPVAL                         R6 5
      620 LOADK                            R7 K223 ["getPluginSetting"]
      621 CALL                             R6 1 1
      622 SETTABLEKS                       R6 R5 K223 ["getPluginSetting"]
      624 GETUPVAL                         R6 5
      625 LOADK                            R7 K224 ["setPluginSetting"]
      626 CALL                             R6 1 1
      627 SETTABLEKS                       R6 R5 K224 ["setPluginSetting"]
      629 GETUPVAL                         R6 5
      630 LOADK                            R7 K225 ["getSecureSettingsAsync"]
      631 CALL                             R6 1 1
      632 SETTABLEKS                       R6 R5 K225 ["getSecureSettingsAsync"]
      634 GETUPVAL                         R6 5
      635 LOADK                            R7 K226 ["setSecureSettingsAsync"]
      636 CALL                             R6 1 1
      637 SETTABLEKS                       R6 R5 K226 ["setSecureSettingsAsync"]
      639 GETUPVAL                         R6 5
      640 LOADK                            R7 K227 ["base64EncodeAsync"]
      641 CALL                             R6 1 1
      642 SETTABLEKS                       R6 R5 K227 ["base64EncodeAsync"]
      644 GETUPVAL                         R6 5
      645 LOADK                            R7 K228 ["generatePKCEAsync"]
      646 CALL                             R6 1 1
      647 SETTABLEKS                       R6 R5 K228 ["generatePKCEAsync"]
      649 GETUPVAL                         R6 5
      650 LOADK                            R7 K229 ["startMCPAuthAsync"]
      651 CALL                             R6 1 1
      652 SETTABLEKS                       R6 R5 K229 ["startMCPAuthAsync"]
      654 GETUPVAL                         R6 5
      655 LOADK                            R7 K230 ["setupMCPServerAsync"]
      656 CALL                             R6 1 1
      657 SETTABLEKS                       R6 R5 K230 ["setupMCPServerAsync"]
      659 GETUPVAL                         R6 5
      660 LOADK                            R7 K231 ["getMCPProxyTokenAsync"]
      661 CALL                             R6 1 1
      662 SETTABLEKS                       R6 R5 K231 ["getMCPProxyTokenAsync"]
      664 GETUPVAL                         R6 5
      665 LOADK                            R7 K232 ["getMCPProxyTokensAsync"]
      666 CALL                             R6 1 1
      667 SETTABLEKS                       R6 R5 K232 ["getMCPProxyTokensAsync"]
      669 GETUPVAL                         R6 5
      670 LOADK                            R7 K233 ["getMCPCaptureHookCommandAsync"]
      671 CALL                             R6 1 1
      672 SETTABLEKS                       R6 R5 K233 ["getMCPCaptureHookCommandAsync"]
      674 GETUPVAL                         R6 5
      675 LOADK                            R7 K234 ["reportMcpToolCallAsync"]
      676 CALL                             R6 1 1
      677 SETTABLEKS                       R6 R5 K234 ["reportMcpToolCallAsync"]
      679 GETUPVAL                         R6 5
      680 LOADK                            R7 K235 ["startStopPlayAsync"]
      681 CALL                             R6 1 1
      682 SETTABLEKS                       R6 R5 K235 ["startStopPlayAsync"]
      684 DUPCLOSURE                       R6 K236 [PROTO_33]
      685 SETTABLEKS                       R6 R5 K237 ["getTeamTestSessionBridge"]
      687 DUPCLOSURE                       R6 K238 [PROTO_34]
      688 SETTABLEKS                       R6 R5 K239 ["getTeamTestSessionsClient"]
      690 DUPCLOSURE                       R6 K240 [PROTO_35]
      691 SETTABLEKS                       R6 R5 K241 ["getPlaceSessionBridge"]
      693 DUPCLOSURE                       R6 K242 [PROTO_36]
      694 SETTABLEKS                       R6 R5 K243 ["getBranchService"]
      696 DUPCLOSURE                       R6 K244 [PROTO_37]
      697 SETTABLEKS                       R6 R5 K245 ["getPlaceId"]
      699 DUPCLOSURE                       R6 K246 [PROTO_38]
      700 CAPTURE                          UPVAL U13
      701 SETTABLEKS                       R6 R5 K247 ["getLogHistory"]
      703 GETUPVAL                         R6 5
      704 LOADK                            R7 K248 ["subscribeOutput"]
      705 CALL                             R6 1 1
      706 SETTABLEKS                       R6 R5 K248 ["subscribeOutput"]
      708 GETUPVAL                         R6 5
      709 LOADK                            R7 K249 ["subscribeGameLoaded"]
      710 CALL                             R6 1 1
      711 SETTABLEKS                       R6 R5 K249 ["subscribeGameLoaded"]
      713 GETUPVAL                         R6 5
      714 LOADK                            R7 K250 ["subscribeGameStopped"]
      715 CALL                             R6 1 1
      716 SETTABLEKS                       R6 R5 K250 ["subscribeGameStopped"]
      718 GETUPVAL                         R6 5
      719 LOADK                            R7 K251 ["openFileDialogAsync"]
      720 CALL                             R6 1 1
      721 SETTABLEKS                       R6 R5 K251 ["openFileDialogAsync"]
      723 GETUPVAL                         R6 5
      724 LOADK                            R7 K252 ["openDirectoryDialogAsync"]
      725 CALL                             R6 1 1
      726 SETTABLEKS                       R6 R5 K252 ["openDirectoryDialogAsync"]
      728 GETUPVAL                         R6 5
      729 LOADK                            R7 K253 ["importFileBinaryAsync"]
      730 CALL                             R6 1 1
      731 SETTABLEKS                       R6 R5 K253 ["importFileBinaryAsync"]
      733 DUPCLOSURE                       R6 K254 [PROTO_39]
      734 SETTABLEKS                       R6 R5 K255 ["printToStudioLogAsync"]
      736 DUPTABLE                         R6 K259 [{"fileExistsAsync", "readFileAsync", "modifyFileAsync"}]
      737 GETUPVAL                         R7 5
      738 LOADK                            R8 K260 ["quickConnect.fileExistsAsync"]
      739 CALL                             R7 1 1
      740 SETTABLEKS                       R7 R6 K256 ["fileExistsAsync"]
      742 GETUPVAL                         R7 5
      743 LOADK                            R8 K261 ["quickConnect.readFileAsync"]
      744 CALL                             R7 1 1
      745 SETTABLEKS                       R7 R6 K257 ["readFileAsync"]
      747 GETUPVAL                         R7 5
      748 LOADK                            R8 K262 ["quickConnect.modifyFileAsync"]
      749 CALL                             R7 1 1
      750 SETTABLEKS                       R7 R6 K258 ["modifyFileAsync"]
      752 SETTABLEKS                       R6 R5 K263 ["quickConnect"]
      754 DUPTABLE                         R6 K269 [{"getGrantsAsync", "promptForDirectoryAsync", "promptForFilesAsync", "removeGrantAsync", "subscribeGrantsChanged"}]
      755 GETUPVAL                         R7 5
      756 LOADK                            R8 K270 ["agentFileAccess.getGrantsAsync"]
      757 CALL                             R7 1 1
      758 SETTABLEKS                       R7 R6 K264 ["getGrantsAsync"]
      760 GETUPVAL                         R7 5
      761 LOADK                            R8 K271 ["agentFileAccess.promptForDirectoryAsync"]
      762 CALL                             R7 1 1
      763 SETTABLEKS                       R7 R6 K265 ["promptForDirectoryAsync"]
      765 GETUPVAL                         R7 5
      766 LOADK                            R8 K272 ["agentFileAccess.promptForFilesAsync"]
      767 CALL                             R7 1 1
      768 SETTABLEKS                       R7 R6 K266 ["promptForFilesAsync"]
      770 GETUPVAL                         R7 5
      771 LOADK                            R8 K273 ["agentFileAccess.removeGrantAsync"]
      772 CALL                             R7 1 1
      773 SETTABLEKS                       R7 R6 K267 ["removeGrantAsync"]
      775 GETUPVAL                         R7 5
      776 LOADK                            R8 K274 ["agentFileAccess.subscribeGrantsChanged"]
      777 CALL                             R7 1 1
      778 SETTABLEKS                       R7 R6 K268 ["subscribeGrantsChanged"]
      780 SETTABLEKS                       R6 R5 K275 ["agentFileAccess"]
      782 DUPTABLE                         R6 K281 [{"getManifestAsync", "fetchContentAsync", "publishNewAsync", "publishUpdateAsync", "deleteAsync"}]
      783 GETUPVAL                         R7 5
      784 LOADK                            R8 K282 ["userSkillAssets.getManifestAsync"]
      785 CALL                             R7 1 1
      786 SETTABLEKS                       R7 R6 K276 ["getManifestAsync"]
      788 GETUPVAL                         R7 5
      789 LOADK                            R8 K283 ["userSkillAssets.fetchContentAsync"]
      790 CALL                             R7 1 1
      791 SETTABLEKS                       R7 R6 K277 ["fetchContentAsync"]
      793 GETUPVAL                         R7 5
      794 LOADK                            R8 K284 ["userSkillAssets.publishNewAsync"]
      795 CALL                             R7 1 1
      796 SETTABLEKS                       R7 R6 K278 ["publishNewAsync"]
      798 GETUPVAL                         R7 5
      799 LOADK                            R8 K285 ["userSkillAssets.publishUpdateAsync"]
      800 CALL                             R7 1 1
      801 SETTABLEKS                       R7 R6 K279 ["publishUpdateAsync"]
      803 GETUPVAL                         R7 5
      804 LOADK                            R8 K286 ["userSkillAssets.deleteAsync"]
      805 CALL                             R7 1 1
      806 SETTABLEKS                       R7 R6 K280 ["deleteAsync"]
      808 SETTABLEKS                       R6 R5 K287 ["userSkillAssets"]
      810 DUPTABLE                         R6 K291 [{"getAssetsAsync", "uploadAssetsAsync", "deleteAssetAsync"}]
      811 GETUPVAL                         R7 5
      812 LOADK                            R8 K292 ["cloudSkillAssets.getAssetsAsync"]
      813 CALL                             R7 1 1
      814 SETTABLEKS                       R7 R6 K288 ["getAssetsAsync"]
      816 GETUPVAL                         R7 5
      817 LOADK                            R8 K293 ["cloudSkillAssets.uploadAssetsAsync"]
      818 CALL                             R7 1 1
      819 SETTABLEKS                       R7 R6 K289 ["uploadAssetsAsync"]
      821 GETUPVAL                         R7 5
      822 LOADK                            R8 K294 ["cloudSkillAssets.deleteAssetAsync"]
      823 CALL                             R7 1 1
      824 SETTABLEKS                       R7 R6 K290 ["deleteAssetAsync"]
      826 SETTABLEKS                       R6 R5 K295 ["cloudSkillAssets"]
      828 GETUPVAL                         R6 5
      829 LOADK                            R7 K296 ["getStudioPlayState"]
      830 CALL                             R6 1 1
      831 SETTABLEKS                       R6 R5 K296 ["getStudioPlayState"]
      833 GETUPVAL                         R6 5
      834 LOADK                            R7 K297 ["getFocusedDataModelType"]
      835 CALL                             R6 1 1
      836 SETTABLEKS                       R6 R5 K297 ["getFocusedDataModelType"]
      838 GETUPVAL                         R6 5
      839 LOADK                            R7 K298 ["isEditDataModelAvailable"]
      840 CALL                             R6 1 1
      841 SETTABLEKS                       R6 R5 K298 ["isEditDataModelAvailable"]
      843 GETUPVAL                         R6 5
      844 LOADK                            R7 K299 ["subscribeEditDataModelAvailabilityChanged"]
      845 CALL                             R6 1 1
      846 SETTABLEKS                       R6 R5 K299 ["subscribeEditDataModelAvailabilityChanged"]
      848 GETUPVAL                         R6 5
      849 LOADK                            R7 K300 ["fetchSystemPromptAsync"]
      850 CALL                             R6 1 1
      851 SETTABLEKS                       R6 R5 K300 ["fetchSystemPromptAsync"]
      853 DUPTABLE                         R6 K303 [{"startAsync", "getStatusAsync"}]
      854 GETUPVAL                         R7 5
      855 LOADK                            R8 K304 ["imageGeneration.startAsync"]
      856 CALL                             R7 1 1
      857 SETTABLEKS                       R7 R6 K301 ["startAsync"]
      859 GETUPVAL                         R7 5
      860 LOADK                            R8 K305 ["imageGeneration.getStatusAsync"]
      861 CALL                             R7 1 1
      862 SETTABLEKS                       R7 R6 K302 ["getStatusAsync"]
      864 SETTABLEKS                       R6 R5 K306 ["imageGeneration"]
      866 DUPTABLE                         R6 K303 [{"startAsync", "getStatusAsync"}]
      867 GETUPVAL                         R7 5
      868 LOADK                            R8 K307 ["texturePreview.startAsync"]
      869 CALL                             R7 1 1
      870 SETTABLEKS                       R7 R6 K301 ["startAsync"]
      872 GETUPVAL                         R7 5
      873 LOADK                            R8 K308 ["texturePreview.getStatusAsync"]
      874 CALL                             R7 1 1
      875 SETTABLEKS                       R7 R6 K302 ["getStatusAsync"]
      877 SETTABLEKS                       R6 R5 K309 ["texturePreview"]
      879 DUPTABLE                         R6 K311 [{"suggestAsync"}]
      880 GETUPVAL                         R7 5
      881 LOADK                            R8 K312 ["segmentationSuggestion.suggestAsync"]
      882 CALL                             R7 1 1
      883 SETTABLEKS                       R7 R6 K310 ["suggestAsync"]
      885 SETTABLEKS                       R6 R5 K313 ["segmentationSuggestion"]
      887 DUPTABLE                         R6 K303 [{"startAsync", "getStatusAsync"}]
      888 GETUPVAL                         R7 5
      889 LOADK                            R8 K314 ["sceneGeneration.startAsync"]
      890 CALL                             R7 1 1
      891 SETTABLEKS                       R7 R6 K301 ["startAsync"]
      893 GETUPVAL                         R7 5
      894 LOADK                            R8 K315 ["sceneGeneration.getStatusAsync"]
      895 CALL                             R7 1 1
      896 SETTABLEKS                       R7 R6 K302 ["getStatusAsync"]
      898 SETTABLEKS                       R6 R5 K316 ["sceneGeneration"]
      900 DUPTABLE                         R6 K321 [{"saveAsync", "saveVersionNotesAsync", "getMaxNotesTitleLength", "validateVersionNotesAsync"}]
      901 GETUPVAL                         R7 5
      902 LOADK                            R8 K322 ["placeSaving.saveAsync"]
      903 CALL                             R7 1 1
      904 SETTABLEKS                       R7 R6 K317 ["saveAsync"]
      906 GETUPVAL                         R7 5
      907 LOADK                            R8 K323 ["placeSaving.saveVersionNotesAsync"]
      908 CALL                             R7 1 1
      909 SETTABLEKS                       R7 R6 K318 ["saveVersionNotesAsync"]
      911 GETUPVAL                         R7 5
      912 LOADK                            R8 K324 ["placeSaving.getMaxNotesTitleLength"]
      913 CALL                             R7 1 1
      914 SETTABLEKS                       R7 R6 K319 ["getMaxNotesTitleLength"]
      916 GETUPVAL                         R7 5
      917 LOADK                            R8 K325 ["placeSaving.validateVersionNotesAsync"]
      918 CALL                             R7 1 1
      919 SETTABLEKS                       R7 R6 K320 ["validateVersionNotesAsync"]
      921 SETTABLEKS                       R6 R5 K326 ["placeSaving"]
      923 DUPTABLE                         R6 K327 [{"startAsync", "getStatusAsync", "publishAssetAsync", "loadAssetAsync"}]
      924 GETUPVAL                         R7 5
      925 LOADK                            R8 K328 ["segmentMesh.startAsync"]
      926 CALL                             R7 1 1
      927 SETTABLEKS                       R7 R6 K301 ["startAsync"]
      929 GETUPVAL                         R7 5
      930 LOADK                            R8 K329 ["segmentMesh.getStatusAsync"]
      931 CALL                             R7 1 1
      932 SETTABLEKS                       R7 R6 K302 ["getStatusAsync"]
      934 GETUPVAL                         R7 5
      935 LOADK                            R8 K330 ["segmentMesh.publishAssetAsync"]
      936 CALL                             R7 1 1
      937 SETTABLEKS                       R7 R6 K149 ["publishAssetAsync"]
      939 GETUPVAL                         R7 5
      940 LOADK                            R8 K331 ["segmentMesh.loadAssetAsync"]
      941 CALL                             R7 1 1
      942 SETTABLEKS                       R7 R6 K91 ["loadAssetAsync"]
      944 SETTABLEKS                       R6 R5 K332 ["segmentMesh"]
      946 DUPTABLE                         R6 K327 [{"startAsync", "getStatusAsync", "publishAssetAsync", "loadAssetAsync"}]
      947 GETUPVAL                         R7 5
      948 LOADK                            R8 K333 ["textureGeneration.startAsync"]
      949 CALL                             R7 1 1
      950 SETTABLEKS                       R7 R6 K301 ["startAsync"]
      952 GETUPVAL                         R7 5
      953 LOADK                            R8 K334 ["textureGeneration.getStatusAsync"]
      954 CALL                             R7 1 1
      955 SETTABLEKS                       R7 R6 K302 ["getStatusAsync"]
      957 GETUPVAL                         R7 5
      958 LOADK                            R8 K335 ["textureGeneration.publishAssetAsync"]
      959 CALL                             R7 1 1
      960 SETTABLEKS                       R7 R6 K149 ["publishAssetAsync"]
      962 GETUPVAL                         R7 5
      963 LOADK                            R8 K336 ["textureGeneration.loadAssetAsync"]
      964 CALL                             R7 1 1
      965 SETTABLEKS                       R7 R6 K91 ["loadAssetAsync"]
      967 SETTABLEKS                       R6 R5 K337 ["textureGeneration"]
      969 DUPCLOSURE                       R6 K338 [PROTO_40]
      970 SETTABLEKS                       R6 R5 K339 ["hasInternalPermission"]
      972 DUPCLOSURE                       R6 K340 [PROTO_41]
      973 SETTABLEKS                       R6 R5 K341 ["getAssistantPermissionsBridge"]
      975 GETUPVAL                         R6 5
      976 LOADK                            R7 K342 ["getUniverseNamesAsync"]
      977 CALL                             R6 1 1
      978 SETTABLEKS                       R6 R5 K342 ["getUniverseNamesAsync"]
      980 DUPCLOSURE                       R6 K343 [PROTO_42]
      981 CAPTURE                          UPVAL U14
      982 SETTABLEKS                       R6 R5 K344 ["getMockPrimGenBackendData"]
      984 GETUPVAL                         R6 5
      985 LOADK                            R7 K345 ["startMultiPlayerTest"]
      986 CALL                             R6 1 1
      987 SETTABLEKS                       R6 R5 K345 ["startMultiPlayerTest"]
      989 GETUPVAL                         R6 5
      990 LOADK                            R7 K346 ["stopMultiPlayerTest"]
      991 CALL                             R6 1 1
      992 SETTABLEKS                       R6 R5 K346 ["stopMultiPlayerTest"]
      994 GETUPVAL                         R6 5
      995 LOADK                            R7 K347 ["isInMultiPlayerTest"]
      996 CALL                             R6 1 1
      997 SETTABLEKS                       R6 R5 K347 ["isInMultiPlayerTest"]
      999 GETUPVAL                         R6 5
     1000 LOADK                            R7 K348 ["getStopMultiPlayerTestResults"]
     1001 CALL                             R6 1 1
     1002 SETTABLEKS                       R6 R5 K349 ["subscribeStopMultiPlayerTestStateChanged"]
     1004 GETUPVAL                         R6 5
     1005 LOADK                            R7 K350 ["createMultiPlayersServer"]
     1006 CALL                             R6 1 1
     1007 SETTABLEKS                       R6 R5 K350 ["createMultiPlayersServer"]
     1009 GETUPVAL                         R6 5
     1010 LOADK                            R7 K351 ["createMultiPlayersClient"]
     1011 CALL                             R6 1 1
     1012 SETTABLEKS                       R6 R5 K351 ["createMultiPlayersClient"]
     1014 GETUPVAL                         R6 5
     1015 LOADK                            R7 K352 ["getExperimentFeatureEnabled"]
     1016 CALL                             R6 1 1
     1017 SETTABLEKS                       R6 R5 K352 ["getExperimentFeatureEnabled"]
     1019 GETUPVAL                         R6 5
     1020 LOADK                            R7 K353 ["getOnExperimentChangedSignal"]
     1021 CALL                             R6 1 1
     1022 SETTABLEKS                       R6 R5 K354 ["onceExperimentFeatureEnabled"]
     1024 GETUPVAL                         R6 5
     1025 LOADK                            R7 K355 ["getStudioState"]
     1026 CALL                             R6 1 1
     1027 SETTABLEKS                       R6 R5 K355 ["getStudioState"]
     1029 MOVE                             R4 R5
     1030 CLOSEUPVALS                      R1
     1031 RETURN                           R4 1

PROTO_44:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["EventLogger"]
        3 GETTABLEKS                       R2 R2 K1 ["logErrorEvent"]
        5 MOVE                             R3 R0
        6 MOVE                             R4 R1
        7 CALL                             R2 2 0
        8 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EventLogger"]
        3 GETTABLEKS                       R1 R1 K1 ["logToolStarted"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EventLogger"]
        3 GETTABLEKS                       R1 R1 K1 ["logCompactionFallback"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EventLogger"]
        3 GETTABLEKS                       R1 R1 K1 ["logCompactionSuccess"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EventLogger"]
        3 GETTABLEKS                       R1 R1 K1 ["logThinkingBlock"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isCompactionExperimentEnabled"]
        3 CALL                             R0 0 -1
        4 RETURN                           R0 -1

PROTO_50:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["printToStudioLogAsync"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R1 0
        1 FASTCALL2K                       ASSERT R1 K0 ; [+4]
        3 LOADK                            R2 K0 ["Environment has not been set up yet"]
        4 GETIMPORT                        R0 K2 [assert]
        6 CALL                             R0 2 0
        7 GETUPVAL                         R0 0
        8 RETURN                           R0 1

PROTO_52:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_53:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+1]
        2 GETUPVAL                         R1 0
        3 JUMPIFNOT                        R1 ; [+5]
        4 GETTABLEKS                       R2 R1 K0 ["Destroying"]
        6 NAMECALL                         R2 R2 K1 ["Fire"]
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["AssetService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["CaptureService"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K5 [game]
       21 LOADK                            R5 K9 ["GenerationService"]
       22 NAMECALL                         R3 R3 K7 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K5 [game]
       27 LOADK                            R6 K10 ["HttpService"]
       28 NAMECALL                         R4 R4 K7 ["GetService"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K5 [game]
       33 LOADK                            R7 K11 ["InsertService"]
       34 NAMECALL                         R5 R5 K7 ["GetService"]
       36 CALL                             R5 2 1
       37 GETIMPORT                        R6 K5 [game]
       39 LOADK                            R8 K12 ["LogService"]
       40 NAMECALL                         R6 R6 K7 ["GetService"]
       42 CALL                             R6 2 1
       43 GETIMPORT                        R7 K5 [game]
       45 LOADK                            R9 K13 ["Players"]
       46 NAMECALL                         R7 R7 K7 ["GetService"]
       48 CALL                             R7 2 1
       49 GETTABLEKS                       R8 R0 K14 ["Parent"]
       51 GETIMPORT                        R9 K16 [require]
       53 GETTABLEKS                       R10 R8 K17 ["AssistantHarness"]
       55 CALL                             R9 1 1
       56 GETIMPORT                        R10 K16 [require]
       58 GETTABLEKS                       R11 R8 K18 ["DMNetworking"]
       60 CALL                             R10 1 1
       61 GETIMPORT                        R11 K16 [require]
       63 GETTABLEKS                       R12 R8 K19 ["Gen3dCore"]
       65 CALL                             R11 1 1
       66 GETIMPORT                        R12 K16 [require]
       68 GETTABLEKS                       R13 R8 K20 ["ReactUtils"]
       70 CALL                             R12 1 1
       71 GETIMPORT                        R13 K16 [require]
       73 GETTABLEKS                       R14 R8 K21 ["Signal"]
       75 CALL                             R13 1 1
       76 GETIMPORT                        R14 K16 [require]
       78 GETTABLEKS                       R15 R8 K22 ["TeamTestSessions"]
       80 CALL                             R14 1 1
       81 GETIMPORT                        R15 K16 [require]
       83 GETTABLEKS                       R16 R0 K23 ["Util"]
       85 GETTABLEKS                       R16 R16 K24 ["AvatarGen"]
       87 GETTABLEKS                       R16 R16 K25 ["AvatarGenEnums"]
       89 CALL                             R15 1 1
       90 GETIMPORT                        R16 K16 [require]
       92 GETIMPORT                        R17 K1 [script]
       94 GETTABLEKS                       R17 R17 K26 ["EventLogger"]
       96 CALL                             R16 1 1
       97 GETIMPORT                        R17 K16 [require]
       99 GETTABLEKS                       R18 R0 K27 ["Flags"]
      101 CALL                             R17 1 1
      102 GETIMPORT                        R18 K16 [require]
      104 GETTABLEKS                       R19 R0 K28 ["Guest"]
      106 GETTABLEKS                       R19 R19 K29 ["LoadAssetHandlers"]
      108 CALL                             R18 1 1
      109 GETIMPORT                        R19 K16 [require]
      111 GETTABLEKS                       R20 R0 K23 ["Util"]
      113 GETTABLEKS                       R20 R20 K30 ["MultiPlayersConnection"]
      115 GETTABLEKS                       R20 R20 K31 ["MultiPlayerAgentTypes"]
      117 CALL                             R19 1 1
      118 GETIMPORT                        R20 K16 [require]
      120 GETTABLEKS                       R21 R0 K28 ["Guest"]
      122 GETTABLEKS                       R21 R21 K32 ["RecordingHandlers"]
      124 CALL                             R20 1 1
      125 GETIMPORT                        R21 K16 [require]
      127 GETTABLEKS                       R22 R0 K33 ["Types"]
      129 CALL                             R21 1 1
      130 GETIMPORT                        R22 K16 [require]
      132 GETTABLEKS                       R23 R0 K34 ["FlagUtils"]
      134 GETTABLEKS                       R23 R23 K35 ["getIsAnimationGenEnabled"]
      136 CALL                             R22 1 1
      137 GETTABLEKS                       R23 R12 K36 ["createUnimplemented"]
      139 GETTABLEKS                       R24 R9 K37 ["Engine"]
      141 GETTABLEKS                       R24 R24 K38 ["EngineEnv"]
      143 DUPCLOSURE                       R25 K39 [PROTO_43]
      144 CAPTURE                          VAL R20
      145 CAPTURE                          VAL R4
      146 CAPTURE                          VAL R16
      147 CAPTURE                          VAL R13
      148 CAPTURE                          VAL R7
      149 CAPTURE                          VAL R23
      150 CAPTURE                          VAL R5
      151 CAPTURE                          VAL R18
      152 CAPTURE                          VAL R1
      153 CAPTURE                          VAL R3
      154 CAPTURE                          VAL R22
      155 CAPTURE                          VAL R17
      156 CAPTURE                          VAL R2
      157 CAPTURE                          VAL R6
      158 CAPTURE                          VAL R0
      159 MOVE                             R26 R25
      160 CALL                             R26 0 1
      161 GETTABLEKS                       R27 R24 K40 ["configure"]
      163 DUPTABLE                         R28 K44 [{"eventLogger", "isCompactionExperimentEnabled", "printToStudioLog"}]
      164 DUPTABLE                         R29 K50 [{"logErrorEvent", "logToolStarted", "logCompactionFallback", "logCompactionSuccess", "logThinkingBlock"}]
      165 NEWCLOSURE                       R30 P1
      166 CAPTURE                          REF R26
      167 SETTABLEKS                       R30 R29 K45 ["logErrorEvent"]
      169 NEWCLOSURE                       R30 P2
      170 CAPTURE                          REF R26
      171 SETTABLEKS                       R30 R29 K46 ["logToolStarted"]
      173 NEWCLOSURE                       R30 P3
      174 CAPTURE                          REF R26
      175 SETTABLEKS                       R30 R29 K47 ["logCompactionFallback"]
      177 NEWCLOSURE                       R30 P4
      178 CAPTURE                          REF R26
      179 SETTABLEKS                       R30 R29 K48 ["logCompactionSuccess"]
      181 NEWCLOSURE                       R30 P5
      182 CAPTURE                          REF R26
      183 SETTABLEKS                       R30 R29 K49 ["logThinkingBlock"]
      185 SETTABLEKS                       R29 R28 K41 ["eventLogger"]
      187 NEWCLOSURE                       R29 P6
      188 CAPTURE                          REF R26
      189 SETTABLEKS                       R29 R28 K42 ["isCompactionExperimentEnabled"]
      191 NEWCLOSURE                       R29 P7
      192 CAPTURE                          REF R26
      193 SETTABLEKS                       R29 R28 K43 ["printToStudioLog"]
      195 CALL                             R27 1 0
      196 DUPTABLE                         R27 K55 [{"new", "get", "set", "destroy"}]
      197 SETTABLEKS                       R25 R27 K51 ["new"]
      199 NEWCLOSURE                       R28 P8
      200 CAPTURE                          REF R26
      201 SETTABLEKS                       R28 R27 K52 ["get"]
      203 NEWCLOSURE                       R28 P9
      204 CAPTURE                          REF R26
      205 SETTABLEKS                       R28 R27 K53 ["set"]
      207 NEWCLOSURE                       R28 P10
      208 CAPTURE                          REF R26
      209 SETTABLEKS                       R28 R27 K54 ["destroy"]
      211 CLOSEUPVALS                      R26
      212 RETURN                           R27 1
