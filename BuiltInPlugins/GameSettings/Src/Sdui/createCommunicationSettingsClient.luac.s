PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["getAvatarChatSettings"]
        4 CALL                             R0 2 1
        5 DUPTABLE                         R1 K6 [{"version", "layout", "saved", "catalogs", "capabilities"}]
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["version"]
        9 FASTCALL1                        TOSTRING R3 ; [+2]
       10 GETIMPORT                        R2 K8 [tostring]
       12 CALL                             R2 1 1
       13 SETTABLEKS                       R2 R1 K1 ["version"]
       15 GETUPVAL                         R2 2
       16 SETTABLEKS                       R2 R1 K2 ["layout"]
       18 DUPTABLE                         R2 K12 [{"audio", "video", "chatGroupApi"}]
       19 DUPTABLE                         R3 K14 [{"enabled"}]
       20 GETTABLEKS                       R5 R0 K15 ["audioEnabled"]
       22 JUMPIFEQKB                       R5 TRUE ; [+2]
       24 LOADB                            R4 0 +1
       25 LOADB                            R4 1
       26 SETTABLEKS                       R4 R3 K13 ["enabled"]
       28 SETTABLEKS                       R3 R2 K9 ["audio"]
       30 DUPTABLE                         R3 K14 [{"enabled"}]
       31 GETTABLEKS                       R5 R0 K16 ["videoEnabled"]
       33 JUMPIFEQKB                       R5 TRUE ; [+2]
       35 LOADB                            R4 0 +1
       36 LOADB                            R4 1
       37 SETTABLEKS                       R4 R3 K13 ["enabled"]
       39 SETTABLEKS                       R3 R2 K10 ["video"]
       41 DUPTABLE                         R3 K14 [{"enabled"}]
       42 GETTABLEKS                       R5 R0 K17 ["chatGroupApiEnabled"]
       44 JUMPIFEQKB                       R5 TRUE ; [+2]
       46 LOADB                            R4 0 +1
       47 LOADB                            R4 1
       48 SETTABLEKS                       R4 R3 K13 ["enabled"]
       50 SETTABLEKS                       R3 R2 K11 ["chatGroupApi"]
       52 SETTABLEKS                       R2 R1 K3 ["saved"]
       54 DUPTABLE                         R2 K19 [{"communicationLinks"}]
       55 DUPTABLE                         R3 K23 [{"AudioRow", "VideoRow", "ChatGroupRow"}]
       56 DUPTABLE                         R4 K25 [{"link"}]
       57 DUPTABLE                         R5 K29 [{["url"], ["isExternal"] = True}]
       58 GETUPVAL                         R6 3
       59 GETTABLEKS                       R6 R6 K9 ["audio"]
       61 SETTABLEKS                       R6 R5 K26 ["url"]
       63 SETTABLEKS                       R5 R4 K24 ["link"]
       65 SETTABLEKS                       R4 R3 K20 ["AudioRow"]
       67 DUPTABLE                         R4 K25 [{"link"}]
       68 DUPTABLE                         R5 K29 [{["url"], ["isExternal"] = True}]
       69 GETUPVAL                         R6 3
       70 GETTABLEKS                       R6 R6 K10 ["video"]
       72 SETTABLEKS                       R6 R5 K26 ["url"]
       74 SETTABLEKS                       R5 R4 K24 ["link"]
       76 SETTABLEKS                       R4 R3 K21 ["VideoRow"]
       78 DUPTABLE                         R4 K33 [{"link1", "link2", "link3"}]
       79 DUPTABLE                         R5 K29 [{["url"], ["isExternal"] = True}]
       80 GETUPVAL                         R6 3
       81 GETTABLEKS                       R6 R6 K30 ["link1"]
       83 SETTABLEKS                       R6 R5 K26 ["url"]
       85 SETTABLEKS                       R5 R4 K30 ["link1"]
       87 DUPTABLE                         R5 K29 [{["url"], ["isExternal"] = True}]
       88 GETUPVAL                         R6 3
       89 GETTABLEKS                       R6 R6 K31 ["link2"]
       91 SETTABLEKS                       R6 R5 K26 ["url"]
       93 SETTABLEKS                       R5 R4 K31 ["link2"]
       95 GETUPVAL                         R6 3
       96 GETTABLEKS                       R6 R6 K32 ["link3"]
       98 JUMPIFEQKS                       R6 K34 [""] ; [+8]
      100 DUPTABLE                         R5 K29 [{["url"], ["isExternal"] = True}]
      101 GETUPVAL                         R6 3
      102 GETTABLEKS                       R6 R6 K32 ["link3"]
      104 SETTABLEKS                       R6 R5 K26 ["url"]
      106 JUMP                             ; [+1]
      107 LOADNIL                          R5
      108 SETTABLEKS                       R5 R4 K32 ["link3"]
      110 SETTABLEKS                       R4 R3 K22 ["ChatGroupRow"]
      112 SETTABLEKS                       R3 R2 K18 ["communicationLinks"]
      114 SETTABLEKS                       R2 R1 K4 ["catalogs"]
      116 DUPTABLE                         R2 K37 [{["canEdit"] = True, ["coupleVideoToAudio"]}]
      117 GETUPVAL                         R3 4
      118 SETTABLEKS                       R3 R2 K36 ["coupleVideoToAudio"]
      120 SETTABLEKS                       R2 R1 K5 ["capabilities"]
      122 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R4 R0 K0 ["enabled"]
        4 LOADNIL                          R5
        5 LOADNIL                          R6
        6 NAMECALL                         R1 R1 K1 ["setAvatarChatSettings"]
        8 CALL                             R1 5 0
        9 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 LOADNIL                          R4
        3 GETTABLEKS                       R5 R0 K0 ["enabled"]
        5 LOADNIL                          R6
        6 NAMECALL                         R1 R1 K1 ["setAvatarChatSettings"]
        8 CALL                             R1 5 0
        9 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 LOADNIL                          R4
        3 LOADNIL                          R5
        4 GETTABLEKS                       R6 R0 K0 ["enabled"]
        6 NAMECALL                         R1 R1 K1 ["setAvatarChatSettings"]
        8 CALL                             R1 5 0
        9 RETURN                           R0 0

