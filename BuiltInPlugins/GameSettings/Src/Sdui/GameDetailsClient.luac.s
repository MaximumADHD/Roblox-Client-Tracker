PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["decode"]
        3 GETIMPORT                        R2 K3 [buffer.fromstring]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 -1
        7 CALL                             R1 -1 1
        8 NAMECALL                         R1 R1 K4 ["jsonEncode"]
       10 CALL                             R1 1 1
       11 GETTABLEKS                       R2 R1 K5 ["pageEntries"]
       13 JUMPIF                           R2 ; [+2]
       14 NEWTABLE                         R2 0 0
       16 LOADNIL                          R3
       17 LOADNIL                          R4
       18 FORGPREP                         R2
       19 GETTABLEKS                       R7 R6 K6 ["inputData"]
       21 JUMPIFEQKNIL                     R7 ; [+14]
       23 GETTABLEKS                       R7 R6 K6 ["inputData"]
       25 GETTABLEKS                       R7 R7 K7 ["configDrivenForm"]
       27 JUMPIFEQKNIL                     R7 ; [+8]
       29 GETUPVAL                         R7 1
       30 GETTABLEKS                       R7 R7 K8 ["resolveConfigDrivenFormPage"]
       32 MOVE                             R8 R1
       33 CALL                             R7 1 1
       34 MOVE                             R1 R7
       35 JUMP                             ; [+2]
       36 FORGLOOP                         R2 2 ; [-18]
       38 GETUPVAL                         R2 2
       39 CALL                             R2 0 1
       40 JUMPIFNOT                        R2 ; [+62]
       41 MOVE                             R2 R1
       42 GETTABLEKS                       R3 R1 K5 ["pageEntries"]
       44 JUMPIF                           R3 ; [+2]
       45 NEWTABLE                         R3 0 0
       47 LOADNIL                          R4
       48 LOADNIL                          R5
       49 FORGPREP                         R3
       50 GETTABLEKS                       R9 R7 K6 ["inputData"]
       52 FASTCALL1                        TYPE R9 ; [+2]
       53 GETIMPORT                        R8 K10 [type]
       55 CALL                             R8 1 1
       56 JUMPIFNOTEQKS                    R8 K11 ["table"] ; [+16]
       58 GETTABLEKS                       R9 R7 K6 ["inputData"]
       60 GETTABLEKS                       R9 R9 K12 ["sandboxContent"]
       62 FASTCALL1                        TYPE R9 ; [+2]
       63 GETIMPORT                        R8 K10 [type]
       65 CALL                             R8 1 1
       66 JUMPIFNOTEQKS                    R8 K11 ["table"] ; [+6]
       68 GETTABLEKS                       R8 R7 K6 ["inputData"]
       70 GETTABLEKS                       R2 R8 K12 ["sandboxContent"]
       72 JUMP                             ; [+2]
       73 FORGLOOP                         R3 2 ; [-24]
       75 GETTABLEKS                       R5 R2 K13 ["layout"]
       77 FASTCALL1                        TYPE R5 ; [+2]
       78 GETIMPORT                        R4 K10 [type]
       80 CALL                             R4 1 1
       81 JUMPIFNOTEQKS                    R4 K11 ["table"] ; [+6]
       83 GETTABLEKS                       R3 R2 K13 ["layout"]
       85 GETTABLEKS                       R3 R3 K14 ["version"]
       87 JUMP                             ; [+1]
       88 LOADNIL                          R3
       89 GETIMPORT                        R4 K16 [print]
       91 LOADK                            R5 K17 ["[GameDetails SDUI] Loaded template version: %*"]
       92 GETTABLEKS                       R9 R2 K14 ["version"]
       94 OR                               R8 R9 R3
       95 FASTCALL1                        TOSTRING R8 ; [+2]
       96 GETIMPORT                        R7 K19 [tostring]
       98 CALL                             R7 1 1
       99 NAMECALL                         R5 R5 K20 ["format"]
      101 CALL                             R5 2 1
      102 CALL                             R4 1 0
      103 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 GETUPVAL                         R3 1
        5 CALL                             R3 0 1
        6 JUMPIFNOT                        R3 ; [+9]
        7 GETIMPORT                        R3 K1 [print]
        9 LOADK                            R4 K2 ["[GameDetails SDUI] Thumbnail source: %*; image URI: %*"]
       10 MOVE                             R6 R0
       11 MOVE                             R7 R2
       12 NAMECALL                         R4 R4 K3 ["format"]
       14 CALL                             R4 3 1
       15 CALL                             R3 1 0
       16 RETURN                           R2 1

