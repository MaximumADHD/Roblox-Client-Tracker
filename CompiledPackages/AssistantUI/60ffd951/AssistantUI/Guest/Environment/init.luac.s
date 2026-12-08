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
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetLogHistory"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_36:
        0 RETURN                           R0 0

PROTO_37:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_38:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_39:
        0 GETIMPORT                        R0 K1 [require]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["Util"]
        5 GETTABLEKS                       R1 R1 K3 ["PrimitiveGen"]
        7 GETTABLEKS                       R1 R1 K4 ["PrimitiveGenMockData"]
        9 CALL                             R0 1 1
       10 GETTABLEKS                       R1 R0 K5 ["MockFerrisWheelResult"]
       12 RETURN                           R1 1

PROTO_40:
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
      163 DUPTABLE                         R6 K80 [{"executeLuau", "multiEdit", "marketplaceInsertion", "materialGen", "meshGen", "layoutGen", "animationGen", "avatarAutoSetup", "avatarGen", "screenCapture", "pluginCapture", "pluginActivation", "uploadImage", "assetSearch", "listPlace", "placeSession", "assetInsert"}]
      164 DUPTABLE                         R7 K83 [{"loadCode", "stopCode"}]
      165 GETUPVAL                         R8 5
      166 LOADK                            R9 K81 ["loadCode"]
      167 CALL                             R8 1 1
      168 SETTABLEKS                       R8 R7 K81 ["loadCode"]
      170 GETUPVAL                         R8 5
      171 LOADK                            R9 K82 ["stopCode"]
      172 CALL                             R8 1 1
      173 SETTABLEKS                       R8 R7 K82 ["stopCode"]
      175 SETTABLEKS                       R7 R6 K63 ["executeLuau"]
      177 DUPTABLE                         R7 K86 [{"updateScriptSourceAsync", "applyScriptSourceDirectly"}]
      178 DUPCLOSURE                       R8 K87 [PROTO_21]
      179 SETTABLEKS                       R8 R7 K84 ["updateScriptSourceAsync"]
      181 DUPCLOSURE                       R8 K88 [PROTO_22]
      182 SETTABLEKS                       R8 R7 K85 ["applyScriptSourceDirectly"]
      184 SETTABLEKS                       R7 R6 K64 ["multiEdit"]
      186 DUPTABLE                         R7 K91 [{"getFreeModelsAsync", "loadAssetAsync"}]
      187 NEWCLOSURE                       R8 P23
      188 CAPTURE                          REF R4
      189 CAPTURE                          UPVAL U6
      190 SETTABLEKS                       R8 R7 K89 ["getFreeModelsAsync"]
      192 GETUPVAL                         R8 7
      193 GETTABLEKS                       R8 R8 K92 ["getStandardHandler"]
      195 GETUPVAL                         R9 8
      196 CALL                             R8 1 1
      197 SETTABLEKS                       R8 R7 K90 ["loadAssetAsync"]
      199 SETTABLEKS                       R7 R6 K65 ["marketplaceInsertion"]
      201 DUPTABLE                         R7 K95 [{"generateMaterialVariantsAsync", "uploadMaterialsAsync"}]
      202 GETUPVAL                         R8 5
      203 LOADK                            R9 K93 ["generateMaterialVariantsAsync"]
      204 CALL                             R8 1 1
      205 SETTABLEKS                       R8 R7 K93 ["generateMaterialVariantsAsync"]
      207 GETUPVAL                         R8 5
      208 LOADK                            R9 K94 ["uploadMaterialsAsync"]
      209 CALL                             R8 1 1
      210 SETTABLEKS                       R8 R7 K94 ["uploadMaterialsAsync"]
      212 SETTABLEKS                       R7 R6 K66 ["materialGen"]
      214 DUPTABLE                         R7 K102 [{"generateModelAsync", "publishModelAsync", "loadAssetAsync", "activateScaleTool", "exportInstanceToGlbAsync", "exportMeshToGlbAsync", "loadModelFromUrlAsync"}]
      215 DUPCLOSURE                       R8 K103 [PROTO_24]
      216 CAPTURE                          UPVAL U9
      217 SETTABLEKS                       R8 R7 K96 ["generateModelAsync"]
      219 GETUPVAL                         R8 5
      220 LOADK                            R9 K97 ["publishModelAsync"]
      221 CALL                             R8 1 1
      222 SETTABLEKS                       R8 R7 K97 ["publishModelAsync"]
      224 GETUPVAL                         R8 7
      225 GETTABLEKS                       R8 R8 K92 ["getStandardHandler"]
      227 GETUPVAL                         R9 8
      228 CALL                             R8 1 1
      229 SETTABLEKS                       R8 R7 K90 ["loadAssetAsync"]
      231 GETUPVAL                         R8 5
      232 LOADK                            R9 K98 ["activateScaleTool"]
      233 CALL                             R8 1 1
      234 SETTABLEKS                       R8 R7 K98 ["activateScaleTool"]
      236 GETUPVAL                         R8 5
      237 LOADK                            R9 K99 ["exportInstanceToGlbAsync"]
      238 CALL                             R8 1 1
      239 SETTABLEKS                       R8 R7 K99 ["exportInstanceToGlbAsync"]
      241 GETUPVAL                         R8 5
      242 LOADK                            R9 K100 ["exportMeshToGlbAsync"]
      243 CALL                             R8 1 1
      244 SETTABLEKS                       R8 R7 K100 ["exportMeshToGlbAsync"]
      246 GETUPVAL                         R8 5
      247 LOADK                            R9 K101 ["loadModelFromUrlAsync"]
      248 CALL                             R8 1 1
      249 SETTABLEKS                       R8 R7 K101 ["loadModelFromUrlAsync"]
      251 SETTABLEKS                       R7 R6 K67 ["meshGen"]
      253 DUPTABLE                         R7 K104 [{"activateScaleTool"}]
      254 GETUPVAL                         R8 5
      255 LOADK                            R9 K98 ["activateScaleTool"]
      256 CALL                             R8 1 1
      257 SETTABLEKS                       R8 R7 K98 ["activateScaleTool"]
      259 SETTABLEKS                       R7 R6 K68 ["layoutGen"]
      261 GETUPVAL                         R8 10
      262 CALL                             R8 0 1
      263 JUMPIFNOT                        R8 ; [+7]
      264 DUPTABLE                         R7 K106 [{"generateAnimationAsync"}]
      265 GETUPVAL                         R8 5
      266 LOADK                            R9 K105 ["generateAnimationAsync"]
      267 CALL                             R8 1 1
      268 SETTABLEKS                       R8 R7 K105 ["generateAnimationAsync"]
      270 JUMP                             ; [+1]
      271 LOADNIL                          R7
      272 SETTABLEKS                       R7 R6 K69 ["animationGen"]
      274 GETUPVAL                         R8 11
      275 GETTABLEKS                       R8 R8 K107 ["FFlagAssistantAvatarAutoSetupTool"]
      277 JUMPIFNOT                        R8 ; [+17]
      278 DUPTABLE                         R7 K111 [{"autoSetupAsync", "cancelAutoSetup", "getClassificationPlan"}]
      279 GETUPVAL                         R8 5
      280 LOADK                            R9 K108 ["autoSetupAsync"]
      281 CALL                             R8 1 1
      282 SETTABLEKS                       R8 R7 K108 ["autoSetupAsync"]
      284 GETUPVAL                         R8 5
      285 LOADK                            R9 K109 ["cancelAutoSetup"]
      286 CALL                             R8 1 1
      287 SETTABLEKS                       R8 R7 K109 ["cancelAutoSetup"]
      289 GETUPVAL                         R8 5
      290 LOADK                            R9 K110 ["getClassificationPlan"]
      291 CALL                             R8 1 1
      292 SETTABLEKS                       R8 R7 K110 ["getClassificationPlan"]
      294 JUMP                             ; [+1]
      295 LOADNIL                          R7
      296 SETTABLEKS                       R7 R6 K70 ["avatarAutoSetup"]
      298 GETUPVAL                         R8 11
      299 GETTABLEKS                       R8 R8 K112 ["FFlagAssistantAvatarGenTool"]
      301 JUMPIFNOT                        R8 ; [+7]
      302 DUPTABLE                         R7 K114 [{"generateAvatarAsync"}]
      303 GETUPVAL                         R8 5
      304 LOADK                            R9 K113 ["generateAvatarAsync"]
      305 CALL                             R8 1 1
      306 SETTABLEKS                       R8 R7 K113 ["generateAvatarAsync"]
      308 JUMP                             ; [+1]
      309 LOADNIL                          R7
      310 SETTABLEKS                       R7 R6 K71 ["avatarGen"]
      312 DUPTABLE                         R7 K117 [{"getImageDataBase64Async", "captureScreenshot"}]
      313 GETUPVAL                         R8 5
      314 LOADK                            R9 K115 ["getImageDataBase64Async"]
      315 CALL                             R8 1 1
      316 SETTABLEKS                       R8 R7 K115 ["getImageDataBase64Async"]
      318 DUPCLOSURE                       R8 K118 [PROTO_25]
      319 CAPTURE                          UPVAL U12
      320 SETTABLEKS                       R8 R7 K116 ["captureScreenshot"]
      322 SETTABLEKS                       R7 R6 K72 ["screenCapture"]
      324 DUPTABLE                         R7 K122 [{"listPluginGuisAsync", "capturePluginGuiByIdAsync", "focusPanelAsync"}]
      325 GETUPVAL                         R8 5
      326 LOADK                            R9 K123 ["pluginCapture.listPluginGuisAsync"]
      327 CALL                             R8 1 1
      328 SETTABLEKS                       R8 R7 K119 ["listPluginGuisAsync"]
      330 GETUPVAL                         R8 5
      331 LOADK                            R9 K124 ["pluginCapture.capturePluginGuiByIdAsync"]
      332 CALL                             R8 1 1
      333 SETTABLEKS                       R8 R7 K120 ["capturePluginGuiByIdAsync"]
      335 GETUPVAL                         R8 5
      336 LOADK                            R9 K125 ["pluginCapture.focusPanelAsync"]
      337 CALL                             R8 1 1
      338 SETTABLEKS                       R8 R7 K121 ["focusPanelAsync"]
      340 SETTABLEKS                       R7 R6 K73 ["pluginCapture"]
      342 DUPTABLE                         R7 K129 [{"listActionsAsync", "getActionStatesAsync", "activateActionAsync"}]
      343 GETUPVAL                         R8 5
      344 LOADK                            R9 K130 ["pluginActivation.listActionsAsync"]
      345 CALL                             R8 1 1
      346 SETTABLEKS                       R8 R7 K126 ["listActionsAsync"]
      348 GETUPVAL                         R8 5
      349 LOADK                            R9 K131 ["pluginActivation.getActionStatesAsync"]
      350 CALL                             R8 1 1
      351 SETTABLEKS                       R8 R7 K127 ["getActionStatesAsync"]
      353 GETUPVAL                         R8 5
      354 LOADK                            R9 K132 ["pluginActivation.activateActionAsync"]
      355 CALL                             R8 1 1
      356 SETTABLEKS                       R8 R7 K128 ["activateActionAsync"]
      358 SETTABLEKS                       R7 R6 K74 ["pluginActivation"]
      360 DUPTABLE                         R7 K136 [{"loadImageAsync", "publishAssetAsync", "searchAssetAsync"}]
      361 GETUPVAL                         R8 5
      362 LOADK                            R9 K133 ["loadImageAsync"]
      363 CALL                             R8 1 1
      364 SETTABLEKS                       R8 R7 K133 ["loadImageAsync"]
      366 GETUPVAL                         R8 5
      367 LOADK                            R9 K134 ["publishAssetAsync"]
      368 CALL                             R8 1 1
      369 SETTABLEKS                       R8 R7 K134 ["publishAssetAsync"]
      371 GETUPVAL                         R8 5
      372 LOADK                            R9 K135 ["searchAssetAsync"]
      373 CALL                             R8 1 1
      374 SETTABLEKS                       R8 R7 K135 ["searchAssetAsync"]
      376 SETTABLEKS                       R7 R6 K75 ["uploadImage"]
      378 DUPTABLE                         R7 K143 [{"getStudioIdentity", "searchCreatorInventoryAsync", "fetchUserGroupsAsync", "searchCreatorStoreAssetsAsync", "getThumbnailsUrl", "getCreatorHubUrl"}]
      379 GETUPVAL                         R8 5
      380 LOADK                            R9 K144 ["assetSearch.getStudioIdentity"]
      381 CALL                             R8 1 1
      382 SETTABLEKS                       R8 R7 K137 ["getStudioIdentity"]
      384 GETUPVAL                         R8 5
      385 LOADK                            R9 K145 ["assetSearch.searchCreatorInventoryAsync"]
      386 CALL                             R8 1 1
      387 SETTABLEKS                       R8 R7 K138 ["searchCreatorInventoryAsync"]
      389 GETUPVAL                         R8 5
      390 LOADK                            R9 K146 ["assetSearch.fetchUserGroupsAsync"]
      391 CALL                             R8 1 1
      392 SETTABLEKS                       R8 R7 K139 ["fetchUserGroupsAsync"]
      394 GETUPVAL                         R8 5
      395 LOADK                            R9 K147 ["assetSearch.searchCreatorStoreAssetsAsync"]
      396 CALL                             R8 1 1
      397 SETTABLEKS                       R8 R7 K140 ["searchCreatorStoreAssetsAsync"]
      399 GETUPVAL                         R8 5
      400 LOADK                            R9 K148 ["assetSearch.getThumbnailsUrl"]
      401 CALL                             R8 1 1
      402 SETTABLEKS                       R8 R7 K141 ["getThumbnailsUrl"]
      404 GETUPVAL                         R8 5
      405 LOADK                            R9 K149 ["assetSearch.getCreatorHubUrl"]
      406 CALL                             R8 1 1
      407 SETTABLEKS                       R8 R7 K142 ["getCreatorHubUrl"]
      409 SETTABLEKS                       R7 R6 K76 ["assetSearch"]
      411 DUPTABLE                         R7 K157 [{"getRecentPlaces", "getRecentLocalFiles", "getRootPlaceIdsAsync", "searchExperiencesAsync", "getGroupsAsync", "getTemplatesAsync", "getUniversePlacesAsync"}]
      412 GETUPVAL                         R8 5
      413 LOADK                            R9 K158 ["listPlace.getRecentPlaces"]
      414 CALL                             R8 1 1
      415 SETTABLEKS                       R8 R7 K150 ["getRecentPlaces"]
      417 GETUPVAL                         R8 5
      418 LOADK                            R9 K159 ["listPlace.getRecentLocalFiles"]
      419 CALL                             R8 1 1
      420 SETTABLEKS                       R8 R7 K151 ["getRecentLocalFiles"]
      422 GETUPVAL                         R8 5
      423 LOADK                            R9 K160 ["listPlace.getRootPlaceIdsAsync"]
      424 CALL                             R8 1 1
      425 SETTABLEKS                       R8 R7 K152 ["getRootPlaceIdsAsync"]
      427 GETUPVAL                         R8 5
      428 LOADK                            R9 K161 ["listPlace.searchExperiencesAsync"]
      429 CALL                             R8 1 1
      430 SETTABLEKS                       R8 R7 K153 ["searchExperiencesAsync"]
      432 GETUPVAL                         R8 5
      433 LOADK                            R9 K162 ["listPlace.getGroupsAsync"]
      434 CALL                             R8 1 1
      435 SETTABLEKS                       R8 R7 K154 ["getGroupsAsync"]
      437 GETUPVAL                         R8 5
      438 LOADK                            R9 K163 ["listPlace.getTemplatesAsync"]
      439 CALL                             R8 1 1
      440 SETTABLEKS                       R8 R7 K155 ["getTemplatesAsync"]
      442 GETUPVAL                         R8 5
      443 LOADK                            R9 K164 ["listPlace.getUniversePlacesAsync"]
      444 CALL                             R8 1 1
      445 SETTABLEKS                       R8 R7 K156 ["getUniversePlacesAsync"]
      447 SETTABLEKS                       R7 R6 K77 ["listPlace"]
      449 DUPTABLE                         R7 K170 [{"openPlaceAsync", "openFileAsync", "getUniverseIdAsync", "closePlaceAsync", "connectPlaceSessions"}]
      450 GETUPVAL                         R8 5
      451 LOADK                            R9 K171 ["placeSession.openPlaceAsync"]
      452 CALL                             R8 1 1
      453 SETTABLEKS                       R8 R7 K165 ["openPlaceAsync"]
      455 GETUPVAL                         R8 5
      456 LOADK                            R9 K172 ["placeSession.openFileAsync"]
      457 CALL                             R8 1 1
      458 SETTABLEKS                       R8 R7 K166 ["openFileAsync"]
      460 GETUPVAL                         R8 5
      461 LOADK                            R9 K173 ["placeSession.getUniverseIdAsync"]
      462 CALL                             R8 1 1
      463 SETTABLEKS                       R8 R7 K167 ["getUniverseIdAsync"]
      465 GETUPVAL                         R8 5
      466 LOADK                            R9 K174 ["placeSession.closePlaceAsync"]
      467 CALL                             R8 1 1
      468 SETTABLEKS                       R8 R7 K168 ["closePlaceAsync"]
      470 DUPCLOSURE                       R8 K175 [PROTO_27]
      471 SETTABLEKS                       R8 R7 K169 ["connectPlaceSessions"]
      473 SETTABLEKS                       R7 R6 K78 ["placeSession"]
      475 DUPTABLE                         R7 K187 [{"getObjects", "getItemDetailsAsync", "loadPackageAssetAsync", "insertAudioAsset", "getAudioApiByDefault", "assignSourceAssetId", "createMeshPartAsync", "createDecal", "createDecalFromImage", "createSound", "createVideoFrame"}]
      476 GETUPVAL                         R8 5
      477 LOADK                            R9 K188 ["assetInsert.getObjects"]
      478 CALL                             R8 1 1
      479 SETTABLEKS                       R8 R7 K176 ["getObjects"]
      481 GETUPVAL                         R8 5
      482 LOADK                            R9 K189 ["assetInsert.getItemDetailsAsync"]
      483 CALL                             R8 1 1
      484 SETTABLEKS                       R8 R7 K177 ["getItemDetailsAsync"]
      486 GETUPVAL                         R8 5
      487 LOADK                            R9 K190 ["assetInsert.loadPackageAssetAsync"]
      488 CALL                             R8 1 1
      489 SETTABLEKS                       R8 R7 K178 ["loadPackageAssetAsync"]
      491 GETUPVAL                         R8 5
      492 LOADK                            R9 K191 ["assetInsert.insertAudioAsset"]
      493 CALL                             R8 1 1
      494 SETTABLEKS                       R8 R7 K179 ["insertAudioAsset"]
      496 GETUPVAL                         R8 5
      497 LOADK                            R9 K192 ["assetInsert.getAudioApiByDefault"]
      498 CALL                             R8 1 1
      499 SETTABLEKS                       R8 R7 K180 ["getAudioApiByDefault"]
      501 GETUPVAL                         R8 5
      502 LOADK                            R9 K193 ["assetInsert.assignSourceAssetId"]
      503 CALL                             R8 1 1
      504 SETTABLEKS                       R8 R7 K181 ["assignSourceAssetId"]
      506 DUPCLOSURE                       R8 K194 [PROTO_28]
      507 CAPTURE                          UPVAL U8
      508 SETTABLEKS                       R8 R7 K182 ["createMeshPartAsync"]
      510 DUPCLOSURE                       R8 K195 [PROTO_29]
      511 SETTABLEKS                       R8 R7 K183 ["createDecal"]
      513 DUPCLOSURE                       R8 K196 [PROTO_30]
      514 SETTABLEKS                       R8 R7 K184 ["createDecalFromImage"]
      516 DUPCLOSURE                       R8 K197 [PROTO_31]
      517 SETTABLEKS                       R8 R7 K185 ["createSound"]
      519 DUPCLOSURE                       R8 K198 [PROTO_32]
      520 SETTABLEKS                       R8 R7 K186 ["createVideoFrame"]
      522 SETTABLEKS                       R7 R6 K79 ["assetInsert"]
      524 SETTABLEKS                       R6 R5 K199 ["tools"]
      526 GETUPVAL                         R6 5
      527 LOADK                            R7 K200 ["convertImageDataToTempIdAsync"]
      528 CALL                             R6 1 1
      529 SETTABLEKS                       R6 R5 K200 ["convertImageDataToTempIdAsync"]
      531 GETUPVAL                         R6 5
      532 LOADK                            R7 K201 ["releaseTempIdAsync"]
      533 CALL                             R6 1 1
      534 SETTABLEKS                       R6 R5 K201 ["releaseTempIdAsync"]
      536 GETUPVAL                         R6 5
      537 LOADK                            R7 K202 ["getSettingsAsync"]
      538 CALL                             R6 1 1
      539 SETTABLEKS                       R6 R5 K202 ["getSettingsAsync"]
      541 GETUPVAL                         R6 5
      542 LOADK                            R7 K203 ["setSettingsAsync"]
      543 CALL                             R6 1 1
      544 SETTABLEKS                       R6 R5 K203 ["setSettingsAsync"]
      546 GETUPVAL                         R6 5
      547 LOADK                            R7 K204 ["getUserSettingsAsync"]
      548 CALL                             R6 1 1
      549 SETTABLEKS                       R6 R5 K204 ["getUserSettingsAsync"]
      551 GETUPVAL                         R6 5
      552 LOADK                            R7 K205 ["setUserSettingsAsync"]
      553 CALL                             R6 1 1
      554 SETTABLEKS                       R6 R5 K205 ["setUserSettingsAsync"]
      556 GETUPVAL                         R6 5
      557 LOADK                            R7 K206 ["getPluginSetting"]
      558 CALL                             R6 1 1
      559 SETTABLEKS                       R6 R5 K206 ["getPluginSetting"]
      561 GETUPVAL                         R6 5
      562 LOADK                            R7 K207 ["setPluginSetting"]
      563 CALL                             R6 1 1
      564 SETTABLEKS                       R6 R5 K207 ["setPluginSetting"]
      566 GETUPVAL                         R6 5
      567 LOADK                            R7 K208 ["getSecureSettingsAsync"]
      568 CALL                             R6 1 1
      569 SETTABLEKS                       R6 R5 K208 ["getSecureSettingsAsync"]
      571 GETUPVAL                         R6 5
      572 LOADK                            R7 K209 ["setSecureSettingsAsync"]
      573 CALL                             R6 1 1
      574 SETTABLEKS                       R6 R5 K209 ["setSecureSettingsAsync"]
      576 GETUPVAL                         R6 5
      577 LOADK                            R7 K210 ["base64EncodeAsync"]
      578 CALL                             R6 1 1
      579 SETTABLEKS                       R6 R5 K210 ["base64EncodeAsync"]
      581 GETUPVAL                         R6 5
      582 LOADK                            R7 K211 ["generatePKCEAsync"]
      583 CALL                             R6 1 1
      584 SETTABLEKS                       R6 R5 K211 ["generatePKCEAsync"]
      586 GETUPVAL                         R6 5
      587 LOADK                            R7 K212 ["startMCPAuthAsync"]
      588 CALL                             R6 1 1
      589 SETTABLEKS                       R6 R5 K212 ["startMCPAuthAsync"]
      591 GETUPVAL                         R6 5
      592 LOADK                            R7 K213 ["setupMCPServerAsync"]
      593 CALL                             R6 1 1
      594 SETTABLEKS                       R6 R5 K213 ["setupMCPServerAsync"]
      596 GETUPVAL                         R6 5
      597 LOADK                            R7 K214 ["getMCPProxyTokenAsync"]
      598 CALL                             R6 1 1
      599 SETTABLEKS                       R6 R5 K214 ["getMCPProxyTokenAsync"]
      601 GETUPVAL                         R6 5
      602 LOADK                            R7 K215 ["getMCPCaptureHookCommandAsync"]
      603 CALL                             R6 1 1
      604 SETTABLEKS                       R6 R5 K215 ["getMCPCaptureHookCommandAsync"]
      606 GETUPVAL                         R6 5
      607 LOADK                            R7 K216 ["reportMcpToolCallAsync"]
      608 CALL                             R6 1 1
      609 SETTABLEKS                       R6 R5 K216 ["reportMcpToolCallAsync"]
      611 GETUPVAL                         R6 5
      612 LOADK                            R7 K217 ["startStopPlayAsync"]
      613 CALL                             R6 1 1
      614 SETTABLEKS                       R6 R5 K217 ["startStopPlayAsync"]
      616 DUPCLOSURE                       R6 K218 [PROTO_33]
      617 SETTABLEKS                       R6 R5 K219 ["getTeamTestSessionBridge"]
      619 DUPCLOSURE                       R6 K220 [PROTO_34]
      620 SETTABLEKS                       R6 R5 K221 ["getPlaceSessionBridge"]
      622 DUPCLOSURE                       R6 K222 [PROTO_35]
      623 CAPTURE                          UPVAL U13
      624 SETTABLEKS                       R6 R5 K223 ["getLogHistory"]
      626 GETUPVAL                         R6 5
      627 LOADK                            R7 K224 ["subscribeOutput"]
      628 CALL                             R6 1 1
      629 SETTABLEKS                       R6 R5 K224 ["subscribeOutput"]
      631 GETUPVAL                         R6 5
      632 LOADK                            R7 K225 ["subscribeGameLoaded"]
      633 CALL                             R6 1 1
      634 SETTABLEKS                       R6 R5 K225 ["subscribeGameLoaded"]
      636 GETUPVAL                         R6 5
      637 LOADK                            R7 K226 ["subscribeGameStopped"]
      638 CALL                             R6 1 1
      639 SETTABLEKS                       R6 R5 K226 ["subscribeGameStopped"]
      641 GETUPVAL                         R6 5
      642 LOADK                            R7 K227 ["openFileDialogAsync"]
      643 CALL                             R6 1 1
      644 SETTABLEKS                       R6 R5 K227 ["openFileDialogAsync"]
      646 GETUPVAL                         R6 5
      647 LOADK                            R7 K228 ["openDirectoryDialogAsync"]
      648 CALL                             R6 1 1
      649 SETTABLEKS                       R6 R5 K228 ["openDirectoryDialogAsync"]
      651 GETUPVAL                         R6 5
      652 LOADK                            R7 K229 ["importFileBinaryAsync"]
      653 CALL                             R6 1 1
      654 SETTABLEKS                       R6 R5 K229 ["importFileBinaryAsync"]
      656 DUPCLOSURE                       R6 K230 [PROTO_36]
      657 SETTABLEKS                       R6 R5 K231 ["printToStudioLogAsync"]
      659 DUPTABLE                         R6 K235 [{"fileExistsAsync", "readFileAsync", "modifyFileAsync"}]
      660 GETUPVAL                         R7 5
      661 LOADK                            R8 K236 ["quickConnect.fileExistsAsync"]
      662 CALL                             R7 1 1
      663 SETTABLEKS                       R7 R6 K232 ["fileExistsAsync"]
      665 GETUPVAL                         R7 5
      666 LOADK                            R8 K237 ["quickConnect.readFileAsync"]
      667 CALL                             R7 1 1
      668 SETTABLEKS                       R7 R6 K233 ["readFileAsync"]
      670 GETUPVAL                         R7 5
      671 LOADK                            R8 K238 ["quickConnect.modifyFileAsync"]
      672 CALL                             R7 1 1
      673 SETTABLEKS                       R7 R6 K234 ["modifyFileAsync"]
      675 SETTABLEKS                       R6 R5 K239 ["quickConnect"]
      677 DUPTABLE                         R6 K245 [{"getManifestAsync", "fetchContentAsync", "publishNewAsync", "publishUpdateAsync", "deleteAsync"}]
      678 GETUPVAL                         R7 5
      679 LOADK                            R8 K246 ["userSkillAssets.getManifestAsync"]
      680 CALL                             R7 1 1
      681 SETTABLEKS                       R7 R6 K240 ["getManifestAsync"]
      683 GETUPVAL                         R7 5
      684 LOADK                            R8 K247 ["userSkillAssets.fetchContentAsync"]
      685 CALL                             R7 1 1
      686 SETTABLEKS                       R7 R6 K241 ["fetchContentAsync"]
      688 GETUPVAL                         R7 5
      689 LOADK                            R8 K248 ["userSkillAssets.publishNewAsync"]
      690 CALL                             R7 1 1
      691 SETTABLEKS                       R7 R6 K242 ["publishNewAsync"]
      693 GETUPVAL                         R7 5
      694 LOADK                            R8 K249 ["userSkillAssets.publishUpdateAsync"]
      695 CALL                             R7 1 1
      696 SETTABLEKS                       R7 R6 K243 ["publishUpdateAsync"]
      698 GETUPVAL                         R7 5
      699 LOADK                            R8 K250 ["userSkillAssets.deleteAsync"]
      700 CALL                             R7 1 1
      701 SETTABLEKS                       R7 R6 K244 ["deleteAsync"]
      703 SETTABLEKS                       R6 R5 K251 ["userSkillAssets"]
      705 DUPTABLE                         R6 K255 [{"getAssetsAsync", "uploadAssetsAsync", "deleteAssetAsync"}]
      706 GETUPVAL                         R7 5
      707 LOADK                            R8 K256 ["cloudSkillAssets.getAssetsAsync"]
      708 CALL                             R7 1 1
      709 SETTABLEKS                       R7 R6 K252 ["getAssetsAsync"]
      711 GETUPVAL                         R7 5
      712 LOADK                            R8 K257 ["cloudSkillAssets.uploadAssetsAsync"]
      713 CALL                             R7 1 1
      714 SETTABLEKS                       R7 R6 K253 ["uploadAssetsAsync"]
      716 GETUPVAL                         R7 5
      717 LOADK                            R8 K258 ["cloudSkillAssets.deleteAssetAsync"]
      718 CALL                             R7 1 1
      719 SETTABLEKS                       R7 R6 K254 ["deleteAssetAsync"]
      721 SETTABLEKS                       R6 R5 K259 ["cloudSkillAssets"]
      723 GETUPVAL                         R6 5
      724 LOADK                            R7 K260 ["getStudioPlayState"]
      725 CALL                             R6 1 1
      726 SETTABLEKS                       R6 R5 K260 ["getStudioPlayState"]
      728 GETUPVAL                         R6 5
      729 LOADK                            R7 K261 ["getFocusedDataModelType"]
      730 CALL                             R6 1 1
      731 SETTABLEKS                       R6 R5 K261 ["getFocusedDataModelType"]
      733 GETUPVAL                         R6 5
      734 LOADK                            R7 K262 ["isEditDataModelAvailable"]
      735 CALL                             R6 1 1
      736 SETTABLEKS                       R6 R5 K262 ["isEditDataModelAvailable"]
      738 GETUPVAL                         R6 5
      739 LOADK                            R7 K263 ["subscribeEditDataModelAvailabilityChanged"]
      740 CALL                             R6 1 1
      741 SETTABLEKS                       R6 R5 K263 ["subscribeEditDataModelAvailabilityChanged"]
      743 GETUPVAL                         R6 5
      744 LOADK                            R7 K264 ["fetchSystemPromptAsync"]
      745 CALL                             R6 1 1
      746 SETTABLEKS                       R6 R5 K264 ["fetchSystemPromptAsync"]
      748 DUPTABLE                         R6 K267 [{"startAsync", "getStatusAsync"}]
      749 GETUPVAL                         R7 5
      750 LOADK                            R8 K268 ["imageGeneration.startAsync"]
      751 CALL                             R7 1 1
      752 SETTABLEKS                       R7 R6 K265 ["startAsync"]
      754 GETUPVAL                         R7 5
      755 LOADK                            R8 K269 ["imageGeneration.getStatusAsync"]
      756 CALL                             R7 1 1
      757 SETTABLEKS                       R7 R6 K266 ["getStatusAsync"]
      759 SETTABLEKS                       R6 R5 K270 ["imageGeneration"]
      761 DUPTABLE                         R6 K267 [{"startAsync", "getStatusAsync"}]
      762 GETUPVAL                         R7 5
      763 LOADK                            R8 K271 ["texturePreview.startAsync"]
      764 CALL                             R7 1 1
      765 SETTABLEKS                       R7 R6 K265 ["startAsync"]
      767 GETUPVAL                         R7 5
      768 LOADK                            R8 K272 ["texturePreview.getStatusAsync"]
      769 CALL                             R7 1 1
      770 SETTABLEKS                       R7 R6 K266 ["getStatusAsync"]
      772 SETTABLEKS                       R6 R5 K273 ["texturePreview"]
      774 DUPTABLE                         R6 K267 [{"startAsync", "getStatusAsync"}]
      775 GETUPVAL                         R7 5
      776 LOADK                            R8 K274 ["sceneGeneration.startAsync"]
      777 CALL                             R7 1 1
      778 SETTABLEKS                       R7 R6 K265 ["startAsync"]
      780 GETUPVAL                         R7 5
      781 LOADK                            R8 K275 ["sceneGeneration.getStatusAsync"]
      782 CALL                             R7 1 1
      783 SETTABLEKS                       R7 R6 K266 ["getStatusAsync"]
      785 SETTABLEKS                       R6 R5 K276 ["sceneGeneration"]
      787 DUPTABLE                         R6 K281 [{"saveAsync", "saveVersionNotesAsync", "getMaxNotesTitleLength", "validateVersionNotesAsync"}]
      788 GETUPVAL                         R7 5
      789 LOADK                            R8 K282 ["placeSaving.saveAsync"]
      790 CALL                             R7 1 1
      791 SETTABLEKS                       R7 R6 K277 ["saveAsync"]
      793 GETUPVAL                         R7 5
      794 LOADK                            R8 K283 ["placeSaving.saveVersionNotesAsync"]
      795 CALL                             R7 1 1
      796 SETTABLEKS                       R7 R6 K278 ["saveVersionNotesAsync"]
      798 GETUPVAL                         R7 5
      799 LOADK                            R8 K284 ["placeSaving.getMaxNotesTitleLength"]
      800 CALL                             R7 1 1
      801 SETTABLEKS                       R7 R6 K279 ["getMaxNotesTitleLength"]
      803 GETUPVAL                         R7 5
      804 LOADK                            R8 K285 ["placeSaving.validateVersionNotesAsync"]
      805 CALL                             R7 1 1
      806 SETTABLEKS                       R7 R6 K280 ["validateVersionNotesAsync"]
      808 SETTABLEKS                       R6 R5 K286 ["placeSaving"]
      810 DUPTABLE                         R6 K287 [{"startAsync", "getStatusAsync", "publishAssetAsync", "loadAssetAsync"}]
      811 GETUPVAL                         R7 5
      812 LOADK                            R8 K288 ["segmentMesh.startAsync"]
      813 CALL                             R7 1 1
      814 SETTABLEKS                       R7 R6 K265 ["startAsync"]
      816 GETUPVAL                         R7 5
      817 LOADK                            R8 K289 ["segmentMesh.getStatusAsync"]
      818 CALL                             R7 1 1
      819 SETTABLEKS                       R7 R6 K266 ["getStatusAsync"]
      821 GETUPVAL                         R7 5
      822 LOADK                            R8 K290 ["segmentMesh.publishAssetAsync"]
      823 CALL                             R7 1 1
      824 SETTABLEKS                       R7 R6 K134 ["publishAssetAsync"]
      826 GETUPVAL                         R7 5
      827 LOADK                            R8 K291 ["segmentMesh.loadAssetAsync"]
      828 CALL                             R7 1 1
      829 SETTABLEKS                       R7 R6 K90 ["loadAssetAsync"]
      831 SETTABLEKS                       R6 R5 K292 ["segmentMesh"]
      833 DUPTABLE                         R6 K287 [{"startAsync", "getStatusAsync", "publishAssetAsync", "loadAssetAsync"}]
      834 GETUPVAL                         R7 5
      835 LOADK                            R8 K293 ["textureGeneration.startAsync"]
      836 CALL                             R7 1 1
      837 SETTABLEKS                       R7 R6 K265 ["startAsync"]
      839 GETUPVAL                         R7 5
      840 LOADK                            R8 K294 ["textureGeneration.getStatusAsync"]
      841 CALL                             R7 1 1
      842 SETTABLEKS                       R7 R6 K266 ["getStatusAsync"]
      844 GETUPVAL                         R7 5
      845 LOADK                            R8 K295 ["textureGeneration.publishAssetAsync"]
      846 CALL                             R7 1 1
      847 SETTABLEKS                       R7 R6 K134 ["publishAssetAsync"]
      849 GETUPVAL                         R7 5
      850 LOADK                            R8 K296 ["textureGeneration.loadAssetAsync"]
      851 CALL                             R7 1 1
      852 SETTABLEKS                       R7 R6 K90 ["loadAssetAsync"]
      854 SETTABLEKS                       R6 R5 K297 ["textureGeneration"]
      856 DUPCLOSURE                       R6 K298 [PROTO_37]
      857 SETTABLEKS                       R6 R5 K299 ["hasInternalPermission"]
      859 DUPCLOSURE                       R6 K300 [PROTO_38]
      860 SETTABLEKS                       R6 R5 K301 ["getAssistantPermissionsBridge"]
      862 DUPCLOSURE                       R6 K302 [PROTO_39]
      863 CAPTURE                          UPVAL U14
      864 SETTABLEKS                       R6 R5 K303 ["getMockPrimGenBackendData"]
      866 GETUPVAL                         R6 5
      867 LOADK                            R7 K304 ["startMultiPlayerTest"]
      868 CALL                             R6 1 1
      869 SETTABLEKS                       R6 R5 K304 ["startMultiPlayerTest"]
      871 GETUPVAL                         R6 5
      872 LOADK                            R7 K305 ["stopMultiPlayerTest"]
      873 CALL                             R6 1 1
      874 SETTABLEKS                       R6 R5 K305 ["stopMultiPlayerTest"]
      876 GETUPVAL                         R6 5
      877 LOADK                            R7 K306 ["isInMultiPlayerTest"]
      878 CALL                             R6 1 1
      879 SETTABLEKS                       R6 R5 K306 ["isInMultiPlayerTest"]
      881 GETUPVAL                         R6 5
      882 LOADK                            R7 K307 ["getStopMultiPlayerTestResults"]
      883 CALL                             R6 1 1
      884 SETTABLEKS                       R6 R5 K308 ["subscribeStopMultiPlayerTestStateChanged"]
      886 GETUPVAL                         R6 5
      887 LOADK                            R7 K309 ["createMultiPlayersServer"]
      888 CALL                             R6 1 1
      889 SETTABLEKS                       R6 R5 K309 ["createMultiPlayersServer"]
      891 GETUPVAL                         R6 5
      892 LOADK                            R7 K310 ["createMultiPlayersClient"]
      893 CALL                             R6 1 1
      894 SETTABLEKS                       R6 R5 K310 ["createMultiPlayersClient"]
      896 GETUPVAL                         R6 5
      897 LOADK                            R7 K311 ["getExperimentFeatureEnabled"]
      898 CALL                             R6 1 1
      899 SETTABLEKS                       R6 R5 K311 ["getExperimentFeatureEnabled"]
      901 GETUPVAL                         R6 5
      902 LOADK                            R7 K312 ["getOnExperimentChangedSignal"]
      903 CALL                             R6 1 1
      904 SETTABLEKS                       R6 R5 K313 ["onceExperimentFeatureEnabled"]
      906 GETUPVAL                         R6 5
      907 LOADK                            R7 K314 ["getStudioState"]
      908 CALL                             R6 1 1
      909 SETTABLEKS                       R6 R5 K314 ["getStudioState"]
      911 MOVE                             R4 R5
      912 CLOSEUPVALS                      R1
      913 RETURN                           R4 1