PROTO_4:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+8]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["new"]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K0 ["new"]
        8 CALL                             R3 0 -1
        9 CALL                             R2 -1 1
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          VAL R2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 GETUPVAL                         R4 5
       17 MOVE                             R5 R3
       18 NEWTABLE                         R6 0 3
       20 DUPTABLE                         R7 K4 [{["name"] = "audio", ["write"]}]
       21 NEWCLOSURE                       R8 P1
       22 CAPTURE                          VAL R2
       23 CAPTURE                          VAL R0
       24 SETTABLEKS                       R8 R7 K3 ["write"]
       26 DUPTABLE                         R8 K6 [{["name"] = "video", ["write"]}]
       27 NEWCLOSURE                       R9 P2
       28 CAPTURE                          VAL R2
       29 CAPTURE                          VAL R0
       30 SETTABLEKS                       R9 R8 K3 ["write"]
       32 DUPTABLE                         R9 K8 [{["name"] = "chatGroupApi", ["write"]}]
       33 NEWCLOSURE                       R10 P3
       34 CAPTURE                          VAL R2
       35 CAPTURE                          VAL R0
       36 SETTABLEKS                       R10 R9 K3 ["write"]
       38 SETLIST                          R6 R7 3 [1]
       40 CALL                             R4 2 1
       41 DUPTABLE                         R5 K11 [{"fetch", "save"}]
       42 SETTABLEKS                       R3 R5 K9 ["fetch"]
       44 SETTABLEKS                       R4 R5 K10 ["save"]
       46 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["CommunicationSettings"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R1 R1 K7 ["data"]
       18 GETTABLEKS                       R1 R1 K8 ["layoutWire"]
       20 GETIMPORT                        R2 K4 [require]
       22 GETTABLEKS                       R3 R0 K9 ["Pages"]
       24 GETTABLEKS                       R3 R3 K10 ["CommunicationPage"]
       26 GETTABLEKS                       R3 R3 K11 ["Controllers"]
       28 GETTABLEKS                       R3 R3 K12 ["CommunicationController"]
       30 CALL                             R2 1 1
       31 GETIMPORT                        R3 K4 [require]
       33 GETTABLEKS                       R4 R0 K13 ["Src"]
       35 GETTABLEKS                       R4 R4 K14 ["ContextServices"]
       37 GETTABLEKS                       R4 R4 K15 ["NetworkingImpl"]
       39 CALL                             R3 1 1
       40 GETIMPORT                        R4 K17 [game]
       42 LOADK                            R6 K18 ["AvatarChatMicCameraCouple"]
       43 LOADB                            R7 0
       44 NAMECALL                         R4 R4 K19 ["DefineFastFlag"]
       46 CALL                             R4 3 1
       47 GETIMPORT                        R5 K4 [require]
       49 GETIMPORT                        R6 K1 [script]
       51 GETTABLEKS                       R6 R6 K2 ["Parent"]
       53 GETTABLEKS                       R6 R6 K20 ["createSequentialSave"]
       55 CALL                             R5 1 1
       56 GETIMPORT                        R6 K4 [require]
       58 GETTABLEKS                       R7 R0 K9 ["Pages"]
       60 GETTABLEKS                       R7 R7 K10 ["CommunicationPage"]
       62 GETTABLEKS                       R7 R7 K21 ["links"]
       64 CALL                             R6 1 1
       65 DUPCLOSURE                       R7 K22 [PROTO_4]
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R3
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R4
       71 CAPTURE                          VAL R5
       72 RETURN                           R7 1