PROTO_2:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["StudioPublishService"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 MOVE                             R4 R0
        7 NAMECALL                         R2 R1 K4 ["SetUniverseDisplayName"]
        9 CALL                             R2 2 0
       10 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["SduiShared"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R1 K7 ["SduiStudio"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K5 [require]
       23 GETTABLEKS                       R5 R1 K8 ["ServiceContractsProto"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K5 [require]
       28 GETTABLEKS                       R6 R0 K9 ["Src"]
       30 GETTABLEKS                       R6 R6 K10 ["Flags"]
       32 GETTABLEKS                       R6 R6 K11 ["getFFlagDebugSduiForms"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K5 [require]
       37 GETTABLEKS                       R7 R0 K9 ["Src"]
       39 GETTABLEKS                       R7 R7 K10 ["Flags"]
       41 GETTABLEKS                       R7 R7 K12 ["getFStringGameSettingsLandingPageApiUrl"]
       43 CALL                             R6 1 1
       44 GETIMPORT                        R7 K5 [require]
       46 GETIMPORT                        R8 K1 [script]
       48 GETTABLEKS                       R8 R8 K2 ["Parent"]
       50 GETTABLEKS                       R8 R8 K13 ["resolveCdnThumbnail"]
       52 CALL                             R7 1 1
       53 GETIMPORT                        R8 K5 [require]
       55 GETIMPORT                        R9 K1 [script]
       57 GETTABLEKS                       R9 R9 K2 ["Parent"]
       59 GETTABLEKS                       R9 R9 K14 ["createAuthenticatedFormTransport"]
       61 CALL                             R8 1 1
       62 GETTABLEKS                       R9 R4 K15 ["apppageplatform"]
       64 GETTABLEKS                       R9 R9 K16 ["settings"]
       66 GETTABLEKS                       R9 R9 K17 ["settings_page"]
       68 GETTABLEKS                       R9 R9 K18 ["SettingsPageResponse"]
       70 GETIMPORT                        R10 K5 [require]
       72 GETIMPORT                        R11 K1 [script]
       74 GETTABLEKS                       R11 R11 K2 ["Parent"]
       76 GETTABLEKS                       R11 R11 K19 ["createGameDetailsClient"]
       78 CALL                             R10 1 1
       79 DUPCLOSURE                       R11 K20 [PROTO_0]
       80 CAPTURE                          VAL R9
       81 CAPTURE                          VAL R2
       82 CAPTURE                          VAL R5
       83 GETTABLEKS                       R12 R3 K21 ["createSettingsPageClient"]
       85 DUPTABLE                         R13 K31 [{["resourcePath"] = "game-details", ["saveMethod"] = "PATCH", ["supportsVersionedTemplate"] = True, ["getBaseUrlOverride"], ["httpService"], ["decodePage"]}]
       86 SETTABLEKS                       R6 R13 K28 ["getBaseUrlOverride"]
       88 MOVE                             R14 R8
       89 GETIMPORT                        R15 K33 [game]
       91 LOADK                            R17 K34 ["HttpService"]
       92 NAMECALL                         R15 R15 K35 ["GetService"]
       94 CALL                             R15 2 1
       95 GETIMPORT                        R16 K33 [game]
       97 LOADK                            R18 K36 ["HttpRbxApiService"]
       98 NAMECALL                         R16 R16 K35 ["GetService"]
      100 CALL                             R16 2 1
      101 CALL                             R14 2 1
      102 SETTABLEKS                       R14 R13 K29 ["httpService"]
      104 SETTABLEKS                       R11 R13 K30 ["decodePage"]
      106 CALL                             R12 1 1
      107 MOVE                             R13 R10
      108 MOVE                             R14 R12
      109 DUPCLOSURE                       R15 K37 [PROTO_1]
      110 CAPTURE                          VAL R7
      111 CAPTURE                          VAL R5
      112 DUPCLOSURE                       R16 K38 [PROTO_2]
      113 CALL                             R13 3 1
      114 RETURN                           R13 1
