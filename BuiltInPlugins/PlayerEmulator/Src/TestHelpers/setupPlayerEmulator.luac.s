PROTO_0:
        0 DUPTABLE                         R1 K7 [{[1] = True, ["StatusCode"] = 200, ["StatusMessage"] = "OK", ["Body"]}]
        1 GETUPVAL                         R2 0
        2 MOVE                             R4 R0
        3 NAMECALL                         R2 R2 K8 ["JSONEncode"]
        5 CALL                             R2 2 1
        6 SETTABLEKS                       R2 R1 K6 ["Body"]
        8 RETURN                           R1 1

PROTO_1:
        0 DUPTABLE                         R1 K7 [{[1] = False, ["StatusCode"], ["StatusMessage"] = "Forbidden", ["Body"] = ""}]
        1 ORK                              R2 R0 K8 [403]
        2 SETTABLEKS                       R2 R1 K2 ["StatusCode"]
        4 RETURN                           R1 1

PROTO_2:
        0 DUPTABLE                         R0 K8 [{[1] = True, ["StatusCode"] = 200, ["StatusMessage"] = "OK", ["Body"] = "<html>not json</html>"}]
        1 RETURN                           R0 1

PROTO_3:
        0 DUPTABLE                         R3 K1 [{"locale"}]
        1 DUPTABLE                         R4 K3 [{"locale", "language"}]
        2 SETTABLEKS                       R0 R4 K0 ["locale"]
        4 DUPTABLE                         R5 K6 [{"name", "languageCode"}]
        5 SETTABLEKS                       R1 R5 K4 ["name"]
        7 SETTABLEKS                       R2 R5 K5 ["languageCode"]
        9 SETTABLEKS                       R5 R4 K2 ["language"]
       11 SETTABLEKS                       R4 R3 K0 ["locale"]
       13 RETURN                           R3 1

PROTO_4:
        0 NEWTABLE                         R0 8 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["ok"]
        5 DUPTABLE                         R2 K5 [{["arePaidRandomItemsRestricted"] = False, ["isSubjectToChinaPolicies"] = False, ["allowedExternalLinkReferences"]}]
        6 NEWTABLE                         R3 0 3
        8 LOADK                            R4 K6 ["YouTube"]
        9 LOADK                            R5 K7 ["Discord"]
       10 LOADK                            R6 K8 ["Twitch"]
       11 SETLIST                          R3 R4 3 [1]
       13 SETTABLEKS                       R3 R2 K4 ["allowedExternalLinkReferences"]
       15 CALL                             R1 1 1
       16 SETTABLEKS                       R1 R0 K9 ["player-policy-all-values"]
       18 GETUPVAL                         R1 0
       19 GETTABLEKS                       R1 R1 K0 ["ok"]
       21 DUPTABLE                         R2 K11 [{["arePaidRandomItemsRestricted"] = True, ["allowedExternalLinkReferences"]}]
       22 NEWTABLE                         R3 0 1
       24 LOADK                            R4 K7 ["Discord"]
       25 SETLIST                          R3 R4 1 [1]
       27 SETTABLEKS                       R3 R2 K4 ["allowedExternalLinkReferences"]
       29 CALL                             R1 1 1
       30 SETTABLEKS                       R1 R0 K12 ["player-policy-client"]
       32 GETUPVAL                         R1 0
       33 GETTABLEKS                       R1 R1 K0 ["ok"]
       35 DUPTABLE                         R2 K14 [{"data"}]
       36 NEWTABLE                         R3 0 2
       38 GETUPVAL                         R4 1
       39 LOADK                            R5 K15 ["fr_fr"]
       40 LOADK                            R6 K16 ["French"]
       41 LOADK                            R7 K17 ["fr"]
       42 CALL                             R4 3 1
       43 GETUPVAL                         R5 1
       44 LOADK                            R6 K18 ["es_es"]
       45 LOADK                            R7 K19 ["Spanish"]
       46 LOADK                            R8 K20 ["es"]
       47 CALL                             R5 3 1
       48 SETLIST                          R3 R4 2 [1]
       50 SETTABLEKS                       R3 R2 K13 ["data"]
       52 CALL                             R1 1 1
       53 SETTABLEKS                       R1 R0 K21 ["v1/locales"]
       55 GETUPVAL                         R1 0
       56 GETTABLEKS                       R1 R1 K0 ["ok"]
       58 DUPTABLE                         R2 K23 [{"countryRegionList"}]
       59 NEWTABLE                         R3 0 3
       61 DUPTABLE                         R4 K28 [{["code"] = "US", ["displayName"] = "United States"}]
       62 DUPTABLE                         R5 K31 [{["code"] = "FR", ["displayName"] = "France"}]
       63 DUPTABLE                         R6 K34 [{["code"] = "CN", ["displayName"] = "China"}]
       64 SETLIST                          R3 R4 3 [1]
       66 SETTABLEKS                       R3 R2 K22 ["countryRegionList"]
       68 CALL                             R1 1 1
       69 SETTABLEKS                       R1 R0 K35 ["country-regions"]
       71 GETUPVAL                         R1 0
       72 GETTABLEKS                       R1 R1 K0 ["ok"]
       74 DUPTABLE                         R2 K37 [{["countryCode"] = "US"}]
       75 CALL                             R1 1 1
       76 SETTABLEKS                       R1 R0 K38 ["country-code"]
       78 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R4 R1 K0 ["Url"]
        3 FASTCALL2                        TABLE_INSERT R3 R4 ; [+3]
        5 GETIMPORT                        R2 K3 [table.insert]
        7 CALL                             R2 2 0
        8 GETUPVAL                         R2 1
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 FORGPREP                         R2
       12 GETIMPORT                        R7 K6 [string.find]
       14 GETTABLEKS                       R8 R1 K0 ["Url"]
       16 MOVE                             R9 R5
       17 LOADN                            R10 1
       18 LOADB                            R11 1
       19 CALL                             R7 4 1
       20 JUMPIFNOT                        R7 ; [+1]
       21 RETURN                           R6 1
       22 FORGLOOP                         R2 2 ; [-11]
       24 GETUPVAL                         R2 2
       25 GETTABLEKS                       R2 R2 K7 ["httpError"]
       27 LOADN                            R3 404
       28 CALL                             R2 1 -1
       29 RETURN                           R2 -1

PROTO_6:
        0 DUPTABLE                         R2 K2 [{[1] = "FakeHttpService"}]
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U0
        5 SETTABLEKS                       R3 R2 K3 ["RequestAsync"]
        7 RETURN                           R2 1

PROTO_7:
        0 RETURN                           R0 0

PROTO_8:
        0 RETURN                           R0 0

PROTO_9:
        0 GETIMPORT                        R0 K2 [task.wait]
        2 CALL                             R0 0 0
        3 GETUPVAL                         R0 0
        4 GETTABLEKS                       R0 R0 K3 ["act"]
        6 DUPCLOSURE                       R1 K4 [PROTO_7]
        7 CALL                             R0 1 0
        8 GETIMPORT                        R0 K2 [task.wait]
       10 CALL                             R0 0 0
       11 GETUPVAL                         R0 0
       12 GETTABLEKS                       R0 R0 K3 ["act"]
       14 DUPCLOSURE                       R1 K5 [PROTO_8]
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_10:
        0 LOADK                            R3 K0 ["GuiButton"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+1]
        5 RETURN                           R0 1
        6 LOADK                            R3 K0 ["GuiButton"]
        7 LOADB                            R4 1
        8 NAMECALL                         R1 R0 K2 ["FindFirstChildWhichIsA"]
       10 CALL                             R1 3 1
       11 LOADK                            R4 K3 ["%* has no button"]
       12 NAMECALL                         R6 R0 K4 ["GetFullName"]
       14 CALL                             R6 1 1
       15 NAMECALL                         R4 R4 K5 ["format"]
       17 CALL                             R4 2 1
       18 FASTCALL2                        ASSERT R1 R4 ; [+4]
       20 MOVE                             R3 R1
       21 GETIMPORT                        R2 K7 [assert]
       23 CALL                             R2 2 0
       24 RETURN                           R1 1