PROTO_41:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["EventLogger"]
        3 GETTABLEKS                       R2 R2 K1 ["logErrorEvent"]
        5 MOVE                             R3 R0
        6 MOVE                             R4 R1
        7 CALL                             R2 2 0
        8 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EventLogger"]
        3 GETTABLEKS                       R1 R1 K1 ["logToolStarted"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EventLogger"]
        3 GETTABLEKS                       R1 R1 K1 ["logCompactionFallback"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EventLogger"]
        3 GETTABLEKS                       R1 R1 K1 ["logCompactionSuccess"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EventLogger"]
        3 GETTABLEKS                       R1 R1 K1 ["logThinkingBlock"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isCompactionExperimentEnabled"]
        3 CALL                             R0 0 -1
        4 RETURN                           R0 -1

PROTO_47:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["printToStudioLogAsync"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R1 0
        1 FASTCALL2K                       ASSERT R1 K0 ; [+4]
        3 LOADK                            R2 K0 ["Environment has not been set up yet"]
        4 GETIMPORT                        R0 K2 [assert]
        6 CALL                             R0 2 0
        7 GETUPVAL                         R0 0
        8 RETURN                           R0 1

PROTO_49:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_50:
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
       78 GETTABLEKS                       R15 R0 K22 ["Util"]
       80 GETTABLEKS                       R15 R15 K23 ["AvatarGen"]
       82 GETTABLEKS                       R15 R15 K24 ["AvatarGenEnums"]
       84 CALL                             R14 1 1
       85 GETIMPORT                        R15 K16 [require]
       87 GETIMPORT                        R16 K1 [script]
       89 GETTABLEKS                       R16 R16 K25 ["EventLogger"]
       91 CALL                             R15 1 1
       92 GETIMPORT                        R16 K16 [require]
       94 GETTABLEKS                       R17 R0 K26 ["Flags"]
       96 CALL                             R16 1 1
       97 GETIMPORT                        R17 K16 [require]
       99 GETTABLEKS                       R18 R0 K27 ["Guest"]
      101 GETTABLEKS                       R18 R18 K28 ["LoadAssetHandlers"]
      103 CALL                             R17 1 1
      104 GETIMPORT                        R18 K16 [require]
      106 GETTABLEKS                       R19 R0 K22 ["Util"]
      108 GETTABLEKS                       R19 R19 K29 ["MultiPlayersConnection"]
      110 GETTABLEKS                       R19 R19 K30 ["MultiPlayerAgentTypes"]
      112 CALL                             R18 1 1
      113 GETIMPORT                        R19 K16 [require]
      115 GETTABLEKS                       R20 R0 K27 ["Guest"]
      117 GETTABLEKS                       R20 R20 K31 ["RecordingHandlers"]
      119 CALL                             R19 1 1
      120 GETIMPORT                        R20 K16 [require]
      122 GETTABLEKS                       R21 R0 K32 ["Types"]
      124 CALL                             R20 1 1
      125 GETIMPORT                        R21 K16 [require]
      127 GETTABLEKS                       R22 R0 K33 ["FlagUtils"]
      129 GETTABLEKS                       R22 R22 K34 ["getIsAnimationGenEnabled"]
      131 CALL                             R21 1 1
      132 GETTABLEKS                       R22 R12 K35 ["createUnimplemented"]
      134 GETTABLEKS                       R23 R9 K36 ["Engine"]
      136 GETTABLEKS                       R23 R23 K37 ["EngineEnv"]
      138 DUPCLOSURE                       R24 K38 [PROTO_40]
      139 CAPTURE                          VAL R19
      140 CAPTURE                          VAL R4
      141 CAPTURE                          VAL R15
      142 CAPTURE                          VAL R13
      143 CAPTURE                          VAL R7
      144 CAPTURE                          VAL R22
      145 CAPTURE                          VAL R5
      146 CAPTURE                          VAL R17
      147 CAPTURE                          VAL R1
      148 CAPTURE                          VAL R3
      149 CAPTURE                          VAL R21
      150 CAPTURE                          VAL R16
      151 CAPTURE                          VAL R2
      152 CAPTURE                          VAL R6
      153 CAPTURE                          VAL R0
      154 MOVE                             R25 R24
      155 CALL                             R25 0 1
      156 GETTABLEKS                       R26 R23 K39 ["configure"]
      158 DUPTABLE                         R27 K43 [{"eventLogger", "isCompactionExperimentEnabled", "printToStudioLog"}]
      159 DUPTABLE                         R28 K49 [{"logErrorEvent", "logToolStarted", "logCompactionFallback", "logCompactionSuccess", "logThinkingBlock"}]
      160 NEWCLOSURE                       R29 P1
      161 CAPTURE                          REF R25
      162 SETTABLEKS                       R29 R28 K44 ["logErrorEvent"]
      164 NEWCLOSURE                       R29 P2
      165 CAPTURE                          REF R25
      166 SETTABLEKS                       R29 R28 K45 ["logToolStarted"]
      168 NEWCLOSURE                       R29 P3
      169 CAPTURE                          REF R25
      170 SETTABLEKS                       R29 R28 K46 ["logCompactionFallback"]
      172 NEWCLOSURE                       R29 P4
      173 CAPTURE                          REF R25
      174 SETTABLEKS                       R29 R28 K47 ["logCompactionSuccess"]
      176 NEWCLOSURE                       R29 P5
      177 CAPTURE                          REF R25
      178 SETTABLEKS                       R29 R28 K48 ["logThinkingBlock"]
      180 SETTABLEKS                       R28 R27 K40 ["eventLogger"]
      182 NEWCLOSURE                       R28 P6
      183 CAPTURE                          REF R25
      184 SETTABLEKS                       R28 R27 K41 ["isCompactionExperimentEnabled"]
      186 NEWCLOSURE                       R28 P7
      187 CAPTURE                          REF R25
      188 SETTABLEKS                       R28 R27 K42 ["printToStudioLog"]
      190 CALL                             R26 1 0
      191 DUPTABLE                         R26 K54 [{"new", "get", "set", "destroy"}]
      192 SETTABLEKS                       R24 R26 K50 ["new"]
      194 NEWCLOSURE                       R27 P8
      195 CAPTURE                          REF R25
      196 SETTABLEKS                       R27 R26 K51 ["get"]
      198 NEWCLOSURE                       R27 P9
      199 CAPTURE                          REF R25
      200 SETTABLEKS                       R27 R26 K52 ["set"]
      202 NEWCLOSURE                       R27 P10
      203 CAPTURE                          REF R25
      204 SETTABLEKS                       R27 R26 K53 ["destroy"]
      206 CLOSEUPVALS                      R25
      207 RETURN                           R26 1
