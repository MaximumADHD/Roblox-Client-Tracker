PROTO_0:
        0 GETUPVAL                         R2 0
        1 NEWTABLE                         R3 8 2
        3 LOADK                            R6 K0 ["CommunicationSettings"]
        4 SETTABLEKS                       R6 R3 K1 ["name"]
        6 LOADN                            R6 7
        7 SETTABLEKS                       R6 R3 K2 ["version"]
        9 GETTABLEKS                       R6 R0 K3 ["capabilities"]
       11 GETTABLEKS                       R6 R6 K4 ["canEdit"]
       13 SETTABLEKS                       R6 R3 K5 ["editable"]
       15 GETUPVAL                         R4 1
       16 DUPTABLE                         R5 K12 [{["id"] = "CommunicationTitle", ["variant"] = "pageTitle", ["tag"] = "auto-y size-full-0 text-heading-small text-wrap text-align-x-left content-emphasis"}]
       17 CALL                             R4 1 1
       18 GETUPVAL                         R5 2
       19 NEWTABLE                         R6 2 5
       21 LOADK                            R12 K13 ["Communication"]
       22 SETTABLEKS                       R12 R6 K6 ["id"]
       24 LOADK                            R12 K14 ["card"]
       25 SETTABLEKS                       R12 R6 K8 ["variant"]
       27 GETUPVAL                         R7 2
       28 NEWTABLE                         R8 4 1
       30 LOADK                            R10 K15 ["AudioRow"]
       31 SETTABLEKS                       R10 R8 K6 ["id"]
       33 LOADK                            R10 K16 ["settingsRow"]
       34 SETTABLEKS                       R10 R8 K8 ["variant"]
       36 GETTABLEKS                       R10 R0 K17 ["communicationLinks"]
       38 GETTABLEKS                       R10 R10 K15 ["AudioRow"]
       40 SETTABLEKS                       R10 R8 K18 ["descriptionLinks"]
       42 GETUPVAL                         R9 3
       43 DUPTABLE                         R10 K26 [{["id"] = "AudioEnabled", ["value"], ["hideLabel"] = True, ["hideHint"] = True, ["size"] = "Small"}]
       44 GETTABLEKS                       R11 R0 K27 ["audio"]
       46 GETTABLEKS                       R11 R11 K28 ["enabled"]
       48 SETTABLEKS                       R11 R10 K20 ["value"]
       50 CALL                             R9 1 -1
       51 SETLIST                          R8 R9 -1 [1]
       53 CALL                             R7 1 1
       54 GETUPVAL                         R8 4
       55 DUPTABLE                         R9 K30 [{["id"] = "AudioDivider"}]
       56 CALL                             R8 1 1
       57 GETUPVAL                         R9 2
       58 NEWTABLE                         R10 4 1
       60 LOADK                            R12 K31 ["VideoRow"]
       61 SETTABLEKS                       R12 R10 K6 ["id"]
       63 LOADK                            R12 K16 ["settingsRow"]
       64 SETTABLEKS                       R12 R10 K8 ["variant"]
       66 GETTABLEKS                       R12 R0 K17 ["communicationLinks"]
       68 GETTABLEKS                       R12 R12 K31 ["VideoRow"]
       70 SETTABLEKS                       R12 R10 K18 ["descriptionLinks"]
       72 GETUPVAL                         R11 3
       73 DUPTABLE                         R12 K33 [{["id"] = "VideoEnabled", ["value"], ["hideLabel"] = True, ["hideHint"] = True, ["size"] = "Small", ["editable"]}]
       74 GETTABLEKS                       R13 R0 K34 ["video"]
       76 GETTABLEKS                       R13 R13 K28 ["enabled"]
       78 SETTABLEKS                       R13 R12 K20 ["value"]
       80 GETTABLEKS                       R14 R0 K3 ["capabilities"]
       82 GETTABLEKS                       R14 R14 K35 ["coupleVideoToAudio"]
       84 NOT                              R13 R14
       85 JUMPIF                           R13 ; [+4]
       86 GETTABLEKS                       R13 R0 K27 ["audio"]
       88 GETTABLEKS                       R13 R13 K28 ["enabled"]
       90 SETTABLEKS                       R13 R12 K5 ["editable"]
       92 CALL                             R11 1 -1
       93 SETLIST                          R10 R11 -1 [1]
       95 CALL                             R9 1 1
       96 GETUPVAL                         R10 4
       97 DUPTABLE                         R11 K37 [{["id"] = "VideoDivider"}]
       98 CALL                             R10 1 1
       99 GETUPVAL                         R11 2
      100 NEWTABLE                         R12 4 1
      102 LOADK                            R14 K38 ["ChatGroupRow"]
      103 SETTABLEKS                       R14 R12 K6 ["id"]
      105 LOADK                            R14 K16 ["settingsRow"]
      106 SETTABLEKS                       R14 R12 K8 ["variant"]
      108 GETTABLEKS                       R14 R0 K17 ["communicationLinks"]
      110 GETTABLEKS                       R14 R14 K38 ["ChatGroupRow"]
      112 SETTABLEKS                       R14 R12 K18 ["descriptionLinks"]
      114 GETUPVAL                         R13 3
      115 DUPTABLE                         R14 K40 [{["id"] = "ChatGroupApiEnabled", ["value"], ["hideLabel"] = True, ["hideHint"] = True, ["size"] = "Small"}]
      116 GETTABLEKS                       R15 R0 K41 ["chatGroupApi"]
      118 GETTABLEKS                       R15 R15 K28 ["enabled"]
      120 SETTABLEKS                       R15 R14 K20 ["value"]
      122 CALL                             R13 1 -1
      123 SETLIST                          R12 R13 -1 [1]
      125 CALL                             R11 1 -1
      126 SETLIST                          R6 R7 -1 [1]
      128 CALL                             R5 1 1
      129 SETLIST                          R3 R4 2 [1]
      131 NEWTABLE                         R6 0 2
      133 GETUPVAL                         R7 5
      134 DUPTABLE                         R8 K48 [{["id"] = "Save", ["invoke"] = "submit", ["emphasis"] = True, ["disabledBy"] = "cannotSave"}]
      135 CALL                             R7 1 1
      136 GETUPVAL                         R8 5
      137 DUPTABLE                         R9 K51 [{["id"] = "Cancel", ["invoke"] = "cancel"}]
      138 CALL                             R8 1 -1
      139 SETLIST                          R6 R7 -1 [1]
      141 SETTABLEKS                       R6 R3 K52 ["footer"]
      143 NEWTABLE                         R6 0 1
      145 GETUPVAL                         R7 6
      146 DUPTABLE                         R8 K58 [{["on"] = "AudioEnabled", ["when"], ["set"] = "VideoEnabled", ["to"] = False}]
      147 GETTABLEKS                       R9 R0 K3 ["capabilities"]
      149 GETTABLEKS                       R9 R9 K35 ["coupleVideoToAudio"]
      151 JUMPIFNOT                        R9 ; [+5]
      152 GETTABLEKS                       R10 R0 K27 ["audio"]
      154 GETTABLEKS                       R10 R10 K28 ["enabled"]
      156 NOT                              R9 R10
      157 SETTABLEKS                       R9 R8 K54 ["when"]
      159 CALL                             R7 1 -1
      160 SETLIST                          R6 R7 -1 [1]
      162 SETTABLEKS                       R6 R3 K59 ["effects"]
      164 CALL                             R2 1 -1
      165 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../../shared/src/form/FormLayout"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Layout"]
        7 GETTABLEKS                       R2 R0 K4 ["Group"]
        9 GETTABLEKS                       R3 R0 K5 ["Toggle"]
       11 GETTABLEKS                       R4 R0 K6 ["Action"]
       13 GETTABLEKS                       R5 R0 K7 ["Effect"]
       15 GETTABLEKS                       R6 R0 K8 ["Note"]
       17 GETTABLEKS                       R7 R0 K9 ["Divider"]
       19 DUPCLOSURE                       R8 K10 [PROTO_0]
       20 CAPTURE                          VAL R1
       21 CAPTURE                          VAL R6
       22 CAPTURE                          VAL R2
       23 CAPTURE                          VAL R3
       24 CAPTURE                          VAL R7
       25 CAPTURE                          VAL R4
       26 CAPTURE                          VAL R5
       27 RETURN                           R8 1