PROTO_11:
        0 NAMECALL                         R2 R0 K0 ["GetDescendants"]
        2 CALL                             R2 1 3
        3 FORGPREP                         R2
        4 LOADK                            R9 K1 ["TextLabel"]
        5 NAMECALL                         R7 R6 K2 ["IsA"]
        7 CALL                             R7 2 1
        8 JUMPIF                           R7 ; [+5]
        9 LOADK                            R9 K3 ["TextButton"]
       10 NAMECALL                         R7 R6 K2 ["IsA"]
       12 CALL                             R7 2 1
       13 JUMPIFNOT                        R7 ; [+5]
       14 GETTABLEKS                       R7 R6 K4 ["Text"]
       16 JUMPIFNOTEQ                      R7 R1 ; [+2]
       18 RETURN                           R6 1
       19 FORGLOOP                         R2 2 ; [-16]
       21 LOADNIL                          R2
       22 RETURN                           R2 1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["mount"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["createElement"]
        6 GETUPVAL                         R3 1
        7 MOVE                             R4 R0
        8 CALL                             R2 2 -1
        9 CALL                             R1 -1 -1
       10 RETURN                           R1 -1

PROTO_13:
        0 SETTABLEKS                       R1 R0 K0 ["active"]
        2 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["subWindows"]
        3 GETTABLEN                        R0 R1 1
        4 RETURN                           R0 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["subWindows"]
        3 GETTABLEN                        R1 R2 1
        4 FASTCALL2K                       ASSERT R1 K1 ; [+5]
        6 MOVE                             R3 R1
        7 LOADK                            R4 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R2 K3 [assert]
       10 CALL                             R2 2 0
       11 MOVE                             R4 R0
       12 LOADB                            R5 1
       13 NAMECALL                         R2 R1 K4 ["FindFirstChild"]
       15 CALL                             R2 3 1
       16 LOADK                            R5 K5 ["the Player Emulator widget has no %*"]
       17 MOVE                             R7 R0
       18 NAMECALL                         R5 R5 K6 ["format"]
       20 CALL                             R5 2 1
       21 FASTCALL2                        ASSERT R2 R5 ; [+4]
       23 MOVE                             R4 R2
       24 GETIMPORT                        R3 K3 [assert]
       26 CALL                             R3 2 0
       27 RETURN                           R2 1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["clickElement"]
        3 LOADK                            R5 K1 ["GuiButton"]
        4 NAMECALL                         R3 R0 K2 ["IsA"]
        6 CALL                             R3 2 1
        7 JUMPIFNOT                        R3 ; [+2]
        8 MOVE                             R2 R0
        9 JUMP                             ; [+19]
       10 LOADK                            R5 K1 ["GuiButton"]
       11 LOADB                            R6 1
       12 NAMECALL                         R3 R0 K3 ["FindFirstChildWhichIsA"]
       14 CALL                             R3 3 1
       15 LOADK                            R6 K4 ["%* has no button"]
       16 NAMECALL                         R8 R0 K5 ["GetFullName"]
       18 CALL                             R8 1 1
       19 NAMECALL                         R6 R6 K6 ["format"]
       21 CALL                             R6 2 1
       22 FASTCALL2                        ASSERT R3 R6 ; [+4]
       24 MOVE                             R5 R3
       25 GETIMPORT                        R4 K8 [assert]
       27 CALL                             R4 2 0
       28 MOVE                             R2 R3
       29 CALL                             R1 1 0
       30 GETUPVAL                         R1 1
       31 CALL                             R1 0 0
       32 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["subWindows"]
        3 GETTABLEN                        R2 R3 1
        4 FASTCALL2K                       ASSERT R2 K1 ; [+5]
        6 MOVE                             R4 R2
        7 LOADK                            R5 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R3 K3 [assert]
       10 CALL                             R3 2 0
       11 MOVE                             R5 R0
       12 LOADB                            R6 1
       13 NAMECALL                         R3 R2 K4 ["FindFirstChild"]
       15 CALL                             R3 3 1
       16 MOVE                             R1 R3
       17 LOADK                            R5 K5 ["the Player Emulator widget has no %*"]
       18 MOVE                             R7 R0
       19 NAMECALL                         R5 R5 K6 ["format"]
       21 CALL                             R5 2 1
       22 FASTCALL2                        ASSERT R1 R5 ; [+4]
       24 MOVE                             R4 R1
       25 GETIMPORT                        R3 K3 [assert]
       27 CALL                             R3 2 0
       28 LOADK                            R3 K7 ["Toggle"]
       29 LOADB                            R4 1
       30 NAMECALL                         R1 R1 K4 ["FindFirstChild"]
       32 CALL                             R1 3 1
       33 LOADK                            R4 K8 ["%* has no toggle"]
       34 MOVE                             R6 R0
       35 NAMECALL                         R4 R4 K6 ["format"]
       37 CALL                             R4 2 1
       38 FASTCALL2                        ASSERT R1 R4 ; [+4]
       40 MOVE                             R3 R1
       41 GETIMPORT                        R2 K3 [assert]
       43 CALL                             R2 2 0
       44 GETUPVAL                         R2 1
       45 GETTABLEKS                       R2 R2 K9 ["clickElement"]
       47 LOADK                            R6 K10 ["GuiButton"]
       48 NAMECALL                         R4 R1 K11 ["IsA"]
       50 CALL                             R4 2 1
       51 JUMPIFNOT                        R4 ; [+2]
       52 MOVE                             R3 R1
       53 JUMP                             ; [+19]
       54 LOADK                            R6 K10 ["GuiButton"]
       55 LOADB                            R7 1
       56 NAMECALL                         R4 R1 K12 ["FindFirstChildWhichIsA"]
       58 CALL                             R4 3 1
       59 LOADK                            R7 K13 ["%* has no button"]
       60 NAMECALL                         R9 R1 K14 ["GetFullName"]
       62 CALL                             R9 1 1
       63 NAMECALL                         R7 R7 K6 ["format"]
       65 CALL                             R7 2 1
       66 FASTCALL2                        ASSERT R4 R7 ; [+4]
       68 MOVE                             R6 R4
       69 GETIMPORT                        R5 K3 [assert]
       71 CALL                             R5 2 0
       72 MOVE                             R3 R4
       73 CALL                             R2 1 0
       74 GETUPVAL                         R2 2
       75 CALL                             R2 0 0
       76 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["subWindows"]
        3 GETTABLEN                        R2 R3 1
        4 FASTCALL2K                       ASSERT R2 K1 ; [+5]
        6 MOVE                             R4 R2
        7 LOADK                            R5 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R3 K3 [assert]
       10 CALL                             R3 2 0
       11 MOVE                             R5 R0
       12 LOADB                            R6 1
       13 NAMECALL                         R3 R2 K4 ["FindFirstChild"]
       15 CALL                             R3 3 1
       16 MOVE                             R1 R3
       17 LOADK                            R5 K5 ["the Player Emulator widget has no %*"]
       18 MOVE                             R7 R0
       19 NAMECALL                         R5 R5 K6 ["format"]
       21 CALL                             R5 2 1
       22 FASTCALL2                        ASSERT R1 R5 ; [+4]
       24 MOVE                             R4 R1
       25 GETIMPORT                        R3 K3 [assert]
       27 CALL                             R3 2 0
       28 LOADK                            R3 K7 ["SelectedItemText"]
       29 LOADB                            R4 1
       30 NAMECALL                         R1 R1 K4 ["FindFirstChild"]
       32 CALL                             R1 3 1
       33 JUMPIFNOT                        R1 ; [+3]
       34 GETTABLEKS                       R2 R1 K8 ["Text"]
       36 RETURN                           R2 1
       37 LOADNIL                          R2
       38 RETURN                           R2 1

PROTO_19:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["subWindows"]
        3 GETTABLEN                        R3 R4 1
        4 FASTCALL2K                       ASSERT R3 K1 ; [+5]
        6 MOVE                             R5 R3
        7 LOADK                            R6 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R4 K3 [assert]
       10 CALL                             R4 2 0
       11 MOVE                             R6 R0
       12 LOADB                            R7 1
       13 NAMECALL                         R4 R3 K4 ["FindFirstChild"]
       15 CALL                             R4 3 1
       16 MOVE                             R2 R4
       17 LOADK                            R6 K5 ["the Player Emulator widget has no %*"]
       18 MOVE                             R8 R0
       19 NAMECALL                         R6 R6 K6 ["format"]
       21 CALL                             R6 2 1
       22 FASTCALL2                        ASSERT R2 R6 ; [+4]
       24 MOVE                             R5 R2
       25 GETIMPORT                        R4 K3 [assert]
       27 CALL                             R4 2 0
       28 GETUPVAL                         R3 1
       29 GETTABLEKS                       R3 R3 K7 ["clickElement"]
       31 LOADK                            R7 K8 ["GuiButton"]
       32 NAMECALL                         R5 R2 K9 ["IsA"]
       34 CALL                             R5 2 1
       35 JUMPIFNOT                        R5 ; [+2]
       36 MOVE                             R4 R2
       37 JUMP                             ; [+19]
       38 LOADK                            R7 K8 ["GuiButton"]
       39 LOADB                            R8 1
       40 NAMECALL                         R5 R2 K10 ["FindFirstChildWhichIsA"]
       42 CALL                             R5 3 1
       43 LOADK                            R8 K11 ["%* has no button"]
       44 NAMECALL                         R10 R2 K12 ["GetFullName"]
       46 CALL                             R10 1 1
       47 NAMECALL                         R8 R8 K6 ["format"]
       49 CALL                             R8 2 1
       50 FASTCALL2                        ASSERT R5 R8 ; [+4]
       52 MOVE                             R7 R5
       53 GETIMPORT                        R6 K3 [assert]
       55 CALL                             R6 2 0
       56 MOVE                             R4 R5
       57 CALL                             R3 1 0
       58 GETUPVAL                         R3 2
       59 CALL                             R3 0 0
       60 GETUPVAL                         R3 0
       61 GETTABLEKS                       R3 R3 K0 ["subWindows"]
       63 GETTABLEN                        R2 R3 1
       64 GETUPVAL                         R3 3
       65 MOVE                             R4 R2
       66 MOVE                             R5 R1
       67 CALL                             R3 2 1
       68 LOADK                            R6 K13 ["%* has no item %*"]
       69 MOVE                             R8 R0
       70 MOVE                             R9 R1
       71 NAMECALL                         R6 R6 K6 ["format"]
       73 CALL                             R6 3 1
       74 FASTCALL2                        ASSERT R3 R6 ; [+4]
       76 MOVE                             R5 R3
       77 GETIMPORT                        R4 K3 [assert]
       79 CALL                             R4 2 0
       80 LOADK                            R7 K8 ["GuiButton"]
       81 NAMECALL                         R5 R3 K9 ["IsA"]
       83 CALL                             R5 2 1
       84 JUMPIFNOT                        R5 ; [+2]
       85 MOVE                             R4 R3
       86 JUMP                             ; [+4]
       87 LOADK                            R6 K8 ["GuiButton"]
       88 NAMECALL                         R4 R3 K14 ["FindFirstAncestorWhichIsA"]
       90 CALL                             R4 2 1
       91 OR                               R5 R4 R3
       92 GETUPVAL                         R6 1
       93 GETTABLEKS                       R6 R6 K7 ["clickElement"]
       95 LOADK                            R10 K8 ["GuiButton"]
       96 NAMECALL                         R8 R5 K9 ["IsA"]
       98 CALL                             R8 2 1
       99 JUMPIFNOT                        R8 ; [+2]
      100 MOVE                             R7 R5
      101 JUMP                             ; [+19]
      102 LOADK                            R10 K8 ["GuiButton"]
      103 LOADB                            R11 1
      104 NAMECALL                         R8 R5 K10 ["FindFirstChildWhichIsA"]
      106 CALL                             R8 3 1
      107 LOADK                            R11 K11 ["%* has no button"]
      108 NAMECALL                         R13 R5 K12 ["GetFullName"]
      110 CALL                             R13 1 1
      111 NAMECALL                         R11 R11 K6 ["format"]
      113 CALL                             R11 2 1
      114 FASTCALL2                        ASSERT R8 R11 ; [+4]
      116 MOVE                             R10 R8
      117 GETIMPORT                        R9 K3 [assert]
      119 CALL                             R9 2 0
      120 MOVE                             R7 R8
      121 CALL                             R6 1 0
      122 GETUPVAL                         R6 2
      123 CALL                             R6 0 0
      124 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Fire"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["active"]
        3 RETURN                           R0 1

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["subWindows"]
        3 GETTABLEN                        R0 R1 1
        4 LOADB                            R1 0
        5 JUMPIFEQKNIL                     R0 ; [+13]
        7 GETTABLEKS                       R1 R0 K1 ["Enabled"]
        9 JUMPIFNOT                        R1 ; [+9]
       10 LOADK                            R4 K2 ["MainSwitchSection"]
       11 LOADB                            R5 1
       12 NAMECALL                         R2 R0 K3 ["FindFirstChild"]
       14 CALL                             R2 3 1
       15 JUMPIFNOTEQKNIL                  R2 ; [+2]
       17 LOADB                            R1 0 +1
       18 LOADB                            R1 1
       19 RETURN                           R1 1

PROTO_23:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["subWindows"]
        3 GETTABLEN                        R0 R1 1
        4 FASTCALL2K                       ASSERT R0 K1 ; [+5]
        6 MOVE                             R2 R0
        7 LOADK                            R3 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R1 K3 [assert]
       10 CALL                             R1 2 0
       11 LOADB                            R1 0
       12 SETTABLEKS                       R1 R0 K4 ["Enabled"]
       14 GETUPVAL                         R1 1
       15 CALL                             R1 0 0
       16 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isWidgetOpen"]
        3 CALL                             R0 0 1
        4 JUMPIF                           R0 ; [+4]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K1 ["clickToolbarButton"]
        8 CALL                             R0 0 0
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K0 ["isWidgetOpen"]
       12 CALL                             R1 0 1
       13 FASTCALL2K                       ASSERT R1 K2 ; [+4]
       15 LOADK                            R2 K2 ["the Player Emulator widget did not open"]
       16 GETIMPORT                        R0 K4 [assert]
       18 CALL                             R0 2 0
       19 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["subWindows"]
        3 GETTABLEN                        R1 R2 1
        4 LOADB                            R2 0
        5 JUMPIFEQKNIL                     R1 ; [+10]
        7 MOVE                             R5 R0
        8 LOADB                            R6 1
        9 NAMECALL                         R3 R1 K1 ["FindFirstChild"]
       11 CALL                             R3 3 1
       12 JUMPIFNOTEQKNIL                  R3 ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 RETURN                           R2 1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetSetting"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_27:
        0 GETIMPORT                        R0 K2 [table.clone]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_28:
        0 GETUPVAL                         R2 0
        1 SETTABLE                         R1 R2 R0
        2 GETUPVAL                         R2 1
        3 CALL                             R2 0 0
        4 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["subWindows"]
        3 GETTABLEN                        R1 R2 1
        4 FASTCALL2K                       ASSERT R1 K1 ; [+5]
        6 MOVE                             R3 R1
        7 LOADK                            R4 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R2 K3 [assert]
       10 CALL                             R2 2 0
       11 LOADK                            R4 K4 ["MainSwitchSection"]
       12 LOADB                            R5 1
       13 NAMECALL                         R2 R1 K5 ["FindFirstChild"]
       15 CALL                             R2 3 1
       16 MOVE                             R0 R2
       17 FASTCALL2K                       ASSERT R0 K6 ; [+5]
       19 MOVE                             R3 R0
       20 LOADK                            R4 K6 ["the Player Emulator widget has no MainSwitchSection"]
       21 GETIMPORT                        R2 K3 [assert]
       23 CALL                             R2 2 0
       24 LOADK                            R2 K7 ["Toggle"]
       25 LOADB                            R3 1
       26 NAMECALL                         R0 R0 K5 ["FindFirstChild"]
       28 CALL                             R0 3 1
       29 FASTCALL2K                       ASSERT R0 K8 ; [+5]
       31 MOVE                             R2 R0
       32 LOADK                            R3 K8 ["MainSwitchSection has no toggle"]
       33 GETIMPORT                        R1 K3 [assert]
       35 CALL                             R1 2 0
       36 GETUPVAL                         R1 1
       37 GETTABLEKS                       R1 R1 K9 ["clickElement"]
       39 LOADK                            R5 K10 ["GuiButton"]
       40 NAMECALL                         R3 R0 K11 ["IsA"]
       42 CALL                             R3 2 1
       43 JUMPIFNOT                        R3 ; [+2]
       44 MOVE                             R2 R0
       45 JUMP                             ; [+19]
       46 LOADK                            R5 K10 ["GuiButton"]
       47 LOADB                            R6 1
       48 NAMECALL                         R3 R0 K12 ["FindFirstChildWhichIsA"]
       50 CALL                             R3 3 1
       51 LOADK                            R6 K13 ["%* has no button"]
       52 NAMECALL                         R8 R0 K14 ["GetFullName"]
       54 CALL                             R8 1 1
       55 NAMECALL                         R6 R6 K15 ["format"]
       57 CALL                             R6 2 1
       58 FASTCALL2                        ASSERT R3 R6 ; [+4]
       60 MOVE                             R5 R3
       61 GETIMPORT                        R4 K3 [assert]
       63 CALL                             R4 2 0
       64 MOVE                             R2 R3
       65 CALL                             R1 1 0
       66 GETUPVAL                         R1 2
       67 CALL                             R1 0 0
       68 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["PlayerEmulationEnabled"]
        3 JUMPIF                           R0 ; [+6]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["mainSwitch"]
        7 GETTABLEKS                       R0 R0 K2 ["click"]
        9 CALL                             R0 0 0
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K0 ["PlayerEmulationEnabled"]
       13 FASTCALL2K                       ASSERT R1 K3 ; [+4]
       15 LOADK                            R2 K3 ["the test profile did not turn on"]
       16 GETIMPORT                        R0 K5 [assert]
       18 CALL                             R0 2 0
       19 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["subWindows"]
        3 GETTABLEN                        R2 R3 1
        4 FASTCALL2K                       ASSERT R2 K1 ; [+5]
        6 MOVE                             R4 R2
        7 LOADK                            R5 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R3 K3 [assert]
       10 CALL                             R3 2 0
       11 LOADK                            R5 K4 ["LanguageDropdown"]
       12 LOADB                            R6 1
       13 NAMECALL                         R3 R2 K5 ["FindFirstChild"]
       15 CALL                             R3 3 1
       16 MOVE                             R1 R3
       17 FASTCALL2K                       ASSERT R1 K6 ; [+5]
       19 MOVE                             R4 R1
       20 LOADK                            R5 K6 ["the Player Emulator widget has no LanguageDropdown"]
       21 GETIMPORT                        R3 K3 [assert]
       23 CALL                             R3 2 0
       24 LOADK                            R3 K7 ["SelectedItemText"]
       25 LOADB                            R4 1
       26 NAMECALL                         R1 R1 K5 ["FindFirstChild"]
       28 CALL                             R1 3 1
       29 JUMPIFNOT                        R1 ; [+3]
       30 GETTABLEKS                       R0 R1 K8 ["Text"]
       32 RETURN                           R0 1
       33 LOADNIL                          R0
       34 RETURN                           R0 1

PROTO_32:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["LanguageDropdown"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["subWindows"]
        3 GETTABLEN                        R1 R2 1
        4 FASTCALL2K                       ASSERT R1 K1 ; [+5]
        6 MOVE                             R3 R1
        7 LOADK                            R4 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R2 K3 [assert]
       10 CALL                             R2 2 0
       11 LOADK                            R4 K4 ["LocaleIdTextBox"]
       12 LOADB                            R5 1
       13 NAMECALL                         R2 R1 K5 ["FindFirstChild"]
       15 CALL                             R2 3 1
       16 MOVE                             R0 R2
       17 FASTCALL2K                       ASSERT R0 K6 ; [+5]
       19 MOVE                             R3 R0
       20 LOADK                            R4 K6 ["the Player Emulator widget has no LocaleIdTextBox"]
       21 GETIMPORT                        R2 K3 [assert]
       23 CALL                             R2 2 0
       24 LOADK                            R2 K7 ["TextBox"]
       25 LOADB                            R3 1
       26 NAMECALL                         R0 R0 K8 ["FindFirstChildWhichIsA"]
       28 CALL                             R0 3 1
       29 FASTCALL2K                       ASSERT R0 K9 ; [+5]
       31 MOVE                             R2 R0
       32 LOADK                            R3 K9 ["the locale has no text box"]
       33 GETIMPORT                        R1 K3 [assert]
       35 CALL                             R1 2 0
       36 GETTABLEKS                       R1 R0 K10 ["Text"]
       38 RETURN                           R1 1

PROTO_34:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["subWindows"]
        3 GETTABLEN                        R2 R3 1
        4 FASTCALL2K                       ASSERT R2 K1 ; [+5]
        6 MOVE                             R4 R2
        7 LOADK                            R5 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R3 K3 [assert]
       10 CALL                             R3 2 0
       11 LOADK                            R5 K4 ["LocaleIdTextBox"]
       12 LOADB                            R6 1
       13 NAMECALL                         R3 R2 K5 ["FindFirstChild"]
       15 CALL                             R3 3 1
       16 MOVE                             R1 R3
       17 FASTCALL2K                       ASSERT R1 K6 ; [+5]
       19 MOVE                             R4 R1
       20 LOADK                            R5 K6 ["the Player Emulator widget has no LocaleIdTextBox"]
       21 GETIMPORT                        R3 K3 [assert]
       23 CALL                             R3 2 0
       24 LOADK                            R3 K7 ["TextBox"]
       25 LOADB                            R4 1
       26 NAMECALL                         R1 R1 K8 ["FindFirstChildWhichIsA"]
       28 CALL                             R1 3 1
       29 FASTCALL2K                       ASSERT R1 K9 ; [+5]
       31 MOVE                             R3 R1
       32 LOADK                            R4 K9 ["the locale has no text box"]
       33 GETIMPORT                        R2 K3 [assert]
       35 CALL                             R2 2 0
       36 NAMECALL                         R2 R1 K10 ["CaptureFocus"]
       38 CALL                             R2 1 0
       39 GETUPVAL                         R2 1
       40 CALL                             R2 0 0
       41 SETTABLEKS                       R0 R1 K11 ["Text"]
       43 NAMECALL                         R2 R1 K12 ["ReleaseFocus"]
       45 CALL                             R2 1 0
       46 GETUPVAL                         R2 1
       47 CALL                             R2 0 0
       48 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["subWindows"]
        3 GETTABLEN                        R1 R2 1
        4 FASTCALL2K                       ASSERT R1 K1 ; [+5]
        6 MOVE                             R3 R1
        7 LOADK                            R4 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R2 K3 [assert]
       10 CALL                             R2 2 0
       11 LOADK                            R4 K4 ["LanguageSection"]
       12 LOADB                            R5 1
       13 NAMECALL                         R2 R1 K5 ["FindFirstChild"]
       15 CALL                             R2 3 1
       16 MOVE                             R0 R2
       17 FASTCALL2K                       ASSERT R0 K6 ; [+5]
       19 MOVE                             R3 R0
       20 LOADK                            R4 K6 ["the Player Emulator widget has no LanguageSection"]
       21 GETIMPORT                        R2 K3 [assert]
       23 CALL                             R2 2 0
       24 LOADK                            R2 K7 ["TextModule"]
       25 LOADB                            R3 1
       26 NAMECALL                         R0 R0 K5 ["FindFirstChild"]
       28 CALL                             R0 3 1
       29 FASTCALL2K                       ASSERT R0 K8 ; [+5]
       31 MOVE                             R2 R0
       32 LOADK                            R3 K8 ["the locale has no instruction"]
       33 GETIMPORT                        R1 K3 [assert]
       35 CALL                             R1 2 0
       36 LOADK                            R3 K9 ["TextLabel"]
       37 LOADB                            R4 1
       38 NAMECALL                         R1 R0 K10 ["FindFirstChildWhichIsA"]
       40 CALL                             R1 3 1
       41 JUMPIFNOT                        R1 ; [+3]
       42 GETTABLEKS                       R2 R1 K11 ["Text"]
       44 RETURN                           R2 1
       45 LOADK                            R2 K12 [""]
       46 RETURN                           R2 1

PROTO_36:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["subWindows"]
        3 GETTABLEN                        R1 R2 1
        4 FASTCALL2K                       ASSERT R1 K1 ; [+5]
        6 MOVE                             R3 R1
        7 LOADK                            R4 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R2 K3 [assert]
       10 CALL                             R2 2 0
       11 LOADK                            R4 K4 ["PseudolocalizationModule"]
       12 LOADB                            R5 1
       13 NAMECALL                         R2 R1 K5 ["FindFirstChild"]
       15 CALL                             R2 3 1
       16 MOVE                             R0 R2
       17 FASTCALL2K                       ASSERT R0 K6 ; [+5]
       19 MOVE                             R3 R0
       20 LOADK                            R4 K6 ["the Player Emulator widget has no PseudolocalizationModule"]
       21 GETIMPORT                        R2 K3 [assert]
       23 CALL                             R2 2 0
       24 LOADK                            R2 K7 ["Toggle"]
       25 LOADB                            R3 1
       26 NAMECALL                         R0 R0 K5 ["FindFirstChild"]
       28 CALL                             R0 3 1
       29 FASTCALL2K                       ASSERT R0 K8 ; [+5]
       31 MOVE                             R2 R0
       32 LOADK                            R3 K8 ["PseudolocalizationModule has no toggle"]
       33 GETIMPORT                        R1 K3 [assert]
       35 CALL                             R1 2 0
       36 GETUPVAL                         R1 1
       37 GETTABLEKS                       R1 R1 K9 ["clickElement"]
       39 LOADK                            R5 K10 ["GuiButton"]
       40 NAMECALL                         R3 R0 K11 ["IsA"]
       42 CALL                             R3 2 1
       43 JUMPIFNOT                        R3 ; [+2]
       44 MOVE                             R2 R0
       45 JUMP                             ; [+19]
       46 LOADK                            R5 K10 ["GuiButton"]
       47 LOADB                            R6 1
       48 NAMECALL                         R3 R0 K12 ["FindFirstChildWhichIsA"]
       50 CALL                             R3 3 1
       51 LOADK                            R6 K13 ["%* has no button"]
       52 NAMECALL                         R8 R0 K14 ["GetFullName"]
       54 CALL                             R8 1 1
       55 NAMECALL                         R6 R6 K15 ["format"]
       57 CALL                             R6 2 1
       58 FASTCALL2                        ASSERT R3 R6 ; [+4]
       60 MOVE                             R5 R3
       61 GETIMPORT                        R4 K3 [assert]
       63 CALL                             R4 2 0
       64 MOVE                             R2 R3
       65 CALL                             R1 1 0
       66 GETUPVAL                         R1 2
       67 CALL                             R1 0 0
       68 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["subWindows"]
        3 GETTABLEN                        R2 R3 1
        4 FASTCALL2K                       ASSERT R2 K1 ; [+5]
        6 MOVE                             R4 R2
        7 LOADK                            R5 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R3 K3 [assert]
       10 CALL                             R3 2 0
       11 LOADK                            R5 K4 ["CountryRegionDropdown"]
       12 LOADB                            R6 1
       13 NAMECALL                         R3 R2 K5 ["FindFirstChild"]
       15 CALL                             R3 3 1
       16 MOVE                             R1 R3
       17 FASTCALL2K                       ASSERT R1 K6 ; [+5]
       19 MOVE                             R4 R1
       20 LOADK                            R5 K6 ["the Player Emulator widget has no CountryRegionDropdown"]
       21 GETIMPORT                        R3 K3 [assert]
       23 CALL                             R3 2 0
       24 LOADK                            R3 K7 ["SelectedItemText"]
       25 LOADB                            R4 1
       26 NAMECALL                         R1 R1 K5 ["FindFirstChild"]
       28 CALL                             R1 3 1
       29 JUMPIFNOT                        R1 ; [+3]
       30 GETTABLEKS                       R0 R1 K8 ["Text"]
       32 RETURN                           R0 1
       33 LOADNIL                          R0
       34 RETURN                           R0 1

PROTO_38:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["CountryRegionDropdown"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["hasSection"]
        3 LOADK                            R1 K1 ["CustomPolicySwitchSection"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_40:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["subWindows"]
        3 GETTABLEN                        R1 R2 1
        4 FASTCALL2K                       ASSERT R1 K1 ; [+5]
        6 MOVE                             R3 R1
        7 LOADK                            R4 K1 ["the Player Emulator widget has not been created"]
        8 GETIMPORT                        R2 K3 [assert]
       10 CALL                             R2 2 0
       11 LOADK                            R4 K4 ["CustomPolicySwitchSection"]
       12 LOADB                            R5 1
       13 NAMECALL                         R2 R1 K5 ["FindFirstChild"]
       15 CALL                             R2 3 1
       16 MOVE                             R0 R2
       17 FASTCALL2K                       ASSERT R0 K6 ; [+5]
       19 MOVE                             R3 R0
       20 LOADK                            R4 K6 ["the Player Emulator widget has no CustomPolicySwitchSection"]
       21 GETIMPORT                        R2 K3 [assert]
       23 CALL                             R2 2 0
       24 LOADK                            R2 K7 ["Toggle"]
       25 LOADB                            R3 1
       26 NAMECALL                         R0 R0 K5 ["FindFirstChild"]
       28 CALL                             R0 3 1
       29 FASTCALL2K                       ASSERT R0 K8 ; [+5]
       31 MOVE                             R2 R0
       32 LOADK                            R3 K8 ["CustomPolicySwitchSection has no toggle"]
       33 GETIMPORT                        R1 K3 [assert]
       35 CALL                             R1 2 0
       36 GETUPVAL                         R1 1
       37 GETTABLEKS                       R1 R1 K9 ["clickElement"]
       39 LOADK                            R5 K10 ["GuiButton"]
       40 NAMECALL                         R3 R0 K11 ["IsA"]
       42 CALL                             R3 2 1
       43 JUMPIFNOT                        R3 ; [+2]
       44 MOVE                             R2 R0
       45 JUMP                             ; [+19]
       46 LOADK                            R5 K10 ["GuiButton"]
       47 LOADB                            R6 1
       48 NAMECALL                         R3 R0 K12 ["FindFirstChildWhichIsA"]
       50 CALL                             R3 3 1
       51 LOADK                            R6 K13 ["%* has no button"]
       52 NAMECALL                         R8 R0 K14 ["GetFullName"]
       54 CALL                             R8 1 1
       55 NAMECALL                         R6 R6 K15 ["format"]
       57 CALL                             R6 2 1
       58 FASTCALL2                        ASSERT R3 R6 ; [+4]
       60 MOVE                             R5 R3
       61 GETIMPORT                        R4 K3 [assert]
       63 CALL                             R4 2 0
       64 MOVE                             R2 R3
       65 CALL                             R1 1 0
       66 GETUPVAL                         R1 2
       67 CALL                             R1 0 0
       68 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["hasSection"]
        3 LOADK                            R1 K1 ["PolicySection"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_42:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["hasSection"]
        3 LOADK                            R3 K1 ["Toggle"]
        4 MOVE                             R4 R0
        5 CONCAT                           R2 R3 R4
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1

PROTO_43:
        0 LOADK                            R2 K0 ["Toggle"]
        1 MOVE                             R3 R0
        2 CONCAT                           R1 R2 R3
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K1 ["subWindows"]
        6 GETTABLEN                        R3 R4 1
        7 FASTCALL2K                       ASSERT R3 K2 ; [+5]
        9 MOVE                             R5 R3
       10 LOADK                            R6 K2 ["the Player Emulator widget has not been created"]
       11 GETIMPORT                        R4 K4 [assert]
       13 CALL                             R4 2 0
       14 MOVE                             R6 R1
       15 LOADB                            R7 1
       16 NAMECALL                         R4 R3 K5 ["FindFirstChild"]
       18 CALL                             R4 3 1
       19 MOVE                             R2 R4
       20 LOADK                            R6 K6 ["the Player Emulator widget has no %*"]
       21 MOVE                             R8 R1
       22 NAMECALL                         R6 R6 K7 ["format"]
       24 CALL                             R6 2 1
       25 FASTCALL2                        ASSERT R2 R6 ; [+4]
       27 MOVE                             R5 R2
       28 GETIMPORT                        R4 K4 [assert]
       30 CALL                             R4 2 0
       31 LOADK                            R4 K0 ["Toggle"]
       32 LOADB                            R5 1
       33 NAMECALL                         R2 R2 K5 ["FindFirstChild"]
       35 CALL                             R2 3 1
       36 LOADK                            R5 K8 ["%* has no toggle"]
       37 MOVE                             R7 R1
       38 NAMECALL                         R5 R5 K7 ["format"]
       40 CALL                             R5 2 1
       41 FASTCALL2                        ASSERT R2 R5 ; [+4]
       43 MOVE                             R4 R2
       44 GETIMPORT                        R3 K4 [assert]
       46 CALL                             R3 2 0
       47 GETUPVAL                         R3 1
       48 GETTABLEKS                       R3 R3 K9 ["clickElement"]
       50 LOADK                            R7 K10 ["GuiButton"]
       51 NAMECALL                         R5 R2 K11 ["IsA"]
       53 CALL                             R5 2 1
       54 JUMPIFNOT                        R5 ; [+2]
       55 MOVE                             R4 R2
       56 JUMP                             ; [+19]
       57 LOADK                            R7 K10 ["GuiButton"]
       58 LOADB                            R8 1
       59 NAMECALL                         R5 R2 K12 ["FindFirstChildWhichIsA"]
       61 CALL                             R5 3 1
       62 LOADK                            R8 K13 ["%* has no button"]
       63 NAMECALL                         R10 R2 K14 ["GetFullName"]
       65 CALL                             R10 1 1
       66 NAMECALL                         R8 R8 K7 ["format"]
       68 CALL                             R8 2 1
       69 FASTCALL2                        ASSERT R5 R8 ; [+4]
       71 MOVE                             R7 R5
       72 GETIMPORT                        R6 K4 [assert]
       74 CALL                             R6 2 0
       75 MOVE                             R4 R5
       76 CALL                             R3 1 0
       77 GETUPVAL                         R3 2
       78 CALL                             R3 0 0
       79 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["hasSection"]
        3 LOADK                            R3 K1 ["List"]
        4 MOVE                             R4 R0
        5 CONCAT                           R2 R3 R4
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1

PROTO_45:
        0 LOADK                            R3 K0 ["List"]
        1 MOVE                             R4 R0
        2 CONCAT                           R2 R3 R4
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K1 ["subWindows"]
        6 GETTABLEN                        R3 R4 1
        7 FASTCALL2K                       ASSERT R3 K2 ; [+5]
        9 MOVE                             R5 R3
       10 LOADK                            R6 K2 ["the Player Emulator widget has not been created"]
       11 GETIMPORT                        R4 K4 [assert]
       13 CALL                             R4 2 0
       14 MOVE                             R6 R2
       15 LOADB                            R7 1
       16 NAMECALL                         R4 R3 K5 ["FindFirstChild"]
       18 CALL                             R4 3 1
       19 MOVE                             R1 R4
       20 LOADK                            R6 K6 ["the Player Emulator widget has no %*"]
       21 MOVE                             R8 R2
       22 NAMECALL                         R6 R6 K7 ["format"]
       24 CALL                             R6 2 1
       25 FASTCALL2                        ASSERT R1 R6 ; [+4]
       27 MOVE                             R5 R1
       28 GETIMPORT                        R4 K4 [assert]
       30 CALL                             R4 2 0
       31 LOADK                            R5 K8 ["Content"]
       32 LOADB                            R6 1
       33 NAMECALL                         R3 R1 K5 ["FindFirstChild"]
       35 CALL                             R3 3 1
       36 JUMPIFNOTEQKNIL                  R3 ; [+2]
       38 LOADB                            R2 0 +1
       39 LOADB                            R2 1
       40 RETURN                           R2 1

PROTO_46:
        0 LOADK                            R3 K0 ["List"]
        1 MOVE                             R4 R0
        2 CONCAT                           R2 R3 R4
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K1 ["subWindows"]
        6 GETTABLEN                        R3 R4 1
        7 FASTCALL2K                       ASSERT R3 K2 ; [+5]
        9 MOVE                             R5 R3
       10 LOADK                            R6 K2 ["the Player Emulator widget has not been created"]
       11 GETIMPORT                        R4 K4 [assert]
       13 CALL                             R4 2 0
       14 MOVE                             R6 R2
       15 LOADB                            R7 1
       16 NAMECALL                         R4 R3 K5 ["FindFirstChild"]
       18 CALL                             R4 3 1
       19 MOVE                             R1 R4
       20 LOADK                            R6 K6 ["the Player Emulator widget has no %*"]
       21 MOVE                             R8 R2
       22 NAMECALL                         R6 R6 K7 ["format"]
       24 CALL                             R6 2 1
       25 FASTCALL2                        ASSERT R1 R6 ; [+4]
       27 MOVE                             R5 R1
       28 GETIMPORT                        R4 K4 [assert]
       30 CALL                             R4 2 0
       31 LOADK                            R4 K8 ["Header"]
       32 LOADB                            R5 1
       33 NAMECALL                         R2 R1 K5 ["FindFirstChild"]
       35 CALL                             R2 3 1
       36 LOADK                            R5 K9 ["%* has no header"]
       37 MOVE                             R7 R0
       38 NAMECALL                         R5 R5 K7 ["format"]
       40 CALL                             R5 2 1
       41 FASTCALL2                        ASSERT R2 R5 ; [+4]
       43 MOVE                             R4 R2
       44 GETIMPORT                        R3 K4 [assert]
       46 CALL                             R3 2 0
       47 GETUPVAL                         R3 1
       48 GETTABLEKS                       R3 R3 K10 ["clickElement"]
       50 LOADK                            R7 K11 ["GuiButton"]
       51 NAMECALL                         R5 R2 K12 ["IsA"]
       53 CALL                             R5 2 1
       54 JUMPIFNOT                        R5 ; [+2]
       55 MOVE                             R4 R2
       56 JUMP                             ; [+19]
       57 LOADK                            R7 K11 ["GuiButton"]
       58 LOADB                            R8 1
       59 NAMECALL                         R5 R2 K13 ["FindFirstChildWhichIsA"]
       61 CALL                             R5 3 1
       62 LOADK                            R8 K14 ["%* has no button"]
       63 NAMECALL                         R10 R2 K15 ["GetFullName"]
       65 CALL                             R10 1 1
       66 NAMECALL                         R8 R8 K7 ["format"]
       68 CALL                             R8 2 1
       69 FASTCALL2                        ASSERT R5 R8 ; [+4]
       71 MOVE                             R7 R5
       72 GETIMPORT                        R6 K4 [assert]
       74 CALL                             R6 2 0
       75 MOVE                             R4 R5
       76 CALL                             R3 1 0
       77 GETUPVAL                         R3 2
       78 CALL                             R3 0 0
       79 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["policies"]
        3 GETTABLEKS                       R2 R2 K1 ["isListExpanded"]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 JUMPIF                           R2 ; [+7]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K0 ["policies"]
       11 GETTABLEKS                       R2 R2 K2 ["clickListHeader"]
       13 MOVE                             R3 R0
       14 CALL                             R2 1 0
       15 LOADK                            R4 K3 ["List"]
       16 MOVE                             R5 R0
       17 CONCAT                           R3 R4 R5
       18 GETUPVAL                         R5 1
       19 GETTABLEKS                       R5 R5 K4 ["subWindows"]
       21 GETTABLEN                        R4 R5 1
       22 FASTCALL2K                       ASSERT R4 K5 ; [+5]
       24 MOVE                             R6 R4
       25 LOADK                            R7 K5 ["the Player Emulator widget has not been created"]
       26 GETIMPORT                        R5 K7 [assert]
       28 CALL                             R5 2 0
       29 MOVE                             R7 R3
       30 LOADB                            R8 1
       31 NAMECALL                         R5 R4 K8 ["FindFirstChild"]
       33 CALL                             R5 3 1
       34 MOVE                             R2 R5
       35 LOADK                            R7 K9 ["the Player Emulator widget has no %*"]
       36 MOVE                             R9 R3
       37 NAMECALL                         R7 R7 K10 ["format"]
       39 CALL                             R7 2 1
       40 FASTCALL2                        ASSERT R2 R7 ; [+4]
       42 MOVE                             R6 R2
       43 GETIMPORT                        R5 K7 [assert]
       45 CALL                             R5 2 0
       46 LOADK                            R6 K11 ["Item"]
       47 MOVE                             R7 R1
       48 CONCAT                           R5 R6 R7
       49 LOADB                            R6 1
       50 NAMECALL                         R3 R2 K8 ["FindFirstChild"]
       52 CALL                             R3 3 1
       53 LOADK                            R6 K12 ["%* has no item %*"]
       54 MOVE                             R8 R0
       55 MOVE                             R9 R1
       56 NAMECALL                         R6 R6 K10 ["format"]
       58 CALL                             R6 3 1
       59 FASTCALL2                        ASSERT R3 R6 ; [+4]
       61 MOVE                             R5 R3
       62 GETIMPORT                        R4 K7 [assert]
       64 CALL                             R4 2 0
       65 GETUPVAL                         R4 2
       66 GETTABLEKS                       R4 R4 K13 ["clickElement"]
       68 LOADK                            R8 K14 ["GuiButton"]
       69 NAMECALL                         R6 R3 K15 ["IsA"]
       71 CALL                             R6 2 1
       72 JUMPIFNOT                        R6 ; [+2]
       73 MOVE                             R5 R3
       74 JUMP                             ; [+19]
       75 LOADK                            R8 K14 ["GuiButton"]
       76 LOADB                            R9 1
       77 NAMECALL                         R6 R3 K16 ["FindFirstChildWhichIsA"]
       79 CALL                             R6 3 1
       80 LOADK                            R9 K17 ["%* has no button"]
       81 NAMECALL                         R11 R3 K18 ["GetFullName"]
       83 CALL                             R11 1 1
       84 NAMECALL                         R9 R9 K10 ["format"]
       86 CALL                             R9 2 1
       87 FASTCALL2                        ASSERT R6 R9 ; [+4]
       89 MOVE                             R8 R6
       90 GETIMPORT                        R7 K7 [assert]
       92 CALL                             R7 2 0
       93 MOVE                             R5 R6
       94 CALL                             R4 1 0
       95 GETUPVAL                         R4 3
       96 CALL                             R4 0 0
       97 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetEmulatedPolicyInfo"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_49:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["unmount"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 NAMECALL                         R0 R0 K1 ["Destroy"]
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 3
       10 NAMECALL                         R0 R0 K1 ["Destroy"]
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 4
       14 LOADNIL                          R1
       15 LOADNIL                          R2
       16 FORGPREP                         R0
       17 GETUPVAL                         R5 5
       18 GETUPVAL                         R7 6
       19 GETTABLE                         R6 R7 R4
       20 SETTABLE                         R6 R5 R4
       21 FORGLOOP                         R0 2 ; [-5]
       23 GETUPVAL                         R0 5
       24 GETUPVAL                         R2 7
       25 NAMECALL                         R0 R0 K2 ["SetEmulatedPolicyInfo"]
       27 CALL                             R0 2 0
       28 GETUPVAL                         R0 8
       29 JUMPIFNOT                        R0 ; [+5]
       30 GETUPVAL                         R0 9
       31 GETTABLEKS                       R0 R0 K3 ["set"]
       33 GETUPVAL                         R1 10
       34 CALL                             R0 1 0
       35 GETUPVAL                         R0 11
       36 CALL                             R0 0 0
       37 RETURN                           R0 0

PROTO_50:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+2]
        2 NEWTABLE                         R1 0 0
        4 NEWTABLE                         R2 0 0
        6 GETUPVAL                         R3 0
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETUPVAL                         R9 1
       11 GETTABLE                         R8 R9 R7
       12 SETTABLE                         R8 R2 R7
       13 FORGLOOP                         R3 2 ; [-4]
       15 GETUPVAL                         R3 1
       16 NAMECALL                         R3 R3 K0 ["GetEmulatedPolicyInfo"]
       18 CALL                             R3 1 1
       19 GETUPVAL                         R4 2
       20 CALL                             R4 0 1
       21 JUMPIFNOT                        R4 ; [+5]
       22 GETUPVAL                         R5 3
       23 GETTABLEKS                       R5 R5 K1 ["get"]
       25 CALL                             R5 0 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R5
       28 GETUPVAL                         R6 4
       29 GETTABLEKS                       R6 R6 K2 ["new"]
       31 CALL                             R6 0 1
       32 GETIMPORT                        R9 K5 [table.clone]
       34 GETTABLEKS                       R10 R1 K6 ["settings"]
       36 JUMPIF                           R10 ; [+2]
       37 NEWTABLE                         R10 0 0
       39 CALL                             R9 1 -1
       40 NAMECALL                         R7 R6 K7 ["MockSettings"]
       42 CALL                             R7 -1 0
       43 GETUPVAL                         R7 5
       44 CALL                             R7 0 1
       45 GETTABLEKS                       R8 R1 K8 ["responses"]
       47 JUMPIF                           R8 ; [+2]
       48 NEWTABLE                         R8 0 0
       50 MOVE                             R9 R8
       51 LOADNIL                          R10
       52 LOADNIL                          R11
       53 FORGPREP                         R9
       54 SETTABLE                         R13 R7 R12
       55 FORGLOOP                         R9 2 ; [-2]
       57 NEWTABLE                         R9 0 0
       59 GETUPVAL                         R10 6
       60 GETTABLEKS                       R10 R10 K9 ["Networking"]
       62 GETTABLEKS                       R10 R10 K2 ["new"]
       64 DUPTABLE                         R11 K13 [{["httpImpl"], ["allowYielding"] = False}]
       65 DUPTABLE                         R12 K16 [{["ClassName"] = "FakeHttpService"}]
       66 NEWCLOSURE                       R13 P0
       67 CAPTURE                          VAL R9
       68 CAPTURE                          VAL R7
       69 CAPTURE                          UPVAL U7
       70 SETTABLEKS                       R13 R12 K17 ["RequestAsync"]
       72 SETTABLEKS                       R12 R11 K10 ["httpImpl"]
       74 CALL                             R10 1 1
       75 GETUPVAL                         R11 8
       76 GETTABLEKS                       R11 R11 K18 ["Store"]
       78 GETTABLEKS                       R11 R11 K2 ["new"]
       80 GETUPVAL                         R12 9
       81 CALL                             R12 0 1
       82 LOADNIL                          R13
       83 NEWTABLE                         R14 0 1
       85 GETUPVAL                         R15 8
       86 GETTABLEKS                       R15 R15 K19 ["thunkMiddleware"]
       88 SETLIST                          R14 R15 1 [1]
       90 CALL                             R11 3 1
       91 DUPTABLE                         R12 K22 [{["active"] = }]
       92 DUPCLOSURE                       R13 K23 [PROTO_13]
       93 SETTABLEKS                       R13 R12 K24 ["SetActive"]
       95 GETIMPORT                        R13 K26 [Instance.new]
       97 LOADK                            R14 K27 ["BindableEvent"]
       98 CALL                             R13 1 1
       99 DUPTABLE                         R15 K32 [{"plugin", "pluginLoaderContext", "networking", "store"}]
      100 SETTABLEKS                       R6 R15 K28 ["plugin"]
      102 DUPTABLE                         R16 K35 [{"mainButton", "mainButtonClickedSignal"}]
      103 SETTABLEKS                       R12 R16 K33 ["mainButton"]
      105 GETTABLEKS                       R17 R13 K36 ["Event"]
      107 SETTABLEKS                       R17 R16 K34 ["mainButtonClickedSignal"]
      109 SETTABLEKS                       R16 R15 K29 ["pluginLoaderContext"]
      111 GETUPVAL                         R16 10
      112 GETTABLEKS                       R16 R16 K2 ["new"]
      114 MOVE                             R17 R10
      115 CALL                             R16 1 1
      116 SETTABLEKS                       R16 R15 K30 ["networking"]
      118 GETUPVAL                         R16 11
      119 GETTABLEKS                       R16 R16 K18 ["Store"]
      121 GETTABLEKS                       R16 R16 K2 ["new"]
      123 MOVE                             R17 R11
      124 CALL                             R16 1 1
      125 SETTABLEKS                       R16 R15 K31 ["store"]
      127 GETUPVAL                         R16 12
      128 GETTABLEKS                       R16 R16 K37 ["mount"]
      130 GETUPVAL                         R17 12
      131 GETTABLEKS                       R17 R17 K38 ["createElement"]
      133 GETUPVAL                         R18 13
      134 MOVE                             R19 R15
      135 CALL                             R17 2 -1
      136 CALL                             R16 -1 1
      137 MOVE                             R14 R16
      138 GETUPVAL                         R15 14
      139 CALL                             R15 0 0
      140 NEWTABLE                         R15 32 0
      142 NEWCLOSURE                       R16 P2
      143 CAPTURE                          VAL R6
      144 NEWCLOSURE                       R17 P3
      145 CAPTURE                          VAL R6
      146 DUPCLOSURE                       R18 K39 [PROTO_16]
      147 CAPTURE                          UPVAL U15
      148 CAPTURE                          UPVAL U14
      149 NEWCLOSURE                       R19 P5
      150 CAPTURE                          VAL R6
      151 CAPTURE                          UPVAL U15
      152 CAPTURE                          UPVAL U14
      153 NEWCLOSURE                       R20 P6
      154 CAPTURE                          VAL R6
      155 NEWCLOSURE                       R21 P7
      156 CAPTURE                          VAL R6
      157 CAPTURE                          UPVAL U15
      158 CAPTURE                          UPVAL U14
      159 CAPTURE                          UPVAL U16
      160 NEWCLOSURE                       R22 P8
      161 CAPTURE                          VAL R13
      162 CAPTURE                          UPVAL U14
      163 SETTABLEKS                       R22 R15 K40 ["clickToolbarButton"]
      165 NEWCLOSURE                       R22 P9
      166 CAPTURE                          VAL R12
      167 SETTABLEKS                       R22 R15 K41 ["isToolbarButtonActive"]
      169 NEWCLOSURE                       R22 P10
      170 CAPTURE                          VAL R6
      171 SETTABLEKS                       R22 R15 K42 ["isWidgetOpen"]
      173 NEWCLOSURE                       R22 P11
      174 CAPTURE                          VAL R6
      175 CAPTURE                          UPVAL U14
      176 SETTABLEKS                       R22 R15 K43 ["hideWidget"]
      178 NEWCLOSURE                       R22 P12
      179 CAPTURE                          VAL R15
      180 SETTABLEKS                       R22 R15 K44 ["openWidget"]
      182 NEWCLOSURE                       R22 P13
      183 CAPTURE                          VAL R6
      184 SETTABLEKS                       R22 R15 K45 ["hasSection"]
      186 NEWCLOSURE                       R22 P14
      187 CAPTURE                          VAL R6
      188 SETTABLEKS                       R22 R15 K46 ["getSetting"]
      190 NEWCLOSURE                       R22 P15
      191 CAPTURE                          VAL R9
      192 SETTABLEKS                       R22 R15 K47 ["getRequestedUrls"]
      194 DUPCLOSURE                       R22 K48 [PROTO_28]
      195 CAPTURE                          UPVAL U1
      196 CAPTURE                          UPVAL U14
      197 SETTABLEKS                       R22 R15 K49 ["setServiceProperty"]
      199 GETUPVAL                         R22 14
      200 SETTABLEKS                       R22 R15 K50 ["flush"]
      202 NEWTABLE                         R22 0 0
      204 SETTABLEKS                       R22 R15 K51 ["mainSwitch"]
      206 NEWCLOSURE                       R22 P17
      207 CAPTURE                          VAL R6
      208 CAPTURE                          UPVAL U15
      209 CAPTURE                          UPVAL U14
      210 GETTABLEKS                       R23 R15 K51 ["mainSwitch"]
      212 SETTABLEKS                       R22 R23 K52 ["click"]
      214 NEWCLOSURE                       R22 P18
      215 CAPTURE                          UPVAL U1
      216 CAPTURE                          VAL R15
      217 GETTABLEKS                       R23 R15 K51 ["mainSwitch"]
      219 SETTABLEKS                       R22 R23 K53 ["enable"]
      221 NEWTABLE                         R22 0 0
      223 SETTABLEKS                       R22 R15 K54 ["language"]
      225 NEWCLOSURE                       R22 P19
      226 CAPTURE                          VAL R6
      227 GETTABLEKS                       R23 R15 K54 ["language"]
      229 SETTABLEKS                       R22 R23 K55 ["getSelectedText"]
      231 NEWCLOSURE                       R22 P20
      232 CAPTURE                          VAL R21
      233 GETTABLEKS                       R23 R15 K54 ["language"]
      235 SETTABLEKS                       R22 R23 K56 ["select"]
      237 NEWCLOSURE                       R22 P21
      238 CAPTURE                          VAL R6
      239 GETTABLEKS                       R23 R15 K54 ["language"]
      241 SETTABLEKS                       R22 R23 K57 ["getLocaleIdText"]
      243 NEWCLOSURE                       R22 P22
      244 CAPTURE                          VAL R6
      245 CAPTURE                          UPVAL U14
      246 GETTABLEKS                       R23 R15 K54 ["language"]
      248 SETTABLEKS                       R22 R23 K58 ["typeLocaleId"]
      250 NEWCLOSURE                       R22 P23
      251 CAPTURE                          VAL R6
      252 GETTABLEKS                       R23 R15 K54 ["language"]
      254 SETTABLEKS                       R22 R23 K59 ["getInstructionText"]
      256 NEWTABLE                         R22 0 0
      258 SETTABLEKS                       R22 R15 K60 ["pseudolocalization"]
      260 NEWCLOSURE                       R22 P24
      261 CAPTURE                          VAL R6
      262 CAPTURE                          UPVAL U15
      263 CAPTURE                          UPVAL U14
      264 GETTABLEKS                       R23 R15 K60 ["pseudolocalization"]
      266 SETTABLEKS                       R22 R23 K61 ["clickToggle"]
      268 NEWTABLE                         R22 0 0
      270 SETTABLEKS                       R22 R15 K62 ["countryRegion"]
      272 NEWCLOSURE                       R22 P25
      273 CAPTURE                          VAL R6
      274 GETTABLEKS                       R23 R15 K62 ["countryRegion"]
      276 SETTABLEKS                       R22 R23 K55 ["getSelectedText"]
      278 NEWCLOSURE                       R22 P26
      279 CAPTURE                          VAL R21
      280 GETTABLEKS                       R23 R15 K62 ["countryRegion"]
      282 SETTABLEKS                       R22 R23 K56 ["select"]
      284 NEWTABLE                         R22 0 0
      286 SETTABLEKS                       R22 R15 K63 ["customPolicySwitch"]
      288 NEWCLOSURE                       R22 P27
      289 CAPTURE                          VAL R15
      290 GETTABLEKS                       R23 R15 K63 ["customPolicySwitch"]
      292 SETTABLEKS                       R22 R23 K64 ["isShown"]
      294 NEWCLOSURE                       R22 P28
      295 CAPTURE                          VAL R6
      296 CAPTURE                          UPVAL U15
      297 CAPTURE                          UPVAL U14
      298 GETTABLEKS                       R23 R15 K63 ["customPolicySwitch"]
      300 SETTABLEKS                       R22 R23 K52 ["click"]
      302 NEWTABLE                         R22 0 0
      304 SETTABLEKS                       R22 R15 K65 ["policies"]
      306 NEWCLOSURE                       R22 P29
      307 CAPTURE                          VAL R15
      308 GETTABLEKS                       R23 R15 K65 ["policies"]
      310 SETTABLEKS                       R22 R23 K64 ["isShown"]
      312 NEWCLOSURE                       R22 P30
      313 CAPTURE                          VAL R15
      314 GETTABLEKS                       R23 R15 K65 ["policies"]
      316 SETTABLEKS                       R22 R23 K66 ["hasToggle"]
      318 NEWCLOSURE                       R22 P31
      319 CAPTURE                          VAL R6
      320 CAPTURE                          UPVAL U15
      321 CAPTURE                          UPVAL U14
      322 GETTABLEKS                       R23 R15 K65 ["policies"]
      324 SETTABLEKS                       R22 R23 K61 ["clickToggle"]
      326 NEWCLOSURE                       R22 P32
      327 CAPTURE                          VAL R15
      328 GETTABLEKS                       R23 R15 K65 ["policies"]
      330 SETTABLEKS                       R22 R23 K67 ["hasList"]
      332 NEWCLOSURE                       R22 P33
      333 CAPTURE                          VAL R6
      334 GETTABLEKS                       R23 R15 K65 ["policies"]
      336 SETTABLEKS                       R22 R23 K68 ["isListExpanded"]
      338 NEWCLOSURE                       R22 P34
      339 CAPTURE                          VAL R6
      340 CAPTURE                          UPVAL U15
      341 CAPTURE                          UPVAL U14
      342 GETTABLEKS                       R23 R15 K65 ["policies"]
      344 SETTABLEKS                       R22 R23 K69 ["clickListHeader"]
      346 NEWCLOSURE                       R22 P35
      347 CAPTURE                          VAL R15
      348 CAPTURE                          VAL R6
      349 CAPTURE                          UPVAL U15
      350 CAPTURE                          UPVAL U14
      351 GETTABLEKS                       R23 R15 K65 ["policies"]
      353 SETTABLEKS                       R22 R23 K70 ["clickListItem"]
      355 DUPCLOSURE                       R22 K71 [PROTO_48]
      356 CAPTURE                          UPVAL U1
      357 GETTABLEKS                       R23 R15 K65 ["policies"]
      359 SETTABLEKS                       R22 R23 K72 ["getEmulated"]
      361 NEWCLOSURE                       R22 P37
      362 CAPTURE                          UPVAL U12
      363 CAPTURE                          VAL R14
      364 CAPTURE                          VAL R13
      365 CAPTURE                          VAL R6
      366 CAPTURE                          UPVAL U0
      367 CAPTURE                          UPVAL U1
      368 CAPTURE                          VAL R2
      369 CAPTURE                          VAL R3
      370 CAPTURE                          VAL R4
      371 CAPTURE                          UPVAL U3
      372 CAPTURE                          VAL R5
      373 CAPTURE                          UPVAL U14
      374 SETTABLEKS                       R22 R15 K73 ["cleanup"]
      376 RETURN                           R15 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["PlayerEmulatorService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 GETTABLEKS                       R2 R2 K7 ["Parent"]
       17 GETTABLEKS                       R2 R2 K7 ["Parent"]
       19 GETTABLEKS                       R2 R2 K7 ["Parent"]
       21 GETIMPORT                        R3 K9 [require]
       23 GETTABLEKS                       R4 R2 K10 ["Packages"]
       25 GETTABLEKS                       R4 R4 K11 ["Roact"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K9 [require]
       30 GETTABLEKS                       R5 R2 K10 ["Packages"]
       32 GETTABLEKS                       R5 R5 K12 ["Rodux"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K9 [require]
       37 GETTABLEKS                       R6 R2 K10 ["Packages"]
       39 GETTABLEKS                       R6 R6 K13 ["Framework"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K9 [require]
       44 GETTABLEKS                       R7 R2 K10 ["Packages"]
       46 GETTABLEKS                       R7 R7 K14 ["Http"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K9 [require]
       51 GETTABLEKS                       R8 R2 K10 ["Packages"]
       53 GETTABLEKS                       R8 R8 K15 ["Dev"]
       55 GETTABLEKS                       R8 R8 K16 ["StudioTestingUtils"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K9 [require]
       60 GETTABLEKS                       R9 R2 K17 ["Src"]
       62 GETTABLEKS                       R9 R9 K18 ["ContextServices"]
       64 GETTABLEKS                       R9 R9 K19 ["NetworkingContext"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K9 [require]
       69 GETTABLEKS                       R10 R2 K17 ["Src"]
       71 GETTABLEKS                       R10 R10 K20 ["Reducers"]
       73 GETTABLEKS                       R10 R10 K21 ["createMainReducer"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K9 [require]
       78 GETTABLEKS                       R11 R2 K17 ["Src"]
       80 GETTABLEKS                       R11 R11 K22 ["Components"]
       82 GETTABLEKS                       R11 R11 K23 ["PlayerEmulatorPlugin"]
       84 CALL                             R10 1 1
       85 GETIMPORT                        R11 K9 [require]
       87 GETTABLEKS                       R12 R2 K17 ["Src"]
       89 GETTABLEKS                       R12 R12 K24 ["Util"]
       91 GETTABLEKS                       R12 R12 K25 ["PrerollAdEnabledProperty"]
       93 CALL                             R11 1 1
       94 GETIMPORT                        R12 K9 [require]
       96 GETTABLEKS                       R13 R2 K17 ["Src"]
       98 GETTABLEKS                       R13 R13 K26 ["Flags"]
      100 GETTABLEKS                       R13 R13 K27 ["getEngineFeatureStudioPrerollAdSimulation"]
      102 CALL                             R12 1 1
      103 GETTABLEKS                       R13 R5 K18 ["ContextServices"]
      105 GETTABLEKS                       R14 R5 K28 ["TestHelpers"]
      107 GETTABLEKS                       R14 R14 K29 ["Instances"]
      109 GETTABLEKS                       R14 R14 K30 ["MockPlugin"]
      111 NEWTABLE                         R15 0 6
      113 LOADK                            R16 K31 ["PlayerEmulationEnabled"]
      114 LOADK                            R17 K32 ["EmulatedGameLocale"]
      115 LOADK                            R18 K33 ["EmulatedCountryCode"]
      116 LOADK                            R19 K34 ["CustomPoliciesEnabled"]
      117 LOADK                            R20 K35 ["PseudolocalizationEnabled"]
      118 LOADK                            R21 K36 ["TextElongationFactor"]
      119 SETLIST                          R15 R16 6 [1]
      121 NEWTABLE                         R16 4 0
      123 DUPCLOSURE                       R17 K37 [PROTO_0]
      124 CAPTURE                          VAL R0
      125 SETTABLEKS                       R17 R16 K38 ["ok"]
      127 DUPCLOSURE                       R17 K39 [PROTO_1]
      128 SETTABLEKS                       R17 R16 K40 ["httpError"]
      130 DUPCLOSURE                       R17 K41 [PROTO_2]
      131 SETTABLEKS                       R17 R16 K42 ["malformed"]
      133 NEWTABLE                         R17 0 2
      135 DUPTABLE                         R18 K46 [{["description"] = "an error", ["response"]}]
      136 GETTABLEKS                       R19 R16 K40 ["httpError"]
      138 CALL                             R19 0 1
      139 SETTABLEKS                       R19 R18 K45 ["response"]
      141 DUPTABLE                         R19 K48 [{["description"] = "a response that is not JSON", ["response"]}]
      142 GETTABLEKS                       R20 R16 K42 ["malformed"]
      144 CALL                             R20 0 1
      145 SETTABLEKS                       R20 R19 K45 ["response"]
      147 SETLIST                          R17 R18 2 [1]
      149 DUPCLOSURE                       R18 K49 [PROTO_3]
      150 DUPCLOSURE                       R19 K50 [PROTO_4]
      151 CAPTURE                          VAL R16
      152 CAPTURE                          VAL R18
      153 DUPCLOSURE                       R20 K51 [PROTO_6]
      154 CAPTURE                          VAL R16
      155 DUPCLOSURE                       R21 K52 [PROTO_9]
      156 CAPTURE                          VAL R3
      157 DUPCLOSURE                       R22 K53 [PROTO_10]
      158 DUPCLOSURE                       R23 K54 [PROTO_11]
      159 DUPCLOSURE                       R24 K55 [PROTO_12]
      160 CAPTURE                          VAL R3
      161 CAPTURE                          VAL R10
      162 DUPCLOSURE                       R25 K56 [PROTO_50]
      163 CAPTURE                          VAL R15
      164 CAPTURE                          VAL R1
      165 CAPTURE                          VAL R12
      166 CAPTURE                          VAL R11
      167 CAPTURE                          VAL R14
      168 CAPTURE                          VAL R19
      169 CAPTURE                          VAL R6
      170 CAPTURE                          VAL R16
      171 CAPTURE                          VAL R4
      172 CAPTURE                          VAL R9
      173 CAPTURE                          VAL R8
      174 CAPTURE                          VAL R13
      175 CAPTURE                          VAL R3
      176 CAPTURE                          VAL R10
      177 CAPTURE                          VAL R21
      178 CAPTURE                          VAL R7
      179 CAPTURE                          VAL R23
      180 DUPTABLE                         R26 K60 [{"setup", "responses", "failures"}]
      181 SETTABLEKS                       R25 R26 K57 ["setup"]
      183 SETTABLEKS                       R16 R26 K58 ["responses"]
      185 SETTABLEKS                       R17 R26 K59 ["failures"]
      187 RETURN                           R26 1
