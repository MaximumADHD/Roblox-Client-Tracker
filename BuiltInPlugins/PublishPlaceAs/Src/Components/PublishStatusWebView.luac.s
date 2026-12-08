PROTO_0:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["PublishStatusWVUrl"]
        3 NAMECALL                         R1 R1 K3 ["GetFastString"]
        5 CALL                             R1 2 1
        6 JUMPIFEQKS                       R1 K4 [""] ; [+14]
        8 LENGTH                           R4 R1
        9 NAMECALL                         R2 R1 K5 ["sub"]
       11 CALL                             R2 2 1
       12 JUMPIFEQKS                       R2 K6 ["/"] ; [+4]
       14 MOVE                             R2 R1
       15 LOADK                            R3 K6 ["/"]
       16 CONCAT                           R1 R2 R3
       17 MOVE                             R3 R1
       18 MOVE                             R4 R0
       19 CONCAT                           R2 R3 R4
       20 RETURN                           R2 1
       21 GETUPVAL                         R2 0
       22 GETTABLEKS                       R2 R2 K7 ["BuildRobloxUrl"]
       24 LOADK                            R3 K8 ["create"]
       25 LOADK                            R4 K9 ["%s"]
       26 MOVE                             R5 R0
       27 CALL                             R2 3 -1
       28 RETURN                           R2 -1

PROTO_1:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["PublishStatusPath"]
        3 NAMECALL                         R1 R1 K3 ["GetFastString"]
        5 CALL                             R1 2 1
        6 LOADK                            R3 K4 ["{universeId}"]
        7 FASTCALL1                        TOSTRING R0 ; [+3]
        8 MOVE                             R5 R0
        9 GETIMPORT                        R4 K6 [tostring]
       11 CALL                             R4 1 1
       12 NAMECALL                         R1 R1 K7 ["gsub"]
       14 CALL                             R1 3 1
       15 GETUPVAL                         R2 0
       16 MOVE                             R3 R1
       17 CALL                             R2 1 -1
       18 RETURN                           R2 -1

PROTO_2:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["PublishStatusFallbackPath"]
        3 NAMECALL                         R1 R1 K3 ["GetFastString"]
        5 CALL                             R1 2 1
        6 LOADK                            R3 K4 ["{universeId}"]
        7 FASTCALL1                        TOSTRING R0 ; [+3]
        8 MOVE                             R5 R0
        9 GETIMPORT                        R4 K6 [tostring]
       11 CALL                             R4 1 1
       12 NAMECALL                         R1 R1 K7 ["gsub"]
       14 CALL                             R1 3 1
       15 GETUPVAL                         R2 0
       16 MOVE                             R3 R1
       17 CALL                             R2 1 -1
       18 RETURN                           R2 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["WebViewManagerContext"]
        5 NAMECALL                         R0 R0 K2 ["isAvailable"]
        7 CALL                             R0 1 -1
        8 RETURN                           R0 -1

PROTO_4:
        0 DUPTABLE                         R0 K2 [{"entryPoint", "dontShowAgainVariant"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["entryPoint"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["dontShowAgainVariant"]
        7 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnCloseRequested"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["props"]
        3 GETTABLEKS                       R2 R2 K1 ["OnContentSizeRequested"]
        5 MOVE                             R3 R0
        6 MOVE                             R4 R1
        7 CALL                             R2 2 0
        8 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["state"]
        4 GETTABLEKS                       R2 R2 K1 ["universeId"]
        6 MOVE                             R3 R0
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["OnStudioActionRequested"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_9:
        0 LOADB                            R1 1
        1 GETUPVAL                         R2 0
        2 CALL                             R2 0 1
        3 JUMPIFNOT                        R2 ; [+21]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R0
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R2 K1 [pcall]
        9 CALL                             R2 1 2
       10 JUMPIFNOT                        R2 ; [+5]
       11 JUMPIFEQKB                       R3 TRUE ; [+2]
       13 LOADB                            R1 0 +1
       14 LOADB                            R1 1
       15 JUMP                             ; [+9]
       16 LOADB                            R1 0
       17 GETIMPORT                        R4 K3 [warn]
       19 LOADK                            R5 K4 ["Failed to check WebView support: %*"]
       20 MOVE                             R7 R3
       21 NAMECALL                         R5 R5 K5 ["format"]
       23 CALL                             R5 2 1
       24 CALL                             R4 1 0
       25 DUPTABLE                         R2 K8 [{"universeId", "isWebViewSupported"}]
       26 GETTABLEKS                       R3 R0 K9 ["props"]
       28 GETTABLEKS                       R3 R3 K10 ["UniverseId"]
       30 JUMPIF                           R3 ; [+4]
       31 GETIMPORT                        R3 K12 [game]
       33 GETTABLEKS                       R3 R3 K13 ["GameId"]
       35 SETTABLEKS                       R3 R2 K6 ["universeId"]
       37 SETTABLEKS                       R1 R2 K7 ["isWebViewSupported"]
       39 SETTABLEKS                       R2 R0 K14 ["state"]
       41 LOADNIL                          R2
       42 GETUPVAL                         R3 1
       43 CALL                             R3 0 1
       44 JUMPIFNOT                        R3 ; [+29]
       45 GETTABLEKS                       R3 R0 K9 ["props"]
       47 GETTABLEKS                       R2 R3 K15 ["OnDoNotShowPublishingModalAgainChanged"]
       49 JUMPIFNOT                        R2 ; [+8]
       50 NEWTABLE                         R3 0 1
       52 GETUPVAL                         R4 2
       53 GETTABLEKS                       R4 R4 K16 ["DontShowCapability"]
       55 SETLIST                          R3 R4 1 [1]
       57 JUMP                             ; [+1]
       58 LOADNIL                          R3
       59 SETTABLEKS                       R3 R0 K17 ["capabilities"]
       61 GETTABLEKS                       R3 R0 K9 ["props"]
       63 GETTABLEKS                       R3 R3 K18 ["EntryPoint"]
       65 GETTABLEKS                       R4 R0 K9 ["props"]
       67 GETTABLEKS                       R4 R4 K19 ["DontShowAgainVariant"]
       69 NEWCLOSURE                       R5 P1
       70 CAPTURE                          VAL R3
       71 CAPTURE                          VAL R4
       72 SETTABLEKS                       R5 R0 K20 ["getPluginMetadata"]
       74 GETUPVAL                         R3 3
       75 GETTABLEKS                       R3 R3 K21 ["create"]
       77 DUPTABLE                         R4 K26 [{"onCloseRequested", "onContentSizeRequested", "onDoNotShowPublishingModalAgainChanged", "onStudioActionRequested"}]
       78 NEWCLOSURE                       R5 P2
       79 CAPTURE                          VAL R0
       80 SETTABLEKS                       R5 R4 K22 ["onCloseRequested"]
       82 NEWCLOSURE                       R5 P3
       83 CAPTURE                          VAL R0
       84 SETTABLEKS                       R5 R4 K23 ["onContentSizeRequested"]
       86 JUMPIFNOT                        R2 ; [+4]
       87 NEWCLOSURE                       R5 P4
       88 CAPTURE                          REF R2
       89 CAPTURE                          VAL R0
       90 JUMP                             ; [+1]
       91 LOADNIL                          R5
       92 SETTABLEKS                       R5 R4 K24 ["onDoNotShowPublishingModalAgainChanged"]
       94 NEWCLOSURE                       R5 P5
       95 CAPTURE                          VAL R0
       96 SETTABLEKS                       R5 R4 K25 ["onStudioActionRequested"]
       98 CALL                             R3 1 1
       99 SETTABLEKS                       R3 R0 K27 ["eventHandlers"]
      101 CLOSEUPVALS                      R2
      102 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["universeId"]
        5 GETIMPORT                        R1 K3 [game]
        7 GETTABLEKS                       R1 R1 K4 ["GameId"]
        9 JUMPIFEQ                         R0 R1 ; [+12]
       11 GETUPVAL                         R0 0
       12 DUPTABLE                         R2 K5 [{"universeId"}]
       13 GETIMPORT                        R3 K3 [game]
       15 GETTABLEKS                       R3 R3 K4 ["GameId"]
       17 SETTABLEKS                       R3 R2 K1 ["universeId"]
       19 NAMECALL                         R0 R0 K6 ["setState"]
       21 CALL                             R0 2 0
       22 RETURN                           R0 0

PROTO_11:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["GameId"]
        3 NAMECALL                         R1 R1 K3 ["GetPropertyChangedSignal"]
        5 CALL                             R1 2 1
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          VAL R0
        8 NAMECALL                         R1 R1 K4 ["Connect"]
       10 CALL                             R1 2 1
       11 SETTABLEKS                       R1 R0 K5 ["gameIdConnection"]
       13 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["gameIdConnection"]
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["gameIdConnection"]
        5 NAMECALL                         R1 R1 K1 ["Disconnect"]
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETTABLEKS                       R3 R3 K0 ["state"]
        5 GETTABLEKS                       R3 R3 K1 ["universeId"]
        7 CALL                             R2 1 -1
        8 NAMECALL                         R0 R0 K2 ["OpenBrowserWindow"]
       10 CALL                             R0 -1 0
       11 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R3 R0 K2 ["state"]
        6 GETTABLEKS                       R3 R3 K3 ["universeId"]
        8 JUMPIFNOTEQKN                    R3 K4 [0] ; [+3]
       10 LOADNIL                          R3
       11 RETURN                           R3 1
       12 GETTABLEKS                       R4 R0 K2 ["state"]
       14 GETTABLEKS                       R4 R4 K3 ["universeId"]
       16 GETIMPORT                        R5 K6 [game]
       18 LOADK                            R7 K7 ["PublishStatusPath"]
       19 NAMECALL                         R5 R5 K8 ["GetFastString"]
       21 CALL                             R5 2 1
       22 LOADK                            R7 K9 ["{universeId}"]
       23 FASTCALL1                        TOSTRING R4 ; [+3]
       24 MOVE                             R9 R4
       25 GETIMPORT                        R8 K11 [tostring]
       27 CALL                             R8 1 1
       28 NAMECALL                         R5 R5 K12 ["gsub"]
       30 CALL                             R5 3 1
       31 GETIMPORT                        R6 K6 [game]
       33 LOADK                            R8 K13 ["PublishStatusWVUrl"]
       34 NAMECALL                         R6 R6 K8 ["GetFastString"]
       36 CALL                             R6 2 1
       37 JUMPIFEQKS                       R6 K14 [""] ; [+14]
       39 LENGTH                           R9 R6
       40 NAMECALL                         R7 R6 K15 ["sub"]
       42 CALL                             R7 2 1
       43 JUMPIFEQKS                       R7 K16 ["/"] ; [+4]
       45 MOVE                             R7 R6
       46 LOADK                            R8 K16 ["/"]
       47 CONCAT                           R6 R7 R8
       48 MOVE                             R7 R6
       49 MOVE                             R8 R5
       50 CONCAT                           R3 R7 R8
       51 JUMP                             ; [+8]
       52 GETUPVAL                         R7 0
       53 GETTABLEKS                       R7 R7 K17 ["BuildRobloxUrl"]
       55 LOADK                            R8 K18 ["create"]
       56 LOADK                            R9 K19 ["%s"]
       57 MOVE                             R10 R5
       58 CALL                             R7 3 1
       59 MOVE                             R3 R7
       60 NEWCLOSURE                       R4 P0
       61 CAPTURE                          UPVAL U1
       62 CAPTURE                          UPVAL U2
       63 CAPTURE                          VAL R0
       64 GETUPVAL                         R5 3
       65 CALL                             R5 0 1
       66 JUMPIFNOT                        R5 ; [+35]
       67 GETTABLEKS                       R5 R0 K2 ["state"]
       69 GETTABLEKS                       R5 R5 K20 ["isWebViewSupported"]
       71 JUMPIF                           R5 ; [+30]
       72 GETUPVAL                         R5 4
       73 GETTABLEKS                       R5 R5 K21 ["createElement"]
       75 GETUPVAL                         R6 5
       76 DUPTABLE                         R7 K28 [{["title"], ["OnSecondaryActionClicked"], ["secondaryActionText"], ["analyticsContext"], ["reason"] = "WEBVIEW_UNAVAILABLE"}]
       77 GETUPVAL                         R10 6
       78 GETTABLEKS                       R10 R10 K29 ["LocalizationNamespace"]
       80 LOADK                            R11 K30 ["LoadFailed"]
       81 NAMECALL                         R8 R2 K31 ["getText"]
       83 CALL                             R8 3 1
       84 SETTABLEKS                       R8 R7 K22 ["title"]
       86 SETTABLEKS                       R4 R7 K23 ["OnSecondaryActionClicked"]
       88 LOADK                            R10 K32 ["PublishSuccess"]
       89 LOADK                            R11 K33 ["ViewOnCreatorHub"]
       90 NAMECALL                         R8 R2 K31 ["getText"]
       92 CALL                             R8 3 1
       93 SETTABLEKS                       R8 R7 K24 ["secondaryActionText"]
       95 GETUPVAL                         R8 6
       96 GETTABLEKS                       R8 R8 K34 ["MessageBusNamespace"]
       98 SETTABLEKS                       R8 R7 K25 ["analyticsContext"]
      100 CALL                             R5 2 -1
      101 RETURN                           R5 -1
      102 GETUPVAL                         R5 4
      103 GETTABLEKS                       R5 R5 K21 ["createElement"]
      105 GETUPVAL                         R6 7
      106 DUPTABLE                         R7 K48 [{["Plugin"], ["PluginManagerComponent"], ["WebViewManagerContext"], ["Url"], ["analyticsContext"], ["offsetHeight"] = 0, ["initAutoRetryMaxAttempts"], ["eventHandlers"], ["capabilities"], ["getPluginMetadata"], ["retryTitle"], ["retryButtonText"], ["OnErrorSecondaryActionClicked"], ["errorSecondaryActionText"]}]
      107 GETTABLEKS                       R8 R1 K35 ["Plugin"]
      109 SETTABLEKS                       R8 R7 K35 ["Plugin"]
      111 GETTABLEKS                       R8 R1 K35 ["Plugin"]
      113 LOADK                            R10 K49 ["PublishStatusManager"]
      114 NAMECALL                         R8 R8 K50 ["GetPluginComponent"]
      116 CALL                             R8 2 1
      117 SETTABLEKS                       R8 R7 K36 ["PluginManagerComponent"]
      119 GETTABLEKS                       R8 R1 K37 ["WebViewManagerContext"]
      121 SETTABLEKS                       R8 R7 K37 ["WebViewManagerContext"]
      123 SETTABLEKS                       R3 R7 K38 ["Url"]
      125 GETUPVAL                         R8 6
      126 GETTABLEKS                       R8 R8 K34 ["MessageBusNamespace"]
      128 SETTABLEKS                       R8 R7 K25 ["analyticsContext"]
      130 GETIMPORT                        R8 K6 [game]
      132 LOADK                            R10 K51 ["PublishStatusWebViewInitAutoRetryMaxAttempts"]
      133 NAMECALL                         R8 R8 K52 ["GetFastInt"]
      135 CALL                             R8 2 1
      136 SETTABLEKS                       R8 R7 K40 ["initAutoRetryMaxAttempts"]
      138 GETTABLEKS                       R8 R0 K41 ["eventHandlers"]
      140 SETTABLEKS                       R8 R7 K41 ["eventHandlers"]
      142 GETTABLEKS                       R8 R0 K42 ["capabilities"]
      144 SETTABLEKS                       R8 R7 K42 ["capabilities"]
      146 GETTABLEKS                       R8 R0 K43 ["getPluginMetadata"]
      148 SETTABLEKS                       R8 R7 K43 ["getPluginMetadata"]
      150 GETUPVAL                         R10 6
      151 GETTABLEKS                       R10 R10 K29 ["LocalizationNamespace"]
      153 LOADK                            R11 K30 ["LoadFailed"]
      154 NAMECALL                         R8 R2 K31 ["getText"]
      156 CALL                             R8 3 1
      157 SETTABLEKS                       R8 R7 K44 ["retryTitle"]
      159 GETUPVAL                         R10 6
      160 GETTABLEKS                       R10 R10 K29 ["LocalizationNamespace"]
      162 LOADK                            R11 K53 ["Retry"]
      163 NAMECALL                         R8 R2 K31 ["getText"]
      165 CALL                             R8 3 1
      166 SETTABLEKS                       R8 R7 K45 ["retryButtonText"]
      168 GETUPVAL                         R9 3
      169 CALL                             R9 0 1
      170 JUMPIFNOT                        R9 ; [+2]
      171 MOVE                             R8 R4
      172 JUMP                             ; [+1]
      173 LOADNIL                          R8
      174 SETTABLEKS                       R8 R7 K46 ["OnErrorSecondaryActionClicked"]
      176 GETUPVAL                         R9 3
      177 CALL                             R9 0 1
      178 JUMPIFNOT                        R9 ; [+6]
      179 LOADK                            R10 K32 ["PublishSuccess"]
      180 LOADK                            R11 K33 ["ViewOnCreatorHub"]
      181 NAMECALL                         R8 R2 K31 ["getText"]
      183 CALL                             R8 3 1
      184 JUMP                             ; [+1]
      185 LOADNIL                          R8
      186 SETTABLEKS                       R8 R7 K47 ["errorSecondaryActionText"]
      188 CALL                             R5 2 -1
      189 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [game]
       11 LOADK                            R3 K5 ["BrowserService"]
       12 NAMECALL                         R1 R1 K6 ["GetService"]
       14 CALL                             R1 2 1
       15 GETIMPORT                        R2 K8 [require]
       17 GETTABLEKS                       R3 R0 K9 ["Packages"]
       19 GETTABLEKS                       R3 R3 K10 ["Roact"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K8 [require]
       24 GETTABLEKS                       R4 R0 K9 ["Packages"]
       26 GETTABLEKS                       R4 R4 K11 ["Framework"]
       28 CALL                             R3 1 1
       29 GETTABLEKS                       R4 R3 K12 ["ContextServices"]
       31 GETTABLEKS                       R5 R4 K13 ["withContext"]
       33 GETIMPORT                        R6 K8 [require]
       35 GETTABLEKS                       R7 R0 K9 ["Packages"]
       37 GETTABLEKS                       R7 R7 K14 ["WebView"]
       39 CALL                             R6 1 1
       40 GETTABLEKS                       R7 R6 K15 ["WebViewError"]
       42 GETTABLEKS                       R8 R6 K16 ["WebViewPane"]
       44 GETTABLEKS                       R9 R6 K17 ["getFFlagWebViewImprovedErrorHandling"]
       46 GETIMPORT                        R10 K8 [require]
       48 GETTABLEKS                       R11 R0 K18 ["Src"]
       50 GETTABLEKS                       R11 R11 K19 ["Flags"]
       52 GETTABLEKS                       R11 R11 K20 ["getEngineFeatureStudioUnifiedPublishAction"]
       54 CALL                             R10 1 1
       55 GETIMPORT                        R11 K8 [require]
       57 GETTABLEKS                       R12 R0 K18 ["Src"]
       59 GETTABLEKS                       R12 R12 K19 ["Flags"]
       61 GETTABLEKS                       R12 R12 K21 ["getFFlagSTUDIOPLAT45880PublishStatusDontShowAgain"]
       63 CALL                             R11 1 1
       64 GETIMPORT                        R12 K8 [require]
       66 GETTABLEKS                       R13 R0 K18 ["Src"]
       68 GETTABLEKS                       R13 R13 K22 ["Network"]
       70 GETTABLEKS                       R13 R13 K23 ["Http"]
       72 CALL                             R12 1 1
       73 GETIMPORT                        R13 K8 [require]
       75 GETTABLEKS                       R14 R0 K18 ["Src"]
       77 GETTABLEKS                       R14 R14 K24 ["Util"]
       79 GETTABLEKS                       R14 R14 K25 ["PublishStatusInfo"]
       81 CALL                             R13 1 1
       82 GETIMPORT                        R14 K8 [require]
       84 GETTABLEKS                       R15 R0 K18 ["Src"]
       86 GETTABLEKS                       R15 R15 K24 ["Util"]
       88 GETTABLEKS                       R15 R15 K26 ["PublishStatusWebEventHandlers"]
       90 CALL                             R14 1 1
       91 GETIMPORT                        R15 K4 [game]
       93 LOADK                            R17 K27 ["PublishStatusWebViewInitAutoRetryMaxAttempts"]
       94 LOADN                            R18 5
       95 NAMECALL                         R15 R15 K28 ["DefineFastInt"]
       97 CALL                             R15 3 0
       98 GETIMPORT                        R15 K4 [game]
      100 LOADK                            R17 K29 ["PublishStatusFallbackPath"]
      101 LOADK                            R18 K30 ["dashboard/creations/experiences/{universeId}/publishing"]
      102 NAMECALL                         R15 R15 K31 ["DefineFastString"]
      104 CALL                             R15 3 0
      105 GETIMPORT                        R15 K4 [game]
      107 LOADK                            R17 K32 ["PublishStatusPath"]
      108 LOADK                            R18 K33 ["dashboard/creations/experiences/{universeId}/publishing/studio"]
      109 NAMECALL                         R15 R15 K31 ["DefineFastString"]
      111 CALL                             R15 3 0
      112 GETTABLEKS                       R15 R2 K34 ["PureComponent"]
      114 LOADK                            R17 K35 ["PublishStatusWebView"]
      115 NAMECALL                         R15 R15 K36 ["extend"]
      117 CALL                             R15 2 1
      118 DUPCLOSURE                       R16 K37 [PROTO_0]
      119 CAPTURE                          VAL R12
      120 DUPCLOSURE                       R17 K38 [PROTO_1]
      121 CAPTURE                          VAL R16
      122 DUPCLOSURE                       R18 K39 [PROTO_2]
      123 CAPTURE                          VAL R16
      124 DUPCLOSURE                       R19 K40 [PROTO_9]
      125 CAPTURE                          VAL R9
      126 CAPTURE                          VAL R11
      127 CAPTURE                          VAL R13
      128 CAPTURE                          VAL R14
      129 SETTABLEKS                       R19 R15 K41 ["init"]
      131 DUPCLOSURE                       R19 K42 [PROTO_11]
      132 SETTABLEKS                       R19 R15 K43 ["didMount"]
      134 DUPCLOSURE                       R19 K44 [PROTO_12]
      135 SETTABLEKS                       R19 R15 K45 ["willUnmount"]
      137 DUPCLOSURE                       R19 K46 [PROTO_14]
      138 CAPTURE                          VAL R12
      139 CAPTURE                          VAL R1
      140 CAPTURE                          VAL R18
      141 CAPTURE                          VAL R9
      142 CAPTURE                          VAL R2
      143 CAPTURE                          VAL R7
      144 CAPTURE                          VAL R13
      145 CAPTURE                          VAL R8
      146 SETTABLEKS                       R19 R15 K47 ["render"]
      148 MOVE                             R19 R5
      149 DUPTABLE                         R20 K49 [{"Localization"}]
      150 GETTABLEKS                       R21 R4 K48 ["Localization"]
      152 SETTABLEKS                       R21 R20 K48 ["Localization"]
      154 CALL                             R19 1 1
      155 MOVE                             R20 R15
      156 CALL                             R19 1 1
      157 MOVE                             R15 R19
      158 RETURN                           R15 1
